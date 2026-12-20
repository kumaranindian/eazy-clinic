import 'dart:convert';
import 'dart:io';

import 'package:backend/features/platform/audit/audit_service.dart';
import 'package:backend/features/platform/plan_requests/plan_change_service.dart';
import 'package:backend/features/platform/plans/plan_service.dart';
import 'package:backend/features/platform/subscriptions/subscription_service.dart';
import 'package:common_models/common_models.dart';
import 'package:test/test.dart';

import '../../support/platform_fixtures.dart';
import '../../support/platform_http_fixtures.dart';

/// Date-range and combined filters on the platform plan, subscription and
/// audit-log lists, and the indexes they rely on.
void main() {
  late PlatformHarness h;
  setUp(() {
    h = PlatformHarness();
    h.user('root', role: PlatformRole.superAdmin);
    h.user('support', role: PlatformRole.platformSupportAdmin);
    h.user('owner1');
    h.user('owner2');
    h.user('owner3');
  });

  String q(Map<String, String> params) => Uri(queryParameters: params).query;

  /// One application per owner, each a distinct clinic (duplicates are 409).
  Future<String> apply(String owner) => h.apply(
    owner,
    body: applicationBody(
      name: 'Clinic of $owner',
      postalCode: '41100${owner.codeUnits.last % 10}',
    ),
  );

  Future<List<Map<String, Object?>>> rows(
    String path, {
    String uid = 'root',
  }) async {
    final r = await h.call('GET', path, uid: uid);
    final text = await r.readAsString();
    expect(r.statusCode, 200, reason: '$path $text');
    return ((jsonDecode(text) as Map)['data'] as List)
        .cast<Map<String, Object?>>();
  }

  Future<int> status(String path) async =>
      (await h.call('GET', path, uid: 'root')).statusCode;

  group('audit log', () {
    /// Three clinics approved on 1, 3 and 5 June; one suspended on 5 June.
    Future<List<String>> seed() async {
      final tenants = <String>[];
      for (final (i, owner) in ['owner1', 'owner2', 'owner3'].indexed) {
        h.clock.now = DateTime.utc(2026, 6, 1 + i * 2, 10);
        tenants.add(await h.approve(await apply(owner)));
      }
      await h.call(
        'POST',
        '/platform/tenants/${tenants.last}/suspend',
        uid: 'root',
        body: {'reason': 'Policy review'},
      );
      return tenants;
    }

    test('a date range keeps only entries inside [from, to)', () async {
      await seed();
      final list = await rows(
        '/platform/audit-logs?${q({'from': '2026-06-03', 'to': '2026-06-05'})}',
      );
      expect(list, isNotEmpty);
      for (final r in list) {
        final at = DateTime.parse(r['timestamp']! as String);
        expect(at.isBefore(DateTime.utc(2026, 6, 3)), isFalse);
        expect(at.isBefore(DateTime.utc(2026, 6, 5)), isTrue);
      }
      expect(list.map((r) => r['action']), contains('application.approved'));
    });

    test('a local-day range sent with an offset is honoured', () async {
      await seed();
      // 3 June IST: 2 Jun 18:30Z .. 3 Jun 18:30Z; approval was 3 Jun 10:00Z.
      final list = await rows(
        '/platform/audit-logs?${q({'from': '2026-06-03T00:00:00+05:30', 'to': '2026-06-04T00:00:00+05:30'})}',
      );
      expect(list, isNotEmpty);
      expect(
        list.every((r) => (r['timestamp']! as String).startsWith('2026-06-03')),
        isTrue,
      );
    });

    test('tenant, actor and action combine', () async {
      final tenants = await seed();
      final list = await rows(
        '/platform/audit-logs?${q({'tenantId': tenants.last, 'actorUid': 'root', 'action': 'tenant.suspended'})}',
      );
      expect(list, hasLength(1));
      expect(list.single['reason'], 'Policy review');

      final byCategory = await rows(
        '/platform/audit-logs?${q({'tenantId': tenants.first, 'targetType': 'tenant', 'from': '2026-06-01'})}',
      );
      expect(byCategory, isNotEmpty);
      expect(byCategory.every((r) => r['targetType'] == 'tenant'), isTrue);
      expect(byCategory.every((r) => r['tenantId'] == tenants.first), isTrue);
    });

    test('bad filters are refused with 400', () async {
      expect(
        await status(
          '/platform/audit-logs?action=tenant.created&targetType=tenant',
        ),
        400,
      );
      expect(await status('/platform/audit-logs?from=yesterday'), 400);
      expect(
        await status(
          '/platform/audit-logs?${q({'from': '2026-06-05', 'to': '2026-06-05'})}',
        ),
        400,
        reason: 'empty range',
      );
      expect(
        await status(
          '/platform/audit-logs?${q({'from': '2026-06-06', 'to': '2026-06-01'})}',
        ),
        400,
        reason: 'inverted range',
      );
    });

    test('date-filtered pages continue with the cursor', () async {
      await seed();
      final all = await rows(
        '/platform/audit-logs?${q({'from': '2026-06-01', 'limit': '100'})}',
      );
      final first = await h.call(
        'GET',
        '/platform/audit-logs?${q({'from': '2026-06-01', 'limit': '2'})}',
        uid: 'root',
      );
      final body = jsonDecode(await first.readAsString()) as Map;
      final cursor = ((body['meta'] as Map)['page'] as Map)['nextCursor'];
      expect(cursor, isA<String>());
      final second = await rows(
        '/platform/audit-logs?${q({'from': '2026-06-01', 'limit': '2', 'cursor': cursor as String})}',
      );
      expect(second.first['id'], all[2]['id']);
    });
  });

  group('subscriptions', () {
    test('rows carry the clinic name and the effective status', () async {
      final plan = await h.activePlan();
      await h.approve(await apply('owner1'), planId: plan);
      h.clock.now = h.clock.now.add(const Duration(days: 40));
      final list = await rows('/platform/subscriptions');
      expect(list.single['clinicName'], isNotNull);
      expect(list.single['status'], 'active');
      expect(list.single['effectiveStatus'], 'expired', reason: 'lapsed');
    });

    test('status and plan combine with a created-date range', () async {
      final starter = await h.activePlan();
      final pro = await h.activePlan(name: 'Pro');
      h.clock.now = DateTime.utc(2026, 6, 1, 10);
      await h.approve(await apply('owner1'), planId: starter);
      h.clock.now = DateTime.utc(2026, 6, 10, 10);
      await h.approve(await apply('owner2'), planId: starter, trial: true);
      await h.approve(await apply('owner3'), planId: pro);

      final active = await rows(
        '/platform/subscriptions?${q({'status': 'active', 'planId': starter})}',
      );
      expect(active, hasLength(1));
      final june10 = await rows(
        '/platform/subscriptions?${q({'from': '2026-06-05', 'to': '2026-06-11'})}',
      );
      expect(june10, hasLength(2));
      expect(
        june10.every((r) => r['planId'] != starter || r['status'] == 'trial'),
        isTrue,
      );
    });

    test(
      'dateField=ends sorts soonest first and filters on the end date',
      () async {
        final plan = await h.activePlan();
        await h.approve(await apply('owner1'), planId: plan); // ends 1 Jul
        await h.approve(
          await apply('owner2'),
          planId: plan,
          trial: true,
        ); // 15 Jun
        final list = await rows('/platform/subscriptions?dateField=ends');
        expect(list.first['status'], 'trial');
        final dueJuly = await rows(
          '/platform/subscriptions?${q({'dateField': 'ends', 'from': '2026-06-20', 'to': '2026-07-31'})}',
        );
        expect(dueJuly.single['status'], 'active');
        expect(await status('/platform/subscriptions?dateField=updated'), 400);
      },
    );

    test('one clinic\'s history filters and pages without an index', () async {
      final plan = await h.activePlan();
      final pro = await h.activePlan(name: 'Pro');
      final tid = await h.approve(await apply('owner1'), planId: plan);
      final sub = (await rows('/platform/subscriptions?tenantId=$tid')).single;
      await h.call(
        'PATCH',
        '/platform/subscriptions/${sub['subscriptionId']}',
        uid: 'root',
        body: {'planId': pro, 'reason': 'Upgrade'},
      );
      final history = await rows('/platform/subscriptions?tenantId=$tid');
      expect(history.length, greaterThanOrEqualTo(1));
      final onPro = await rows(
        '/platform/subscriptions?${q({'tenantId': tid, 'planId': pro})}',
      );
      expect(onPro.every((r) => r['planId'] == pro), isTrue);
      final first = await h.call(
        'GET',
        '/platform/subscriptions?${q({'tenantId': tid, 'limit': '1'})}',
        uid: 'root',
      );
      final meta =
          ((jsonDecode(await first.readAsString()) as Map)['meta']
                  as Map)['page']
              as Map;
      expect(meta['hasMore'], history.length > 1);
    });
  });

  group('plans', () {
    test('billing interval filter, subscriber counts and summary', () async {
      final monthly = await h.activePlan();
      final c = await h.call(
        'POST',
        '/platform/subscription-plans',
        uid: 'root',
        body: {
          'name': 'Annual',
          'billingInterval': 'yearly',
          'priceMinor': 999900,
          'currency': 'INR',
          'trialDays': 0,
          'limits': {
            'max_branches': null,
            'max_doctors': null,
            'max_staff': null,
            'max_patients': null,
          },
          'features': <String, Object?>{},
        },
      );
      expect(c.statusCode, 201);
      await h.approve(await apply('owner1'), planId: monthly);

      final yearly = await rows(
        '/platform/subscription-plans?billingInterval=yearly',
      );
      expect(yearly.single['name'], 'Annual');
      expect(yearly.single['liveSubscriptions'], 0);
      final active = await rows(
        '/platform/subscription-plans?${q({'status': 'active', 'billingInterval': 'monthly'})}',
      );
      expect(active.single['liveSubscriptions'], 1);
      expect(
        await status('/platform/subscription-plans?billingInterval=weekly'),
        400,
      );

      final s = await rows('/platform/subscription-plans?from=2030-01-01');
      expect(s, isEmpty);

      final summary =
          (jsonDecode(
                    await (await h.call(
                      'GET',
                      '/platform/subscription-plans/summary',
                      uid: 'support',
                    )).readAsString(),
                  )
                  as Map)['data']
              as Map;
      expect(summary, {
        'totalPlans': 2,
        'activePlans': 1,
        'inactivePlans': 1,
        'liveSubscriptions': 1,
      });
    });

    test('plan detail reports the live subscription count', () async {
      final plan = await h.activePlan();
      await h.approve(await apply('owner1'), planId: plan);
      final r = await h.call(
        'GET',
        '/platform/subscription-plans/$plan',
        uid: 'root',
      );
      expect(
        ((jsonDecode(await r.readAsString()) as Map)['data']
            as Map)['liveSubscriptions'],
        1,
      );
    });
  });

  test('every combined list filter has a composite index', () {
    final file = File('../firebase/firestore.indexes.json');
    final indexes =
        ((jsonDecode(file.readAsStringSync()) as Map)['indexes'] as List)
            .cast<Map<String, Object?>>();
    bool has(String coll, Set<String> eq, String field, String order) =>
        indexes.any((i) {
          if (i['collectionGroup'] != coll) return false;
          final f = (i['fields']! as List).cast<Map<String, Object?>>();
          return f.length == eq.length + 1 &&
              f
                  .take(eq.length)
                  .map((x) => x['fieldPath'])
                  .toSet()
                  .containsAll(eq) &&
              f.last['fieldPath'] == field &&
              f.last['order'] == order;
        });
    for (final s in AuditService.indexedFilterSets) {
      expect(
        has(AuditService.collection, s, 'timestamp', 'DESCENDING'),
        isTrue,
        reason: 'audit $s',
      );
    }
    for (final s in SubscriptionService.indexedFilterSets) {
      expect(
        has(SubscriptionService.collection, s, 'createdAt', 'DESCENDING'),
        isTrue,
        reason: 'subscriptions $s by createdAt',
      );
      expect(
        has(SubscriptionService.collection, s, 'endDate', 'ASCENDING'),
        isTrue,
        reason: 'subscriptions $s by endDate',
      );
    }
    for (final s in PlanChangeService.indexedFilterSets) {
      expect(
        has(PlanChangeService.collection, s, 'createdAt', 'DESCENDING'),
        isTrue,
        reason: 'plan change requests $s',
      );
    }
    for (final s in PlanService.indexedFilterSets) {
      expect(
        has(PlanService.collection, s, 'createdAt', 'DESCENDING'),
        isTrue,
        reason: 'plans $s',
      );
    }
  });
}
