/// Cursor-based pagination metadata (a good fit for Firestore queries).
class PageMeta {
  const PageMeta({
    required this.limit,
    required this.hasMore,
    this.nextCursor,
    this.total,
  });

  factory PageMeta.fromJson(Map<String, Object?> json) => PageMeta(
    limit: json['limit']! as int,
    hasMore: json['hasMore']! as bool,
    nextCursor: json['nextCursor'] as String?,
    total: json['total'] as int?,
  );

  final int limit;
  final bool hasMore;

  /// Opaque cursor; pass it back as `?cursor=` to fetch the next page.
  final String? nextCursor;

  /// Number of records matching the filters across all pages, when the
  /// endpoint was asked for it (`withTotal=true`); null otherwise.
  final int? total;

  PageMeta withTotal(int? total) => PageMeta(
    limit: limit,
    hasMore: hasMore,
    nextCursor: nextCursor,
    total: total,
  );

  Map<String, Object?> toJson() => {
    'limit': limit,
    'hasMore': hasMore,
    if (nextCursor != null) 'nextCursor': nextCursor,
    if (total != null) 'total': total,
  };
}
