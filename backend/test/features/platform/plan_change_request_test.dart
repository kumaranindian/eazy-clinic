import 'package:backend/features/platform/plan_requests/plan_change_service.dart';
import 'package:common_models/common_models.dart';
import 'package:test/test.dart';

import '../../support/patient_fixtures.dart';
import '../../support/platform_fixtures.dart';
import '../../support/platform_http_fixtures.dart';

/// ADR 119: a clinic asks the platform team for another plan; only a
/// platform administrator changes it.
void main() {
  late PlatformHarness h;
  late String tid;
  late String growth;
  late String solo;

  Future<String> plan(String name, int price, {int? branches = 3}) async {
    final c = await h.okData(
      h.call(
        'POST',
        '/platform/subscription-plans',
        uid: 'root',
        body: planBody(
          name: name,
          price: price,
          limits: {
            'max_branches': branches,
            'max_doctors': 10,
            'max_staff': 10,
            'max_patients': null,
          },
        ),
      ),
      status: 201,
    );
    final id = c['planId']! as String;
    await h.okData(
      h.call('POST', '/platform/subscription-plans/$id/activate', uid: 'root'),
    );
    return id;
  }

  Future<Map<String, Object?>> page([String uid = 'own']) =>
      h.okData(h.call('GET', '/clinics/current/plan', uid: uid));

  Future<Map<String, Object?>> ask(String planId, {String? note}) => h.okData(
    h.call(
      'POST',
      '/clinics/current/plan-change-requests',
      uid: 'own',
      body: {'planId': planId, 'note': ?note},
    ),
    status: 201,
  );

  setUp(() async {
    h = PlatformHarness();
    h.user('root', role: PlatformRole.superAdmin);
    h.user('support', role: PlatformRole.platformSupportAdmin);
    tid = await h.createClinic('own'); // monthly, 99 900
    growth = await plan('Growth', 199900);
    solo = await plan('Solo', 49900, branches: 0);
    await h.newBranch('own');
  });

  test('the plan page shows the current plan, usage and the choices', () async {
    final p = await page();
    final current = p['current']! as Map;
    expect(current['name'], 'Plan Green Valley Clinic');
    expect(p['openRequest'], isNull);
    final plans = {
      for (final x in (p['plans']! as List).cast<Map<String, Object?>>())
        x['name']: x,
    };
    expect(plans['Growth']!['direction'], 'upgrade');
    expect(plans['Solo']!['direction'], 'downgrade');
    expect(plans['Plan Green Valley Clinic']!['isCurrent'], isTrue);
    // the clinic already has a branch, Solo allows none
    expect(plans['Solo']!['exceedsLimits'], contains(LimitKey.maxBranches));
    expect(plans['Growth']!['exceedsLimits'], isEmpty);
    expect((p['usage']! as Map)[LimitKey.maxBranches], greaterThan(0));
  });

  test(
    'an upgrade request waits for the platform; only one at a time',
    () async {
      final r = await ask(growth, note: 'We are hiring two doctors');
      expect(r['status'], 'pending');
      expect(r['direction'], 'upgrade');
      expect((r['to']! as Map)['planId'], growth);
      expect(r['requestedByName'], 'User own');

      // nothing changed yet
      final ent = await h.okData(
        h.call('GET', '/tenants/current/entitlements', uid: 'own'),
      );
      expect((ent['subscription']! as Map)['planName'], isNot('Growth'));

      final again = await h.call(
        'POST',
        '/clinics/current/plan-change-requests',
        uid: 'own',
        body: {'planId': solo},
      );
      expect(again.statusCode, 409);

      final p = await page();
      expect((p['openRequest']! as Map)['requestId'], r['requestId']);

      final list = await h.list(
        await h.call(
          'GET',
          '/platform/plan-change-requests?status=pending',
          uid: 'support',
        ),
      );
      expect(list, hasLength(1));
      final dash = await h.okData(
        h.call('GET', '/platform/dashboard', uid: 'root'),
      );
      expect((dash['planChangeRequests']! as Map)['pending'], 1);
    },
  );

  test('approval moves the clinic to the plan, closes the request, tells the '
      'requester and is audited', () async {
    final r = await ask(growth);
    final id = r['requestId']! as String;
    final d = await h.okData(
      h.call(
        'POST',
        '/platform/plan-change-requests/$id/approve',
        uid: 'root',
        body: {'note': 'Invoice sent'},
      ),
    );
    expect(d['status'], 'approved');
    expect(d['decisionNote'], 'Invoice sent');
    expect(d['resultSubscriptionId'], isNotNull);

    final ent = await h.okData(
      h.call('GET', '/tenants/current/entitlements', uid: 'own'),
    );
    expect((ent['subscription']! as Map)['planName'], 'Growth');
    expect(h.store.docs['tenants/$tid']!['planChangeRequestId'], isNull);

    final p = await page();
    expect(p['openRequest'], isNull);
    expect((p['current']! as Map)['planId'], growth);
    expect(((p['requests']! as List).first as Map)['status'], 'approved');

    final notes = h
        .docsOf('notifications')
        .where(
          (n) =>
              n['recipientUid'] == 'own' &&
              n['category'] == 'plan_change_decided',
        );
    expect(notes.single['title'], 'Plan change approved');
    expect('${notes.single['body']}', isNot(contains('1999')));

    final actions = [
      for (final a in h.docsOf('platform_audit_logs'))
        if (a['tenantId'] == tid) a['action'],
    ];
    expect(
      actions,
      containsAll([
        'plan_change.requested',
        'subscription.plan_changed',
        'plan_change.approved',
      ]),
    );

    // decided requests cannot be decided again
    final twice = await h.call(
      'POST',
      '/platform/plan-change-requests/$id/reject',
      uid: 'root',
      body: {'reason': 'Changed our mind'},
    );
    expect(twice.statusCode, 409);
  });

  test(
    'rejection needs a reason, the clinic sees it and may ask again',
    () async {
      final r = await ask(solo);
      expect(r['direction'], 'downgrade');
      expect(r['exceedsLimits'], contains(LimitKey.maxBranches));
      final id = r['requestId']! as String;
      final noReason = await h.call(
        'POST',
        '/platform/plan-change-requests/$id/reject',
        uid: 'root',
        body: {},
      );
      expect(noReason.statusCode, 422);
      await h.okData(
        h.call(
          'POST',
          '/platform/plan-change-requests/$id/reject',
          uid: 'root',
          body: {'reason': 'Close the extra branch first'},
        ),
      );
      final p = await page();
      final last = (p['requests']! as List).first as Map;
      expect(last['status'], 'rejected');
      expect(last['decisionNote'], 'Close the extra branch first');
      final notes = h
          .docsOf('notifications')
          .where(
            (n) =>
                n['recipientUid'] == 'own' &&
                n['category'] == 'plan_change_decided',
          );
      expect(notes.single['title'], 'Plan change not approved');
      await ask(growth); // a new request is allowed
    },
  );

  test('the clinic withdraws its own request; other clinics cannot', () async {
    final r = await ask(growth);
    final id = r['requestId']! as String;
    await h.createClinic('other', name: 'Hill Clinic', pin: '411002');
    final foreign = await h.call(
      'POST',
      '/clinics/current/plan-change-requests/$id/cancel',
      uid: 'other',
    );
    expect(foreign.statusCode, 404);
    final otherPage = await page('other');
    expect(otherPage['openRequest'], isNull);
    expect(otherPage['requests'], isEmpty);

    final c = await h.okData(
      h.call(
        'POST',
        '/clinics/current/plan-change-requests/$id/cancel',
        uid: 'own',
      ),
    );
    expect(c['status'], 'cancelled');
    final approve = await h.call(
      'POST',
      '/platform/plan-change-requests/$id/approve',
      uid: 'root',
    );
    expect(approve.statusCode, 409);
    expect(h.store.docs['tenants/$tid']!['planChangeRequestId'], isNull);
  });

  test('owner and clinic admin may ask; other roles may not', () async {
    h.member('adm', tid, 'clinic_admin');
    h.member('rec', tid, 'receptionist');
    h.member('acc', tid, 'accountant');
    expect(
      (await h.call('GET', '/clinics/current/plan', uid: 'adm')).statusCode,
      200,
    );
    for (final uid in ['rec', 'acc']) {
      expect(
        (await h.call('GET', '/clinics/current/plan', uid: uid)).statusCode,
        403,
      );
      expect(
        (await h.call(
          'POST',
          '/clinics/current/plan-change-requests',
          uid: uid,
          body: {'planId': growth},
        )).statusCode,
        403,
      );
    }
    expect(
      ClinicRolePolicy.permissionsFor(ClinicRole.clinicAdmin),
      contains(ClinicPermission.planManage),
    );
  });

  test('support admins can read requests but not decide them', () async {
    final id = (await ask(growth))['requestId']! as String;
    expect(
      (await h.call(
        'GET',
        '/platform/plan-change-requests/$id',
        uid: 'support',
      )).statusCode,
      200,
    );
    expect(
      (await h.call(
        'POST',
        '/platform/plan-change-requests/$id/approve',
        uid: 'support',
      )).statusCode,
      403,
    );
    // a clinic owner has no platform access at all
    expect(
      (await h.call(
        'GET',
        '/platform/plan-change-requests',
        uid: 'own',
      )).statusCode,
      403,
    );
  });

  test(
    'bad requests: same plan, unknown or inactive plan, extra fields',
    () async {
      final current = ((await page())['current']! as Map)['planId']! as String;
      Future<int> post(Map<String, Object?> body) => h.status(
        'POST',
        '/clinics/current/plan-change-requests',
        uid: 'own',
        body: body,
      );
      expect(await post({'planId': current}), 409);
      expect(await post({'planId': 'plan_doesnotexist'}), 404);
      await h.okData(
        h.call(
          'POST',
          '/platform/subscription-plans/$solo/deactivate',
          uid: 'root',
        ),
      );
      expect(await post({'planId': solo}), 404);
      expect(await post({'planId': growth, 'priceMinor': 1}), 422);
      expect(await post({}), 422);
    },
  );

  test('a lapsed subscription can still see the plan and ask; a suspended '
      'clinic cannot', () async {
    h.clock.now = h.clock.now.add(const Duration(days: 400));
    expect(await h.status('GET', '/clinics/current/settings', uid: 'own'), 403);
    final p = await page();
    expect(p['accessLevel'], 'blocked');
    expect((p['current']! as Map)['status'], 'expired');
    final r = await ask(growth);
    // approving keeps the subscription's dates: renewal is separate
    await h.okData(
      h.call(
        'POST',
        '/platform/plan-change-requests/${r['requestId']}/approve',
        uid: 'root',
      ),
    );

    await h.okData(
      h.call(
        'POST',
        '/platform/tenants/$tid/suspend',
        uid: 'root',
        body: {'reason': 'Non-payment'},
      ),
    );
    expect(await h.status('GET', '/clinics/current/plan', uid: 'own'), 403);
  });

  test(
    'approve is safe to repeat after the plan was already applied',
    () async {
      final id = (await ask(growth))['requestId']! as String;
      final subId = h.store.docs['tenants/$tid']!['subscriptionId']! as String;
      // an administrator changed the plan by hand before approving
      await h.okData(
        h.call(
          'PATCH',
          '/platform/subscriptions/$subId',
          uid: 'root',
          body: {'planId': growth, 'reason': 'Done by phone'},
        ),
      );
      final d = await h.okData(
        h.call(
          'POST',
          '/platform/plan-change-requests/$id/approve',
          uid: 'root',
        ),
      );
      expect(d['status'], 'approved');
      expect(
        d['resultSubscriptionId'],
        h.store.docs['tenants/$tid']!['subscriptionId'],
      );
    },
  );

  test('upgrade or downgrade compares the monthly price', () {
    Map<String, Object?> p(int price, String interval) => {
      'priceMinor': price,
      'billingInterval': interval,
    };
    expect(
      PlanChangeService.direction(p(100000, 'monthly'), p(1100000, 'yearly')),
      'downgrade',
    );
    expect(
      PlanChangeService.direction(p(100000, 'monthly'), p(1300000, 'yearly')),
      'upgrade',
    );
    expect(
      PlanChangeService.direction(p(100000, 'monthly'), p(100000, 'monthly')),
      'change',
    );
    expect(PlanChangeService.direction(null, p(1, 'monthly')), 'change');
  });
}
