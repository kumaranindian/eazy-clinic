import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:clinic_web/features/control_plane/data/control_plane_repository.dart';

/// Scripted stand-in for the backend (tests only). Each repository method is
/// answered by a handler registered under its name; calls are recorded.
class FakeRepo implements ControlPlaneRepository {
  final Map<
    String,
    Object? Function(List<Object?> args, Map<String, Object?> named)
  >
  handlers = {
    // Landing pages list the user's applications: empty unless a test says otherwise.
    'list': (a, n) => listOf([]),
    // Onboarding country selector: India and UAE, as the backend returns them.
    'onboardableCountries': (a, n) => [countryDto('IN'), countryDto('AE')],
  };
  final List<String> calls = [];
  final List<List<Object?>> callArgs = [];
  final List<Map<String, Object?>> callNamed = [];

  void on(
    String name,
    Object? Function(List<Object?> args, Map<String, Object?> named) h,
  ) => handlers[name] = h;

  Future<T> _call<T>(
    String name,
    List<Object?> args,
    Map<String, Object?> named,
  ) async {
    calls.add(name);
    callArgs.add(args);
    callNamed.add(named);
    final h = handlers[name];
    if (h == null) throw StateError('FakeRepo: no handler for $name');
    final raw = h(args, named);
    // a handler may answer later (a Future) to simulate a slow request
    final r = raw is Future ? await raw : raw;
    if (r is Map && r is! Map<String, Object?>) {
      return Map<String, Object?>.from(r) as T;
    }
    return r as T;
  }

  @override
  Future<ApiResult> list(String path, Map<String, String> query) =>
      _call<ApiResult>('list', [path, query], {});

  @override
  Future<Json> getMap(String path, [Map<String, String>? query]) =>
      _call<Json>('getMap', [path, query], {});

  @override
  Future<List<Json>> getList(String path, [Map<String, String>? query]) =>
      _call<List<Json>>('getList', [path, query], {});

  @override
  Future<Json> sendMap(
    String method,
    String path, [
    Json? body,
    Map<String, String>? headers,
  ]) => _call<Json>('sendMap', [method, path, body], {'headers': headers});

  @override
  Future<void> deleteAt(String path) => _call<void>('deleteAt', [path], {});

  @override
  Future<Uint8List> logoBytes() => _call<Uint8List>('logoBytes', [], {});

  @override
  Future<Uint8List> downloadBytes(String path) =>
      _call<Uint8List>('downloadBytes', [path], {});

  @override
  Future<Uint8List> exportBytes(String exportId) =>
      _call<Uint8List>('exportBytes', [exportId], {});

  @override
  Future<Uint8List> reportBytes(String reportId) =>
      _call<Uint8List>('reportBytes', [reportId], {});

  @override
  Future<Json> submitApplication(Json body) =>
      _call<Json>('submitApplication', [body], {});

  @override
  Future<Json> myApplication(String id) =>
      _call<Json>('myApplication', [id], {});

  @override
  Future<Json> respond(String id, Json body) =>
      _call<Json>('respond', [id, body], {});

  @override
  Future<Json> withdraw(String id) => _call<Json>('withdraw', [id], {});

  @override
  Future<Json> entitlements() => _call<Json>('entitlements', [], {});

  @override
  Future<Json> dashboard() => _call<Json>('dashboard', [], {});

  @override
  Future<Json> application(String id) => _call<Json>('application', [id], {});

  @override
  Future<Json> startReview(String id) => _call<Json>('startReview', [id], {});

  @override
  Future<Json> requestInformation(String id, String message) =>
      _call<Json>('requestInformation', [id, message], {});

  @override
  Future<Json> approve(
    String id, {
    String? planId,
    bool trial = false,
    String? note,
  }) => _call<Json>(
    'approve',
    [id],
    {'planId': planId, 'trial': trial, 'note': note},
  );

  @override
  Future<Json> reject(String id, String reason) =>
      _call<Json>('reject', [id, reason], {});

  @override
  Future<void> addNote(String id, String note) =>
      _call<void>('addNote', [id, note], {});

  @override
  Future<Json> tenant(String id) => _call<Json>('tenant', [id], {});

