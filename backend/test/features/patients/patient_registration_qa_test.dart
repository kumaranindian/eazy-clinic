import 'dart:convert';

import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import '../../support/patient_fixtures.dart';
import '../../support/platform_fixtures.dart';
import '../../support/platform_http_fixtures.dart';

Future<List<String>> issueFields(Response r) async {
  final body = jsonDecode(await r.readAsString()) as Map<String, Object?>;
  final issues = ((body['error']! as Map)['issues'] as List?) ?? const [];
  return [for (final i in issues) '${(i as Map)['field']}'];
}

/// Regression tests for the QA pass of 7 Dec 2026 (BUG-1 to BUG-5).
void main() {
  late PlatformHarness h;
  late String tid;
  late String br;

  setUp(() async {
    h = PlatformHarness();
    h.user('root', role: PlatformRole.superAdmin);
    tid = await h.createClinic('owner');
    br = await h.newBranch('owner');
    h.member('recep', tid, 'receptionist');
  });

  Future<Map<String, Object?>> register(
    Map<String, Object?> body, {
    String? key,
    int status = 201,
  }) => h.okData(
    h.call(
      'POST',
      '/patients',
      uid: 'recep',
      body: body,
      headers: {'idempotency-key': ?key},
    ),
    status: status,
  );

  Future<List<String>> issues(Map<String, Object?> body) async {
    final r = await h.call('POST', '/patients', uid: 'recep', body: body);
    expect(r.statusCode, 422);
    return issueFields(r);
  }

  group('BUG-1 phone numbers of any country, stored in E.164', () {
    for (final (label, input, stored) in [
      ('Indian mobile', '98765 43210', '+919876543210'),
      ('Indian landline', '+914368222345', '+914368222345'),
      ('UAE mobile', '+971501234567', '+971501234567'),
      ('number with spaces and dashes', '+971 50-123-4567', '+971501234567'),
    ]) {
      test('$label is accepted on phone and alternate phone', () async {
        final p = await register(
          patientBody(
            br,
            name: 'Phone $label',
            phone: input,
            extra: {'alternatePhone': input},
          ),
        );
        expect(p['phone'], stored);
        expect(p['alternatePhone'], stored);
      });
    }

    test('invalid input is refused with a helpful message', () async {
      for (final bad in ['12345', 'call me', '+91 98765']) {
        final r = await h.call(
          'POST',
          '/patients',
          uid: 'recep',
          body: patientBody(br, phone: bad),
        );
        expect(r.statusCode, 422, reason: bad);
        final text = await r.readAsString();
        expect(text, contains('invalid_phone'), reason: bad);
        expect(text, isNot(contains('10-digit')), reason: bad);
      }
    });

    test('the guardian phone follows the same rule', () async {
      final p = await register(
        patientBody(
          br,
          name: 'Kid Farook',
          dob: '2019-01-01',
          guardian: {
            'name': 'Mohammed Farook',
            'relationship': 'father',
            'phone': '+971 50 123 4567',
            'verificationMethod': 'government_id_sighted',
          },
          consent: {
            ...consentBody(),
            'grantedBy': {'type': 'guardian'},
          },
        ),
      );
      expect((p['guardian']! as Map)['phone'], '+971501234567');
    });

    test('a UAE clinic reads a local number as a UAE number', () async {
      final ae = PlatformHarness();
      ae.user('root', role: PlatformRole.superAdmin);
      final aeTid = await ae.createClinic(
        'aeOwner',
        countryCode: 'AE',
        pin: '12345',
      );
      ae.member('aeRecep', aeTid, 'receptionist');
      Future<int> check(String phone) => ae.status(
        'POST',
        '/patients/duplicate-check',
        uid: 'aeRecep',
        body: {'fullName': 'Layla Ahmed', 'phone': phone},
      );
      expect(await check('050 123 4567'), 200); // read as +971 50 123 4567
      expect(await check('+91 98765 43210'), 200); // any country with +
      expect(await check('98765 43210'), 422); // not a UAE number
      // and the Indian clinic reads the same local UAE number as Indian
      expect(
        await h.status(
          'POST',
          '/patients/duplicate-check',
          uid: 'recep',
          body: {'fullName': 'Layla Ahmed', 'phone': '050 123 4567'},
        ),
        422,
      );
    });

    test('a branch accepts a UAE or landline number', () async {
      final r = await h.call(
        'PATCH',
        '/branches/$br',
        uid: 'owner',
        body: {'phone': '+914368222345'},
      );
      expect(r.statusCode, 200);
      expect((await h.data(r))['phone'], '+914368222345');
    });
  });

  group('BUG-3 retries never create a second patient', () {
    test('the same key returns the same patient and uses one MRN', () async {
      final body = patientBody(br, name: 'Mohammed Farook');
      final first = await register(body, key: 'reg-key-0001');
      final again = await register(body, key: 'reg-key-0001', status: 200);
      expect(again['patientId'], first['patientId']);
      expect(again['mrn'], first['mrn']);
      expect(h.docsOf('patients'), hasLength(1));
      expect(h.docsOf('patient_mrns'), hasLength(1));
      // the next registration takes the next number: none was used up
      final next = await register(
        patientBody(
          br,
          name: 'Next Person',
          dob: '1970-02-02',
          phone: '9876500055',
        ),
        key: 'reg-key-0002',
      );
      expect(next['mrn'], 'MRN-000002');
    });

    test('the same key with a different body is a conflict', () async {
      await register(patientBody(br), key: 'reg-key-0003');
      final r = await h.call(
        'POST',
        '/patients',
        uid: 'recep',
        body: patientBody(br, name: 'Someone Else', phone: '9876500066'),
        headers: {'idempotency-key': 'reg-key-0003'},
      );
      expect(r.statusCode, 409);
    });

    test('a failed request does not use up the key', () async {
      final bad = patientBody(br, phone: '123');
      final r = await h.call(
        'POST',
        '/patients',
        uid: 'recep',
        body: bad,
        headers: {'idempotency-key': 'reg-key-0004'},
      );
      expect(r.statusCode, 422);
      expect(h.docsOf('request_idempotency'), isEmpty);
    });

    test('a malformed key is refused', () async {
      final r = await h.call(
        'POST',
        '/patients',
        uid: 'recep',
        body: patientBody(br),
        headers: {'idempotency-key': 'bad key!'},
      );
      expect(r.statusCode, 400);
    });

    test('branch creation is idempotent too', () async {
      Future<Map<String, Object?>> create(int status) => h.okData(
        h.call(
          'POST',
          '/branches',
          uid: 'owner',
          body: branchBody(code: 'NORTH'),
          headers: {'idempotency-key': 'branch-key-01'},
        ),
        status: status,
      );
      final first = await create(201);
      final again = await create(200); // not "code already in use"
      expect(again['branchId'], first['branchId']);
    });

    test('plan creation and subscription assignment are idempotent', () async {
      Future<Map<String, Object?>> plan(int status) => h.okData(
        h.call(
          'POST',
          '/platform/subscription-plans',
          uid: 'root',
          body: planBody(name: 'Retry Plan'),
          headers: {'idempotency-key': 'plan-key-001'},
        ),
        status: status,
      );
      final p1 = await plan(201);
      final p2 = await plan(200);
      expect(p2['planId'], p1['planId']);

      // a fresh platform: the clinic of setUp already has a subscription
      final p2h = PlatformHarness()
        ..user('root', role: PlatformRole.superAdmin);
      final active = await p2h.activePlan(name: 'Assign Plan');
      p2h.user('owner2');
      final t2 = await p2h.approve(await p2h.apply('owner2'));
      Future<Map<String, Object?>> assign(int status) => p2h.okData(
        p2h.call(
          'POST',
          '/platform/subscriptions',
          uid: 'root',
          body: {'tenantId': t2, 'planId': active},
          headers: {'idempotency-key': 'assign-key-01'},
        ),
        status: status,
      );
      final s1 = await assign(201);
      // without the key this retry would be "already has a live subscription"
      final s2 = await assign(200);
      expect(s2['subscriptionId'], s1['subscriptionId']);
    });
  });

  group('BUG-4 walk-in registration', () {
    Map<String, Object?> walkIn({Map<String, Object?>? extra}) => {
      'branchId': br,
      'fullName': 'Walk In Patient',
      'gender': 'male',
      'phone': '9876500044',
      'consent': consentBody(),
      ...?extra,
    };

    test(
      'name, gender, phone and consent are enough (age, no address)',
      () async {
        final p = await register(walkIn(extra: {'ageYears': 45}));
        expect(p['dateOfBirthEstimated'], true);
        expect(p['dateOfBirth'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
        expect(p['address'], isNull);
      },
    );

    test('an exact date of birth is not marked estimated', () async {
      final p = await register(walkIn(extra: {'dateOfBirth': '1980-01-01'}));
      expect(p['dateOfBirthEstimated'], false);
    });

    test('an estimated age still detects a minor', () async {
      expect(
        await issues(walkIn(extra: {'ageYears': 10})),
        contains('guardian'),
      );
    });

    test('date of birth or age is still required, not both', () async {
      expect(await issues(walkIn()), contains('dateOfBirth'));
      expect(
        await issues(
          walkIn(extra: {'dateOfBirth': '1980-01-01', 'ageYears': 45}),
        ),
        contains('ageYears'),
      );
    });

    test('at least one contact method is required', () async {
      final body = walkIn(extra: {'ageYears': 45})..remove('phone');
      expect(await issues(body), contains('phone'));
      final p = await register({...body, 'email': 'walkin@example.com'});
      expect(p['email'], 'walkin@example.com');
    });

    test('name, gender, branch and consent stay required', () async {
      for (final f in ['fullName', 'gender', 'branchId', 'consent']) {
        final body = walkIn(extra: {'ageYears': 45})..remove(f);
        expect(await issues(body), contains(f), reason: f);
      }
    });

    test('a partial address is kept; a bad PIN is still refused', () async {
      final p = await register(
        walkIn(
          extra: {
            'ageYears': 45,
            'address': {'city': 'Karaikal'},
          },
        ),
      );
      expect(p['address'], {'city': 'Karaikal'});
      expect(
        await issues(
          walkIn(
            extra: {
              'ageYears': 45,
              'address': {'postalCode': '0123'},
            },
          ),
        ),
        contains('address.postalCode'),
      );
    });
  });

  group('BUG-5 the patient record names its branch', () {
    test('detail returns the branch name with the id', () async {
      final p = await register(patientBody(br));
      final d = await h.okData(
        h.call('GET', '/patients/${p['patientId']}', uid: 'recep'),
      );
      expect(d['branchId'], br);
      expect(d['branchName'], isA<String>());
      expect(d['branchName'], isNot(br));
    });
  });
}
