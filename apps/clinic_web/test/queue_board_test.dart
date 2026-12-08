import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart'
    show AppLocalizations, lookupAppLocalizations;
import 'package:clinic_web/features/scheduling/queue_board_page.dart'
    show boardState;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp, routerOf;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

const _frontDesk = [
  'clinic.view',
  'branches.view',
  'patients.view',
  'appointments.view',
  'queue.view',
  'queue.operate',
];

Map<String, Object?> _appt(
  String id,
  String time,
  String patient, {
  String status = 'confirmed',
  String? queue,
  int? position,
  String? token,
}) => {
  'appointmentId': id,
  'startTime': time,
  'patientName': patient,
  'patientMrn': 'MRN-0000${id.substring(id.length - 2)}',
  'typeName': 'Consultation',
  'source': 'reception',
  'status': status,
  'tokenDisplay': token,
  'queueStatus': queue,
  'queuePosition': position,
};

Map<String, Object?> _doctor(
  String id,
  String name, {
  List<Map<String, Object?>> appts = const [],
  Map<String, Object?>? serving,
  Map<String, Object?>? next,
  int waiting = 0,
}) => {
  'doctorId': id,
  'fullName': name,
  'specialty': 'General Medicine',
  'status': 'active',
  'assigned': true,
  'currentToken': serving,
  'nextToken': next,
  'counts': {
    'total': appts.length,
    'upcoming': 0,
    'waiting': waiting,
    'inConsultation': 0,
    'completed': 0,
    'noShow': 0,
    'cancelled': 0,
  },
  'appointments': appts,
};

Map<String, Object?> _board() => {
  'branchId': 'br_1',
  'branchName': 'Main',
  'date': '2026-12-08',
  'isToday': true,
  'truncated': false,
  'totals': {
    'doctors': 4,
    'total': 3,
    'upcoming': 1,
    'waiting': 1,
    'inConsultation': 1,
    'completed': 0,
    'noShow': 0,
  },
  'doctors': [
    _doctor(
      'dr_1',
      'Dr Asha Rao',
      waiting: 1,
      serving: {'displayToken': 'A001', 'patientName': 'Ravi Kumar'},
      next: {'displayToken': 'A002', 'patientName': 'Meena Shah'},
      appts: [
        _appt(
          'apt_01',
          '09:00',
          'Ravi Kumar',
          status: 'checked_in',
          queue: 'in_progress',
          token: 'A001',
        ),
        _appt(
          'apt_02',
          '09:30',
          'Meena Shah',
          status: 'checked_in',
          queue: 'waiting',
          position: 1,
          token: 'A002',
        ),
      ],
    ),
    _doctor(
      'dr_2',
      'Dr Vikram Iyer',
      appts: [_appt('apt_03', '10:00', 'Sunil Patil')],
    ),
    _doctor('dr_3', 'Dr Neha Joshi'),
    _doctor('dr_4', 'Dr Karan Mehta'),
  ],
};

class _Env {
  _Env({this.branches = const ['br_1']});

  final List<String> branches;
  final boardCalls = <Map<String, String>?>[];

  FakeRepo repo() => FakeRepo()
    ..on('entitlements', (a, n) => entitlementsJson())
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'receptionist',
          'allBranches': true,
          'branches': [
            for (final b in branches) {'branchId': b, 'name': 'Branch $b'},
          ],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': _frontDesk,
        };
      }
      if (path == '/queues/board') {
        boardCalls.add(a[1] as Map<String, String>?);
        return _board();
      }
      return ownerAccess(path);
    })
    ..on('getList', (a, n) {
      if (a[0] == '/branches') {
        return [
          for (final b in branches)
            {'branchId': b, 'name': 'Branch $b', 'status': 'active'},
        ];
      }
      return <Map<String, Object?>>[];
    })
    ..on('list', (a, n) => listOf([]));

  Widget app() => buildApp(
    repo: repo(),
    session: sessionWith(
      memberships: [
        const MembershipSummaryDto(tenantId: 'ten_1', role: 'receptionist'),
      ],
    ),
  );
}

void main() {
  testWidgets('one card per doctor with their appointments of the day', (
    t,
  ) async {
    final e = _Env();
    await open(t, e.app(), '/clinic/queue');
    expect(e.boardCalls.single, {'branchId': 'br_1'});
    expect(find.text('Main · Today, 8 Dec 2026'), findsOneWidget);
    expect(t.widget<Text>(find.byKey(const Key('total-doctors'))).data, '4');
    expect(find.byKey(const Key('doctor-card-dr_1')), findsOneWidget);
    expect(find.text('Dr Asha Rao'), findsOneWidget);
    expect(t.widget<Text>(find.byKey(const Key('serving-dr_1'))).data, 'A001');
    expect(t.widget<Text>(find.byKey(const Key('next-dr_1'))).data, 'A002');
    expect(find.text('In consultation'), findsWidgets);
    expect(find.text('Waiting · #1'), findsOneWidget);
    // a doctor without patients says so
    expect(find.text('No appointments today.'), findsWidgets);
  });

  testWidgets('the carousel slides to the next doctors', (t) async {
    await open(t, _Env().app(), '/clinic/queue');
    final list = find.byKey(const PageStorageKey('queue-board'));
    final before = t.widget<ListView>(list).controller!.offset;
    await t.tap(find.byKey(const Key('board-next')));
    await t.pumpAndSettle();
    final after = t.widget<ListView>(list).controller!.offset;
    expect(after, greaterThan(before));
    await t.tap(find.byKey(const Key('board-previous')));
    await t.pumpAndSettle();
    expect(t.widget<ListView>(list).controller!.offset, before);
  });

  testWidgets('a card opens that doctor\'s queue; a row its appointment', (
    t,
  ) async {
    await open(t, _Env().app(), '/clinic/queue');
    await t.ensureVisible(find.byKey(const Key('run-queue-dr_1')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('run-queue-dr_1')));
    await t.pumpAndSettle();
    final uri = routerOf(t).routerDelegate.currentConfiguration.uri;
    expect(uri.path, '/clinic/queue/doctor');
    expect(uri.queryParameters, {'branchId': 'br_1', 'doctorId': 'dr_1'});
    expect(find.text('Doctor queue'), findsWidgets);

    routerOf(t).go('/clinic/queue');
    await t.pumpAndSettle();
    await t.tap(find.text('Meena Shah').last);
    await t.pumpAndSettle();
    expect(
      routerOf(t).routerDelegate.currentConfiguration.uri.path,
      '/clinic/appointments/apt_02',
    );
  });

  testWidgets('the board refreshes by itself', (t) async {
    final e = _Env();
    await open(t, e.app(), '/clinic/queue');
    expect(e.boardCalls, hasLength(1));
    await t.pump(const Duration(seconds: 16));
    await t.pumpAndSettle();
    expect(e.boardCalls, hasLength(2));
  });

  testWidgets('several branches: choose one first', (t) async {
    final e = _Env(branches: ['br_1', 'br_2']);
    await open(t, e.app(), '/clinic/queue');
    expect(find.text('Choose a branch'), findsOneWidget);
    expect(e.boardCalls, isEmpty);
  });

  test('queue state wins over the appointment state once checked in', () {
    final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
    expect(boardState(en, _appt('apt_01', '09:00', 'X')).$1, 'Booked');
    expect(
      boardState(
        en,
        _appt('apt_01', '09:00', 'X', queue: 'waiting', position: 3),
      ).$1,
      'Waiting · #3',
    );
    expect(
      boardState(en, _appt('apt_01', '09:00', 'X', status: 'no_show')).$1,
      'No-show',
    );
  });
}
