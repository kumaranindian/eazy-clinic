import 'dart:math';

/// A new `Idempotency-Key` for one form submission. Send the same key when
/// the submission is retried (after a timeout or a dropped connection) so
/// the backend returns the record it already created instead of a second
/// one; make a new key for a new submission.
String newIdempotencyKey() {
  final r = Random.secure();
  final bits = List.generate(4, (_) => r.nextInt(1 << 32).toRadixString(36));
  return 'ui-${DateTime.now().microsecondsSinceEpoch}-${bits.join()}';
}
