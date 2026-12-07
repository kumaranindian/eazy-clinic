import 'dart:math';

/// A new `Idempotency-Key` for one form submission. Send the same key when
/// the submission is retried (after a timeout or a dropped connection) so
/// the backend returns the record it already created instead of a second
/// one; make a new key for a new submission.
///
/// `ui-<microseconds>-<32 hex digits>` (128 random bits, at most 52
/// characters; the backend accepts 8-64 of `A-Za-z0-9_-`). Built from bytes:
/// on the web, integers are JavaScript numbers and `1 << 32` is 0, so
/// `nextInt(1 << 32)` throws there (QA retest, 7 Dec 2026).
String newIdempotencyKey() {
  final r = Random.secure();
  final hex = StringBuffer();
  for (var i = 0; i < 16; i++) {
    hex.write(r.nextInt(256).toRadixString(16).padLeft(2, '0'));
  }
  return 'ui-${DateTime.now().microsecondsSinceEpoch}-$hex';
}
