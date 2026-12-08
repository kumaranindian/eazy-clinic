import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp, routerOf;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

const _owner = [
  'clinic.view',
  'clinic.update',
  'branches.view',
  'branches.create',
  'doctors.view',
  'patients.view',
  'patients.create',
  'appointments.view',
  'appointments.book',
  'availability.view',
  'availability.manage',
  'queue.view',
  'billing.view',
  'payment.view',
];

Map<String, Object?> _a(
  String id,
  String time,
  String name, {
  String status = 'confirmed',
  String source = 'reception',
  String type = 'Paediatric Consultation',
  String? token,
}) => {
  'appointmentId': id,
  'startTime': time,
  'patientName': name,
  'typeName': type,
  'doctorName': 'Dr. Arun Kumar',
  'status': status,
  'source': source,
  'tokenDisplay': token,
};

Map<String, Object?> today() => {
  'branchId': 'br_1',
  'branchName': 'Karaikal Main',
  'date': '2026-12-08',
  'timezone': 'Asia/Kolkata',
  'now': '14:30',
  'checkInEarlyMinutes': 120,
  'truncated': false,
  'appointments': [
    _a('apt_1', '17:00', 'Kumaresan A', type: 'Teleconsultation'),
    _a('apt_2', '17:20', 'Bhuvaneswari S'),
    _a('apt_3', '18:00', 'Arjun Kumar', status: 'checked_in'),
    _a(
      'apt_4',
      '19:20',
      'Selvaraj Murugesan',
      status: 'checked_in',
      source: 'walk_in',
      type: 'Follow-up Visit',
      token: 'A001',
    ),
    _a('apt_5', '19:20', 'Ravi Shankar', status: 'cancelled'),
  ],
};

Map<String, Object?> week() => {
  'branchId': 'br_1',
  'today': '2026-12-08',
  'from': '2026-12-08',
  'to': '2026-12-15',
  'days': [
    for (final (d, state, booked, full) in const [
      ('2026-12-08', 'open', 4, false),
      ('2026-12-09', 'open', 20, false),
      ('2026-12-10', 'open', 10, false),
      ('2026-12-11', 'open', 1, false),
      ('2026-12-12', 'holiday', 0, false),
      ('2026-12-13', 'closed', 0, false),
      ('2026-12-14', 'leave', 0, false),
      ('2026-12-15', 'open', 6, true),
    ])
      {'date': d, 'state': state, 'booked': booked, 'fullyBooked': full},
  ],
  'doctorsToday': [
    {
      'doctorId': 'doc_1',
      'fullName': 'Dr. Arun Kumar',
      'specialty': 'Paediatrics',
      'state': 'on_duty',
      'sessions': [
        {'from': '17:00', 'to': '20:00'},
      ],
      'blocked': <Object?>[],
    },
    {
      'doctorId': 'doc_2',
      'fullName': 'Dr. Priya Raman',
      'specialty': 'General Medicine',
      'state': 'no_hours',
      'sessions': <Object?>[],
      'blocked': <Object?>[],
    },
  ],
  'comingUp': [
    {
      'date': '2026-12-11',
      'endDate': '2026-12-11',
      'type': 'doctor_leave',
      'doctorId': 'doc_1',
      'doctorName': 'Dr. Arun',
      'fullDay': false,
      'fromTime': '09:00',
      'toTime': '11:00',
    },
    {
      'date': '2026-12-12',
      'endDate': '2026-12-12',
      'type': 'clinic_holiday',
      'fullDay': true,
    },
  ],
  'attention': {
    'clashingAppointments': 1,
    'doctorsWithoutSchedule': [
      {'doctorId': 'doc_2', 'fullName': 'Dr. Priya Raman'},
    ],
  },
};

class _Env {
  _Env({
    this.permissions = _owner,
    this.verification = 'pending',
    this.drafts = 1,
    this.branches = const ['br_1'],
  });

  final List<String> permissions;
  final String verification;
  final int drafts;
  final List<String> branches;
  int weekFailures = 0;
  final calls = <String>[];