  // Compliance (Phase 14)
  @override
  Future<Json> complianceDashboard() =>
      _call<Json>('complianceDashboard', [], {});
  @override
  Future<List<Json>> complianceCredentials() =>
      _call<List<Json>>('complianceCredentials', [], {});
  @override
  Future<Json> uploadComplianceEvidence(Json body) =>
      _call<Json>('uploadComplianceEvidence', [body], {});
  @override
  Future<Json> createComplianceCredential(Json body) =>
      _call<Json>('createComplianceCredential', [body], {});
  @override
  Future<Json> attachCredentialDocument(String id, Json body) =>
      _call<Json>('attachCredentialDocument', [id, body], {});
  @override
  Future<Json> archiveComplianceCredential(String id) =>
      _call<Json>('archiveComplianceCredential', [id], {});
  @override
  Future<Uint8List> complianceEvidenceBytes(String evidenceId) =>
      _call<Uint8List>('complianceEvidenceBytes', [evidenceId], {});
  @override
  Future<Json> complianceOverview() =>
      _call<Json>('complianceOverview', [], {});
  @override
  Future<List<Json>> complianceProfiles() =>
      _call<List<Json>>('complianceProfiles', [], {});
  @override
  Future<List<Json>> complianceReviewQueue() =>
      _call<List<Json>>('complianceReviewQueue', [], {});
  @override
  Future<void> seedComplianceProfiles() =>
      _call<void>('seedComplianceProfiles', [], {});
  @override
  Future<Json> platformComplianceTenant(String tenantId) =>
      _call<Json>('platformComplianceTenant', [tenantId], {});
  @override
  Future<List<Json>> platformComplianceCredentials(String tenantId) =>
      _call<List<Json>>('platformComplianceCredentials', [tenantId], {});
  @override
  Future<void> setComplianceApplicability(
    String tenantId,
    String profileKey,
    String status,
    String reason,
  ) => _call<void>('setComplianceApplicability', [
    tenantId,
    profileKey,
    status,
    reason,
  ], {});
  @override
  Future<Json> reviewComplianceEvidence(
    String tenantId,
    String evidenceId,
    Json body,
  ) =>
      _call<Json>('reviewComplianceEvidence', [tenantId, evidenceId, body], {});
  @override
  Future<Json> setComplianceItemStatus(
    String tenantId,
    String profileKey,
    String reqKey,
    Json body,
  ) => _call<Json>('setComplianceItemStatus', [
    tenantId,
    profileKey,
    reqKey,
    body,
  ], {});
  @override
  Future<Json> verifyComplianceCredential(
    String tenantId,
    String credentialId,
    Json body,
  ) => _call<Json>('verifyComplianceCredential', [
    tenantId,
    credentialId,
    body,
  ], {});
  @override
  Future<Uint8List> platformEvidenceBytes(String tenantId, String evidenceId) =>
      _call<Uint8List>('platformEvidenceBytes', [tenantId, evidenceId], {});

  @override
  Future<Json> assignTenantCountry(
    String id, {
    required String countryCode,
    required String reason,
    String? expectedCurrent,
  }) => _call<Json>(
    'assignTenantCountry',
    [id],
    {
      'countryCode': countryCode,
      'reason': reason,
      'expectedCurrent': expectedCurrent,
    },
  );

  @override
  Future<List<Json>> onboardableCountries() =>
      _call<List<Json>>('onboardableCountries', [], {});

  @override
  Future<List<Json>> countries() => _call<List<Json>>('countries', [], {});

  @override
  Future<Json> updateCountry(String code, Json body) =>
      _call<Json>('updateCountry', [code, body], {});

  @override
  Future<void> seedCountries() => _call<void>('seedCountries', [], {});

  @override
  Future<Json> backfillReport() => _call<Json>('backfillReport', [], {});

  @override
  Future<Json> suspendTenant(String id, String reason) =>
      _call<Json>('suspendTenant', [id, reason], {});

  @override
  Future<Json> reactivateTenant(String id, String reason) =>
      _call<Json>('reactivateTenant', [id, reason], {});

  @override
  Future<Json> closeTenant(String id, String reason) =>
      _call<Json>('closeTenant', [id, reason], {});

