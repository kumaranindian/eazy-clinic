import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp, routerOf;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

/// Every side-panel entry of a member who may open everything.
final _allPermissions = [
  ClinicPermission.clinicView,
  ClinicPermission.clinicUpdate,
  ClinicPermission.patientsView,
  ClinicPermission.appointmentsView,
  ClinicPermission.queueView,
  ClinicPermission.labDashboardView,
  ClinicPermission.labOrdersView,
  ClinicPermission.labTestsView,
  ClinicPermission.labExternalManage,
  ClinicPermission.billingView,
  ClinicPermission.paymentView,
  ClinicPermission.expenseView,
  ClinicPermission.financeReportsView,
  ClinicPermission.reportsView,
  ClinicPermission.doctorsView,
  ClinicPermission.staffView,
  ClinicPermission.staffInvite,
  ClinicPermission.availabilityView,
  ClinicPermission.appointmentTypesView,
  ClinicPermission.branchesView,
  ClinicPermission.rolesView,
  ClinicPermission.complianceView,
  ClinicPermission.notificationsManage,
];

const _englishNav = [
  'Overview', 'Patients', 'Appointments', 'Queue', 'Laboratory', //
  'Lab orders', 'Lab tests', 'External labs', 'Invoices', 'Payments',
  'Refunds', 'Expenses', 'Finance', 'Finance reports', 'Reports',
  'Notifications', 'Doctors', 'Staff', 'Invitations', 'Availability',
  'Appointment types', 'Services & charges', 'Branches', 'Clinic settings',
  'Roles & access', 'Compliance', 'Notification admin',
];

const _englishSections = [
  'FRONT DESK', 'LABORATORY', 'BILLING & FINANCE', 'INSIGHTS', //
  'PRACTICE SETUP', 'ADMINISTRATION',
];

Widget _app() => buildApp(
  repo: FakeRepo()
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
          ],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': _allPermissions,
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
    ..on('list', (a, n) => listOf([])),
  session: sessionWith(
    memberships: [
      const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
    ],
  ),
);

Finder _inPanel(Finder f) => find.descendant(
  of: find.byKey(const PageStorageKey<String>('ec-side-panel')),
  matching: f,
);

Future<void> _choose(WidgetTester t, String language) async {
  ProviderScope.containerOf(
    t.element(find.byType(MaterialApp)),
  ).read(localePreferenceProvider.notifier).choose(language);
  await t.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await RegionalDisplay.ensureInitialized();
  });
  setUp(RegionalDisplay.reset);

  testWidgets('English side panel lists every entry (baseline)', (t) async {
    await open(t, _app(), '/clinic/patients');
    for (final label in _englishNav) {
      expect(_inPanel(find.text(label)), findsOneWidget, reason: label);
    }
    for (final s in _englishSections) {
      expect(_inPanel(find.text(s)), findsOneWidget, reason: s);
    }
  });

  for (final language in ['ta', 'hi', 'ar']) {
    testWidgets('$language: no English left in the side panel, breadcrumb '
        'and footer', (t) async {
      await open(t, _app(), '/clinic/patients/new');
      await _choose(t, language);
      final l10n = lookupAppLocalizations(Locale(language));

      for (final label in _englishNav) {
        expect(_inPanel(find.text(label)), findsNothing, reason: label);
      }
      for (final s in _englishSections) {
        expect(_inPanel(find.text(s)), findsNothing, reason: s);
      }
      // Breadcrumb: section › entry › sub-page, all translated.
      expect(find.text(l10n.navSectionFrontDesk), findsWidgets);
      expect(find.text(l10n.crumbNew), findsWidgets);
      expect(find.text('New'), findsNothing);
      // Footer: translated sentence, legal name and brand kept in Latin.
      expect(find.textContaining('Avail404 (OPC) Private Limited'), findsOne);
      expect(find.textContaining('EazyClinic'), findsWidgets);
      expect(find.textContaining('All rights reserved'), findsNothing);
      expect(find.textContaining('You Care. We Manage.'), findsNothing);
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('Arabic mirrors the frame and keeps navigation working', (
    t,
  ) async {
    await open(t, _app(), '/clinic/patients');
    await _choose(t, 'ar');
    final ar = lookupAppLocalizations(const Locale('ar'));
    final entry = _inPanel(find.text(ar.navDoctors));
    expect(entry, findsOneWidget);
    expect(Directionality.of(t.element(entry)), TextDirection.rtl);
    // The side panel sits on the right in a right-to-left layout.
    final panel = t.getRect(
      find.byKey(const PageStorageKey<String>('ec-side-panel')),
    );
    final screen = t.view.physicalSize / t.view.devicePixelRatio;
    expect(panel.center.dx, greaterThan(screen.width / 2));

    await t.tap(entry);
    await t.pumpAndSettle();
    expect(
      routerOf(t).routerDelegate.currentConfiguration.uri.path,
      '/clinic/doctors',
    );
    expect(t.takeException(), isNull);
  });
}