  FakeRepo repo() => FakeRepo()
    ..on('entitlements', (a, n) {
      calls.add('entitlements');
      return {
        ...entitlementsJson(),
        'subscription': {
          'planName': 'Starter',
          'billingInterval': 'monthly',
          'status': 'active',
        },
        'limits': {'max_branches': 1, 'max_doctors': 3, 'max_patients': 2000},
        'usage': {'max_branches': 1, 'max_doctors': 3, 'max_patients': 50},
      };
    })
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      calls.add(path);
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'clinic_owner',
          'allBranches': true,
          'branches': <Object?>[],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': permissions,
        };
      }
      if (path == '/clinics/current') {
        return {
          'tenantId': 'ten_1',
          'status': 'active',
          'verificationStatus': verification,
          'profile': {
            'name': 'Sri Lakshmi Family Clinic',
            'type': 'paediatrics',
            'registrationNumber': 'TNMC-KKL-2026-0142',
            'phone': '+91 98765 43210',
            'email': 'contact@example.test',
            'address': {
              'line1': 'No. 24, Bharathiyar Road',
              'city': 'Karaikal',
              'postalCode': '609602',
            },
          },
        };
      }
      if (path == '/front-desk/today') return today();
      if (path == '/front-desk/week') {
        if (weekFailures-- > 0) throw const ApiFailure(isNetwork: true);
        return week();
      }
      return ownerAccess(path);
    })
    ..on('getList', (a, n) {
      final path = a[0]! as String;
      calls.add(path);
      return switch (path) {
        '/branches' => [
          for (final b in branches)
            {
              'branchId': b,
              'name': b == 'br_1' ? 'Karaikal Main' : 'Branch $b',
              'status': 'active',
            },
        ],
        '/billing/payments' => [
          {'amount': 150000, 'currency': 'INR', 'status': 'completed'},
          {'amount': 100000, 'currency': 'INR', 'status': 'completed'},
        ],
        '/billing/invoices' => [
          for (var i = 0; i < drafts; i++)
            {'invoiceId': 'inv_$i', 'status': 'draft'},
        ],
        _ => <Map<String, Object?>>[],
      };
    })
    ..on('list', (a, n) => listOf([]));

  Widget app() => buildApp(
    repo: repo(),
    session: sessionWith(
      memberships: [
        const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
      ],
    ),
  );
}

String _text(WidgetTester t, String key) =>
    t.widget<Text>(find.byKey(Key(key))).data ?? '';

