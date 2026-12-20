import 'package:app_push/app_push.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

void main() {
  late FakePushPlatform platform;
  late FakeDeviceApi api;
  late int refreshes;
  late List<PushMessage> opened;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    platform = FakePushPlatform();
    api = FakeDeviceApi();
    refreshes = 0;
    opened = [];
  });

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          pushPlatformProvider.overrideWithValue(platform),
          pushDeviceApiProvider.overrideWithValue(api),
        ],
        child: MaterialApp(
          home: LiveUpdates(
            onRefresh: () => refreshes++,
            onOpen: opened.add,
            resumeInterval: Duration.zero,
            child: const Text('signed in'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  const msg = PushMessage(
    title: 'Appointment booked',
    data: {'resourceType': 'appointment', 'resourceId': 'apt_1'},
  );

  testWidgets('turns push on for the signed-in user', (tester) async {
    await pump(tester);
    expect(find.text('signed in'), findsOneWidget);
    expect(api.registered, hasLength(1));
  });

  testWidgets('a message while open refreshes the screen', (tester) async {
    await pump(tester);
    platform.foreground.add(msg);
    await tester.pump();
    expect(refreshes, 1);
    expect(opened, isEmpty);
  });

  testWidgets('coming back to the app refreshes the screen', (tester) async {
    await pump(tester);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(refreshes, 1);
  });

  testWidgets('a tapped notification refreshes and opens its screen', (
    tester,
  ) async {
    await pump(tester);
    platform.opened.add(msg);
    await tester.pump();
    expect(refreshes, 1);
    expect(opened.single.resourceId, 'apt_1');
  });

  testWidgets('the tap that started the app is opened once', (tester) async {
    platform.launch = msg;
    await pump(tester);
    expect(opened.single.resourceId, 'apt_1');
  });

  testWidgets('no push support still refreshes on resume', (tester) async {
    platform = FakePushPlatform(supported: false);
    await pump(tester);
    expect(api.registered, isEmpty);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(refreshes, 1);
  });
}
