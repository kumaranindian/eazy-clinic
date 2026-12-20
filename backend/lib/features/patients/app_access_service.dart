import 'dart:convert';
import 'dart:math';

import 'package:common_models/common_models.dart';
import 'package:crypto/crypto.dart';

import '../../core/data/document_store.dart';
import '../../core/errors/api_exception.dart';
import '../../core/ids.dart';
import '../auth/application/account_provisioner.dart';
import '../auth/domain/auth_context.dart';
import '../clinic/common/tenant_context.dart';
import '../clinic/invitations/invitation_service.dart' show InvitationService;
import '../platform/common/paging.dart' show jsonSafe;
import 'consent_service.dart';
import 'family_service.dart';
import 'identity_service.dart';
import 'patient_support.dart';

/// How long an app-access grant (and its activation link) stays usable.
const Duration appAccessTtl = Duration(days: 7);

final Random _secure = Random.secure();

/// 256-bit activation secret for a patient (`ecpat_…`); only its SHA-256 is
/// stored.
String newPatientActivationToken() =>
    'ecpat_${base64Url.encode(List<int>.generate(32, (_) => _secure.nextInt(256))).replaceAll('=', '')}';

String hashActivationToken(String token) =>
    sha256.convert(utf8.encode(token)).toString();

/// Clinic-provisioned Patient app access (ADR 117).
///
/// Staff who registered an adult patient in person give the record "app
/// access": a login is created (or found) for the e-mail on the record and a
/// grant `tenants/{t}/patient_app_access/{patientId}` is bound to that
/// login's uid.
/// - **New login**: Firebase sends its set-password e-mail; the first sign-in
///   with a verified e-mail creates the patient account and links the record
///   ([autoActivate]).
/// - **Existing login** (the person already uses EazyClinic): nothing is sent
///   or changed; the record is linked only when they accept it in the app.
/// The link itself is written by [PatientIdentityService.linkOps], exactly as
/// for a desk code. Children are never given their own login.
class PatientAppAccessService {
  PatientAppAccessService(
    this._s,
    this._accounts,
    this._identity,
    this._provisioner,
  );

  final PatientSupport _s;
  final PatientAccountService _accounts;
  final PatientIdentityService _identity;
  final AccountProvisioner _provisioner;

  static const String collection = 'patient_app_access';

  DocumentStore get _store => _s.d.store;
  DateTime get _now => _s.d.now;

  static const ApiException _invalid = ApiException.badRequest(
    'This invitation is invalid or has expired.',
  );

  // ------------------------------------------------------------ staff side

