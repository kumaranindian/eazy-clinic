import 'dart:convert';

import 'package:api_contracts/api_contracts.dart';
import 'package:shelf/shelf.dart';

import '../../../core/data/document_store.dart';
import '../../../core/errors/api_exception.dart';

const int defaultPageSize = 25;
const int maxPageSize = 100;

/// `?limit=` clamped to 1..[maxPageSize]; invalid → 400.
int readLimit(Request request) {
  final raw = request.url.queryParameters['limit'];
  if (raw == null) return defaultPageSize;
  final n = int.tryParse(raw);
  if (n == null || n < 1 || n > maxPageSize) {
    throw const ApiException.badRequest('limit must be between 1 and 100.');
  }
  return n;
}

String encodeCursor(PageCursor c) {
  final v = c.orderValue;
  final json = {
    'v': v is DateTime ? v.toUtc().toIso8601String() : v,
    'k': v is DateTime ? 't' : 'p',
    'i': c.docId,
  };
  return base64Url.encode(utf8.encode(jsonEncode(json)));
}

PageCursor? decodeCursor(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  try {
    final m = jsonDecode(utf8.decode(base64Url.decode(raw))) as Map;
    final v = m['k'] == 't' ? DateTime.parse(m['v'] as String).toUtc() : m['v'];
    return PageCursor(v, m['i'] as String);
  } on Object {
    throw const ApiException.badRequest('cursor is invalid.');
  }
}

class Paged {
  const Paged(this.docs, this.meta);
  final List<StoredDoc> docs;
  final PageMeta meta;
}

/// Runs [base] with cursor pagination taken from the request. [base] must
/// have an [OrderBy]; the page boundary is derived from that field.
Future<Paged> runPaged(
  DocumentStore store,
  DocQuery base,
  Request request,
) async {
  final limit = readLimit(request);
  final cursor = decodeCursor(request.url.queryParameters['cursor']);
  final rows = await store.query(
    DocQuery(
      base.collection,
      filters: base.filters,
      orderBy: base.orderBy,
      limit: limit + 1,
      after: cursor,
      collectionGroup: base.collectionGroup,
    ),
  );
  final hasMore = rows.length > limit;
  final page = hasMore ? rows.sublist(0, limit) : rows;
  String? next;
  if (hasMore) {
    final last = page.last;
    next = encodeCursor(PageCursor(last.data[base.orderBy!.field], last.id));
  }
  return Paged(
    page,
    PageMeta(limit: limit, hasMore: hasMore, nextCursor: next),
  );
}

/// Recursively converts values to JSON-safe form (DateTime → ISO-8601).
Object? jsonSafe(Object? v) {
  if (v is DateTime) return v.toUtc().toIso8601String();
  if (v is Map) {
    return {for (final e in v.entries) e.key as String: jsonSafe(e.value)};
  }
  if (v is List) return v.map(jsonSafe).toList();
  return v;
}

/// A half-open time window `[from, to)` read from `?from=&to=`.
///
/// Both ends are optional ISO-8601 values. A bare date (`2026-12-01`) means
/// midnight UTC; clients that want local calendar days send instants with an
/// offset (`2026-12-01T00:00:00+05:30`). `to` is exclusive, so "1–7 Dec" is
/// `from=<1 Dec 00:00>&to=<8 Dec 00:00>`.
class DateRange {
  const DateRange({this.from, this.to});

  final DateTime? from;
  final DateTime? to;

  bool get isOpen => from == null && to == null;

  /// Range filters on [field]; the query must also order by [field].
  List<QueryFilter> filters(String field) => [
    if (from != null) QueryFilter(field, FilterOp.gte, from),
    if (to != null) QueryFilter(field, FilterOp.lt, to),
  ];

  bool contains(Object? value) {
    if (isOpen) return true;
    if (value is! DateTime) return false;
    if (from != null && value.isBefore(from!)) return false;
    if (to != null && !value.isBefore(to!)) return false;
    return true;
  }
}

/// Reads and validates `?from=&to=`; malformed or inverted ranges are a 400.
DateRange readDateRange(Request request) {
  DateTime? read(String name) {
    final raw = request.url.queryParameters[name]?.trim();
    if (raw == null || raw.isEmpty) return null;
    final parsed = raw.length > 40 ? null : DateTime.tryParse(raw);
    if (parsed == null) {
      throw ApiException.badRequest('$name must be an ISO-8601 date or time.');
    }
    return parsed.isUtc
        ? parsed
        // No offset given: read it as UTC, never as the server's local zone.
        : DateTime.utc(
            parsed.year,
            parsed.month,
            parsed.day,
            parsed.hour,
            parsed.minute,
            parsed.second,
            parsed.millisecond,
          );
  }

  final range = DateRange(from: read('from'), to: read('to'));
  if (range.from != null &&
      range.to != null &&
      !range.from!.isBefore(range.to!)) {
    throw const ApiException.badRequest('from must be earlier than to.');
  }
  return range;
}

/// Cursor pagination over rows already loaded and filtered in memory, for
/// small, bounded sets (for example one clinic's subscription history). The
/// cursor format is the same as [runPaged]'s, so clients cannot tell the
/// difference. [rows] are sorted here by [order] with the id as tie-breaker.
Paged pageInMemory(List<StoredDoc> rows, OrderBy order, Request request) {
  final limit = readLimit(request);
  final cursor = decodeCursor(request.url.queryParameters['cursor']);
  int compare(StoredDoc a, Object? value, String id) {
    final av = a.data[order.field];
    var c = switch ((av, value)) {
      (final DateTime x, final DateTime y) => x.compareTo(y),
      (final num x, final num y) => x.compareTo(y),
      (final String x, final String y) => x.compareTo(y),
      (null, null) => 0,
      (null, _) => -1,
      _ => value == null ? 1 : 0,
    };
    if (c == 0) c = a.id.compareTo(id);
    return order.descending ? -c : c;
  }

  final sorted = [...rows]
    ..sort((a, b) => compare(a, b.data[order.field], b.id));
  final remaining = cursor == null
      ? sorted
      : sorted.where((d) => compare(d, cursor.orderValue, cursor.docId) > 0);
  final window = remaining.take(limit + 1).toList();
  final hasMore = window.length > limit;
  final page = hasMore ? window.sublist(0, limit) : window;
  return Paged(
    page,
    PageMeta(
      limit: limit,
      hasMore: hasMore,
      nextCursor: hasMore
          ? encodeCursor(PageCursor(page.last.data[order.field], page.last.id))
          : null,
    ),
  );
}
