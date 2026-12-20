import 'package:app_push/app_push.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

void main() {
  late FakePushPlatform platform;
  late FakeDeviceApi api;
  late PushController c;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    platform = FakePushPlatform();
    api = FakeDeviceApi();
    c = PushController(platform: platform, api: () => api);
  });

  test(
    'enable asks once, registers the token with a stable install id',
    () async {
      expect(await c.enable(), isTrue);
      expect(c.enabled, isTrue);
      expect(platform.permissionAsks, 1);
      expect(api.registered.single.$2, 'fcm-token-1');
      final id = api.registered.single.$1;
      expect(id, matches(RegExp(r'^[A-Za-z0-9_-]{8,64}$')));

      // a new controller (next app start) reuses the same install id
      final again = PushController(platform: platform, api: () => api);
      await again.enable();
      expect(api.registered.last.$1, id);
    },
  );

  test('concurrent enables share one registration', () async {
    await Future.wait([c.enable(), c.enable()]);
    expect(api.registered, hasLength(1));
  });

  test('a refreshed token is registered again', () async {
    await c.enable();
    platform.refresh.add('fcm-token-2');
    await pumpEventQueue();
    expect(api.registered.map((r) => r.$2), ['fcm-token-1', 'fcm-token-2']);
  });

  test(
    'refused permission, no token or a failing backend: no push, no throw',
    () async {
      platform.permission = false;
      expect(await c.enable(), isFalse);
      platform
        ..permission = true
        ..tokenValue = null;
      expect(await c.enable(), isFalse);
      platform.tokenValue = 'fcm-token-1';
      api.fail = true;
      expect(await c.enable(), isFalse);
      expect(c.enabled, isFalse);
    },
  );

  test('an unsupported platform (web) never asks or registers', () async {
    final web = FakePushPlatform(supported: false);
    final cw = PushController(
      platform: web,
      api: () => throw StateError('must not be read'),
    );
    expect(await cw.enable(), isFalse);
    await cw.disable();
    expect(web.permissionAsks, 0);
    expect(web.deletes, 0);
  });

  test('disable unregisters and drops the token, even when offline', () async {
    await c.enable();
    await c.disable();
    expect(api.unregistered.single, api.registered.single.$1);
    expect(platform.deletes, 1);
    expect(c.enabled, isFalse);

    // token refreshes after sign-out are not registered for anyone
    platform.refresh.add('fcm-token-3');
    await pumpEventQueue();
    expect(api.registered, hasLength(1));

    api.fail = true;
    await c.disable(); // no throw
    expect(platform.deletes, 2);
  });

  group('PushMessage', () {
    test('payload round trip keeps only string data', () {
      const m = PushMessage(
        title: 'Appointment booked',
        body: 'Open the app for details.',
        data: {
          'type': 'appointment_booked',
          'resourceType': 'appointment',
          'resourceId': 'apt_1',
          'clinicId': 'ten_1',
          'deliveryId': 'dl_1',
        },
      );
      final back = PushMessage.decode(m.encode())!;
      expect(back.title, m.title);
      expect(back.resourceId, 'apt_1');
      expect(back.clinicId, 'ten_1');
      expect(back.notificationId, m.notificationId);
      expect(back.notificationId, greaterThanOrEqualTo(0));
    });

    test('anything else decodes to null', () {
      expect(PushMessage.decode(null), isNull);
      expect(PushMessage.decode(''), isNull);
      expect(PushMessage.decode('not json'), isNull);
      expect(PushMessage.decode('[1,2]'), isNull);
    });
  });
}
