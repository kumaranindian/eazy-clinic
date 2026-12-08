import 'package:api_contracts/api_contracts.dart';
import 'package:clinic_web/features/scheduling/scheduling_providers.dart'
    show isoDate;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

/// Client regressions for the dev QA report of 8 Dec 2026 (doctor pickers,
/// branch holidays, the week calendar, appointment types per doctor).
const _perms = [
  'clinic.view',
  'branches.view',
  'patients.view',
  'doctors.view',
  'appointment_types.view',
  'appointment_types.manage',
  'availability.view',
  'availability.manage',
  'appointments.view',
  'appointments.book',
  'appointments.manage',
  'queue.view',
];

const _doctors = [
  {
    'doctorId': 'doc_arun',
    'fullName': 'Dr. Arun Kumar',
    'specialty': 'Paediatrics',
    'status': 'active',
  },
  {
    'doctorId': 'doc_priya',
    'fullName': 'Dr. Priya Raman',
    'specialty': 'General Medicine',
    'status': 'active',
  },
  {
    'doctorId': 'doc_meena',
    'fullName': 'Dr. Meena Sundar',
    'specialty': 'Obstetrics & Gynaecology',
    'status': 'active',
  },
];

const _types = [
  {
    'typeId': 'aty_general',
    'name': 'General Consultation',
    'durationMinutes': 15,
    'status': 'active',
    'specialities': <String>[],
    'doctorIds': <String>[],
  },
  {
    'typeId': 'aty_antenatal',
    'name': 'Antenatal Check-up',
    'durationMinutes': 30,
    'status': 'active',
    'specialities': ['Obstetrics & Gynaecology'],
    'doctorIds': <String>[],
  },
];

Map<String, Object?> _appt(
  int i,
  String date, {
  String status = 'confirmed',
  String typeId = 'aty_general',
}) => {
  'appointmentId': 'apt_$i',
  'reference': 'APT-$i',
  'branchId': 'br_1',
  'doctorId': 'doc_arun',
  'doctorName': 'Dr. Arun Kumar',
  'patientId': 'pt_$i',
  'patientName': 'Patient $i',
  'patientMrn': 'MRN-$i',
  'typeId': typeId,
  'typeName': typeId == 'aty_antenatal'
      ? 'Antenatal Check-up'
      : 'General Consultation',
  'localDate': date,
  'startTime':
      '${(9 + i ~/ 3 % 11).toString().padLeft(2, '0')}:${(i % 3 * 20).toString().padLeft(2, '0')}',
  'endTime': '23:00',
  'timezone': 'Asia/Kolkata',
  'source': 'reception',
  'status': status,
  'needsAttention': false,
};

class _Env {
  List<Map<String, Object?>> appointments = [];
  Map<String, Object?>? detail;
  bool endless = false;
  final listCalls = <Map<String, String>>[];
  final getLists = <(String, Map<String, String>)>[];
  final deletes = <String>[];
  final sent = <(String, String, Object?)>[];

  FakeRepo repo() => FakeRepo()
    ..on('entitlements', (a, n) => entitlementsJson())
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'clinic_admin',
          'allBranches': true,
          'branches': <Object?>[],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': _perms,
        };
      }
      if (path == '/appointments/available-slots') {
        return {
          'date': '2026-12-10',
          'day': {'closed': false, 'sessions': <Object?>[]},
          'slots': [
            {'startTime': '12:00'},
          ],
        };
      }
      if (path.startsWith('/appointments/') && detail != null) {
        return {...detail!, 'history': <Object?>[]};
      }
      return ownerAccess(path);
    })
    ..on('getList', (a, n) {
      final path = a[0]! as String;
      final q = (a[1] as Map<String, String>?) ?? const {};
      getLists.add((path, q));
      return switch (path) {
        '/branches' => [
          {
            'branchId': 'br_1',
            'name': 'Karaikal Main',
            'status': 'active',
            'timezone': 'Asia/Kolkata',
          },
        ],
        '/doctors' => _doctors,
        // the server applies the type rule when a doctor is given
        '/appointment-types' =>
          q['doctorId'] == 'doc_arun'
              ? [_types.first]
              : q['doctorId'] == 'doc_meena'
              ? _types
              : _types,
        '/schedule-exceptions' => [
          {
            'exceptionId': 'exc_holiday',
            'branchId': 'br_1',
            'doctorId': null,
            'type': 'clinic_holiday',
            'startDate': '2026-12-12',
            'endDate': '2026-12-12',
            'fullDay': true,
            'reason': 'Festival',
            'status': 'active',
          },
        ],
        _ when path.endsWith('/schedule-exceptions') => [
          {
            'exceptionId': 'exc_leave',
            'branchId': 'br_1',
            'doctorId': 'doc_arun',
            'type': 'personal_leave',
            'startDate': '2026-12-11',
            'endDate': '2026-12-11',
            'fullDay': false,
            'fromTime': '09:00',
            'toTime': '11:00',
            'reason': 'Family',
            'status': 'active',
          },
        ],
        _ => <Map<String, Object?>>[],
      };
    })
    ..on('list', (a, n) {
      final path = a[0]! as String;
      final q = a[1]! as Map<String, String>;
      if (path != '/appointments') return listOf([]);
      listCalls.add(q);
      if (endless) {
        return listOf([
          for (var i = 0; i < 100; i++)
            _appt(listCalls.length * 100 + i, isoDate(DateTime.now())),
        ], next: 'c${listCalls.length}');
      }
      // pages of 100, like the API
      final start = int.tryParse(q['cursor'] ?? '') ?? 0;
      final end = (start + 100).clamp(0, appointments.length);
      return listOf(
        appointments.sublist(start, end),
        next: end < appointments.length ? '$end' : null,
      );
    })
    ..on('deleteAt', (a, n) {
      deletes.add(a[0]! as String);
      return null;
    })
    ..on('sendMap', (a, n) {
      sent.add((a[0]! as String, a[1]! as String, a.length > 2 ? a[2] : null));
      return {'ok': true};
    });

  Widget app() => buildApp(
    repo: repo(),
    session: sessionWith(
      memberships: [
        const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_admin'),
      ],
    ),
  );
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

