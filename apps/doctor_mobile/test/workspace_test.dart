import 'dart:async';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:design_system/design_system.dart';
import 'package:doctor_mobile/app.dart';
import 'package:doctor_mobile/core/config/client_config_provider.dart';
import 'package:doctor_mobile/core/routing/app_router.dart';
import 'package:doctor_mobile/features/workspace/data/clinical_repository.dart';
import 'package:doctor_mobile/features/workspace/push/push_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:utilities/utilities.dart';

import 'support/fake_auth.dart';
import 'support/fake_clinical.dart';

Json _consultation({String status = 'draft', int version = 3}) => {
  'consultationId': 'con_1',
  'patientId': 'p1',
  'patientName': 'Asha Rao',
  'patientMrn': 'MRN-1',
  'type': 'general',
  'status': status,
  'version': version,
  'revision': 0,
  'amendmentCount': 0,
  'consultationAt': '2026-01-05T04:30:00Z',
  'chiefComplaint': {
    'reason': 'Fever for two days',
    'symptoms': [
      {'name': 'fever', 'duration': '2 days'},
    ],
  },
  'diagnoses': [
    {
      'diagnosisId': 'dx1',
      'label': 'Viral fever',
      'kind': 'primary',
      'certainty': 'provisional',
    },
  ],
  'prescriptions': [
    {
      'prescriptionId': 'rx1',
      'number': null,
      'status': 'draft',
      'version': 1,
      'medicineCount': 0,
    },
  ],
  'investigations': <Object?>[],
  'followups': <Object?>[],
};

FakeClinicalRepository _repo({
  String status = 'draft',
}) => FakeClinicalRepository((m, p, b) {
  if (m == 'GET') {
    return switch (p) {
      '/doctor/dashboard' => {
        'counts': {'scheduled': 4, 'waiting': 2},
        'upcoming': <Object?>[],
        'queues': <Object?>[],
        'recentConsultations': <Object?>[],
      },
      '/doctor/queue' => [
        {
          'queueId': 'q1',
          'version': 1,
          'branchName': 'Main',
          'waiting': 1,
          'currentToken': null,
          'entries': [
            {
              'entryId': 'e1',
              'displayToken': 'A-001',
              'patientName': 'Asha Rao',
              'patientId': 'p1',
              'status': 'waiting',
              'source': 'scheduled',
            },
          ],
        },
      ],
      '/patients' => [
        {
          'patientId': 'p1',
          'fullName': 'Asha Rao',
          'mrn': 'MRN-1',
          'gender': 'female',
        },
      ],
      '/clinical/patients/p1/overview' => {
        'patient': {
          'patientId': 'p1',
          'fullName': 'Asha Rao',
          'mrn': 'MRN-1',
          'age': 34,
          'gender': 'female',
          'branchId': 'b1',
        },
        'alerts': <Object?>[],
        'allergies': [
          {'allergen': 'Penicillin', 'severity': 'severe', 'reaction': 'Rash'},
        ],
        'medications': null,
        'medicalHistory': <Object?>[],
      },
      '/clinical/patients/p1/history' => {
        'consultations': <Object?>[],
        'laboratory': {'available': false},
      },
      '/clinical/patients/p1/vitals' => <Object?>[],
      '/consultations/con_1' => _consultation(status: status),
      '/consultations/con_1/lab-orders' => [
        {
          'orderId': 'lo_1',
          'orderNumber': 'LAB-000001',
          'status': 'published',
          'priority': 'urgent',
          'tests': ['Haemoglobin'],
          'createdAt': '2026-06-01T05:00:00.000Z',
        },
        {
          'orderId': 'lo_2',
          'orderNumber': 'LAB-000002',
          'status': 'processing',
          'priority': 'routine',
          'tests': ['Glucose'],
          'createdAt': '2026-06-01T05:00:00.000Z',
        },
      ],
      '/laboratory/orders/lo_1/results' => {
        'orderId': 'lo_1',
        'status': 'published',
        'results': [
          {
            'itemId': 'it1',
            'testName': 'Haemoglobin',
            'observations': [
              {
                'code': 'HGB',
                'name': 'Haemoglobin',
                'value': 6,
                'unit': 'g/dL',
                'flag': 'critical_low',
                'range': {
                  'low': 12,
                  'high': 15,
                  'unit': 'g/dL',
                  'source': 'Clinic SOP',
                },
              },
            ],
          },
        ],
      },
      '/laboratory/tests' => [
        {'testId': 'lt_1', 'code': 'HB', 'name': 'Haemoglobin'},
      ],
      '/notifications/unread-count' => {'unread': 1, 'capped': false},
      '/notifications' => [
        {
          'notificationId': 'n1',
          'title': 'A report is ready',
          'body': 'Open the app.',
          'read': false,
          'createdAt': '2026-06-01T05:00:00Z',
          'resourceType': 'lab_report',
        },
      ],
      '/notifications/preferences' => {
        'pushEnabled': true,
        'channels': <String, Object?>{},
        'categories': {'report_available': true, 'clinic_announcement': false},
        'essentialCategories': ['report_available'],
      },
      '/prescriptions/rx1' => {
        'prescriptionId': 'rx1',
        'consultationId': 'con_1',
        'status': status == 'draft' ? 'draft' : 'finalized',
        'number': status == 'draft' ? null : 'RX-000001',
        'version': 1,
        'rev': 2,
        'medicines': [
          {
            'name': 'Paracetamol',
            'dosage': '1 tablet',
            'frequency': 'twice daily',
            'durationValue': 3,
            'durationUnit': 'days',
          },
        ],
        'versions': <Object?>[],
        'clinicName': 'Test Clinic',
        'disclaimer': 'Issued by the treating doctor.',
      },
      _ => throw StateError('unexpected GET $p'),
    };
  }
  return const <String, Object?>{};
});

