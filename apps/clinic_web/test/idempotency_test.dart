import 'package:clinic_web/features/shared/idempotency.dart';
import 'package:flutter_test/flutter_test.dart';

// Must also pass with `flutter test --platform chrome`: on the web, integers
// are JavaScript numbers (a key built with `nextInt(1 << 32)` threw there).
void main() {
  test('keys have the shape the backend accepts', () {
    final key = newIdempotencyKey();
    expect(key, matches(RegExp(r'^ui-\d+-[0-9a-f]{32}$')));
    expect(key.length, inInclusiveRange(8, 64));
  });

  test('every key is new', () {
    final keys = {for (var i = 0; i < 1000; i++) newIdempotencyKey()};
    expect(keys, hasLength(1000));
  });
}
