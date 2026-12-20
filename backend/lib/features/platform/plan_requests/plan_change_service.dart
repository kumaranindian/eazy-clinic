import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';

import '../../../core/data/document_store.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/ids.dart';
import '../audit/audit_service.dart';
import '../common/paging.dart';
import '../entitlements/entitlement_service.dart';
import '../plans/plan_service.dart';
import '../subscriptions/subscription_logic.dart';
import '../subscriptions/subscription_service.dart';

/// Status of a plan change request.
abstract final class PlanChangeStatus {
  static const String pending = 'pending';
  static const String approved = 'approved';
  static const String rejected = 'rejected';
  static const String cancelled = 'cancelled';
  static const List<String> all = [pending, approved, rejected, cancelled];
}

/// A clinic asks the platform team to move it to another plan (ADR 119).
///
/// The clinic never changes its own plan: it files a request, and a platform
/// administrator with `platform.subscriptions.manage` approves it (which runs
/// the normal audited [SubscriptionService.changePlan]) or rejects it with a
/// reason. A clinic has at most one waiting request; the pointer
/// `tenants/{id}.planChangeRequestId` is read and written in the same
/// transaction as the request, so two requests can never both be waiting.
class PlanChangeService {
  PlanChangeService(
    this._store,
    this._audit,
    this._subscriptions,
    this._entitlements, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DocumentStore _store;
  final AuditService _audit;
  final SubscriptionService _subscriptions;
  final EntitlementService _entitlements;
  final DateTime Function() _clock;

  /// Told after a request is approved or rejected (the clinic module turns it
  /// into an in-app notification for the person who asked). Best effort.
  Future<void> Function(Map<String, Object?> request)? onDecided;

  static const String collection = 'plan_change_requests';

  /// Filter combinations the platform list supports, each ordered by
  /// `createdAt` descending (firebase/firestore.indexes.json; a test checks).
  static const List<Set<String>> indexedFilterSets = [
    {'status'},
    {'tenantId'},
    {'status', 'tenantId'},
  ];

  DateTime get _now => _clock().toUtc();

  ApiException _notFound() =>
      const ApiException.notFound('Plan change request not found.');

  // ------------------------------------------------------------ comparisons

  /// Monthly equivalent price, so a yearly and a monthly plan compare.
  static double monthlyPrice(Map<String, Object?> p) {
    final price = (p['priceMinor'] as num?)?.toDouble() ?? 0;
    return p['billingInterval'] == BillingInterval.yearly.wireName
        ? price / 12
        : price;
  }

  /// `upgrade` when the target costs more per month, `downgrade` when it
  /// costs less, `change` otherwise (or when there is no current plan).
  static String direction(
    Map<String, Object?>? current,
    Map<String, Object?> target,
  ) {
    if (current == null) return 'change';
    final a = monthlyPrice(current), b = monthlyPrice(target);
    if (b > a) return 'upgrade';
    if (b < a) return 'downgrade';
    return 'change';
  }

  /// Limits the clinic already uses beyond what [target] allows.
  static List<String> exceededLimits(
    Map<String, int> usage,
    Map<String, Object?> target,
  ) {
    final limits = (target['limits'] as Map?) ?? const {};
    return [
      for (final k in LimitKey.all)
        if (limits[k] is int && (usage[k] ?? 0) > (limits[k] as int)) k,
    ];
  }

  /// Features the clinic has today that [target] does not include.
  static List<String> lostFeatures(
    Map<String, bool> current,
    Map<String, Object?> target,
  ) {
    final features = (target['features'] as Map?) ?? const {};
    return [
      for (final k in FeatureKey.all)
        if (current[k] == true && features[k] != true) k,
    ];
  }

  static Map<String, Object?> _planSummary(Map<String, Object?> p) => {
    'planId': p['planId'],
    'name': p['name'],
    'version': p['version'] ?? p['planVersion'],
    'billingInterval': p['billingInterval'],
    'priceMinor': p['priceMinor'],
    'currency': p['currency'],
  };

  Future<Map<String, Object?>?> _currentSubscription(
    Map<String, Object?> tenant,
  ) async {
    final subId = tenant['subscriptionId'] as String?;
    return subId == null
        ? null
        : _store.get('${SubscriptionService.collection}/$subId');
  }

  Future<List<Map<String, Object?>>> _activePlans() async {
    final rows = await _store.query(
      DocQuery(
        PlanService.collection,
        filters: [
          QueryFilter('status', FilterOp.eq, PlanStatus.active.wireName),
        ],
        orderBy: const OrderBy('createdAt', descending: true),
        limit: 100,
      ),
    );
    final plans = [for (final r in rows) r.data];
    plans.sort((a, b) => monthlyPrice(a).compareTo(monthlyPrice(b)));
    return plans;
  }

  // ----------------------------------------------------------- clinic side

  /// Everything the clinic's Plan page shows: the current plan and usage, the
  /// active plans to choose from (with what each would change), the waiting
  /// request and the recent ones.
  Future<Map<String, Object?>> overview(String tenantId) async {
    final ent = await _entitlements.forTenant(tenantId);
    final tenant = (await _store.get('tenants/$tenantId'))!;
    final sub = await _currentSubscription(tenant);
    final usage = await _entitlements.usage(tenantId, ent.limits);
    final live =
        sub != null &&
        effectiveSubscriptionStatus(sub, _now) != SubscriptionStatus.cancelled;
    final current = live ? sub : null;
    final plans = await _activePlans();
    final recent = await _store.query(
      DocQuery(
        collection,
        filters: [QueryFilter('tenantId', FilterOp.eq, tenantId)],
        orderBy: const OrderBy('createdAt', descending: true),
        limit: 10,
      ),
    );
    final openId = tenant['planChangeRequestId'] as String?;
    Map<String, Object?>? open;
    for (final r in recent) {
      if (r.id == openId) open = present(r.data);
    }
    if (openId != null && open == null) {
      final doc = await _store.get('$collection/$openId');
      if (doc != null) open = present(doc);
    }
    return {
      'tenantStatus': ent.tenantStatus.wireName,
      'accessLevel': ent.accessLevel.wireName,
      'reason': ent.reason,
      'current': current == null
          ? null
          : {
              ..._planSummary(current),
              'subscriptionId': current['subscriptionId'],
              'status': effectiveSubscriptionStatus(current, _now).wireName,
              'startDate': current['startDate'],
              'endDate': current['endDate'],
              'trialEndDate': current['trialEndDate'],
            },
      'features': ent.features,
      'limits': ent.limits,
      'usage': usage,
      'plans': [
        for (final p in plans)
          {
            ..._planSummary(p),
            'description': p['description'],
            'limits': p['limits'],
            'features': p['features'],
            'isCurrent': current?['planId'] == p['planId'],
            'direction': direction(current, p),
            'exceedsLimits': exceededLimits(usage, p),
            'losesFeatures': lostFeatures(ent.features, p),
          },
      ],
      'openRequest': open,
      'requests': [for (final r in recent) present(r.data)],
    };
  }

  /// Files a request for [planId]. One waiting request per clinic.
  Future<Map<String, Object?>> submit(
    String tenantId,
    Actor actor, {
    required String planId,
    String? note,
    String? requestId,
  }) async {
    final ent = await _entitlements.forTenant(tenantId);
    final usage = await _entitlements.usage(tenantId, ent.limits);
    final requester = await _store.get('platform_users/${actor.uid}');
    return _store.transaction((tx) async {
      final tenant = await tx.get('tenants/$tenantId');
      if (tenant == null) throw const ApiException.forbidden();
      if (tenant['status'] != TenantStatus.active.wireName) {
        throw const ApiException.forbidden(
          'Your clinic account is restricted. Please contact support.',
        );
      }
      if (tenant['planChangeRequestId'] != null) {
        throw const ApiException.conflict(
          'A plan change request is already waiting for review.',
        );
      }
      final plan = await tx.get('${PlanService.collection}/$planId');
      if (plan == null || plan['status'] != PlanStatus.active.wireName) {
        throw const ApiException.notFound('This plan is not available.');
      }
      final subId = tenant['subscriptionId'] as String?;
      final sub = subId == null
          ? null
          : await tx.get('${SubscriptionService.collection}/$subId');
      final live =
          sub != null &&
          effectiveSubscriptionStatus(sub, _now) !=
              SubscriptionStatus.cancelled;
      final current = live ? sub : null;
      if (current?['planId'] == planId) {
        throw const ApiException.conflict(
          'Your clinic is already on this plan.',
        );
      }
      final now = _now;
      final id = 'pcr_${newId(length: 14)}';
      final doc = <String, Object?>{
        'requestId': id,
        'tenantId': tenantId,
        'clinicName': tenant['clinicName'],
        'status': PlanChangeStatus.pending,
        'direction': direction(current, plan),
        'from': current == null
            ? null
            : {
                ..._planSummary(current),
                'subscriptionId': current['subscriptionId'],
                'status': effectiveSubscriptionStatus(current, now).wireName,
              },
        'to': _planSummary(plan),
        'note': note,
        'usage': usage,
        'exceedsLimits': exceededLimits(usage, plan),
        'losesFeatures': lostFeatures(ent.features, plan),
        'requestedBy': actor.uid,
        'requestedByRole': actor.role,
        'requestedByName': requester?['displayName'],
        'requestedByEmail': requester?['email'],
        'createdAt': now,
        'updatedAt': now,
      };
      tx.write([
        CreateOp('$collection/$id', doc),
        UpdateOp('tenants/$tenantId', {'planChangeRequestId': id}),
        _audit.op(
          AuditEntry(
            actor: actor,
            action: 'plan_change.requested',
            targetType: 'plan_change_request',
            targetId: id,
            tenantId: tenantId,
            reason: note,
            requestId: requestId,
            before: {'planId': current?['planId']},
            after: {'planId': planId, 'direction': doc['direction']},
          ),
        ),
      ]);
      return present(doc);
    });
  }

  /// The clinic withdraws its own waiting request.
  Future<Map<String, Object?>> cancel(
    String tenantId,
    String id,
    Actor actor, {
    String? requestId,
  }) => _decide(
    id,
    actor,
    to: PlanChangeStatus.cancelled,
    action: 'plan_change.cancelled',
    tenantId: tenantId,
    requestId: requestId,
  );

  // --------------------------------------------------------- platform side

  Future<Paged> list(Request request, {String? status, String? tenantId}) =>
      runPaged(
        _store,
        DocQuery(
          collection,
          filters: [
            if (status != null) QueryFilter('status', FilterOp.eq, status),
            if (tenantId != null)
              QueryFilter('tenantId', FilterOp.eq, tenantId),
          ],
          orderBy: const OrderBy('createdAt', descending: true),
        ),
        request,
      );

  Future<int> pendingCount() => _store.count(
    const DocQuery(
      collection,
      filters: [QueryFilter('status', FilterOp.eq, PlanChangeStatus.pending)],
    ),
  );

  /// The request with the clinic's plan and usage as they are now, so the
  /// reviewer sees whether anything changed since it was filed.
  Future<Map<String, Object?>> detail(String id) async {
    final doc = await _store.get('$collection/$id');
    if (doc == null) throw _notFound();
    final tenantId = doc['tenantId']! as String;
    final tenant = await _store.get('tenants/$tenantId');
    final sub = tenant == null ? null : await _currentSubscription(tenant);
    final ent = await _entitlements.forTenant(tenantId);
    final usage = await _entitlements.usage(tenantId, ent.limits);
    final target = await _store.get(
      '${PlanService.collection}/${(doc['to'] as Map?)?['planId']}',
    );
    return {
      ...present(doc),
      'tenantStatus': tenant?['status'],
      'currentNow': sub == null
          ? null
          : {
              ..._planSummary(sub),
              'subscriptionId': sub['subscriptionId'],
              'status': effectiveSubscriptionStatus(sub, _now).wireName,
            },
      'usageNow': usage,
      'targetPlan': target == null
          ? null
          : {
              ..._planSummary(target),
              'status': target['status'],
              'limits': target['limits'],
              'features': target['features'],
            },
      'exceedsLimitsNow': target == null
          ? const <String>[]
          : exceededLimits(usage, target),
    };
  }

  /// Moves the clinic to the requested plan through the normal subscription
  /// change, then closes the request. Safe to retry: when the plan has already
  /// been applied (an earlier attempt failed after the change), it only
  /// closes the request.
  Future<Map<String, Object?>> approve(
    String id,
    Actor actor, {
    String? note,
    String? requestId,
  }) async {
    final doc = await _store.get('$collection/$id');
    if (doc == null) throw _notFound();
    if (doc['status'] != PlanChangeStatus.pending) {
      throw ApiException.conflict('This request is already ${doc['status']}.');
    }
    final tenantId = doc['tenantId']! as String;
    final planId = (doc['to']! as Map)['planId']! as String;
    final tenant = await _store.get('tenants/$tenantId');
    if (tenant == null) throw _notFound();
    final reason = [
      'Plan change request $id',
      if (note != null && note.isNotEmpty) note,
    ].join(': ');
    final sub = await _currentSubscription(tenant);
    String resultId;
    if (sub == null || sub['status'] == SubscriptionStatus.cancelled.wireName) {
      final created = await _subscriptions.assign(
        tenantId: tenantId,
        planId: planId,
        trial: false,
        reason: reason,
        actor: actor,
        requestId: requestId,
      );
      resultId = created['subscriptionId']! as String;
    } else if (sub['planId'] == planId) {
      resultId = sub['subscriptionId']! as String; // applied by a retry
    } else {
      final changed = await _subscriptions.changePlan(
        sub['subscriptionId']! as String,
        planId,
        actor,
        reason: reason,
        requestId: requestId,
      );
      resultId = changed['subscriptionId']! as String;
    }
    return _decide(
      id,
      actor,
      to: PlanChangeStatus.approved,
      action: 'plan_change.approved',
      note: note,
      resultSubscriptionId: resultId,
      requestId: requestId,
    );
  }

  Future<Map<String, Object?>> reject(
    String id,
    Actor actor, {
    required String reason,
    String? requestId,
  }) => _decide(
    id,
    actor,
    to: PlanChangeStatus.rejected,
    action: 'plan_change.rejected',
    note: reason,
    requestId: requestId,
  );

  Future<Map<String, Object?>> _decide(
    String id,
    Actor actor, {
    required String to,
    required String action,
    String? tenantId,
    String? note,
    String? resultSubscriptionId,
    String? requestId,
  }) async {
    final result = await _store.transaction((tx) async {
      final doc = await tx.get('$collection/$id');
      // a clinic only ever sees its own requests
      if (doc == null || (tenantId != null && doc['tenantId'] != tenantId)) {
        throw _notFound();
      }
      if (doc['status'] != PlanChangeStatus.pending) {
        throw ApiException.conflict(
          'This request is already ${doc['status']}.',
        );
      }
      final tid = doc['tenantId']! as String;
      final tenant = await tx.get('tenants/$tid');
      final now = _now;
      final patch = <String, Object?>{
        'status': to,
        'decidedBy': actor.uid,
        'decidedByRole': actor.role,
        'decidedAt': now,
        'decisionNote': note,
        'resultSubscriptionId': resultSubscriptionId,
        'updatedAt': now,
      };
      tx.write([
        UpdateOp('$collection/$id', patch),
        if (tenant != null && tenant['planChangeRequestId'] == id)
          UpdateOp('tenants/$tid', {'planChangeRequestId': null}),
        _audit.op(
          AuditEntry(
            actor: actor,
            action: action,
            targetType: 'plan_change_request',
            targetId: id,
            tenantId: tid,
            reason: note,
            requestId: requestId,
            before: {'status': PlanChangeStatus.pending},
            after: {
              'status': to,
              'planId': (doc['to'] as Map?)?['planId'],
              'subscriptionId': ?resultSubscriptionId,
            },
          ),
        ),
      ]);
      return {...doc, ...patch};
    });
    if (to != PlanChangeStatus.cancelled && onDecided != null) {
      try {
        await onDecided!(result);
      } on Object {
        // the decision stands; the in-app notice is a convenience
      }
    }
    return present(result);
  }

  /// API shape (dates as ISO strings by the response encoder).
  static Map<String, Object?> present(Map<String, Object?> d) => {
    'requestId': d['requestId'],
    'tenantId': d['tenantId'],
    'clinicName': d['clinicName'],
    'status': d['status'],
    'direction': d['direction'],
    'from': d['from'],
    'to': d['to'],
    'note': d['note'],
    'usage': d['usage'],
    'exceedsLimits': d['exceedsLimits'] ?? const <String>[],
    'losesFeatures': d['losesFeatures'] ?? const <String>[],
    'requestedBy': d['requestedBy'],
    'requestedByName': d['requestedByName'],
    'requestedByEmail': d['requestedByEmail'],
    'requestedByRole': d['requestedByRole'],
    'createdAt': d['createdAt'],
    'decidedBy': d['decidedBy'],
    'decidedAt': d['decidedAt'],
    'decisionNote': d['decisionNote'],
    'resultSubscriptionId': d['resultSubscriptionId'],
  };
}