List<String> _options(WidgetTester t, String label) {
  final f = find.byWidgetPredicate(
    (w) => w is DropdownButtonFormField && w.decoration.labelText == label,
  );
  final items = t
      .widget<DropdownButton<String>>(
        find.descendant(of: f, matching: find.byType(DropdownButton<String>)),
      )
      .items!;
  return [
    for (final i in items) ((i.child as Text).data ?? '').split(' (').first,
  ];
}

void main() {
  group('bug 1: the doctor pickers list every doctor of the branch', () {
    testWidgets('availability and booking show all three doctors', (t) async {
      final e = _Env();
      await open(t, e.app(), '/clinic/availability');
      await _pick(t, 'Branch', 'Karaikal Main');
      expect(_options(t, 'Doctor'), [
        'Dr. Arun Kumar',
        'Dr. Priya Raman',
        'Dr. Meena Sundar',
      ]);
      expect(
        e.getLists.where((c) => c.$1 == '/doctors').last.$2['branchId'],
        'br_1',
      );

      await open(t, _Env().app(), '/clinic/appointments/new');
      await _pick(t, 'Branch', 'Karaikal Main');
      expect(_options(t, 'Doctor'), hasLength(3));
    });
  });

  group('bug 2: leave and branch holidays', () {
    testWidgets('each section lists and cancels only its own records', (
      t,
    ) async {
      final e = _Env();
      await open(t, e.app(), '/clinic/availability');
      await _pick(t, 'Branch', 'Karaikal Main');
      await _pick(t, 'Doctor', 'Dr. Arun Kumar');
      // the branch section asks the server for branch-wide records only
      final holidayQuery = e.getLists
          .where((c) => c.$1 == '/schedule-exceptions')
          .last
          .$2;
      expect(holidayQuery['scope'], 'branch');
      expect(holidayQuery['branchId'], 'br_1');
      expect(find.textContaining('Personal leave'), findsOneWidget);
      expect(find.textContaining('Clinic holiday'), findsOneWidget);

      final cancel = find.widgetWithText(TextButton, 'Cancel');
      expect(cancel, findsNWidgets(2));
      // the holiday's Cancel uses the branch route
      await t.ensureVisible(cancel.last);
      await t.tap(cancel.last);
      await t.pumpAndSettle();
      await t.tap(find.text('Cancel entry'));
      await t.pumpAndSettle();
      // the leave's Cancel uses the doctor's route
      await t.ensureVisible(cancel.first);
      await t.tap(cancel.first);
      await t.pumpAndSettle();
      await t.tap(find.text('Cancel entry'));
      await t.pumpAndSettle();
      expect(e.deletes, [
        '/schedule-exceptions/exc_holiday',
        '/doctors/doc_arun/schedule-exceptions/exc_leave',
      ]);
    });
  });

  group('bug 3: week and month calendars', () {
    Future<void> wide(WidgetTester t) async {
      t.view.physicalSize = const Size(1800, 4000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
    }

    testWidgets('a busy week over two pages shows every booking', (t) async {
      await wide(t);
      final today = DateTime.now();
      final monday = today.subtract(Duration(days: today.weekday - 1));
      final busy = isoDate(monday.add(const Duration(days: 2)));
      final e = _Env()
        ..appointments = [
          // 90 on Monday push the busy day across the page boundary
          for (var i = 0; i < 90; i++) _appt(i, isoDate(monday)),
          for (var i = 100; i < 124; i++) _appt(i, busy),
          _appt(200, busy, status: 'cancelled'),
          _appt(201, busy, status: 'rescheduled'),
        ];
      await open(t, e.app(), '/clinic/appointments');
      await t.tap(find.text('Week'));
      await t.pumpAndSettle();

      final week = e.listCalls.where((q) => q['from'] == isoDate(monday));
      expect(week.length, 2, reason: 'both pages were asked for');
      expect(week.last['cursor'], '100');
      // all 26 on the busy day, the cancelled and rescheduled ones too
      expect(
        t.widget<Text>(find.byKey(Key('week-day-$busy'))).data,
        endsWith(' · 26'),
      );
      for (final id in [100, 123, 200, 201]) {
        expect(find.byKey(Key('week-appt-apt_$id')), findsOneWidget);
      }
      final cancelled = t.widget<Text>(
        find.descendant(
          of: find.byKey(const Key('week-appt-apt_200')),
          matching: find.byType(Text),
        ),
      );
      expect(cancelled.style?.decoration, TextDecoration.lineThrough);
      expect(find.byKey(const Key('range-truncated')), findsNothing);

      // the month counts every page too (cancelled ones are not "booked")
      await t.tap(find.text('Month'));
      await t.pumpAndSettle();
      expect(find.text('24 booked'), findsOneWidget);
    });

    testWidgets('a range beyond the page cap says it is incomplete', (t) async {
      await wide(t);
      final e = _Env()..endless = true;
      await open(t, e.app(), '/clinic/appointments');
      await t.tap(find.text('Week'));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('range-truncated')), findsOneWidget);
    });
  });

  group('bug 4: appointment types per doctor', () {
    testWidgets('booking lists only the types the doctor offers', (t) async {
      final e = _Env();
      await open(t, e.app(), '/clinic/appointments/new');
      await _pick(t, 'Branch', 'Karaikal Main');
      await _pick(t, 'Doctor', 'Dr. Meena Sundar');
      expect(_options(t, 'Appointment type'), [
        'General Consultation',
        'Antenatal Check-up',
      ]);
      await _pick(t, 'Appointment type', 'Antenatal Check-up (30 min)');
      // switching to a paediatrician drops the type they do not offer
      await _pick(t, 'Doctor', 'Dr. Arun Kumar');
      expect(_options(t, 'Appointment type'), ['General Consultation']);
      expect(
        e.getLists
            .where((c) => c.$1 == '/appointment-types')
            .last
            .$2['doctorId'],
        'doc_arun',
      );
    });

    testWidgets('reschedule asks for an offered type when the old one is not', (
      t,
    ) async {
      final e = _Env()
        ..detail = _appt(1, '2026-12-10', typeId: 'aty_antenatal');
      await open(t, e.app(), '/clinic/appointments/apt_1');
      await t.tap(find.text('Reschedule'));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('reschedule-type-note')), findsOneWidget);
      expect(_options(t, 'Appointment type'), ['General Consultation']);
    });

    testWidgets('the type form sets "Available for" specialities', (t) async {
      final e = _Env();
      await open(t, e.app(), '/clinic/appointment-types');
      await t.tap(find.text('New type'));
      await t.pumpAndSettle();
      await t.enterText(
        find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.labelText == 'Name',
        ),
        'Child Vaccination',
      );
      await t.enterText(
        find.byWidgetPredicate(
          (w) =>
              w is TextField && w.decoration?.labelText == 'Duration (minutes)',
        ),
        '15',
      );
      await _pick(t, 'Available for', 'These specialities');
      // nothing chosen yet: refused
      await t.tap(find.byKey(const Key('type-save')));
      await t.pumpAndSettle();
      expect(find.text('Choose at least one speciality.'), findsOneWidget);
      expect(e.sent, isEmpty);
      await t.tap(find.byKey(const Key('type-spec-Paediatrics')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('type-save')));
      await t.pumpAndSettle();
      expect(e.sent.single.$2, '/appointment-types');
      expect(e.sent.single.$3, {
        'name': 'Child Vaccination',
        'durationMinutes': 15,
        'specialities': ['Paediatrics'],
        'doctorIds': <String>[],
      });
    });
  });
}
