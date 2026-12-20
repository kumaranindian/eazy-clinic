import 'dart:typed_data';
import 'dart:ui' show SemanticsFlag;

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:clinic_web/features/patients/patient_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

const _frontDesk = [
  'clinic.view',
  'branches.view',
  'patients.view',
  'patients.create',
  'patients.update',
  'patients.duplicates',
  'patients.link_account',
  'alerts.view',
  'consents.view',
  'consents.manage',
];
const _clinical = [
  ..._frontDesk,
  'history.view',
  'history.manage',
  'allergies.view',
  'allergies.manage',
  'medications.view',
  'medications.manage',
  'alerts.manage',
  'patient_documents.view',
  'patient_documents.manage',
  'patients.status',
  'patient_audit.view',
];

Map<String, Object?> _patient({
  String id = 'pt_1',
  List<Map<String, Object?>> alerts = const [],
  List<Map<String, Object?>>? allergies,
  bool linked = false,
  String status = 'active',
}) => {
  'patientId': id,
  'tenantId': 'ten_1',
  'branchId': 'br_1',
  'mrn': 'MRN-000001',
  'fullName': 'Asha Patil',
  'dateOfBirth': '1990-05-14',
  'gender': 'female',
  'phone': '9876500001',
  'email': 'asha@example.test',
  'status': status,
  'patientAccountId': linked ? 'pa_1' : null,
  'address': {'line1': '5 Lake Road', 'city': 'Pune'},
  'alerts': alerts,
  'activeAllergies': ?allergies,
  'createdAt': '2026-06-01T10:00:00Z',
  'updatedAt': '2026-06-01T10:00:00Z',
};

FakeRepo _repo(
  List<String> perms, {
  String role = 'receptionist',
  Map<String, Object?>? patient,
  Map<String, List<Map<String, Object?>>> lists = const {},
  Map<String, Object?> Function(String method, String path, Object? body)? send,
  Map<String, Object?> appAccess = const {'status': 'none'},
}) {
  final r = FakeRepo();
  r.on('entitlements', (a, n) => entitlementsJson());
  r.on('getMap', (a, n) {
    final path = a[0]! as String;
    if (path.startsWith('/members/current/permissions')) {
      return {
        'tenantId': 'ten_1',
        'role': role,
        'allBranches': true,
        'branches': [
          {'branchId': 'br_1', 'name': 'Main'},
        ],
        'accessLevel': 'full',
        'writesAllowed': true,
        'permissions': perms,
      };
    }
    if (path == '/consent-catalog') {
      return {
        'version': '1.0',
        'purposes': [
          {
            'type': 'data_processing',
            'purpose': 'Process my data',
            'text':
                'I agree that this clinic may collect and use my information.',
          },
          {
            'type': 'communication_sms',
            'purpose': 'SMS',
            'text': 'I agree to receive SMS.',
          },
        ],
      };
    }
    if (path.endsWith('/emergency-contacts')) {
      return {'contacts': <Object?>[]};
    }
    if (path.endsWith('/app-access')) return appAccess;
    if (path.startsWith('/patients/')) return patient ?? _patient();
    return ownerAccess(path);
  });
  r.on('getList', (a, n) {
    if ((a[0]! as String) == '/branches') {
      return [
        {'branchId': 'br_1', 'name': 'Main', 'status': 'active'},
      ];
    }
    return <Map<String, Object?>>[];
  });
  r.on('list', (a, n) {
    final path = a[0]! as String;
    for (final e in lists.entries) {
      if (path == e.key) return listOf(e.value);
    }
    return listOf([]);
  });
  r.on('sendMap', (a, n) {
    final body = a[2];
    if (send != null) return send(a[0]! as String, a[1]! as String, body);
    return {'ok': true};
  });
  return r;
}

Widget _app(FakeRepo repo, {List<Override> overrides = const []}) => buildApp(
  repo: repo,
  overrides: overrides,
  session: sessionWith(
    memberships: [
      const MembershipSummaryDto(tenantId: 'ten_1', role: 'receptionist'),
    ],
  ),
);

Future<void> _type(WidgetTester t, String label, String text) async {
  final f = find.byWidgetPredicate(
    (w) => w is TextField && w.decoration?.labelText == label,
  );
  expect(f, findsOneWidget, reason: label);
  await t.ensureVisible(f);
  await t.enterText(f, text);
}

