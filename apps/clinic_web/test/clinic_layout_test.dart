import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart' show ApiResult;
import 'package:clinic_web/features/patients/patients_pages.dart'
    show ageSex, patientsPageSize;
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
  'patients.view',
  'patients.create',
  'appointments.view',
  'doctors.view',
  'doctors.create',
  'staff.view',
  'billing.view',
  'roles.view',
];

Map<String, Object?> _row(int i) => {
  'patientId': 'pt_$i',
  'mrn': 'MRN-${'$i'.padLeft(6, '0')}',
  'fullName': 'Patient $i',
  'dateOfBirth': '1990-05-14',
  'gender': i.isEven ? 'female' : 'male',
  'maskedPhone': 'XXXXXX${'$i'.padLeft(4, '0')}',
  'status': 'active',
  'branchId': 'br_1',
  'linked': i == 1,
  'createdAt': '2026-06-01T10:00:00Z',
};

/// A clinic owner's backend with [count] patients served in pages.
class _Clinic {
  _Clinic({this.count = 45});

  final int count;
  final List<String> perms = _owner;
  final listCalls = <Map<String, String>>[];

  FakeRepo repo() => FakeRepo()
    ..on('entitlements', (a, n) => entitlementsJson())
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'clinic_owner',
          'allBranches': true,
          'branches': [
            {'branchId': 'br_1', 'name': 'Main'},
            {'branchId': 'br_2', 'name': 'North'},
          ],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': perms,
        };
      }
      if (path == '/clinics/current') {
        return {
          'tenantId': 'ten_1',
          'status': 'active',
          'profile': {'name': 'Green Valley Clinic'},
        };
      }
      return ownerAccess(path);
    })
    ..on('getList', (a, n) => <Map<String, Object?>>[])
    ..on('list', (a, n) {
      final path = a[0]! as String;
      final q = (a[1]! as Map<String, String>);
      if (path != '/patients') return listOf([]);
      listCalls.add(q);
      final limit = int.parse(q['limit']!);
      final start = q['cursor'] == null
          ? 0
          : int.parse(q['cursor']!.substring(1));
      final end = start + limit > count ? count : start + limit;
      return ApiResult(
        [for (var i = start + 1; i <= end; i++) _row(i)],
        PageMeta(
          limit: limit,
          hasMore: end < count,
          nextCursor: end < count ? 'c$end' : null,
          total: q['withTotal'] == 'true' ? count : null,
        ),
      );
    });

  Widget app() => buildApp(
    repo: repo(),
    session: sessionWith(
      memberships: [
        const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
      ],
    ),
  );
}

Future<void> _tap(WidgetTester t, Finder f) async {
  await t.ensureVisible(f);
  await t.tap(f);
  await t.pumpAndSettle();
}

