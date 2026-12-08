import 'dart:convert';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart' show ApiFailure;
import 'package:clinic_web/features/imports/import_flow.dart';
import 'package:clinic_web/features/imports/import_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:utilities/utilities.dart';

import 'app_shell_test.dart' show buildApp;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

Uint8List _bytes(String s) => Uint8List.fromList(utf8.encode(s));

const _doctorSpec = {
  'kind': 'doctors',
  'columns': [
    {
      'name': 'fullName',
      'required': true,
      'help': 'Full name.',
      'example': 'Dr Ravi',
    },
    {
      'name': 'registrationNumber',
      'required': false,
      'help': 'Registration.',
      'example': 'MH/1',
    },
    {
      'name': 'branches',
      'required': false,
      'help': 'Branch codes.',
      'example': 'MAIN',
    },
  ],
  'uniqueKeys': [
    ['registrationNumber'],
  ],
  'maxRows': 1000,
  'chunkSize': 2,
  'branches': [
    {'code': 'MAIN', 'name': 'Main'},
  ],
  'seats': {'limit': 5, 'used': 1},
};

void main() {
  group('reading files', () {
    test('drops # rows and keeps line numbers', () {
      final f = ImportFile.read(
        'doctors.csv',
        _bytes('fullName,registrationNumber\n#Example,X\nDr A,R1\n\nDr B,R2\n'),
        maxRows: 10,
      );
      expect(f.header, ['fullName', 'registrationNumber']);
      expect(f.rows.map((r) => r.line), [3, 5]);
    });

    test('rejects other files, empty files and too many rows', () {
      Matcher fails(String text) => throwsA(
        isA<ImportFileException>().having(
          (e) => e.message,
          'message',
          contains(text),
        ),
      );
      expect(
        () => ImportFile.read('x.xlsx', _bytes('a\n1'), maxRows: 5),
        fails('.csv'),
      );
      expect(
        () => ImportFile.read('x.csv', _bytes('a\n#only comments'), maxRows: 5),
        fails('no rows'),
      );
      expect(
        () => ImportFile.read('x.csv', _bytes('a\n1\n2\n3'), maxRows: 2),
        fails('up to 2'),
      );
      expect(
        () => ImportFile.read('x.csv', _bytes('a\n"open'), maxRows: 2),
        fails('line 2'),
      );
    });

    test('reads non-UTF-8 files saved by older Excel versions', () {
      final f = ImportFile.read(
        'x.csv',
        Uint8List.fromList(latin1.encode('name\nJosé\n')),
        maxRows: 5,
      );
      expect(f.rows.single.cells.single, 'José');
    });
  });

  group('file checks and reports', () {
    final file = ImportFile.read(
      'doctors.csv',
      _bytes(
        'Full Name,registration_number,importErrors\n'
        'Dr A,MH/1,\n'
        'Dr B,mh/ 1,old\n'
        'Dr C,,\n'
        'Dr D,,\n',
      ),
      maxRows: 10,
    );

    test('repeated keys across the whole file are flagged', () {
      final dups = duplicatesInFile(file, _doctorSpec);
      expect(dups.keys, [3]);
      expect(dups[3]!.message, 'Same registrationNumber as line 2.');
    });

    test('the error report can be fixed and imported again', () {
      final csv = errorReport(file, [
        const RowResult(2, 'created', []),
        const RowResult(3, 'failed', [
          RowError('registrationNumber', 'Already exists.'),
        ]),
      ]);
      final t = parseCsv(csv);
      // the previous errors column is replaced, not repeated
      expect(t.header, ['Full Name', 'registration_number', 'importErrors']);
      expect(t.records.single.cells, [
        'Dr B',
        'mh/ 1',
        'Line 3: registrationNumber: Already exists.',
      ]);
    });

    test('chunks keep their order', () {
      expect(chunksOf([1, 2, 3, 4, 5], 2), [
        [1, 2],
        [3, 4],
        [5],
      ]);
    });
  });

  group('import page', () {
    late FakeRepo repo;
    late List<(String, String, Object?)> sent;
    late List<(String, String)> saved;
    late List<String> perms;
    late ({String name, Uint8List bytes})? picked;

    Map<String, Object?> rowResult(int line, String status, [String? err]) => {
      'line': line,
      'status': status,
      if (status == 'created') 'id': 'doc_$line',
      'errors': [
        if (err != null) {'column': 'registrationNumber', 'message': err},
      ],
    };

    setUp(() {
      sent = [];
      saved = [];
      perms = ['clinic.view', 'doctors.view', 'doctors.create'];
      picked = (
        name: 'doctors.csv',
        bytes: _bytes(
          'fullName,registrationNumber,branches\n'
          '#Dr Example,MH/0,MAIN\n'
          'Dr A,MH/1,MAIN\n'
          'Dr B,MH/2,SOUTH\n'
          'Dr C,MH/3,MAIN\n',
        ),
      );
      repo = FakeRepo()
        ..on('entitlements', (a, n) => entitlementsJson())
        ..on('getMap', (a, n) {
          final path = a[0]! as String;
          if (path.startsWith('/members/current/permissions')) {
            return {
              'tenantId': 'ten_1',
              'role': 'clinic_owner',
              'allBranches': true,
              'branches': <Object?>[],
              'accessLevel': 'full',
              'writesAllowed': true,
              'permissions': perms,
            };
          }
          if (path == '/imports/doctors/spec') return _doctorSpec;
          if (path == '/imports/patients/spec') {
            return {..._doctorSpec, 'kind': 'patients', 'seats': null};
          }
          return ownerAccess(path);
        })
        ..on('getList', (a, n) => <Map<String, Object?>>[])
        ..on('list', (a, n) => listOf([]))
        ..on('downloadBytes', (a, n) => _bytes('fullName\r\n'))
        ..on('sendMap', (a, n) {
          final path = a[1]! as String;
          final body = a[2] as Map<String, Object?>?;
          sent.add((a[0]! as String, path, body));
          final lines = [
            for (final r in (body?['rows'] as List? ?? const []))
              (r as Map)['line']! as int,
          ];
          if (path.endsWith('/check')) {
            return {
              'rows': [
                for (final l in lines)
                  l == 4
                      ? rowResult(l, 'invalid', 'No active branch "SOUTH".')
                      : rowResult(l, 'valid'),
              ],
            };
          }
          if (path == '/imports') return {'importId': 'imp_1'};
          if (path.contains('/chunks/')) {
            return {
              'rows': [for (final l in lines) rowResult(l, 'created')],
            };
          }
          return <String, Object?>{'status': 'completed'};
        });
    });

    Widget app() => buildApp(
      repo: repo,
      session: sessionWith(
        memberships: [
          const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
        ],
      ),
      overrides: [
        csvPickerProvider.overrideWithValue(() async => picked),
        csvSaverProvider.overrideWithValue((name, csv) async {
          saved.add((name, csv));
        }),
      ],
    );

    Future<void> tapKey(WidgetTester t, String key) async {
      final f = find.byKey(Key(key));
      await t.ensureVisible(f);
      await t.tap(f);
      await t.pumpAndSettle();
    }

    testWidgets('the list screen links to the import with the permission', (
      t,
    ) async {
      await open(t, app(), '/clinic/doctors');
      expect(find.byKey(const Key('import-doctors')), findsOneWidget);
      await tapKey(t, 'import-doctors');
      expect(find.text('Import doctors'), findsOneWidget);
      expect(find.textContaining('Your plan allows 5 doctors'), findsOneWidget);
    });

    testWidgets('no import button without the create permission', (t) async {
      perms = ['clinic.view', 'doctors.view'];
      await open(t, app(), '/clinic/doctors');
      expect(find.byKey(const Key('import-doctors')), findsNothing);
    });

    testWidgets('template download saves the server file', (t) async {
      await open(t, app(), '/clinic/import/doctors');
      await tapKey(t, 'download-template');
      expect(repo.calls, contains('downloadBytes'));
      expect(saved.single.$1, 'doctors-import-template.csv');
    });

    testWidgets('check, review, import valid rows and report the rest', (
      t,
    ) async {
      await open(t, app(), '/clinic/import/doctors');
      await tapKey(t, 'choose-file');

      // checked in chunks of the spec's size, comment row never sent
      final checks = sent.where((s) => s.$2 == '/imports/doctors/check');
      expect(checks.length, 2);
      expect(
        [
          for (final c in checks)
            for (final r in (c.$3! as Map)['rows'] as List) (r as Map)['line'],
        ],
        [3, 4, 5],
      );
      expect(find.text('2 ready to import'), findsOneWidget);
      expect(find.text('1 need fixing'), findsOneWidget);
      expect(find.textContaining('No active branch "SOUTH"'), findsOneWidget);

      await tapKey(t, 'download-problems');
      expect(saved.single.$1, 'doctors-to-fix.csv');
      final report = parseCsv(saved.single.$2);
      expect(report.header.last, 'importErrors');
      expect(report.records.single.cells.first, 'Dr B');

      await tapKey(t, 'start-import');
      final start = sent.firstWhere((s) => s.$2 == '/imports');
      expect((start.$3! as Map)['totalRows'], 2);
      final chunk = sent.firstWhere((s) => s.$2 == '/imports/imp_1/chunks/0');
      expect(
        [
          for (final r in (chunk.$3! as Map)['rows'] as List)
            (r as Map)['line'],
        ],
        [3, 5],
      );
      expect(sent.last.$2, '/imports/imp_1/complete');
      expect(
        find.text('2 doctors imported. 1 needed fixing and were skipped.'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('download-report')), findsOneWidget);
    });

    testWidgets('patients need the consent confirmation before importing', (
      t,
    ) async {
      perms = ['clinic.view', 'patients.view', 'patients.create'];
      await open(t, app(), '/clinic/import/patients');
      await tapKey(t, 'choose-file');
      final button = find.byKey(const Key('start-import'));
      await t.ensureVisible(button);
      await t.tap(button);
      await t.pumpAndSettle();
      expect(sent.where((s) => s.$2 == '/imports'), isEmpty);
      await tapKey(t, 'consent-confirm');
      await tapKey(t, 'start-import');
      expect(sent.where((s) => s.$2 == '/imports'), hasLength(1));
    });

    testWidgets('a file the server rejects shows its message', (t) async {
      final base = repo.handlers['sendMap']!;
      repo.on('sendMap', (a, n) {
        if ((a[1]! as String).endsWith('/check')) {
          throw const ApiFailure(
            code: ApiErrorCode.validationFailed,
            message: 'Some fields are invalid.',
            issues: [
              FieldIssue(
                field: 'header',
                code: 'invalid_file',
                message: 'Unknown column(s): salary.',
              ),
            ],
          );
        }
        return base(a, n);
      });
      await open(t, app(), '/clinic/import/doctors');
      await tapKey(t, 'choose-file');
      expect(find.textContaining('Unknown column(s): salary.'), findsOneWidget);
      expect(find.byKey(const Key('start-import')), findsNothing);
    });

    testWidgets('a wrong file type is refused before anything is sent', (
      t,
    ) async {
      picked = (name: 'doctors.xlsx', bytes: _bytes('x'));
      await open(t, app(), '/clinic/import/doctors');
      await tapKey(t, 'choose-file');
      expect(find.byKey(const Key('file-error')), findsOneWidget);
      expect(sent, isEmpty);
    });
  });
}