/// A phone that allows notifications and has an FCM token.
class _Phone implements PushPlatform {
  final foreground = StreamController<PushMessage>.broadcast();
  final opened = StreamController<PushMessage>.broadcast();
  @override
  bool get supported => true;
  @override
  Future<void> init() async {}
  @override
  Future<bool> requestPermission() async => true;
  @override
  Future<String?> token() async => 'fcm-token-dddddddddddddddddddd';
  @override
  Stream<String> get onTokenRefresh => const Stream.empty();
  @override
  Stream<PushMessage> get onForeground => foreground.stream;
  @override
  Stream<PushMessage> get onOpened => opened.stream;
  @override
  Future<PushMessage?> takeLaunchMessage() async => null;
  @override
  Future<void> deleteToken() async {}
}

/// [_repo], plus the backend's answer to a device registration.
FakeClinicalRepository _pushRepo() {
  final base = _repo();
  return FakeClinicalRepository(
    (m, p, b) => m == 'POST' && p == '/notifications/devices'
        ? {'id': 'dev_1', 'registered': true}
        : base.handler(m, p, b),
  );
}

Future<void> _open(
  WidgetTester tester,
  FakeClinicalRepository repo,
  String path, {
  PushPlatform push = const DisabledPushPlatform(),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(1000, 3000);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        clientConfigProvider.overrideWithValue(
          ClientConfig.validated(
            appEnv: 'dev',
            apiBaseUrl: 'http://localhost:8080',
          ),
        ),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(signedIn: true),
        ),
        authApiProvider.overrideWithValue(
          FakeAuthApi(
            sessionWith(
              memberships: [
                const MembershipSummaryDto(tenantId: 't', role: 'doctor'),
              ],
            ),
          ),
        ),
        appAudienceProvider.overrideWithValue(AppAudience.doctor),
        authUiConfigProvider.overrideWithValue(
          const AuthUiConfig(
            appName: 'Test',
            audienceLabel: 'Sign in to test',
            registrationEnabled: false,
          ),
        ),
        clinicalRepositoryProvider.overrideWithValue(repo),
        // the app's own push wiring, with a fake phone
        ...doctorPushOverrides(push),
      ],
      child: const EazyClinicApp(),
    ),
  );
  await tester.pumpAndSettle();
  final container = ProviderScope.containerOf(
    tester.element(find.byType(EazyClinicApp)),
  );
  container.read(appRouterProvider).go(path);
  await tester.pumpAndSettle();
}