  /// Gives the patient's record app access. [sendEmail] false skips the
  /// set-password e-mail (staff will share the activation link instead).
  Future<Map<String, Object?>> grant(
    TenantContext t,
    String patientId, {
    bool sendEmail = true,
    String? requestId,
  }) async {
    t.require(ClinicPermission.patientsLinkAccount);
    final p = await _s.load(t, patientId);
    _s.requireOpen(p);
    if (p['status'] != 'active') {
      throw const ApiException.conflict('The patient must be active.');
    }
    if (p['patientAccountId'] != null) {
      throw const ApiException.conflict(
        'This patient already uses the app with this clinic.',
      );
    }
    if (await _s.isMinor(t, p)) {
      throw const ApiException.conflict(
        'Children cannot have their own login. Give app access to the guardian instead.',
      );
    }
    final email = '${p['email'] ?? ''}'.trim().toLowerCase();
    if (email.isEmpty) {
      throw const ApiException.conflict(
        'Add an email address to the patient first.',
      );
    }
    final path = _s.d.path(t, collection, patientId);
    final existing = await _store.get(path);
    if (existing != null && _isOpen(existing)) {
      throw const ApiException.conflict(
        'App access was already given. Resend or revoke it instead.',
      );
    }
    final login = await _provisioner.ensureLogin(
      email,
      displayName: p['fullName'] as String?,
    );
    await _refuseDuplicate(t, patientId, login.uid);

    final token = newPatientActivationToken();
    final grant = <String, Object?>{
      'tenantId': t.tenantId,
      'patientId': patientId,
      'branchId': p['branchId'],
      'email': email,
      'uid': login.uid,
      'accountState': login.isNew ? 'new' : 'existing',
      'status': 'pending',
      'tokenHash': hashActivationToken(token),
      'expiresAt': _now.add(appAccessTtl),
      'resendCount': 0,
      'createdAt': _now,
      'createdBy': t.uid,
    };
    await _store.transaction((tx) async {
      final cur = await tx.get(path);
      if (cur != null && _isOpen(cur)) {
        throw const ApiException.conflict(
          'App access was already given. Resend or revoke it instead.',
        );
      }
      final fresh = await _s.loadIn(tx, t, patientId);
      if (fresh['patientAccountId'] != null ||
          '${fresh['email'] ?? ''}'.trim().toLowerCase() != email) {
        throw const ApiException.conflict(
          'The patient record changed. Please try again.',
        );
      }
      tx.write([
        if (cur == null) CreateOp(path, grant) else UpdateOp(path, grant),
        _s.auditOp(
          t,
          patientId,
          p['branchId'] as String?,
          'patient.app_access_granted',
          resourceType: 'app_access',
          after: {'accountState': grant['accountState']},
          requestId: requestId,
        ),
      ]);
    });
    return _deliver(t, grant, token, send: sendEmail && login.isNew);
  }

  Future<Map<String, Object?>> resend(
    TenantContext t,
    String patientId, {
    String? requestId,
  }) async {
    t.require(ClinicPermission.patientsLinkAccount);
    final p = await _s.load(t, patientId);
    final path = _s.d.path(t, collection, patientId);
    final cur = await _store.get(path);
    if (cur == null || cur['status'] != 'pending') {
      throw const ApiException.conflict(
        'Only pending app access can be resent.',
      );
    }
    final uid = '${cur['uid']}';
    final canEmail =
        cur['accountState'] == 'new' &&
        await _provisioner.stillWithoutPassword(uid);
    final token = newPatientActivationToken();
    final patch = <String, Object?>{
      // a new secret replaces the old one: the previous link stops working
      'tokenHash': hashActivationToken(token),
      'expiresAt': _now.add(appAccessTtl),
      'resendCount': ((cur['resendCount'] as int?) ?? 0) + 1,
      'lastSentAt': _now,
    };
    await _store.transaction((tx) async {
      final again = await tx.get(path);
      if (again == null || again['status'] != 'pending') {
        throw const ApiException.conflict(
          'Only pending app access can be resent.',
        );
      }
      tx.write([
        UpdateOp(path, patch),
        _s.auditOp(
          t,
          patientId,
          p['branchId'] as String?,
          'patient.app_access_resent',
          resourceType: 'app_access',
          requestId: requestId,
        ),
      ]);
    });
    return _deliver(t, {...cur, ...patch}, token, send: canEmail);
  }

  Future<Map<String, Object?>> revoke(
    TenantContext t,
    String patientId, {
    String? requestId,
  }) async {
    t.require(ClinicPermission.patientsLinkAccount);
    final p = await _s.load(t, patientId);
    final path = _s.d.path(t, collection, patientId);
    late Map<String, Object?> out;
    await _store.transaction((tx) async {
      final cur = await tx.get(path);
      if (cur == null || cur['status'] != 'pending') {
        throw const ApiException.conflict(
          'Only pending app access can be revoked. To stop a linked patient using the app, unlink the account.',
        );
      }
      final patch = {
        'status': 'revoked',
        'tokenHash': null,
        'revokedAt': _now,
        'revokedBy': t.uid,
      };
      tx.write([
        UpdateOp(path, patch),
        _s.auditOp(
          t,
          patientId,
          p['branchId'] as String?,
          'patient.app_access_revoked',
          resourceType: 'app_access',
          requestId: requestId,
        ),
      ]);
      out = present({...cur, ...patch});
    });
    return out;
  }

