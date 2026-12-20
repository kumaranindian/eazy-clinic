import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart' show ApiFailure;
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'compliance_test.dart' show clinicApp, platformApp;
import 'control_plane_test.dart' show open;
import 'support/fake_repo.dart';

/// ADR 119: the clinic's Plan page and the platform's plan change requests.

Map<String, Object?> _plan(
  String id,
  String name,
  int price, {
  String direction = 'upgrade',
  bool current = false,
  List<String> exceeds = const [],
  List<String> loses = const [],
}) => {
  'planId': id,
  'name': name,
  'billingInterval': 'monthly',
  'priceMinor': price,
  'currency': 'INR',
  'description': '$name plan',
  'limits': {'max_branches': 3, 'max_doctors': 10, 'max_staff': 10},
  'features': {'appointments': true, 'billing': true},
  'isCurrent': current,
  'direction': current ? 'change' : direction,
  'exceedsLimits': exceeds,
  'losesFeatures': loses,
};

Map<String, Object?> planOverview({
  Map<String, Object?>? open,
  String accessLevel = 'full',
  List<Map<String, Object?>> requests = const [],
}) => {
  'tenantStatus': 'active',
  'accessLevel': accessLevel,
  'reason': accessLevel == 'full' ? null : 'subscription_expired',
  'current': {
    'planId': 'plan_starter',
    'name': 'Starter',
    'billingInterval': 'monthly',
    'priceMinor': 99900,
    'currency': 'INR',
    'status': accessLevel == 'full' ? 'active' : 'expired',
    'endDate': '2026-07-01T00:00:00Z',
  },
  'features': {'appointments': true, 'billing': true},
  'limits': {'max_branches': 3, 'max_doctors': 5},
  'usage': {'max_branches': 2, 'max_doctors': 1},
  'plans': [
    _plan(
      'plan_solo',
      'Solo',
      49900,
      direction: 'downgrade',
      exceeds: ['max_branches'],
      loses: ['billing'],
    ),
    _plan('plan_starter', 'Starter', 99900, current: true),
    _plan('plan_growth', 'Growth', 199900),
  ],
  'openRequest': open,
  'requests': requests,
};

Map<String, Object?> _request({String status = 'pending'}) => {
  'requestId': 'pcr_1',
  'tenantId': 'ten_1',
  'clinicName': 'Green Valley Clinic',
  'status': status,
  'direction': 'upgrade',
  'from': {'planId': 'plan_starter', 'name': 'Starter'},
  'to': {
    'planId': 'plan_growth',
    'name': 'Growth',
    'billingInterval': 'monthly',
    'priceMinor': 199900,
    'currency': 'INR',
  },
  'note': 'Two more doctors',
  'requestedByName': 'Asha Owner',
  'requestedByEmail': 'asha@example.test',
  'createdAt': '2026-06-01T10:00:00Z',
  'decisionNote': status == 'rejected' ? 'Close a branch first' : null,
};

