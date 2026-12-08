import 'package:common_models/common_models.dart';
import 'package:test/test.dart';
import 'package:utilities/utilities.dart';

import '../../support/patient_fixtures.dart';
import '../../support/platform_http_fixtures.dart';

void main() {
  late PlatformHarness h;
  late String tid;
  late String main;

  Map<String, Object?> rowsBody(
    List<String> header,
    List<List<String>> rows, {
    int firstLine = 2,
  }) => {
    'header': header,
    'rows': [
      for (var i = 0; i < rows.length; i++)
        {'line': firstLine + i, 'cells': rows[i]},
    ],
  };

  Future<Map<String, Object?>> check(
    String kind,
    List<String> header,
    List<List<String>> rows, {
    String uid = 'owner',
    int status = 200,
  }) => h.okData(
    h.call(
      'POST',
      '/imports/$kind/check',
      uid: uid,
      body: rowsBody(header, rows),
    ),
    status: status,
  );

  List<Map<String, Object?>> rowsOf(Map<String, Object?> r) =>
      (r['rows']! as List).cast<Map<String, Object?>>();

  List<String> errorsOf(Map<String, Object?> row) => [
    for (final e in (row['errors'] as List? ?? const []))
      '${(e as Map)['column']}: ${e['message']}',
  ];

  /// start → one chunk → complete; returns (chunk result, finished job).
  Future<(Map<String, Object?>, Map<String, Object?>)> runImport(
    String kind,
    List<String> header,
    List<List<String>> rows, {
    String uid = 'owner',
  }) async {
    final job = await h.okData(
      h.call(
        'POST',
        '/imports',
        uid: uid,
        body: {'kind': kind, 'fileName': '$kind.csv', 'totalRows': rows.length},
      ),
      status: 201,
    );
    final id = job['importId']! as String;
    final chunk = await h.okData(
      h.call(
        'POST',
        '/imports/$id/chunks/0',
        uid: uid,
        body: rowsBody(header, rows),
      ),
    );
    final done = await h.okData(
      h.call('POST', '/imports/$id/complete', uid: uid),
    );
    return (chunk, done);
  }

  int count(String collection) => h.docsOf(collection).length;

  setUp(() async {
    h = PlatformHarness();
    h.user('root', role: PlatformRole.superAdmin);
    tid = await h.createClinic('owner', maxDoctors: 3);
    main = await h.newBranch('owner');
    await h.newBranch('owner', code: 'NORTH');
  });

  group('templates and specs', () {
    test(
      'template is a CSV with the spec columns and an ignored example',
      () async {
        final spec = await h.okData(
          h.call('GET', '/imports/doctors/spec', uid: 'owner'),
        );
        final names = [
          for (final c in (spec['columns']! as List)) (c as Map)['name'],
        ];
        expect(names, containsAll(['fullName', 'registrationNumber']));
        expect(spec['chunkSize'], 50);
        expect(spec['seats'], {'limit': 3, 'used': 0});
        expect((spec['branches']! as List).map((b) => (b as Map)['code']), [
          'MAIN',
          'NORTH',
        ]);

        final res = await h.call(
          'GET',
          '/imports/doctors/template',
          uid: 'owner',
        );
        expect(res.statusCode, 200);
        expect(res.headers['content-type'], startsWith('text/csv'));
        expect(res.headers['content-disposition'], contains('attachment'));
        final csv = parseCsv(await res.readAsString());
        expect(csv.header, names);
        expect(csv.records, hasLength(2));
        expect(csv.records.every((r) => r.cells.first.startsWith('#')), isTrue);
      },
    );

    test(
      'unknown kinds are 404 and other roles cannot import doctors',
      () async {
        expect(
          await h.status('GET', '/imports/widgets/spec', uid: 'owner'),
          404,
        );
        h.member('rec', tid, 'receptionist');
        expect(await h.status('GET', '/imports/doctors/spec', uid: 'rec'), 403);
        expect(
          await h.status(
            'POST',
            '/imports',
            uid: 'rec',
            body: {'kind': 'doctors', 'totalRows': 1},
          ),
          403,
        );
        // receptionists register patients, so they may import them
        expect(
          await h.status('GET', '/imports/patients/spec', uid: 'rec'),
          200,
        );
      },
    );
  });

  group('file structure', () {
    test('unknown and missing columns reject the request', () async {
      final unknown = await h.call(
        'POST',
        '/imports/staff/check',
        uid: 'owner',
        body: rowsBody(
          ['fullName', 'email', 'role', 'salary'],
          [
            ['A B', 'a@x.test', 'nurse', '1'],
          ],
        ),
      );
      expect(unknown.statusCode, 422);
      expect(await unknown.readAsString(), contains('salary'));
      final missing = await h.call(
        'POST',
        '/imports/staff/check',
        uid: 'owner',
        body: rowsBody(
          ['fullName', 'email'],
          [
            ['A B', 'a@x.test'],
          ],
        ),
      );
      expect(missing.statusCode, 422);
      expect(await missing.readAsString(), contains('role'));
    });

    test(
      'headers match loosely; # rows and the errors column are ignored',
      () async {
        final r = await check(
          'staff',
          ['Full Name', 'EMAIL', 'role', 'branches', 'importErrors'],
          [
            ['#Example', 'ex@x.test', 'nurse', 'MAIN', ''],
            ['Meena Iyer', 'meena@x.test', 'Nurse', 'main', 'old error'],
          ],
        );
        final rows = rowsOf(r);
        expect(rows.single['line'], 3);
        expect(
          rows.single['status'],
          'valid',
          reason: '${errorsOf(rows.single)}',
        );
      },
    );
  });

  group('doctors', () {
    const header = [
      'fullName',
      'registrationNumber',
      'specialty',
      'qualifications',
      'consultationFee',
      'branches',
    ];

    test('check reports every problem and writes nothing', () async {
      final r = await check('doctors', header, [
        ['Dr Ravi Kumar', 'MH/2012/1', 'General', 'MBBS;MD', '500', 'MAIN'],
        ['Dr A', 'MH/2012/2', '', '', '5.555', 'SOUTH'],
        ['Dr Copy', 'mh/2012/1', '', '', '', 'MAIN'],
      ]);
      final rows = rowsOf(r);
      expect(rows[0]['status'], 'valid');
      expect(rows[1]['status'], 'invalid');
      expect(
        errorsOf(rows[1]),
        containsAll([
          startsWith('consultationFee: '),
          startsWith('branches: No active branch "SOUTH"'),
        ]),
      );
      expect(errorsOf(rows[2]), [
        'registrationNumber: Same registrationNumber as line 2.',
      ]);
      expect(r['valid'], 1);
      expect(r['invalid'], 2);
      expect(count('doctors'), 0);
      expect(count('imports'), 0);
    });

    test(
      'import creates valid rows, reports the rest and is audited',
      () async {
        await h.okData(
          h.call(
            'POST',
            '/doctors',
            uid: 'owner',
            body: {'fullName': 'Dr Existing', 'registrationNumber': 'MH/OLD/1'},
          ),
          status: 201,
        );
        final (chunk, job) = await runImport('doctors', header, [
          [
            'Dr Ravi Kumar',
            'MH/2012/1',
            'General',
            'MBBS;MD',
            '1,250.50',
            'MAIN;NORTH',
          ],
          ['Dr Again', 'MH/OLD/1', '', '', '', 'MAIN'],
        ]);
        final rows = rowsOf(chunk);
        expect(rows[0]['status'], 'created');
        expect(rows[0]['id'], startsWith('doc_'));
        expect(rows[1]['status'], 'failed');
        expect(errorsOf(rows[1]).single, contains('already exists'));
        expect(job['status'], 'completed');
        expect(job['created'], 1);
        expect(job['failed'], 1);

        final doctor = await h.okData(
          h.call('GET', '/doctors/${rows[0]['id']}', uid: 'owner'),
        );
        expect(doctor['consultationFeeMinor'], 125050);
        expect(doctor['qualifications'], ['MBBS', 'MD']);
        expect((doctor['branches']! as List), hasLength(2));

        final audit = h
            .docsOf('platform_audit_logs')
            .map((d) => d['action'])
            .toList();
        expect(audit, containsAll(['doctor.created', 'import.completed']));
        final completed = h
            .docsOf('platform_audit_logs')
            .firstWhere((d) => d['action'] == 'import.completed');
        expect(completed['after'], containsPair('created', 1));
        // stored results carry no names or other personal data
        final stored = h.docsOf('import_chunks').single.toString();
        expect(stored, isNot(contains('Ravi')));
      },
    );

    test('a retried chunk is not imported twice', () async {
      final job = await h.okData(
        h.call(
          'POST',
          '/imports',
          uid: 'owner',
          body: {'kind': 'doctors', 'totalRows': 1},
        ),
        status: 201,
      );
      final id = job['importId'];
      final body = rowsBody(header, [
        ['Dr Once', 'MH/ONCE/1', '', '', '', 'MAIN'],
      ]);
      final first = await h.okData(
        h.call('POST', '/imports/$id/chunks/0', uid: 'owner', body: body),
      );
      final again = await h.okData(
        h.call('POST', '/imports/$id/chunks/0', uid: 'owner', body: body),
      );
      expect(first['created'], 1);
      expect(again['replayed'], isTrue);
      expect(rowsOf(again).single['id'], rowsOf(first).single['id']);
      expect(count('doctors'), 1);

      // only the person who started it can continue it
      h.member('admin2', tid, 'clinic_admin');
      expect(
        await h.status(
          'POST',
          '/imports/$id/chunks/1',
          uid: 'admin2',
          body: body,
        ),
        404,
      );
      // finished imports take no more rows
      await h.okData(h.call('POST', '/imports/$id/complete', uid: 'owner'));
      expect(
        await h.status(
          'POST',
          '/imports/$id/chunks/1',
          uid: 'owner',
          body: body,
        ),
        409,
      );
      final detail = await h.okData(
        h.call('GET', '/imports/$id', uid: 'owner'),
      );
      expect(rowsOf(detail).single['status'], 'created');
      final history = await h.list(
        await h.call('GET', '/imports?kind=doctors', uid: 'owner'),
      );
      expect((history.single! as Map)['importId'], id);
    });

    test('plan limits stop rows past the limit', () async {
      final (chunk, _) = await runImport('doctors', header, [
        for (var i = 1; i <= 4; i++)
          ['Dr Number $i', 'MH/LIM/$i', '', '', '', 'MAIN'],
      ]);
      final statuses = rowsOf(chunk).map((r) => r['status']).toList();
      expect(statuses, ['created', 'created', 'created', 'failed']);
      expect(errorsOf(rowsOf(chunk).last).single, contains('limit'));
    });
  });

  group('patients', () {
    const header = [
      'fullName',
      'dateOfBirth',
      'ageYears',
      'gender',
      'phone',
      'branch',
      'guardianName',
      'guardianRelationship',
      'guardianPhone',
      'guardianVerification',
      'consentGiven',
      'consentMethod',
    ];

    test('consent, minors, dates and duplicates are enforced', () async {
      await h.newPatient(
        'owner',
        main,
        name: 'Asha Patil',
        phone: '9876500001',
      );
      final (chunk, job) = await runImport('patients', header, [
        // valid adult, day-first date
        [
          'Kiran Rao',
          '14/05/1990',
          '',
          'male',
          '9876500011',
          'MAIN',
          '',
          '',
          '',
          '',
          'yes',
          'in_person_signed',
        ],
        // no consent
        [
          'No Consent',
          '1990-01-01',
          '',
          'female',
          '9876500012',
          'MAIN',
          '',
          '',
          '',
          '',
          'no',
          'in_person_signed',
        ],
        // minor without a guardian
        [
          'Little One',
          '2020-01-01',
          '',
          'female',
          '9876500013',
          'MAIN',
          '',
          '',
          '',
          '',
          'yes',
          'in_person_signed',
        ],
        // minor with a verified guardian
        [
          'Little Two',
          '2019-02-02',
          '',
          'male',
          '9876500016',
          'NORTH',
          'Sita Two',
          'Mother',
          '9876500014',
          'birth certificate sighted',
          'yes',
          'in person signed',
        ],
        // age instead of date of birth
        [
          'Walk In',
          '',
          '40',
          'other',
          '9876500015',
          'MAIN',
          '',
          '',
          '',
          '',
          'yes',
          'in_person_verbal',
        ],
        // possible duplicate of an existing patient
        [
          'Asha Patil',
          '1990-05-14',
          '',
          'female',
          '9876500001',
          'MAIN',
          '',
          '',
          '',
          '',
          'yes',
          'in_person_signed',
        ],
      ]);
      final rows = rowsOf(chunk);
      expect(
        rows.map((r) => r['status']).toList(),
        ['created', 'failed', 'failed', 'created', 'created', 'failed'],
        reason: rows.map(errorsOf).toString(),
      );
      expect(errorsOf(rows[1]).single, startsWith('consentGiven: '));
      expect(errorsOf(rows[2]).join(), contains('guardian'));
      expect(errorsOf(rows[5]).single, contains('already registered'));
      expect(rows[0]['mrn'], startsWith('MRN-'));
      expect(job['created'], 3);

      final kiran = await h.okData(
        h.call('GET', '/patients/${rows[0]['id']}', uid: 'owner'),
      );
      expect(kiran['dateOfBirth'], '1990-05-14');
      // each imported patient has a recorded data-processing consent
      final consents = h
          .docsOf('patient_consents')
          .where((c) => c['patientId'] == rows[3]['id']);
      expect(consents, isNotEmpty);
    });

    test(
      'the same person twice in one file is flagged on the second row',
      () async {
        final r = await check('patients', header, [
          [
            'Kiran Rao',
            '1990-05-14',
            '',
            'male',
            '9876500011',
            'MAIN',
            '',
            '',
            '',
            '',
            'yes',
            'in_person_signed',
          ],
          [
            'kiran  rao',
            '1990-05-14',
            '',
            'male',
            '9876500099',
            'MAIN',
            '',
            '',
            '',
            '',
            'yes',
            'in_person_signed',
          ],
        ]);
        expect(rowsOf(r)[0]['status'], 'valid');
        expect(errorsOf(rowsOf(r)[1]), [
          'fullName: Same fullName and dateOfBirth as line 2.',
        ]);
        expect(count('patients'), 0);
      },
    );
  });

  group('staff, services and appointment types', () {
    test('staff profiles are created without logins', () async {
      final (chunk, _) = await runImport(
        'staff',
        ['fullName', 'email', 'role', 'allBranches', 'branches'],
        [
          ['Meena Iyer', 'meena@x.test', 'receptionist', 'no', 'MAIN'],
          ['Bad Role', 'bad@x.test', 'owner', '', 'MAIN'],
          ['Meena Again', 'MEENA@x.test', 'nurse', '', 'MAIN'],
        ],
      );
      final rows = rowsOf(chunk);
      expect(rows[0]['status'], 'created');
      expect(errorsOf(rows[1]).single, startsWith('role: Use one of'));
      expect(errorsOf(rows[2]).single, contains('Same email as line 2'));
      final staff = await h.okData(
        h.call('GET', '/staff/${rows[0]['id']}', uid: 'owner'),
      );
      expect(staff['status'], 'inactive');
    });

    test('services: prices, tax rules and existing names', () async {
      await h.okData(
        h.call(
          'POST',
          '/billing/services',
          uid: 'owner',
          body: {
            'name': 'Dressing',
            'category': 'procedure',
            'amountMinor': 20000,
          },
        ),
        status: 201,
      );
      final r = await check(
        'services',
        ['name', 'category', 'price', 'taxRule'],
        [
          ['General consultation', 'Consultation', '500', ''],
          ['  dressing ', 'procedure', '250', ''],
          ['ECG', 'diagnostic', '₹300', 'GST 18'],
          ['Follow-up visit', 'follow up consultation', '1,250.50', ''],
        ],
      );
      final rows = rowsOf(r);
      expect(rows[0]['status'], 'valid');
      expect(
        errorsOf(rows[1]).single,
        startsWith('name: A service with this name already exists'),
      );
      expect(
        errorsOf(rows[2]),
        containsAll([startsWith('price: '), startsWith('taxRule: ')]),
      );
      expect(rows[3]['status'], 'valid', reason: '${errorsOf(rows[3])}');

      final (chunk, _) = await runImport(
        'services',
        ['name', 'category', 'price'],
        [
          ['Follow-up visit', 'follow_up_consultation', '1,250.50'],
        ],
      );
      final id = rowsOf(chunk).single['id'];
      final list = await h.list(
        await h.call('GET', '/billing/services', uid: 'owner'),
      );
      final svc = list.cast<Map<String, Object?>>().firstWhere(
        (s) => s['serviceId'] == id,
      );
      expect(svc['amountMinor'], 125050);
    });

    test('appointment types: ranges and unique names', () async {
      final (chunk, _) = await runImport(
        'appointment-types',
        [
          'name',
          'durationMinutes',
          'bufferMinutes',
          'defaultFee',
          'specialities',
        ],
        [
          ['General consultation', '15', '5', '500', 'General;Paediatrics'],
          ['Too long', '600', '', '', ''],
          ['general  consultation', '20', '', '', ''],
        ],
      );
      final rows = rowsOf(chunk);
      expect(rows[0]['status'], 'created');
      expect(errorsOf(rows[1]).single, startsWith('durationMinutes: '));
      expect(errorsOf(rows[2]).single, contains('Same name as line 2'));
      // a later file with an existing name is rejected at check time
      final again = await check(
        'appointment-types',
        ['name', 'durationMinutes'],
        [
          ['General Consultation', '15'],
        ],
      );
      expect(errorsOf(rowsOf(again).single).single, contains('already exists'));
    });
  });
}