  /// The record's app-access state for staff (`status: none` when never
  /// given).
  Future<Map<String, Object?>> view(TenantContext t, String patientId) async {
    t.require(ClinicPermission.patientsView);
    final p = await _s.load(t, patientId);
    final cur = await _store.get(_s.d.path(t, collection, patientId));
    if (cur == null) {
      return {
        'patientId': patientId,
        'status': p['patientAccountId'] != null ? 'linked' : 'none',
      };
    }
    return present(cur);
  }

  /// Never includes the secret's hash or the login's uid.
  Map<String, Object?> present(Map<String, Object?> g) {
    final m = (jsonSafe(g)! as Map<String, Object?>)
      ..remove('tokenHash')
      ..remove('uid');
    final exp = g['expiresAt'];
    m['effectiveStatus'] =
        m['status'] == 'pending' && exp is DateTime && !exp.isAfter(_now)
        ? 'expired'
        : m['status'];
    return m;
  }

  bool _isOpen(DocData g) {
    final exp = g['expiresAt'];
    return g['status'] == 'pending' && exp is DateTime && exp.isAfter(_now);
  }

  /// One login maps to at most one record per clinic: refuse when this login
  /// already uses another record here, or another record is waiting for it.
  Future<void> _refuseDuplicate(
    TenantContext t,
    String patientId,
    String uid,
  ) async {
    const msg =
        'This email address already belongs to another patient at this clinic.';
    final account = await _accounts.accountOf(uid);
    if (account != null) {
      final linked = await _store.query(
        DocQuery(
          'patient_clinic_links',
          filters: [
            QueryFilter('accountId', FilterOp.eq, account['accountId']),
            QueryFilter('tenantId', FilterOp.eq, t.tenantId),
            const QueryFilter('status', FilterOp.eq, 'linked'),
          ],
          limit: 1,
        ),
      );
      if (linked.isNotEmpty) throw const ApiException.conflict(msg);
    }
    final waiting = await _store.query(
      DocQuery(
        _s.d.path(t, collection),
        filters: [QueryFilter('uid', FilterOp.eq, uid)],
        limit: 20,
      ),
    );
    if (waiting.any(
      (d) => d.data['patientId'] != patientId && _isOpen(d.data),
    )) {
      throw const ApiException.conflict(msg);
    }
  }

  Future<Map<String, Object?>> _deliver(
    TenantContext t,
    Map<String, Object?> grant,
    String token, {
    required bool send,
  }) async {
    final isNew = grant['accountState'] == 'new';
    bool? sent;
    if (send) {
      sent = await _provisioner.sendSetupEmail('${grant['email']}');
      await _store.commit([
        UpdateOp(_s.d.path(t, collection, '${grant['patientId']}'), {
          if (sent) 'emailSentAt': _now,
          'emailStatus': sent ? 'sent' : 'failed',
        }),
      ]);
    }
    return {
      ...present(grant),
      if (sent != null) 'emailStatus': sent ? 'sent' : 'failed',
      'activationToken': token,
      'activationPath': '/activate?token=$token',
      'delivery': InvitationService.deliveryOf(
        newLogin: isNew,
        emailSent: sent,
      ),
    };
  }

  // ---------------------------------------------------------- patient side

  /// Clinics waiting for the caller to accept their record.
  Future<List<Map<String, Object?>>> pendingFor(AuthContext ctx) async {
    final out = <Map<String, Object?>>[];
    for (final d in await _boundTo(ctx.user.uid)) {
      final tenantId = '${d.data['tenantId']}';
      final tenant = await _store.get('tenants/$tenantId');
      out.add({
        'tenantId': tenantId,
        'patientId': d.data['patientId'],
        'clinicName': tenant?['clinicName'],
        'expiresAt': (d.data['expiresAt'] as DateTime?)
            ?.toUtc()
            .toIso8601String(),
      });
    }
    return out;
  }