Future<void> _pick(WidgetTester t, String label, String item) async {
  final f = find.byWidgetPredicate(
    (w) => w is DropdownButtonFormField && w.decoration.labelText == label,
  );
  expect(f, findsOneWidget, reason: label);
  await t.ensureVisible(f);
  await t.tap(f);
  await t.pumpAndSettle();
  await t.tap(find.text(item).last);
  await t.pumpAndSettle();
}

void main() {
  group('patient directory', () {
    testWidgets('lists masked rows; the register action needs permission', (
      t,
    ) async {
      final repo = _repo(
        _frontDesk,
        lists: {
          '/patients': [
            {
              'patientId': 'pt_1',
              'mrn': 'MRN-000001',
              'fullName': 'Asha Patil',
              'dateOfBirth': '1990-05-14',
              'maskedPhone': 'XXXXXX0001',
              'status': 'active',
              'linked': true,
            },
          ],
        },
      );
      await open(t, _app(repo), '/clinic/patients');
      expect(find.text('Asha Patil'), findsOneWidget);
      expect(find.textContaining('XXXXXX0001'), findsOneWidget);
      expect(find.textContaining('9876500001'), findsNothing);
      expect(find.text('Register patient'), findsOneWidget);
    });

    testWidgets(
      'no register action without patients.create; nav needs patients.view',
      (t) async {
        final repo = _repo(['clinic.view', 'patients.view']);
        await open(t, _app(repo), '/clinic/patients');
        expect(find.text('Register patient'), findsNothing);
        expect(find.text('No patients found'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const PageStorageKey<String>('ec-side-panel')),
            matching: find.text('Patients'),
          ),
          findsOneWidget,
        );

        final hidden = _repo(['clinic.view', 'branches.view']);
        await open(t, _app(hidden), '/clinic');
        // the side navigation (the overview's plan card names patients too)
        expect(
          find.descendant(
            of: find.byKey(const PageStorageKey<String>('ec-side-panel')),
            matching: find.text('Patients'),
          ),
          findsNothing,
        );
        expect(find.text('Overview'), findsWidgets);
      },
    );

    testWidgets('a failed load shows an error with retry', (t) async {
      final repo = _repo(_frontDesk)
        ..on('list', (a, n) => throw const ApiFailure(message: 'Nope'));
      await open(t, _app(repo), '/clinic/patients');
      expect(find.text('Try again'), findsOneWidget);
    });
  });

  group('registration', () {
    testWidgets('validation blocks submit; nothing is sent', (t) async {
      final repo = _repo(_frontDesk);
      await open(t, _app(repo), '/clinic/patients/new');
      await t.ensureVisible(find.text('Register patient').last);
      await t.tap(find.text('Register patient').last);
      await t.pumpAndSettle();
      expect(find.textContaining('required'), findsWidgets);
      expect(repo.calls, isNot(contains('sendMap')));
    });

    testWidgets('consent must be ticked; the consent text is shown', (t) async {
      final repo = _repo(_frontDesk);
      await open(t, _app(repo), '/clinic/patients/new');
      expect(find.byKey(const Key('consent-text')), findsOneWidget);
      expect(
        find.textContaining('collect and use my information'),
        findsOneWidget,
      );
    });

    testWidgets(
      'duplicates are reviewed before registering; the review is sent',
      (t) async {
        final sent = <(String, String, Object?)>[];
        final repo = _repo(
          _frontDesk,
          send: (m, p, b) {
            sent.add((m, p, b));
            if (p == '/patients/duplicate-check') {
              return {
                'requiresReview': true,
                'matches': [
                  {
                    'patientId': 'pt_9',
                    'mrn': 'MRN-000009',
                    'fullName': 'Asha Patil',
                    'dateOfBirth': '1990-05-14',
                    'maskedPhone': 'XXXXXX0001',
                    'level': 'high',
                    'reasons': ['name_and_birth_date'],
                  },
                ],
              };
            }
            return {'patientId': 'pt_new'};
          },
        );
        await open(t, _app(repo), '/clinic/patients/new');
        await _pick(t, 'Branch', 'Main');
        await _type(t, 'Full name', 'Asha Patil');
        await _type(t, 'Date of birth (YYYY-MM-DD)', '1990-05-14');
        await _pick(t, 'Gender', 'Female');
        await _type(t, 'Phone', '9876500001');
        await _type(t, 'Address line 1', '5 Lake Road');
        await _type(t, 'City', 'Pune');
        await _type(t, 'State', 'Maharashtra');
        await _type(t, 'PIN / postal code', '411001');
        await t.ensureVisible(find.byKey(const Key('consent-check')));
        await t.tap(find.byKey(const Key('consent-check')));
        await t.pumpAndSettle();
        await t.ensureVisible(find.text('Register patient').last);
        await t.tap(find.text('Register patient').last);
        // the save button spins while the check runs: pump, don't settle
        await t.pump();
        await t.pump(const Duration(milliseconds: 600));
        expect(find.text('Possible duplicate patients'), findsOneWidget);
        expect(find.textContaining('MRN-000009'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.textContaining('9876500001'),
          ),
          findsNothing,
        );
        // nothing is created until the reviewer explains
        expect(sent.where((s) => s.$2 == '/patients'), isEmpty);
        await t.enterText(
          find.widgetWithText(TextField, 'Why is this a different person?'),
          'Different person, same name',
        );
        await t.tap(find.text('Different person, continue'));
        await t.pumpAndSettle();
        final create = sent.firstWhere((s) => s.$2 == '/patients');
        final body = create.$3! as Map<String, Object?>;
        expect(body['branchId'], 'br_1');
        expect((body['duplicateReview']! as Map)['reviewedPatientIds'], [
          'pt_9',
        ]);
        expect((body['consent']! as Map)['granted'], true);
        for (final k in [
          'tenantId',
          'patientId',
          'mrn',
          'status',
          'createdBy',
        ]) {
          expect(body.containsKey(k), isFalse, reason: k);
        }
      },
    );
  });

  // QA pass of 7 Dec 2026.
  group('registration (QA fixes)', () {
    /// Records every sendMap as (path, body, headers).
    FakeRepo recording(
      List<(String, Map<String, Object?>, Map<String, String>?)> sent, {
      Object? Function(String path, int nth)? reply,
    }) {
      final repo = _repo(_frontDesk);
      repo.on('sendMap', (a, n) {
        final path = a[1]! as String;
        sent.add((
          path,
          (a[2] as Map<String, Object?>?) ?? const {},
          (n['headers'] as Map<String, String>?),
        ));
        final nth = sent.where((s) => s.$1 == path).length;
        final r = reply?.call(path, nth);
        if (r is Exception) throw r;
        if (r != null) return r as Map<String, Object?>;
        return path == '/patients/duplicate-check'
            ? {'requiresReview': false, 'matches': <Object?>[]}
            : {'patientId': 'pt_new'};
      });
      return repo;
    }

    Future<void> walkIn(
      WidgetTester t, {
      String phone = '+971501234567',
    }) async {
      await _pick(t, 'Branch', 'Main');
      await _type(t, 'Full name', 'Mohammed Farook');
      await t.ensureVisible(find.byKey(const Key('dob-age')));
      await t.tap(find.byKey(const Key('dob-age')));
      await t.pumpAndSettle();
      await _type(t, 'Age in years', '45');
      await _pick(t, 'Gender', 'Male');
      await _type(t, 'Phone', phone);
      await t.ensureVisible(find.byKey(const Key('consent-check')));
      await t.tap(find.byKey(const Key('consent-check')));
      await t.pumpAndSettle();
    }

    Future<void> submit(WidgetTester t) async {
      await t.ensureVisible(find.text('Register patient').last);
      await t.tap(find.text('Register patient').last);
      await t.pumpAndSettle();
    }

    testWidgets(
      'BUG-1/4: a walk-in with a UAE number, age only and no address registers',
      (t) async {
        final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
        await open(t, _app(recording(sent)), '/clinic/patients/new');
        await walkIn(t);
        await submit(t);
        final create = sent.singleWhere((s) => s.$1 == '/patients');
        expect(create.$2['phone'], '+971501234567');
        expect(create.$2['ageYears'], 45);
        expect(create.$2.containsKey('dateOfBirth'), isFalse);
        expect(create.$2.containsKey('address'), isFalse);
      },
    );

    testWidgets('BUG-1: an Indian landline is accepted; invalid input is not', (
      t,
    ) async {
      final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
      await open(t, _app(recording(sent)), '/clinic/patients/new');
      await walkIn(t, phone: '12345');
      await submit(t);
      expect(find.textContaining('Enter a valid phone number'), findsWidgets);
      expect(find.textContaining('10-digit'), findsNothing);
      expect(sent, isEmpty);
      await _type(t, 'Phone', '+91 4368 222345');
      await submit(t);
      expect(sent.where((s) => s.$1 == '/patients'), hasLength(1));
    });

    testWidgets('BUG-4: a minor is detected from the age alone', (t) async {
      await open(t, _app(_repo(_frontDesk)), '/clinic/patients/new');
      expect(find.text('Guardian (for a minor)'), findsNothing);
      await t.ensureVisible(find.byKey(const Key('dob-age')));
      await t.tap(find.byKey(const Key('dob-age')));
      await t.pumpAndSettle();
      await _type(t, 'Age in years', '9');
      await t.pumpAndSettle();
      expect(find.text('Guardian (for a minor)'), findsOneWidget);
    });

    testWidgets('BUG-2: the duplicate check includes the address', (t) async {
      final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
      await open(t, _app(recording(sent)), '/clinic/patients/new');
      await walkIn(t);
      await _type(t, 'Address line 1', '5 Lake Road');
      await _type(t, 'City', 'Karaikal');
      await submit(t);
      final check = sent.firstWhere((s) => s.$1 == '/patients/duplicate-check');
      expect(check.$2['address'], containsPair('line1', '5 Lake Road'));
      expect(check.$2['phone'], '+971501234567');
    });

    testWidgets(
      'BUG-2: duplicates the server still finds are shown for review',
      (t) async {
        final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
        final repo = recording(
          sent,
          reply: (path, nth) {
            if (path == '/patients/duplicate-check') {
              // clean the first time (someone registered meanwhile)
              return nth == 1
                  ? {'requiresReview': false, 'matches': <Object?>[]}
                  : {
                      'requiresReview': true,
                      'matches': [
                        {
                          'patientId': 'pt_7',
                          'mrn': 'MRN-000007',
                          'fullName': 'Mohammed Farook',
                          'dateOfBirth': '1981-01-01',
                          'maskedPhone': 'XXXXXXXX4567',
                          'level': 'medium',
                          'reasons': ['phone'],
                        },
                      ],
                    };
            }
            if (path == '/patients' && nth == 1) {
              return const ApiFailure(
                code: ApiErrorCode.conflict,
                message: 'Possible duplicate patients exist.',
                issues: [
                  FieldIssue(
                    field: 'duplicateReview',
                    code: 'duplicate_review_required',
                    message: 'Review the possible duplicates.',
                  ),
                ],
              );
            }
            return null;
          },
        );
        await open(t, _app(repo), '/clinic/patients/new');
        await walkIn(t);
        await t.ensureVisible(find.text('Register patient').last);
        await t.tap(find.text('Register patient').last);
        // the save button spins under the dialog: pump, don't settle
        await t.pump();
        await t.pump(const Duration(milliseconds: 600));
        expect(find.text('Possible duplicate patients'), findsOneWidget);
        await t.enterText(
          find.widgetWithText(TextField, 'Why is this a different person?'),
          'Brother, shares the family phone',
        );
        await t.tap(find.text('Different person, continue'));
        await t.pumpAndSettle();
        final creates = sent.where((s) => s.$1 == '/patients').toList();
        expect(creates, hasLength(2));
        expect(
          (creates.last.$2['duplicateReview']! as Map)['reason'],
          'Brother, shares the family phone',
        );
      },
    );

    testWidgets(
      'BUG-3: a retry after a lost answer resends the same request and key',
      (t) async {
        final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
        final repo = recording(
          sent,
          reply: (path, nth) => path == '/patients' && nth == 1
              ? const ApiFailure(isNetwork: true)
              : null,
        );
        await open(t, _app(repo), '/clinic/patients/new');
        await walkIn(t);
        await submit(t);
        expect(find.textContaining('Cannot reach the server'), findsOneWidget);
        await submit(t); // the receptionist clicks Register again
        final creates = sent.where((s) => s.$1 == '/patients').toList();
        expect(creates, hasLength(2));
        expect(creates[1].$2, creates[0].$2);
        final key = creates[0].$3!['Idempotency-Key'];
        expect(key, isNotNull);
        expect(creates[1].$3!['Idempotency-Key'], key);
        // the retry does not run the duplicate check again
        expect(
          sent.where((s) => s.$1 == '/patients/duplicate-check'),
          hasLength(1),
        );
      },
    );

    testWidgets('BUG-3: Register is disabled while saving', (t) async {
      final sent = <(String, Map<String, Object?>, Map<String, String>?)>[];
      await open(t, _app(recording(sent)), '/clinic/patients/new');
      await walkIn(t);
      await t.ensureVisible(find.text('Register patient').last);
      await t.tap(find.text('Register patient').last);
      await t.pump();
      expect(find.byType(CircularProgressIndicator), findsWidgets);
      await t.pumpAndSettle();
      expect(sent.where((s) => s.$1 == '/patients'), hasLength(1));
    });
  });

  group('accessibility (QA BUG-11)', () {
    testWidgets('form fields and buttons are named in the semantics tree', (
      t,
    ) async {
      final handle = t.ensureSemantics();
      await open(t, _app(_repo(_frontDesk)), '/clinic/patients/new');
      for (final label in ['Full name', 'Phone', 'Branch']) {
        expect(
          find.bySemanticsLabel(RegExp('^$label')),
          findsWidgets,
          reason: label,
        );
      }
      final button = find.bySemanticsLabel('Register patient');
      expect(button, findsWidgets);
      expect(
        t
            .getSemantics(button.last)
            .getSemanticsData()
            .hasFlag(SemanticsFlag.isButton),
        isTrue,
      );
      handle.dispose();
    });
  });

  group('patient record (QA fixes)', () {
    testWidgets(
      'BUG-5: the branch name comes with the record, never the raw id',
      (t) async {
        final repo = _repo(
          _clinical,
          role: 'doctor',
          patient: {
            ..._patient(),
            'branchId': 'br_RZPO1RvxFVLM',
            'branchName': 'Test Care Clinic - Thirunallar',
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        expect(find.text('Test Care Clinic - Thirunallar'), findsOneWidget);
        expect(find.textContaining('br_RZPO1RvxFVLM'), findsNothing);
      },
    );

    testWidgets('BUG-4: an estimated date of birth is shown as an age', (
      t,
    ) async {
      final repo = _repo(
        _clinical,
        role: 'doctor',
        patient: {
          ..._patient(),
          'dateOfBirth': '1981-12-07',
          'dateOfBirthEstimated': true,
        },
      );
      await open(t, _app(repo), '/clinic/patients/pt_1');
      expect(find.textContaining('(estimated DOB)'), findsOneWidget);
      expect(find.textContaining('1981-12-07'), findsNothing);
    });
  });

  group('patient record', () {
    testWidgets(
      'allergies and alerts are shown first, unverified ones labelled',
      (t) async {
        final repo = _repo(
          _clinical,
          role: 'doctor',
          patient: _patient(
            alerts: [
              {
                'alertId': 'an_1',
                'title': 'Anticoagulants',
                'message': 'Bleeding risk',
                'priority': 'critical',
              },
            ],
            allergies: [
              {
                'allergen': 'Penicillin',
                'severity': 'severe',
                'verificationStatus': 'verified',
              },
              {
                'allergen': 'Latex',
                'severity': 'unknown',
                'verificationStatus': 'unverified',
              },
            ],
          ),
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        expect(
          find.textContaining('Anticoagulants: Bleeding risk'),
          findsOneWidget,
        );
        expect(find.textContaining('Penicillin (severe)'), findsOneWidget);
        expect(find.textContaining('Latex (unverified)'), findsOneWidget);
      },
    );

    testWidgets('no allergy records never reads as "no allergies"', (t) async {
      final repo = _repo(
        _clinical,
        role: 'doctor',
        patient: _patient(allergies: const []),
      );
      await open(t, _app(repo), '/clinic/patients/pt_1');
      expect(find.byKey(const Key('no-allergy-info')), findsOneWidget);
      expect(find.textContaining('does not mean'), findsOneWidget);
    });

    testWidgets(
      'front desk sees no clinical tabs, banners or restricted notes',
      (t) async {
        final repo = _repo(_frontDesk);
        await open(t, _app(repo), '/clinic/patients/pt_1');
        expect(find.text('Overview'), findsWidgets);
        for (final tab in [
          'Medical history',
          'Allergies',
          'Medications',
          'Documents',
          'Audit',
        ]) {
          expect(find.text(tab), findsNothing, reason: tab);
        }
        expect(find.text('Consent'), findsOneWidget);
        expect(find.text('Identity'), findsOneWidget);
        expect(find.byKey(const Key('allergy-banner')), findsNothing);
        expect(find.byKey(const Key('no-allergy-info')), findsNothing);
      },
    );

    testWidgets(
      'a doctor adds history; entries show source and verification; only doctors can verify',
      (t) async {
        final sent = <(String, String, Object?)>[];
        final repo = _repo(
          _clinical,
          role: 'doctor',
          lists: {
            '/patients/pt_1/medical-history': [
              {
                'entryId': 'he_1',
                'title': 'Hypertension',
                'category': 'condition',
                'status': 'active',
                'source': 'patient_reported',
                'verificationStatus': 'unverified',
              },
            ],
          },
          send: (m, p, b) {
            sent.add((m, p, b));
            return {'ok': true};
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Medical history'));
        await t.pumpAndSettle();
        expect(find.text('Hypertension'), findsOneWidget);
        expect(find.text('Source: Patient reported'), findsOneWidget);
        expect(find.text('Unverified'), findsOneWidget);
        await t.tap(find.text('Mark as verified'));
        await t.pumpAndSettle();
        expect(sent.single.$1, 'PATCH');
        expect(sent.single.$2, '/patients/pt_1/medical-history/he_1');
        expect(sent.single.$3, {'verify': true});

        // a nurse cannot verify
        final nurse = _repo(
          _clinical,
          role: 'nurse',
          lists: {
            '/patients/pt_1/medical-history': [
              {
                'entryId': 'he_1',
                'title': 'Hypertension',
                'category': 'condition',
                'source': 'patient_reported',
                'verificationStatus': 'unverified',
              },
            ],
          },
        );
        await open(t, _app(nurse), '/clinic/patients/pt_1');
        await t.tap(find.text('Medical history'));
        await t.pumpAndSettle();
        expect(find.text('Mark as verified'), findsNothing);
      },
    );

    testWidgets('empty clinical lists explain that absence is not a negative', (
      t,
    ) async {
      final repo = _repo(_clinical, role: 'doctor');
      await open(t, _app(repo), '/clinic/patients/pt_1');
      await t.tap(find.text('Allergies'));
      await t.pumpAndSettle();
      expect(find.textContaining('does not confirm'), findsOneWidget);
    });

    testWidgets('archived patients offer no edit, status or add actions', (
      t,
    ) async {
      final repo = _repo(
        _clinical,
        role: 'owner',
        patient: _patient(status: 'archived'),
      );
      await open(t, _app(repo), '/clinic/patients/pt_1');
      expect(find.text('Edit'), findsNothing);
      expect(find.text('Archive'), findsNothing);
      expect(find.text('Deactivate'), findsNothing);
    });
  });

  group('consent, documents, identity', () {
    testWidgets('consent shows the exact text and records the decision', (
      t,
    ) async {
      final sent = <(String, String, Object?)>[];
      final repo = _repo(
        _frontDesk,
        send: (m, p, b) {
          sent.add((m, p, b));
          return {'ok': true};
        },
        lists: {
          '/patients/pt_1/consents': [
            {
              'consentId': 'cn_1',
              'type': 'data_processing',
              'purpose': 'Process my data',
              'status': 'granted',
              'grantedBy': {'type': 'patient'},
              'collectionMethod': 'in_person_signed',
              'textVersion': '1.0',
              'decidedAt': '2026-06-01T10:00:00Z',
            },
          ],
        },
      );
      await open(t, _app(repo), '/clinic/patients/pt_1');
      await t.tap(find.text('Consent'));
      await t.pumpAndSettle();
      expect(find.text('Granted'), findsOneWidget);
      await t.tap(find.text('Record consent'));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('consent-dialog-text')), findsOneWidget);
      // no decision is preselected
      final record = find.widgetWithText(TextButton, 'Record');
      expect(record, findsNothing);
      await _pick(t, 'The decision', 'Agreed');
      await t.tap(find.text('Record').last);
      await t.pumpAndSettle();
      final body = sent.single.$3! as Map<String, Object?>;
      expect(body['type'], 'data_processing');
      expect(body['decision'], 'granted');
      expect(body['textVersion'], '1.0');
      expect(body['grantedBy'], {'type': 'patient'});
    });

    testWidgets('revoking a consent asks for a reason first', (t) async {
      final sent = <(String, String, Object?)>[];
      final repo = _repo(
        _frontDesk,
        send: (m, p, b) {
          sent.add((m, p, b));
          return {'ok': true};
        },
        lists: {
          '/patients/pt_1/consents': [
            {
              'consentId': 'cn_1',
              'type': 'communication_sms',
              'purpose': 'SMS',
              'status': 'granted',
              'grantedBy': {'type': 'patient'},
              'collectionMethod': 'in_person_signed',
              'textVersion': '1.0',
            },
          ],
        },
      );
      await open(t, _app(repo), '/clinic/patients/pt_1');
      await t.tap(find.text('Consent'));
      await t.pumpAndSettle();
      await t.tap(find.text('Revoke'));
      await t.pumpAndSettle();
      expect(find.text('Revoke consent?'), findsOneWidget);
      await t.tap(find.text('Revoke').last);
      await t.pumpAndSettle();
      expect(sent, isEmpty, reason: 'a reason is required');
      await t.enterText(
        find.widgetWithText(TextField, 'Reason'),
        'Patient asked to stop',
      );
      await t.tap(find.text('Revoke').last);
      await t.pumpAndSettle();
      expect(sent.single.$2, '/patients/pt_1/consents/cn_1/revoke');
      expect((sent.single.$3! as Map)['reason'], 'Patient asked to stop');
    });

    testWidgets('document upload sends the file as base64 with its type', (
      t,
    ) async {
      final sent = <(String, String, Object?)>[];
      final repo = _repo(
        _clinical,
        role: 'nurse',
        send: (m, p, b) {
          sent.add((m, p, b));
          return {'ok': true};
        },
      );
      await open(
        t,
        _app(
          repo,
          overrides: [
            documentPickerProvider.overrideWithValue(
              () async => PickedDocument(
                'report.pdf',
                Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0x2D, 0x31]),
                'application/pdf',
              ),
            ),
          ],
        ),
        '/clinic/patients/pt_1',
      );
      await t.ensureVisible(find.text('Documents'));
      await t.tap(find.text('Documents'));
      await t.pumpAndSettle();
      expect(find.text('No documents'), findsOneWidget);
      await t.tap(find.text('Upload document'));
      await t.pumpAndSettle();
      await _pick(t, 'Category', 'Lab report');
      await t.tap(find.text('Upload').last);
      await t.pumpAndSettle();
      final body = sent.single.$3! as Map<String, Object?>;
      expect(sent.single.$2, '/patients/pt_1/documents');
      expect(body['contentType'], 'application/pdf');
      expect(body['category'], 'lab_report');
      expect(body['dataBase64'], isNotEmpty);
      expect(body.containsKey('tenantId'), isFalse);
      expect(body.containsKey('storagePath'), isFalse);
    });

    testWidgets(
      'issuing a link code needs a confirmation and shows the code once',
      (t) async {
        final sent = <(String, String, Object?)>[];
        final repo = _repo(
          _frontDesk,
          send: (m, p, b) {
            sent.add((m, p, b));
            return {
              'code': 'ECL-ABCD-EFGH-JKMN',
              'expiresAt': '2026-06-02T10:00:00Z',
            };
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Identity'));
        await t.pumpAndSettle();
        expect(find.text('Not linked'), findsWidgets);
        await t.tap(find.text('Issue link code'));
        await t.pumpAndSettle();
        await _pick(t, 'How did you identify them?', 'Government id sighted');
        await t.tap(find.text('Issue code').last);
        await t.pumpAndSettle();
        expect(sent, isEmpty, reason: 'identity must be confirmed first');
        await t.tap(find.text('Confirm and issue'));
        await t.pumpAndSettle();
        expect(find.byKey(const Key('link-code')), findsOneWidget);
        expect(find.text('ECL-ABCD-EFGH-JKMN'), findsOneWidget);
        final body = sent.single.$3! as Map<String, Object?>;
        expect(body['identityConfirmed'], true);
        expect(body['verificationMethod'], 'government_id_sighted');
        expect(
          find.textContaining('Family relationships belong'),
          findsOneWidget,
        );
      },
    );

    testWidgets('a linked record offers unlink, not another code', (t) async {
      final repo = _repo(_frontDesk, patient: _patient(linked: true));
      await open(t, _app(repo), '/clinic/patients/pt_1');
      await t.tap(find.text('Identity'));
      await t.pumpAndSettle();
      expect(find.text('Linked to a patient account'), findsOneWidget);
      expect(find.text('Issue link code'), findsNothing);
      expect(find.text('Unlink account'), findsOneWidget);
    });

    group('app access (ADR 117)', () {
      Map<String, Object?> grant(String status) => {
        'patientId': 'pt_1',
        'email': 'asha@example.test',
        'status': status,
        'effectiveStatus': status,
        'expiresAt': '2026-06-08T10:00:00Z',
      };

      testWidgets('giving app access reports the e-mail and the backup link', (
        t,
      ) async {
        final sent = <(String, String, Object?)>[];
        final repo = _repo(
          _frontDesk,
          send: (m, p, b) {
            sent.add((m, p, b));
            return {
              ...grant('pending'),
              'activationPath': '/activate?token=ecpat_secret',
              'delivery': {'status': 'email_sent'},
            };
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Identity'));
        await t.pumpAndSettle();
        expect(find.byKey(const Key('app-access-none')), findsOneWidget);
        await t.tap(find.text('Give app access'));
        await t.pumpAndSettle();
        expect(sent.single.$2, '/patients/pt_1/app-access');
        expect(
          find.byKey(const Key('invite-delivery-email_sent')),
          findsOneWidget,
        );
        expect(find.textContaining('ecpat_secret'), findsOneWidget);
      });

      testWidgets('an existing login is told to accept; nothing was e-mailed', (
        t,
      ) async {
        final repo = _repo(
          _frontDesk,
          send: (m, p, b) => {
            ...grant('pending'),
            'activationPath': '/activate?token=ecpat_x',
            'delivery': {'status': 'existing_login'},
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Identity'));
        await t.pumpAndSettle();
        await t.tap(find.text('Give app access'));
        await t.pumpAndSettle();
        expect(
          find.byKey(const Key('invite-delivery-existing_login')),
          findsOneWidget,
        );
        expect(find.textContaining('must accept'), findsOneWidget);
      });

      testWidgets('a pending grant can be resent or withdrawn after asking', (
        t,
      ) async {
        final sent = <(String, String, Object?)>[];
        final repo = _repo(
          _frontDesk,
          appAccess: grant('pending'),
          send: (m, p, b) {
            sent.add((m, p, b));
            return grant('revoked');
          },
        );
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Identity'));
        await t.pumpAndSettle();
        expect(find.byKey(const Key('app-access-pending')), findsOneWidget);
        expect(find.text('Give app access'), findsNothing);
        expect(find.text('Resend'), findsOneWidget);
        await t.tap(find.text('Withdraw'));
        await t.pumpAndSettle();
        expect(sent, isEmpty, reason: 'asks first');
        await t.tap(find.text('Withdraw').last);
        await t.pumpAndSettle();
        expect(sent.single.$2, '/patients/pt_1/app-access/revoke');
      });

      testWidgets('without an e-mail there is nothing to give', (t) async {
        final repo = _repo(_frontDesk, patient: {..._patient(), 'email': null});
        await open(t, _app(repo), '/clinic/patients/pt_1');
        await t.tap(find.text('Identity'));
        await t.pumpAndSettle();
        expect(find.text('Give app access'), findsNothing);
        expect(
          find.text('Add an email address to give app access.'),
          findsOneWidget,
        );
      });
    });
  });
}