  @override
  Future<Json> retryProvisioning(String id) =>
      _call<Json>('retryProvisioning', [id], {});

  @override
  Future<Json> plan(String id) => _call<Json>('plan', [id], {});

  @override
  Future<Json> createPlan(Json body, {String? idempotencyKey}) =>
      _call<Json>('createPlan', [body], {'idempotencyKey': idempotencyKey});

  @override
  Future<Json> updatePlan(String id, Json body) =>
      _call<Json>('updatePlan', [id, body], {});

  @override
  Future<Json> setPlanActive(String id, {required bool active}) =>
      _call<Json>('setPlanActive', [id], {'active': active});

  @override
  Future<Json> subscription(String id) => _call<Json>('subscription', [id], {});

  @override
  Future<Json> assignSubscription({
    required String tenantId,
    required String planId,
    required bool trial,
    String? reason,
    String? idempotencyKey,
  }) => _call<Json>('assignSubscription', [], {
    'idempotencyKey': idempotencyKey,
    'tenantId': tenantId,
    'planId': planId,
    'trial': trial,
    'reason': reason,
  });

  @override
  Future<Json> changePlan(String id, String planId, String reason) =>
      _call<Json>('changePlan', [id, planId, reason], {});

  @override
  Future<Json> extendTrial(String id, int days, String reason) =>
      _call<Json>('extendTrial', [id, days, reason], {});

  @override
  Future<Json> renew(String id) => _call<Json>('renew', [id], {});

  @override
  Future<Json> markPastDue(String id) => _call<Json>('markPastDue', [id], {});

  @override
  Future<Json> suspendSubscription(String id, String reason) =>
      _call<Json>('suspendSubscription', [id, reason], {});

  @override
  Future<Json> cancelSubscription(String id, String reason) =>
      _call<Json>('cancelSubscription', [id, reason], {});
}

ApiResult listOf(List<Map<String, Object?>> rows, {String? next}) => ApiResult(
  rows,
  PageMeta(limit: 20, hasMore: next != null, nextCursor: next),
);

Map<String, Object?> dashboardJson() => {
  'generatedAt': '2026-06-01T10:00:00Z',
  'applications': {
    'total': 9,
    'pending': 3,
    'additionalInformationRequired': 1,
    'approved': 4,
    'rejected': 1,
    'withdrawn': 0,
  },
  'tenants': {
    'total': 4,
    'active': 3,
    'suspended': 1,
    'provisioning': 0,
    'closed': 0,
  },
  'subscriptions': {
    'trial': 1,
    'active': 2,
    'pastDue': 1,
    'expired': 0,
    'cancelled': 0,
    'suspended': 0,
  },
  'planDistribution': [
    {'planId': 'plan_1', 'name': 'Starter', 'subscriptions': 3},
  ],
  'monthlyRecurringRevenue': {'available': false},
  'recentApplications': [
    {
      'applicationId': 'app_1',
      'clinicName': 'Green Valley Clinic',
      'status': 'submitted',
      'submittedAt': '2026-05-30T08:00:00Z',
    },
  ],
  'recentlyApprovedClinics': [
    {
      'tenantId': 'ten_1',
      'clinicName': 'Sunrise Dental',
      'status': 'active',
      'approvedAt': '2026-05-29T08:00:00Z',
    },
  ],
  'recentActivity': [
    {
      'action': 'tenant.created',
      'actorRole': 'super_admin',
      'timestamp': '2026-05-29T08:00:00Z',
    },
  ],
};

Map<String, Object?> applicationJson({String status = 'submitted'}) => {
  'applicationId': 'app_1',
  'status': status,
  'applicantEmail': 'asha@example.test',
  'clinic': {
    'name': 'Green Valley Clinic',
    'type': 'general_medicine',
    'email': 'info@gv.test',
    'phone': '9876543210',
  },
  'address': {
    'line1': '12 Main Road',
    'city': 'Pune',
    'state': 'MH',
    'country': 'India',
    'postalCode': '411001',
  },
  'owner': {
    'fullName': 'Dr Asha Rao',
    'email': 'asha@gv.test',
    'phone': '9876543211',
  },
  'expectations': {'doctors': 3, 'staff': 8, 'monthlyPatients': 600},
  'preferredPlanId': 'plan_1',
  'submittedAt': '2026-05-30T08:00:00Z',
  'infoRequest': null,
  'decisionReason': null,
  'tenantId': null,
  'history': [
    {
      'toStatus': 'submitted',
      'actorRole': 'applicant',
      'at': '2026-05-30T08:00:00Z',
      'reason': null,
    },
  ],
  'internalNotes': <Object?>[],
};