void main() {
  group('patient table', () {
    testWidgets('20 patients a page, with the total and page numbers', (
      t,
    ) async {
      final c = _Clinic();
      await open(t, c.app(), '/clinic/patients');
      expect(patientsPageSize, 20);
      expect(find.text('Patient 1'), findsOneWidget);
      expect(find.text('Patient 20'), findsOneWidget);
      expect(find.text('Patient 21'), findsNothing);
      expect(c.listCalls.single['limit'], '20');
      expect(c.listCalls.single['withTotal'], 'true');
      expect(find.text('Showing 1–20 of 45 patients'), findsOneWidget);
      expect(find.text('Page 1 of 3'), findsOneWidget);
      // the table columns
      for (final h in ['PATIENT', 'MRN', 'AGE / SEX', 'PHONE', 'STATUS']) {
        expect(find.text(h), findsOneWidget, reason: h);
      }
      // two branches and "All branches": the branch is shown per row
      expect(find.text('BRANCH'), findsOneWidget);
      expect(find.text('App linked'), findsOneWidget);

      await _tap(t, find.byKey(const Key('pagination-next')));
      expect(c.listCalls.last['cursor'], 'c20');
      expect(find.text('Patient 21'), findsOneWidget);
      expect(find.text('Patient 1'), findsNothing);
      expect(find.text('Showing 21–40 of 45 patients'), findsOneWidget);

      await _tap(t, find.byKey(const Key('pagination-next')));
      expect(find.text('Showing 41–45 of 45 patients'), findsOneWidget);
      expect(find.text('Page 3 of 3'), findsOneWidget);
      final next = t.widget<IconButton>(
        find.byKey(const Key('pagination-next')),
      );
      expect(next.onPressed, isNull, reason: 'last page');

      await _tap(t, find.byKey(const Key('pagination-previous')));
      expect(c.listCalls.last['cursor'], 'c20');
      await _tap(t, find.byTooltip('First page'));
      expect(c.listCalls.last.containsKey('cursor'), isFalse);
      expect(find.text('Patient 1'), findsOneWidget);
    });

    testWidgets('a search starts again at page 1', (t) async {
      final c = _Clinic();
      await open(t, c.app(), '/clinic/patients');
      await _tap(t, find.byKey(const Key('pagination-next')));
      expect(find.text('Page 2 of 3'), findsOneWidget);
      await t.enterText(find.byKey(const ValueKey('filter-q')), 'Patient');
      await t.pump(const Duration(milliseconds: 500));
      await t.pumpAndSettle();
      expect(c.listCalls.last['q'], 'Patient');
      expect(c.listCalls.last.containsKey('cursor'), isFalse);
      expect(find.text('Page 1 of 3'), findsOneWidget);
    });

    testWidgets('a row opens the patient record', (t) async {
      final c = _Clinic(count: 3);
      await open(t, c.app(), '/clinic/patients');
      await _tap(t, find.text('Patient 2'));
      expect(
        routerOf(t).routerDelegate.currentConfiguration.uri.path,
        '/clinic/patients/pt_2',
      );
    });

    test('age and sex read the way the front desk says them', () {
      final now = DateTime(2026, 12, 8);
      expect(
        ageSex({'dateOfBirth': '1990-12-09', 'gender': 'female'}, now: now),
        '35 y · Female',
      );
      expect(
        ageSex({
          'dateOfBirth': '1980-01-01',
          'dateOfBirthEstimated': true,
          'gender': 'male',
        }, now: now),
        '~46 y · Male',
      );
      expect(ageSex({'dateOfBirth': '2026-09-01'}, now: now), '3 mo');
      expect(ageSex(const {}, now: now), '—');
    });
  });

  group('clinic layout', () {
    testWidgets('side panel groups, breadcrumb, header and footer', (t) async {
      await open(t, _Clinic().app(), '/clinic/patients');
      for (final g in ['FRONT DESK', 'PRACTICE SETUP', 'ADMINISTRATION']) {
        expect(find.text(g), findsOneWidget, reason: g);
      }
      // only sections the role may open
      expect(find.text('LABORATORY'), findsNothing);
      expect(find.text('Green Valley Clinic'), findsOneWidget);
      expect(find.text('Front desk'), findsOneWidget, reason: 'breadcrumb');
      expect(find.byKey(const Key('branch-selector')), findsOneWidget);
      expect(find.byKey(const Key('account-menu')), findsOneWidget);
      expect(find.textContaining('Avail404 (OPC) Private Limited'), findsOne);
      expect(find.text('DEV'), findsOneWidget);
    });

    testWidgets('only the page changes; the panel keeps its state', (t) async {
      await open(t, _Clinic().app(), '/clinic/patients');
      await _tap(t, find.byKey(const Key('nav-collapse')));
      expect(find.byTooltip('Expand navigation'), findsOneWidget);
      // collapsed: entries are icons with tooltips
      await _tap(t, find.bySemanticsLabel('Doctors'));
      expect(
        routerOf(t).routerDelegate.currentConfiguration.uri.path,
        '/clinic/doctors',
      );
      expect(
        find.byTooltip('Expand navigation'),
        findsOneWidget,
        reason: 'the frame was not rebuilt from scratch',
      );
      expect(find.text('Patient 1'), findsNothing);
    });

    testWidgets('sub-pages show where they belong', (t) async {
      await open(t, _Clinic().app(), '/clinic/patients/new');
      expect(find.text('New'), findsOneWidget);
      routerOf(t).go('/clinic/import/patients');
      await t.pumpAndSettle();
      expect(find.text('Import'), findsWidgets);
      final selected = t.widget<Semantics>(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  w.properties.label == 'Patients' &&
                  w.properties.button == true,
            )
            .first,
      );
      expect(selected.properties.selected, isTrue);
    });

    testWidgets('the account menu signs out', (t) async {
      await open(t, _Clinic().app(), '/clinic');
      await _tap(t, find.byKey(const Key('account-menu')));
      expect(find.text('Clinic profile'), findsOneWidget);
      await _tap(t, find.text('Sign out'));
      expect(find.text('Sign in'), findsWidgets);
    });

    testWidgets('phones get a drawer instead of the panel', (t) async {
      t.view.physicalSize = const Size(400, 860);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(_Clinic().app());
      await t.pumpAndSettle();
      routerOf(t).go('/clinic/patients');
      await t.pumpAndSettle();
      expect(find.text('FRONT DESK'), findsNothing);
      await _tap(t, find.byTooltip('Open navigation menu'));
      expect(find.text('FRONT DESK'), findsOneWidget);
      await _tap(t, find.bySemanticsLabel('Doctors'));
      expect(
        routerOf(t).routerDelegate.currentConfiguration.uri.path,
        '/clinic/doctors',
      );
      expect(find.byType(Drawer), findsNothing);
    });
  });
}