FakeRepo _clinicRepo(
  Map<String, Object?> plan, {
  List<String> perms = const ['clinic.view', 'plan.manage'],
  bool blocked = false,
}) {
  final r = FakeRepo();
  r.on(
    'entitlements',
    (a, n) => blocked
        ? entitlementsJson(level: 'blocked', reason: 'subscription_expired')
        : entitlementsJson(),
  );
  r.on('getMap', (a, n) {
    final path = a[0]! as String;
    if (path == '/clinics/current/plan') return plan;
    if (path.startsWith('/members/current/permissions')) {
      if (blocked) {
        throw const ApiFailure(
          code: ApiErrorCode.forbidden,
          message: 'Your clinic account is restricted (subscription_expired).',
        );
      }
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
    return ownerAccess(path);
  });
  r.on('sendMap', (a, n) => <String, Object?>{'status': 'pending'});
  return r;
}

Future<void> _tapText(WidgetTester t, String text) async {
  await t.ensureVisible(find.text(text).last);
  await t.tap(find.text(text).last);
  await t.pumpAndSettle();
}

void main() {
  group('clinic Plan page', () {
    testWidgets('shows the plan, usage and the plans to move to', (t) async {
      await open(t, clinicApp(_clinicRepo(planOverview())), '/clinic/plan');
      expect(find.text('Current plan'), findsOneWidget);
      expect(find.text('Starter'), findsWidgets);
      expect(find.byKey(const Key('plan-card-plan_growth')), findsOneWidget);
      expect(find.byKey(const Key('plan-card-plan_starter')), findsNothing);
      expect(find.text('Request upgrade'), findsOneWidget);
      expect(find.text('Request downgrade'), findsOneWidget);
      expect(
        find.textContaining('You already use more than this plan allows'),
        findsOneWidget,
      );
      expect(find.textContaining('Not included in this plan'), findsOneWidget);
      expect(find.text('No plan change requests yet.'), findsOneWidget);
      // side panel entry for plan.manage
      expect(find.text('Plan'), findsWidgets);
    });

    testWidgets('requesting an upgrade sends the plan and the note', (t) async {
      final repo = _clinicRepo(planOverview());
      await open(t, clinicApp(repo), '/clinic/plan');
      await _tapText(t, 'Request upgrade');
      expect(find.text('Request an upgrade'), findsOneWidget);
      expect(find.textContaining('from Starter to Growth'), findsOneWidget);
      expect(
        find.textContaining('does not renew or pay for your subscription'),
        findsOneWidget,
      );
      await t.enterText(find.byType(TextFormField).last, 'Two more doctors');
      await _tapText(t, 'Send request');
      final i = repo.calls.lastIndexOf('sendMap');
      expect(repo.callArgs[i], [
        'POST',
        '/clinics/current/plan-change-requests',
        {'planId': 'plan_growth', 'note': 'Two more doctors'},
      ]);
      expect(find.text('Request sent to the EazyClinic team'), findsOneWidget);
    });

    testWidgets('a waiting request can be withdrawn; no second request', (
      t,
    ) async {
      final repo = _clinicRepo(
        planOverview(open: _request(), requests: [_request()]),
      );
      await open(t, clinicApp(repo), '/clinic/plan');
      expect(find.byKey(const Key('plan-open-request')), findsOneWidget);
      expect(find.textContaining('move to Growth was sent'), findsOneWidget);
      // one waiting request at a time: the request buttons are off
      final buttons = t.widgetList<EcPrimaryButton>(
        find.byType(EcPrimaryButton),
      );
      expect(buttons, isNotEmpty);
      expect(buttons.every((b) => b.onPressed == null), isTrue);
      await _tapText(t, 'Withdraw request');
      await _tapText(t, 'Withdraw request');
      final i = repo.calls.lastIndexOf('sendMap');
      expect(repo.callArgs[i], [
        'POST',
        '/clinics/current/plan-change-requests/pcr_1/cancel',
        null,
      ]);
    });

    testWidgets('a rejected request shows the platform team note', (t) async {
      await open(
        t,
        clinicApp(
          _clinicRepo(planOverview(requests: [_request(status: 'rejected')])),
        ),
        '/clinic/plan',
      );
      expect(find.text('Starter → Growth'), findsOneWidget);
      expect(
        find.textContaining(
          'Note from the EazyClinic team: Close a branch first',
        ),
        findsOneWidget,
      );
    });

    testWidgets('roles without plan.manage have no Plan entry', (t) async {
      await open(
        t,
        clinicApp(_clinicRepo(planOverview(), perms: const ['clinic.view'])),
        '/clinic/settings',
      );
      expect(find.text('Plan'), findsNothing);
    });

    testWidgets(
      'a clinic whose subscription lapsed can still open its plan page',
      (t) async {
        final repo = _clinicRepo(
          planOverview(accessLevel: 'blocked'),
          blocked: true,
        );
        await open(t, clinicApp(repo), '/clinic');
        expect(find.byKey(const Key('home-view-plans')), findsOneWidget);
        await t.tap(find.byKey(const Key('home-view-plans')));
        await t.pumpAndSettle();
        expect(
          find.textContaining('You can still ask for another plan here'),
          findsOneWidget,
        );
        expect(find.text('Request upgrade'), findsOneWidget);
      },
    );
  });

  group('platform plan requests', () {
    FakeRepo repo({String status = 'pending'}) {
      final r = FakeRepo();
      r.on('dashboard', (a, n) => dashboardJson());
      r.on('list', (a, n) => listOf([_request(status: status)]));
      r.on('getMap', (a, n) {
        final path = a[0]! as String;
        if (path == '/platform/plan-change-requests/pcr_1') {
          return {
            ..._request(status: status),
            'currentNow': {
              'planId': 'plan_starter',
              'name': 'Starter',
              'billingInterval': 'monthly',
              'priceMinor': 99900,
              'currency': 'INR',
              'status': 'active',
            },
            'usageNow': {'max_branches': 4, 'max_doctors': 2},
            'targetPlan': {
              'planId': 'plan_growth',
              'name': 'Growth',
              'status': 'active',
              'limits': {'max_branches': 3, 'max_doctors': 10},
              'features': {'appointments': true},
            },
            'exceedsLimitsNow': ['max_branches'],
            'losesFeatures': <String>[],
          };
        }
        return <String, Object?>{};
      });
      r.on('sendMap', (a, n) => {..._request(status: 'approved')});
      return r;
    }

    testWidgets('the list shows who asked for what', (t) async {
      await open(t, platformApp(repo()), '/platform/plan-requests');
      expect(find.text('Plan change requests'), findsOneWidget);
      expect(find.text('Green Valley Clinic'), findsWidgets);
      expect(find.text('Starter → Growth'), findsOneWidget);
      expect(find.text('Asha Owner'), findsOneWidget);
      expect(find.text('Plan requests'), findsWidgets); // side panel
    });

    testWidgets('approve with an optional note', (t) async {
      final r = repo();
      await open(t, platformApp(r), '/platform/plan-requests/pcr_1');
      expect(
        find.textContaining('uses more than the requested plan allows'),
        findsOneWidget,
      );
      expect(find.text('Two more doctors'), findsOneWidget);
      await _tapText(t, 'Approve');
      expect(find.text('Approve plan change'), findsOneWidget);
      await t.enterText(find.byType(TextFormField).last, 'Invoice sent');
      await t.tap(find.widgetWithText(FilledButton, 'Approve').last);
      await t.pumpAndSettle();
      final i = r.calls.lastIndexOf('sendMap');
      expect(r.callArgs[i], [
        'POST',
        '/platform/plan-change-requests/pcr_1/approve',
        {'note': 'Invoice sent'},
      ]);
    });

    testWidgets('reject needs a reason', (t) async {
      final r = repo();
      await open(t, platformApp(r), '/platform/plan-requests/pcr_1');
      await _tapText(t, 'Reject');
      await t.tap(find.widgetWithText(FilledButton, 'Reject').last);
      await t.pumpAndSettle();
      expect(r.calls, isNot(contains('sendMap')));
      await t.enterText(
        find.byType(TextFormField).last,
        'Close a branch first',
      );
      await t.tap(find.widgetWithText(FilledButton, 'Reject').last);
      await t.pumpAndSettle();
      final i = r.calls.lastIndexOf('sendMap');
      expect(r.callArgs[i], [
        'POST',
        '/platform/plan-change-requests/pcr_1/reject',
        {'reason': 'Close a branch first'},
      ]);
    });

    testWidgets('support admins see requests but cannot decide', (t) async {
      await open(
        t,
        platformApp(repo(), role: PlatformRole.platformSupportAdmin),
        '/platform/plan-requests/pcr_1',
      );
      expect(find.text('Growth'), findsWidgets);
      expect(find.text('Approve'), findsNothing);
      expect(find.text('Reject'), findsNothing);
    });
  });
}