void main() {
  testWidgets('the owner dashboard: header, attention, KPIs and cards', (
    t,
  ) async {
    final semantics = t.ensureSemantics();
    final e = _Env();
    await open(t, e.app(), '/clinic');

    expect(_text(t, 'overview-date'), 'Tue, 8 Dec 2026 · Karaikal Main');
    expect(_text(t, 'overview-greeting'), endsWith(', Test'));
    for (final k in [
      'overview-book',
      'overview-walk-in',
      'overview-register',
    ]) {
      expect(find.byKey(Key(k)), findsOneWidget);
    }

    // needs attention: every row applies
    for (final id in ['verify', 'hours', 'clashes', 'drafts']) {
      expect(find.byKey(Key('attention-$id')), findsOneWidget, reason: id);
    }

    // KPIs
    expect(_text(t, 'kpi-appointments-value'), '4');
    expect(
      _text(t, 'kpi-appointments-sub'),
      '3 booked · 1 walk-in · 1 cancelled',
    );
    expect(_text(t, 'kpi-next-value'), '17:00');
    expect(_text(t, 'kpi-next-sub'), 'Kumaresan A · Teleconsultation');
    expect(_text(t, 'kpi-walkins-value'), '1');
    expect(_text(t, 'kpi-walkins-sub'), 'Token A001 · seen around 19:20');
    expect(_text(t, 'kpi-collected-value'), contains('2,500'));
    expect(_text(t, 'kpi-collected-sub'), '1 invoice in draft');

    // today's schedule
    expect(find.text('Check-in 15:00'), findsOneWidget);
    expect(find.text('Checked in'), findsOneWidget);
    expect(find.text('Walk-in'), findsWidgets);
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('Follow-up Visit · Walk-in token A001'), findsOneWidget);

    // doctors and coming up
    expect(find.text('On duty'), findsOneWidget);
    expect(find.text('No hours set'), findsOneWidget);
    expect(find.text('Paediatrics · 17:00–20:00'), findsOneWidget);
    expect(find.text('Dr. Arun on leave 09:00–11:00'), findsOneWidget);
    expect(find.text('Clinic holiday'), findsOneWidget);

    // the week
    expect(_text(t, 'week-total'), '8–15 Dec · 41 appointments');
    expect(find.bySemanticsLabel('Sat 12: Holiday'), findsOneWidget);
    expect(find.bySemanticsLabel('Mon 14: Leave'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Tue 15: 6 appointments, fully booked'),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel('Tue 8: 4 appointments, today'),
      findsOneWidget,
    );

    // plan and clinic
    expect(find.text('Starter · Monthly'), findsOneWidget);
    expect(find.bySemanticsLabel('Doctors: 3 / 3, at the limit'), findsOne);
    expect(find.bySemanticsLabel('Patients: 50 / 2,000'), findsOne);
    expect(find.byKey(const Key('plan-edit-profile')), findsOneWidget);

    // every card asked for this branch
    expect(e.calls, containsAll(['/front-desk/today', '/front-desk/week']));
    semantics.dispose();
  });

  testWidgets('rows open the appointment; links open filtered lists', (
    t,
  ) async {
    await open(t, _Env().app(), '/clinic');
    await t.ensureVisible(find.byKey(const Key('schedule-row-apt_2')));
    await t.tap(find.byKey(const Key('schedule-row-apt_2')));
    await t.pumpAndSettle();
    expect(
      routerOf(t).routerDelegate.currentConfiguration.uri.path,
      '/clinic/appointments/apt_2',
    );

    routerOf(t).go('/clinic');
    await t.pumpAndSettle();
    await t.tap(find.text('Review'));
    await t.pumpAndSettle();
    final uri = routerOf(t).routerDelegate.currentConfiguration.uri;
    expect(uri.path, '/clinic/appointments');
    expect(uri.queryParameters['attention'], '1');
    expect(find.byKey(const Key('attention-filter')), findsOneWidget);

    routerOf(t).go('/clinic');
    await t.pumpAndSettle();
    await t.tap(find.text('Open'));
    await t.pumpAndSettle();
    expect(
      routerOf(t).routerDelegate.currentConfiguration.uri.toString(),
      '/clinic/billing/invoices?status=draft',
    );
  });

  testWidgets('nothing to fix: no attention strip', (t) async {
    final e = _Env(verification: 'verified', drafts: 0);
    await open(t, e.app(), '/clinic');
    // the week still reports a clash and a doctor without hours
    expect(find.byKey(const Key('attention-strip')), findsOneWidget);
    expect(find.byKey(const Key('attention-verify')), findsNothing);
    expect(find.byKey(const Key('attention-drafts')), findsNothing);
  });

  testWidgets('cards the user may not open are not shown', (t) async {
    final e = _Env(
      permissions: const [
        'clinic.view',
        'branches.view',
        'billing.view',
        'payment.view',
      ],
    );
    await open(t, e.app(), '/clinic');
    expect(find.byKey(const Key('overview-book')), findsNothing);
    expect(find.byKey(const Key('overview-register')), findsNothing);
    expect(find.byKey(const Key('schedule-card')), findsNothing);
    expect(find.byKey(const Key('doctors-today')), findsNothing);
    expect(find.byKey(const Key('week-chart')), findsNothing);
    expect(find.byKey(const Key('kpi-appointments')), findsNothing);
    expect(find.byKey(const Key('kpi-collected')), findsOneWidget);
    expect(find.byKey(const Key('plan-card')), findsOneWidget);
    expect(find.byKey(const Key('plan-edit-profile')), findsNothing);
    // only the drafts row is theirs to act on
    expect(find.byKey(const Key('attention-drafts')), findsOneWidget);
    expect(find.byKey(const Key('attention-clashes')), findsNothing);
    expect(e.calls, isNot(contains('/front-desk/today')));
    expect(e.calls, isNot(contains('/front-desk/week')));
  });

  testWidgets('one card failing leaves the others; retry recovers it', (
    t,
  ) async {
    final e = _Env()..weekFailures = 1;
    await open(t, e.app(), '/clinic');
    expect(find.text('Could not load this'), findsNWidgets(3));
    expect(find.byKey(const Key('schedule-row-apt_1')), findsOneWidget);
    expect(_text(t, 'kpi-appointments-value'), '4');
    final retry = find.text('Try again').first;
    await t.ensureVisible(retry);
    await t.tap(retry);
    await t.pumpAndSettle();
    expect(find.text('Could not load this'), findsNothing);
    expect(find.text('On duty'), findsOneWidget);
  });

  testWidgets('refresh asks again and keeps the data on screen', (t) async {
    final e = _Env();
    await open(t, e.app(), '/clinic');
    final before = e.calls.where((c) => c == '/front-desk/today').length;
    await t.tap(find.byKey(const Key('overview-refresh')));
    await t.pump();
    expect(find.byKey(const Key('schedule-row-apt_1')), findsOneWidget);
    await t.pumpAndSettle();
    expect(e.calls.where((c) => c == '/front-desk/today').length, before + 1);
  });

  testWidgets('coming back to the page shows the cache and refreshes', (
    t,
  ) async {
    final e = _Env();
    await open(t, e.app(), '/clinic');
    routerOf(t).go('/clinic/patients');
    await t.pumpAndSettle();
    final before = e.calls.where((c) => c == '/front-desk/week').length;
    routerOf(t).go('/clinic');
    await t.pump();
    await t.pump();
    // no skeleton flash: the cached day is there at once
    expect(find.byKey(const Key('schedule-row-apt_1')), findsOneWidget);
    await t.pumpAndSettle();
    expect(e.calls.where((c) => c == '/front-desk/week').length, before + 1);
  });

  testWidgets('several branches and "All branches": pick one here', (t) async {
    final e = _Env(branches: ['br_1', 'br_2']);
    await open(t, e.app(), '/clinic');
    expect(find.byKey(const Key('overview-branch')), findsOneWidget);
    expect(e.calls, contains('/front-desk/today'));
  });

  testWidgets('/clinic/overview opens the overview', (t) async {
    await open(t, _Env().app(), '/clinic/overview');
    expect(routerOf(t).routerDelegate.currentConfiguration.uri.path, '/clinic');
    expect(find.byKey(const Key('overview-greeting')), findsOneWidget);
  });

  testWidgets('phone width: one column, nothing overflows', (t) async {
    await open(t, _Env().app());
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    routerOf(t).go('/clinic');
    await t.pumpAndSettle();
    final a = t.getTopLeft(find.byKey(const Key('kpi-appointments')));
    final b = t.getTopLeft(find.byKey(const Key('kpi-next')));
    expect(a.dx, b.dx, reason: 'stacked, not side by side');
    expect(b.dy, greaterThan(a.dy));
    expect(t.takeException(), isNull);
  });
}
