import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart' show noRetry;

export '../shared/idempotency.dart' show newIdempotencyKey;

/// Doctors the caller may see (optionally of one branch).
final doctorChoicesProvider = FutureProvider.autoDispose
    .family<List<Json>, String?>(
      retry: noRetry,
      (ref, branchId) => ref.watch(controlPlaneRepositoryProvider).getList(
        '/doctors',
        {'limit': '100', 'status': 'active', 'branchId': ?branchId},
      ),
    );

final appointmentTypeChoicesProvider = FutureProvider.autoDispose<List<Json>>(
  retry: noRetry,
  (ref) => ref.watch(controlPlaneRepositoryProvider).getList(
    '/appointment-types',
    {'limit': '100', 'status': 'active'},
  ),
);

/// Active appointment types the doctor offers: the server applies each
/// type's speciality and doctor limits. Every active type while no doctor is
/// chosen.
final doctorTypeChoicesProvider = FutureProvider.autoDispose
    .family<List<Json>, String?>(
      retry: noRetry,
      (ref, doctorId) => doctorId == null
          ? ref.watch(appointmentTypeChoicesProvider.future)
          : ref.watch(controlPlaneRepositoryProvider).getList(
              '/appointment-types',
              {'limit': '100', 'status': 'active', 'doctorId': doctorId},
            ),
    );

/// One list request: path plus parameters, comparable for provider families.
class Query {
  Query(this.path, [Map<String, String> params = const {}])
    : params = Map.unmodifiable(
        Map.fromEntries(
          params.entries.where((e) => e.value.isNotEmpty).toList()
            ..sort((a, b) => a.key.compareTo(b.key)),
        ),
      );

  final String path;
  final Map<String, String> params;

  @override
  bool operator ==(Object other) =>
      other is Query && other.path == path && '${other.params}' == '$params';

  @override
  int get hashCode => Object.hash(path, '$params');
}

final listProvider = FutureProvider.autoDispose.family<List<Json>, Query>(
  retry: noRetry,
  (ref, q) =>
      ref.watch(controlPlaneRepositoryProvider).getList(q.path, q.params),
);

/// Pages a calendar range may span: 20 pages of 100 rows.
const int maxRangePages = 20;

/// Every row of a list over a date range, page after page (the API pages
/// at 100), in date and time order. `truncated` when it stopped at
/// [maxRangePages] pages. The week and month calendars use it: one page
/// would silently drop the rest of a busy week.
typedef RangeRows = ({List<Json> rows, bool truncated});

final rangeProvider = FutureProvider.autoDispose.family<RangeRows, Query>(
  retry: noRetry,
  (ref, q) async {
    final repo = ref.watch(controlPlaneRepositoryProvider);
    final rows = <Json>[];
    String? cursor;
    var truncated = true;
    for (var i = 0; i < maxRangePages; i++) {
      final r = await repo.list(q.path, {
        ...q.params,
        'limit': '100',
        'cursor': ?cursor,
      });
      rows.addAll(r.list);
      cursor = (r.page?.hasMore ?? false) ? r.page?.nextCursor : null;
      if (cursor == null) {
        truncated = false;
        break;
      }
    }
    // pages come in date order only; within a day, order by time
    rows.sort((a, b) {
      final d = '${a['localDate']}'.compareTo('${b['localDate']}');
      return d != 0 ? d : '${a['startTime']}'.compareTo('${b['startTime']}');
    });
    return (rows: rows, truncated: truncated);
  },
);

final mapProvider = FutureProvider.autoDispose.family<Json, Query>(
  retry: noRetry,
  (ref, q) =>
      ref.watch(controlPlaneRepositoryProvider).getMap(q.path, q.params),
);

/// Pickers of the slot finder: slots of one doctor on one date.
final slotsProvider = FutureProvider.autoDispose.family<Json, Query>(
  retry: noRetry,
  (ref, q) =>
      ref.watch(controlPlaneRepositoryProvider).getMap(q.path, q.params),
);

String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime parseDate(String s) => DateTime.parse('${s}T00:00:00');