void main() {
  group('push messages (ADR 118)', () {
    setUp(
      () => SharedPreferences.setMockInitialValues({
        'eazyclinic.push.installId': 'doctor-phone-01',
      }),
    );

    testWidgets('the phone registers, and is removed again on sign-out', (
      tester,
    ) async {
      final repo = _pushRepo();
      await _open(tester, repo, '/account', push: _Phone());
      final reg = repo.calls.singleWhere(
        (c) => c.$1 == 'POST' && c.$2 == '/notifications/devices',
      );
      expect(reg.$3, {
        'deviceId': 'doctor-phone-01',
        'token': 'fcm-token-dddddddddddddddddddd',
        'platform': 'android',
      });
      await tester.tap(find.text('Sign out'));
      await tester.pumpAndSettle();
      expect(repo.calls.where((c) => c.$1 == 'DELETE').map((c) => c.$2), [
        '/notifications/devices/dev_1',
      ]);
    });

    testWidgets('a push while the app is open refreshes the screen', (
      tester,
    ) async {
      final repo = _pushRepo();
      final phone = _Phone();
      await _open(tester, repo, '/', push: phone);
      int reads() => repo.calls
          .where((c) => c.$1 == 'GET' && c.$2 == '/doctor/dashboard')
          .length;
      final before = reads();
      phone.foreground.add(
        const PushMessage(
          title: 'New appointment',
          data: {'type': 'appointment_booked'},
        ),
      );
      await tester.pumpAndSettle();
      expect(reads(), greaterThan(before));
    });

    testWidgets('tapping an appointment notification opens today', (
      tester,
    ) async {
      final phone = _Phone();
      await _open(tester, _pushRepo(), '/', push: phone);
      phone.opened.add(
        const PushMessage(
          title: 'New appointment',
          data: {'resourceType': 'appointment', 'resourceId': 'apt_1'},
        ),
      );
      await tester.pumpAndSettle();
      final router = ProviderScope.containerOf(
        tester.element(find.byType(EazyClinicApp)),
      ).read(appRouterProvider);
      expect(router.routerDelegate.currentConfiguration.uri.path, '/today');
    });

    testWidgets('without push support nothing is registered', (tester) async {
      final repo = _pushRepo();
      await _open(tester, repo, '/');
      expect(
        repo.calls.where((c) => c.$2 == '/notifications/devices'),
        isEmpty,
      );
    });
  });

  testWidgets('dashboard shows today\'s counts', (tester) async {
    await _open(tester, _repo(), '/');
    expect(find.byKey(const Key('count-scheduled')), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('count-scheduled'))).data,
      '4',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('count-waiting'))).data,
      '2',
    );
  });

  testWidgets('patient search lists results and opens the clinical view', (
    tester,
  ) async {
    await _open(tester, _repo(), '/patients');
    expect(find.text('Asha Rao'), findsOneWidget);
    await tester.tap(find.byKey(const Key('patient-p1')));
    await tester.pumpAndSettle();
    expect(find.text('Penicillin'), findsOneWidget);
    // a role without medication access sees that, not an empty list
    expect(find.text('Not available for your role.'), findsOneWidget);
    expect(
      find.text('Laboratory results are not available yet.'),
      findsOneWidget,
    );
  });

  testWidgets('a draft consultation is editable and saves with its version', (
    tester,
  ) async {
    final repo = _repo();
    await _open(tester, repo, '/consultations/con_1');
    expect(find.text('Viral fever'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(EcTextField, 'Assessment notes'),
      'Looks viral',
    );
    await tester.tap(find.text('Save draft'));
    await tester.pumpAndSettle();
    final patch = repo.calls.lastWhere((c) => c.$1 == 'PATCH');
    expect(patch.$2, '/consultations/con_1');
    expect(patch.$3!['expectedVersion'], 3);
    expect((patch.$3!['assessment'] as Map)['notes'], 'Looks viral');
    // existing symptom detail is preserved, not rebuilt from the names
    final cc = patch.$3!['chiefComplaint'] as Map;
    expect((cc['symptoms'] as List).first, {
      'name': 'fever',
      'duration': '2 days',
    });
  });

  testWidgets('laboratory orders show status, and only ready results', (
    tester,
  ) async {
    final repo = _repo();
    await _open(tester, repo, '/consultations/con_1');
    expect(find.textContaining('LAB-000001'), findsOneWidget);
    expect(find.textContaining('LAB-000002'), findsOneWidget);
    // the order still in processing shows no values, only a waiting note
    expect(find.textContaining('Results appear here'), findsOneWidget);
    await tester.tap(find.byKey(const Key('lab-order-lo_1')));
    await tester.pumpAndSettle();
    expect(find.text('Haemoglobin: 6 g/dL'), findsOneWidget);
    expect(find.byKey(const Key('lab-flag-HGB')), findsOneWidget);
    expect(find.text('Critical low'), findsOneWidget);
    expect(find.textContaining('Clinic SOP'), findsOneWidget);
    expect(
      repo.calls.any((c) => c.$2 == '/laboratory/orders/lo_2/results'),
      isFalse,
    );
  });

  testWidgets('a lab order is placed from the catalogue', (tester) async {
    final repo = _repo();
    await _open(tester, repo, '/consultations/con_1');
    await tester.tap(find.byKey(const Key('order-lab-tests')));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('HB · Haemoglobin').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Clinical indication'),
      'Pallor and fatigue',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final post = repo.calls.lastWhere((c) => c.$1 == 'POST');
    expect(post.$2, '/consultations/con_1/lab-orders');
    final test = ((post.$3!['tests'] as List).single as Map);
    expect(test['testId'], 'lt_1');
    expect(test['indication'], 'Pallor and fatigue');
  });

  testWidgets('the notification centre lists, marks and dismisses', (
    tester,
  ) async {
    final repo = _repo();
    await _open(tester, repo, '/notifications');
    expect(find.text('A report is ready'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('unread-count'))).data,
      '1 unread',
    );
    await tester.tap(find.byKey(const Key('mark-all-read')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('archive-n1')));
    await tester.pumpAndSettle();
    final posts = repo.calls
        .where((c) => c.$1 == 'POST')
        .map((c) => c.$2)
        .toList();
    expect(posts, ['/notifications/read-all', '/notifications/n1/archive']);
  });

  testWidgets('preferences send only the choice made', (tester) async {
    final repo = _repo();
    await _open(tester, repo, '/notifications/settings');
    await tester.tap(find.byKey(const Key('pref-push')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('pref-cat-clinic_announcement')));
    await tester.pumpAndSettle();
    final patches = repo.calls.where((c) => c.$1 == 'PATCH').toList();
    expect(patches[0].$3, {'pushEnabled': false});
    expect(patches[1].$3, {
      'categories': {'clinic_announcement': true},
    });
  });

  testWidgets('finalizing asks for confirmation first', (tester) async {
    final repo = _repo();
    await _open(tester, repo, '/consultations/con_1');
    await tester.tap(find.text('Finalize'));
    await tester.pumpAndSettle();
    expect(find.text('Finalize consultation?'), findsOneWidget);
    expect(repo.calls.where((c) => c.$2.endsWith('/finalize')), isEmpty);
    await tester.tap(find.widgetWithText(TextButton, 'Finalize'));
    await tester.pumpAndSettle();
    expect(
      repo.calls.where(
        (c) => c.$1 == 'POST' && c.$2 == '/consultations/con_1/finalize',
      ),
      hasLength(1),
    );
  });

  testWidgets('a finalized consultation is read-only and offers amend', (
    tester,
  ) async {
    await _open(tester, _repo(status: 'finalized'), '/consultations/con_1');
    expect(find.text('Finalized and read-only.'), findsOneWidget);
    expect(find.text('Save draft'), findsNothing);
    expect(find.text('Finalize'), findsNothing);
    expect(find.text('Add diagnosis'), findsNothing);
    expect(find.text('New prescription'), findsNothing);
    final field = tester.widget<EcTextField>(
      find.widgetWithText(EcTextField, 'Chief complaint'),
    );
    expect(field.enabled, isFalse);
    expect(find.text('Amend'), findsOneWidget);
    expect(find.text('Share summary with patient'), findsOneWidget);
  });

  testWidgets('sharing a finalized summary asks first and posts the release', (
    tester,
  ) async {
    final repo = _repo(status: 'finalized');
    await _open(tester, repo, '/consultations/con_1');
    await tester.tap(find.byKey(const Key('release-summary')));
    await tester.pumpAndSettle();
    expect(find.text('Share this summary with the patient?'), findsOneWidget);
    expect(repo.calls.where((c) => c.$2.endsWith('/release')), isEmpty);
    await tester.tap(find.widgetWithText(TextButton, 'Share'));
    await tester.pumpAndSettle();
    expect(
      repo.calls.where(
        (c) => c.$1 == 'POST' && c.$2 == '/consultations/con_1/release',
      ),
      hasLength(1),
    );
  });

  testWidgets('a draft consultation cannot be shared', (tester) async {
    await _open(tester, _repo(), '/consultations/con_1');
    expect(find.byKey(const Key('release-summary')), findsNothing);
  });

  testWidgets(
    'a draft prescription cannot be edited into an issued one without authorization',
    (tester) async {
      final repo = _repo();
      await _open(tester, repo, '/prescriptions/rx1');
      expect(find.text('Paracetamol'), findsOneWidget);
      expect(find.text('Add medicine'), findsOneWidget);
      await tester.tap(find.text('Authorize prescription'));
      await tester.pumpAndSettle();
      expect(find.text('Authorize prescription?'), findsOneWidget);
      expect(repo.calls.where((c) => c.$2.endsWith('/finalize')), isEmpty);
    },
  );

  testWidgets('an issued prescription is a read-only preview', (tester) async {
    await _open(tester, _repo(status: 'finalized'), '/prescriptions/rx1');
    expect(find.text('Prescription RX-000001'), findsOneWidget);
    expect(find.text('Add medicine'), findsNothing);
    expect(find.text('Authorize prescription'), findsNothing);
    expect(find.text('Amend'), findsOneWidget);
    expect(find.text('Issued by the treating doctor.'), findsOneWidget);
  });

  testWidgets('the queue lets the doctor call a waiting patient', (
    tester,
  ) async {
    final repo = _repo();
    await _open(tester, repo, '/queue');
    expect(find.text('A-001'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('waiting-count'))).data,
      'Waiting: 1',
    );
    await tester.tap(find.text('Call'));
    await tester.pumpAndSettle();
    expect(
      repo.calls.where(
        (c) => c.$1 == 'POST' && c.$2 == '/doctor/queue/e1/call',
      ),
      hasLength(1),
    );
  });

  group('back button and gesture', () {
    /// The page on screen: a page opened on top keeps the address of the
    /// one below it, so read the top match.
    String where(WidgetTester t) {
      final c = ProviderScope.containerOf(
        t.element(find.byType(EazyClinicApp)),
      ).read(appRouterProvider).routerDelegate.currentConfiguration;
      final top = c.last;
      return top is ImperativeRouteMatch ? top.matches.uri.path : c.uri.path;
    }

    Future<void> back(WidgetTester t) async {
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
    }

    testWidgets('a patient opened from the list returns to the list', (
      t,
    ) async {
      await _open(t, _repo(), '/patients');
      await t.tap(find.byKey(const Key('patient-p1')));
      await t.pumpAndSettle();
      expect(where(t), '/patients/p1');
      await back(t);
      expect(where(t), '/patients');
      expect(find.text('Asha Rao'), findsOneWidget);
    });

    testWidgets('unsaved consultation notes are never lost to back', (t) async {
      await _open(t, _repo(), '/consultations/con_1');
      await t.enterText(
        find.widgetWithText(EcTextField, 'Assessment notes'),
        'Looks viral',
      );
      await t.pump();
      await back(t);
      expect(find.text('Discard unsaved changes?'), findsOneWidget);
      await t.tap(find.text('Keep editing'));
      await t.pumpAndSettle();
      expect(where(t), '/consultations/con_1');
      expect(find.text('Looks viral'), findsOneWidget);
    });

    testWidgets('a tab goes to the dashboard, which asks before leaving', (
      t,
    ) async {
      await _open(t, _repo(), '/queue');
      await back(t);
      expect(where(t), '/');
      await back(t);
      expect(where(t), '/', reason: 'the app is still open');
      expect(find.text('Press back again to exit'), findsOneWidget);
    });
  });
}