Map<String, Object?> tenantJson({
  String status = 'active',
  Map<String, Object?>? job,
}) => {
  'tenantId': 'ten_1',
  'clinicName': 'Green Valley Clinic',
  'slug': 'green-valley-clinic',
  'status': status,
  'ownerUid': 'u-owner',
  'applicationId': 'app_1',
  'createdAt': '2026-05-30T09:00:00Z',
  'approvedAt': '2026-05-30T09:00:00Z',
  'approvedBy': 'root',
  'owner': {
    'fullName': 'Dr Asha Rao',
    'email': 'asha@gv.test',
    'phone': '9876543211',
  },
  'application': {'applicationId': 'app_1', 'status': 'approved'},
  'subscription': {
    'subscriptionId': 'sub_1',
    'name': 'Starter',
    'planVersion': 1,
    'effectiveStatus': 'active',
    'priceMinor': 99900,
    'currency': 'INR',
    'billingInterval': 'monthly',
    'endDate': '2026-07-01T00:00:00Z',
  },
  'provisioning': job,
  'auditHistory': [
    {
      'action': 'tenant.created',
      'timestamp': '2026-05-30T09:00:00Z',
      'actorRole': 'super_admin',
    },
  ],
};

Map<String, Object?> entitlementsJson({
  String level = 'full',
  String? reason,
  String tenantStatus = 'active',
}) => {
  'tenantId': 'ten_1',
  'tenantStatus': tenantStatus,
  'accessLevel': level,
  'writesAllowed': level == 'full',
  'reason': reason,
  'subscription': {
    'planName': 'Starter',
    'status': 'active',
    'endsAt': '2026-07-01T00:00:00Z',
  },
  'features': {'appointments': level != 'blocked', 'billing': false},
  'limits': {'max_branches': 1, 'max_doctors': 3, 'max_patients': null},
  'usage': {'max_branches': 1, 'max_doctors': 1, 'max_patients': 0},
};

/// Answers the clinic-admin read endpoints for a clinic owner (tests only).
Map<String, Object?> ownerAccess(String path, {bool writes = true}) {
  if (path.startsWith('/members/current/permissions')) {
    return {
      'tenantId': 'ten_1',
      'role': 'clinic_owner',
      'allBranches': true,
      'branches': <Object?>[],
      'accessLevel': writes ? 'full' : 'read_only',
      'writesAllowed': writes,
      'permissions': <Object?>[
        'clinic.view',
        'clinic.update',
        'branches.view',
        'doctors.view',
        'staff.view',
        'roles.view',
      ],
    };
  }
  if (path.startsWith('/clinics/current')) {
    return {
      'tenantId': 'ten_1',
      'status': 'active',
      'verificationStatus': 'verified',
      'profile': {'name': 'Test Clinic', 'type': 'clinic'},
    };
  }
  return <String, Object?>{};
}

/// Client-safe country DTO, as returned by `GET /countries`.
Map<String, Object?> countryDto(String code) => code == 'AE'
    ? {
        'code': 'AE',
        'name': 'United Arab Emirates',
        'callingCode': '+971',
        'defaultCurrency': 'AED',
        'adminAreaLabel': 'Emirate',
        'postalCode': {'required': false, 'label': 'PO Box', 'pattern': null},
        'configurationVersion': 1,
      }
    : {
        'code': 'IN',
        'name': 'India',
        'callingCode': '+91',
        'defaultCurrency': 'INR',
        'adminAreaLabel': 'State',
        'postalCode': {
          'required': true,
          'label': 'PIN code',
          'pattern': r'^[1-9][0-9]{5}$',
        },
        'configurationVersion': 1,
      };