  Future<Map<String, Object?>> acceptOwn(
    AuthContext ctx,
    String tenantId,
    String patientId, {
    String? requestId,
  }) => _activate(ctx, tenantId, patientId, requestId: requestId);

  Future<void> declineOwn(
    AuthContext ctx,
    String tenantId,
    String patientId, {
    String? requestId,
  }) async {
    final path = 'tenants/$tenantId/$collection/$patientId';
    await _store.transaction((tx) async {
      final g = await tx.get(path);
      if (g == null || g['status'] != 'pending' || g['uid'] != ctx.user.uid) {
        throw const ApiException.notFound('Invitation not found.');
      }
      tx.write([
        UpdateOp(path, {
          'status': 'declined',
          'tokenHash': null,
          'declinedAt': _now,
        }),
        _patientAudit(
          tenantId,
          patientId,
          g['branchId'],
          'patient.app_access_declined',
          ctx.user.uid,
          requestId,
        ),
      ]);
    });
  }

  /// Sign-in hook: links every record whose grant created this login.
  Future<int> autoActivate(AuthContext ctx, {String? requestId}) async {
    var linked = 0;
    for (final d in await _boundTo(ctx.user.uid)) {
      if (d.data['accountState'] != 'new') continue;
      try {
        await _activate(
          ctx,
          '${d.data['tenantId']}',
          '${d.data['patientId']}',
          requestId: requestId,
        );
        linked++;
      } on ApiException {
        // left pending (and visible to staff) when it cannot be completed
      }
    }
    return linked;
  }

  /// Links the record for [ctx]: the grant must be bound to the caller's
  /// login, the caller's e-mail verified and equal to the one the clinic
  /// recorded. Creates the caller's patient account on first use.
  Future<Map<String, Object?>> _activate(
    AuthContext ctx,
    String tenantId,
    String patientId, {
    String? requestId,
  }) async {
    final uid = ctx.user.uid;
    final email = (ctx.identity.email ?? '').toLowerCase();
    if (!ctx.identity.emailVerified) {
      throw const ApiException.forbidden('Verify your e-mail address first.');
    }
    final tenantDoc = await _store.get('tenants/$tenantId');
    final path = 'tenants/$tenantId/$collection/$patientId';
    final linkKey = '${tenantId}_$patientId';
    return _store.transaction((tx) async {
      final g = await tx.get(path);
      final exp = g?['expiresAt'];
      if (g == null ||
          g['status'] != 'pending' ||
          g['uid'] != uid ||
          '${g['email']}' != email ||
          exp is! DateTime ||
          !exp.isAfter(_now)) {
        throw _invalid;
      }
      final p = await tx.get('tenants/$tenantId/patients/$patientId');
      if (p == null ||
          p['status'] != 'active' ||
          p['patientAccountId'] != null) {
        throw _invalid;
      }
      // the caller's patient account: existing, or created now from the
      // details the clinic recorded in person
      final key = await tx.get('patient_account_uids/$uid');
      final ops = <WriteOp>[];
      String accountId;
      if (key != null) {
        accountId = '${key['accountId']}';
        final account = await tx.get('patient_accounts/$accountId');
        if (account == null || account['status'] != 'active') throw _invalid;
        final mine = await tx.query(
          DocQuery(
            'patient_clinic_links',
            filters: [
              QueryFilter('accountId', FilterOp.eq, accountId),
              QueryFilter('tenantId', FilterOp.eq, tenantId),
              const QueryFilter('status', FilterOp.eq, 'linked'),
            ],
            limit: 1,
          ),
        );
        if (mine.isNotEmpty) {
          throw const ApiException.conflict(
            'This account is already linked to a record at this clinic.',
          );
        }
      } else {
        accountId = 'pa_${newId(length: 14)}';
        ops
          ..add(
            CreateOp('patient_account_uids/$uid', {
              'accountId': accountId,
              'createdAt': _now,
            }),
          )
          ..add(
            CreateOp('patient_accounts/$accountId', {
              'accountId': accountId,
              'uid': uid,
              'kind': 'self',
              'displayName': p['fullName'] ?? ctx.user.displayName,
              'email': email,
              'phone': p['phone'],
              'phoneVerified': false,
              'dateOfBirth': p['dateOfBirth'],
              'status': 'active',
              'source': 'clinic_provisioned',
              'provisionedBy': {'tenantId': tenantId, 'patientId': patientId},
              'createdAt': _now,
              'updatedAt': _now,
            }),
          );
      }
      final prior = await tx.get('patient_clinic_links/$linkKey');
      tx.write([
        ...ops,
        ..._identity.linkOps(
          tenantId: tenantId,
          patientId: patientId,
          patient: p,
          clinicName: tenantDoc?['clinicName'] as String?,
          accountId: accountId,
          actorUid: uid,
          linkExists: prior != null,
          method: 'clinic_provisioned',
          verificationMethod: 'clinic_registration',
          evidenceRef: 'app_access:$patientId',
          grantor: const Grantor('patient'),
          dependent: false,
          requestId: requestId,
        ),
        UpdateOp(path, {
          'status': 'accepted',
          'tokenHash': null,
          'acceptedAt': _now,
          'accountId': accountId,
        }),
      ]);
      return _identity.linkResult(tenantId, patientId, p, tenantDoc, accountId);
    });
  }

  /// Pending, unexpired grants bound to [uid], across clinics.
  Future<List<StoredDoc>> _boundTo(String uid) async {
    final docs = await _store.query(
      DocQuery(
        collection,
        collectionGroup: true,
        filters: [QueryFilter('uid', FilterOp.eq, uid)],
        limit: 50,
      ),
    );
    return [
      for (final d in docs)
        if (_isOpen(d.data)) d,
    ];
  }

  CreateOp _patientAudit(
    String tenantId,
    String patientId,
    Object? branchId,
    String action,
    String actorUid,
    String? requestId,
  ) => CreateOp('tenants/$tenantId/patient_audit_logs/${newId()}', {
    'tenantId': tenantId,
    'branchId': branchId,
    'patientId': patientId,
    'action': action,
    'resourceType': 'app_access',
    'resourceId': patientId,
    'actorUid': actorUid,
    'actorRole': 'patient',
    'reason': null,
    'requestId': requestId,
    'before': null,
    'after': null,
    'timestamp': _now,
  });

  // ------------------------------------------------------- activation link

  /// What the public activation page shows for a patient [token].
  Future<Map<String, Object?>?> activationInfo(String token) async {
    final g = await _findByToken(token);
    if (g == null || !_isOpen(g.data)) return null;
    final uid = '${g.data['uid']}';
    final canSetPassword =
        g.data['accountState'] == 'new' &&
        await _provisioner.stillWithoutPassword(uid);
    final tenant = await _store.get('tenants/${g.data['tenantId']}');
    return {
      'kind': 'patient',
      'email': g.data['email'],
      'clinicName': tenant?['clinicName'],
      'role': 'patient',
      'next': canSetPassword ? 'set_password' : 'sign_in',
      'uid': uid, // internal; stripped by the route
    };
  }

  Future<StoredDoc?> _findByToken(String token) async {
    if (!token.startsWith('ecpat_') ||
        token.length < 20 ||
        token.length > 120) {
      return null;
    }
    final found = await _store.query(
      DocQuery(
        collection,
        collectionGroup: true,
        filters: [
          QueryFilter('tokenHash', FilterOp.eq, hashActivationToken(token)),
        ],
        limit: 2,
      ),
    );
    return found.length == 1 ? found.single : null;
  }
}
