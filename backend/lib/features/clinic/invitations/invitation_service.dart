import 'dart:convert';
import 'dart:math';

import 'package:common_models/common_models.dart';
import 'package:crypto/crypto.dart';
import 'package:shelf/shelf.dart';

import '../../../core/data/document_store.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/ids.dart';
import '../../auth/application/account_provisioner.dart';
import '../../auth/domain/auth_context.dart';
import '../../platform/audit/audit_service.dart';
import '../../platform/common/paging.dart';
import '../common/clinic_deps.dart';
import '../common/seat_service.dart';
import '../common/tenant_context.dart';
import '../doctors/doctor_service.dart';
import '../staff/staff_service.dart';

final Random _secure = Random.secure();

/// 256-bit random invitation secret (`ecinv_…`). Only its SHA-256 hash is ever
/// stored; the raw value is shown once to the administrator who created it.
String newInvitationToken() =>
    'ecinv_${base64Url.encode(List<int>.generate(32, (_) => _secure.nextInt(256))).replaceAll('=', '')}';

String hashInvitationToken(String token) =>
    sha256.convert(utf8.encode(token)).toString();

const Duration invitationTtl = Duration(days: 7);

/// Single message for every acceptance failure so a caller learns nothing
/// about which part was wrong (expired, revoked, replayed, wrong person).
const ApiException _invalidInvitation = ApiException.badRequest(
  'This invitation is invalid or has expired.',
);

/// Invitation lifecycle for staff logins and doctor-account association.
///
/// Clinic-provisioned login (ADR 117): creating an invitation also makes sure
/// a Firebase login exists for the profile's e-mail and binds the invitation
/// to that login's uid.
/// - **New login** (no password yet): Firebase's set-password e-mail is sent;
///   once its owner signs in with a verified e-mail, the invitation is
///   accepted automatically ([autoActivate]).
/// - **Existing login**: nothing is sent and nothing is changed on it; its
///   owner sees the invitation after signing in and accepts or declines it.
/// Either way the administrator also gets a one-time activation link (the
/// token, shown once) to share by hand.
class InvitationService {
  InvitationService(this._d, this._staff, this._doctors, this._provisioner);

  final ClinicDeps _d;
  final StaffService _staff;
  final DoctorService _doctors;
  final AccountProvisioner _provisioner;

  static const String collection = 'invitations';

  /// How the invitee learns about the invitation, as reported to staff.
  /// [emailSent] `null` means no e-mail was attempted.
  static Map<String, Object?> deliveryOf({
    required bool newLogin,
    required bool? emailSent,
  }) {
    if (!newLogin) {
      return {
        'status': 'existing_login',
        'note':
            'This e-mail address already has an EazyClinic login. The person will see the invitation after signing in.',
      };
    }
    if (emailSent == null) {
      return {
        'status': 'not_sent',
        'note':
            'No e-mail was sent. If the person has already set a password they can sign in; otherwise share the activation link.',
      };
    }
    if (emailSent) {
      return {
        'status': 'email_sent',
        'note':
            'A set-password e-mail was sent. You can also share the activation link.',
      };
    }
    return {
      'status': 'email_failed',
      'note':
          'The set-password e-mail could not be sent. Share the activation link or resend later.',
    };
  }

  Map<String, Object?> _withSecret(Map<String, Object?> inv, String token) => {
    ...present(inv),
    'inviteToken': token,
    'acceptPath': '/accept-invitation?token=$token',
    'activationPath': '/activate?token=$token',
  };

  /// Sends the set-password e-mail when [result] is for a new login (and
  /// [send] is true) and records the attempt; adds `delivery`.
  Future<Map<String, Object?>> _deliver(
    String tenantId,
    Map<String, Object?> result, {
    bool send = true,
  }) async {
    final isNew = result['accountState'] != 'existing';
    if (!isNew || !send) {
      return {
        ...result,
        'delivery': deliveryOf(newLogin: isNew, emailSent: null),
      };
    }
    final sent = await _provisioner.sendSetupEmail('${result['email']}');
    final now = _d.now;
    final status = sent ? 'sent' : 'failed';
    await _d.store.commit([
      UpdateOp('tenants/$tenantId/$collection/${result['invitationId']}', {
        if (sent) 'emailSentAt': now,
        'emailStatus': status,
      }),
    ]);
    return {
      ...result,
      'emailStatus': status,
      'delivery': deliveryOf(newLogin: true, emailSent: sent),
    };
  }

  /// Provisions the login for [email] and refuses one that already has access
  /// to this clinic.
  Future<ProvisionedLogin> _provision(
    TenantContext t,
    String email,
    String? name,
  ) async {
    final login = await _provisioner.ensureLogin(email, displayName: name);
    if (await _d.store.get(_d.path(t, 'members', login.uid)) != null) {
      throw const ApiException.conflict(
        'This e-mail address already has access to this clinic.',
      );
    }
    return login;
  }

  // ---------------------------------------------------------------- staff

  Future<Map<String, Object?>> createForStaff(
    TenantContext t,
    String staffId, {
    String? requestId,
    bool sendEmail = true,
  }) async {
    t.require(ClinicPermission.staffInvite);
    final head = await _staff.load(t, staffId);
    _staff.manageCheck(t, head);
    final role = ClinicRole.tryParse('${head['role']}')!;
    if (!ClinicRolePolicy.canGrant(t.role, role)) {
      throw const ApiException.forbidden(
        'You are not allowed to grant that role.',
      );
    }
    // fail fast, before any login is created for a request that cannot succeed
    if (head['uid'] != null) {
      throw const ApiException.conflict(
        'This person already has an account in this clinic.',
      );
    }
    if (head['status'] != 'inactive') {
      throw const ApiException.conflict(
        'An invitation already exists. Resend or revoke it instead.',
      );
    }
    final email = '${head['email'] ?? ''}'.toLowerCase();
    final login = await _provision(t, email, head['fullName'] as String?);
    final invId = 'inv_${newId(length: 12)}';
    final token = newInvitationToken();
    final now = _d.now;
    final created = await _d.seats.withSeat(
      tenantId: t.tenantId,
      kind: SeatKind.staff,
      limit: t.entitlements.limits[LimitKey.maxStaff],
      entityId: staffId,
      build: (tx, slot) async {
        final cur = await tx.get(_d.path(t, 'staff', staffId));
        if (cur == null) {
          throw const ApiException.notFound('Staff member not found.');
        }
        if (cur['uid'] != null) {
          throw const ApiException.conflict(
            'This person already has an account in this clinic.',
          );
        }
        if (cur['status'] != 'inactive') {
          throw const ApiException.conflict(
            'An invitation already exists. Resend or revoke it instead.',
          );
        }
        if ('${cur['email']}'.toLowerCase() != email) {
          throw const ApiException.conflict(
            'The profile changed. Please try again.',
          );
        }
        final inv = <String, Object?>{
          'invitationId': invId,
          'tenantId': t.tenantId,
          'kind': 'staff',
          'subjectId': staffId,
          'email': email,
          'uid': login.uid,
          'accountState': login.isNew ? 'new' : 'existing',
          'role': cur['role'],
          'allBranches': cur['allBranches'] == true,
          'branchIds': cur['branchIds'] ?? <String>[],
          'tokenHash': hashInvitationToken(token),
          'status': 'pending',
          'expiresAt': now.add(invitationTtl),
          'resendCount': 0,
          'createdAt': now,
          'createdBy': t.uid,
        };
        return (
          _withSecret(inv, token),
          [
            CreateOp(_d.path(t, collection, invId), inv),
            UpdateOp(_d.path(t, 'staff', staffId), {
              'status': 'invited',
              'seatSlot': slot,
              'invitationId': invId,
              'invitationExpiresAt': inv['expiresAt'],
              'updatedAt': now,
              'updatedBy': t.uid,
            }),
            _d.audit.op(
              AuditEntry(
                actor: _d.actorOf(t),
                action: 'invitation.created',
                targetType: 'invitation',
                targetId: invId,
                tenantId: t.tenantId,
                requestId: requestId,
                after: {
                  'kind': 'staff',
                  'role': cur['role'],
                  'accountState': inv['accountState'],
                },
              ),
            ),
          ],
        );
      },
    );
    return _deliver(t.tenantId, created, send: sendEmail);
  }

  // --------------------------------------------------------------- doctor

  Future<Map<String, Object?>> createForDoctor(
    TenantContext t,
    String doctorId, {
    String? requestId,
    bool sendEmail = true,
  }) async {
    t.require(ClinicPermission.staffInvite);
    t.require(ClinicPermission.doctorsUpdate);
    if (!ClinicRolePolicy.canGrant(t.role, ClinicRole.doctor)) {
      throw const ApiException.forbidden(
        'You are not allowed to grant that role.',
      );
    }
    final head = await _doctors.loadVisible(t, doctorId);
    final headEmail = '${head['email'] ?? ''}'.toLowerCase();
    if (headEmail.isEmpty) {
      throw const ApiException.conflict(
        'Add an email address to the doctor profile first.',
      );
    }
    if (head['uid'] != null) {
      throw const ApiException.conflict(
        'This doctor already has a linked account.',
      );
    }
    if (head['accountStatus'] == 'invited') {
      throw const ApiException.conflict(
        'An invitation already exists. Resend or revoke it instead.',
      );
    }
    // checked again inside the transaction; here so that a request that
    // cannot succeed never creates a login
    if (head['status'] != 'active') {
      throw const ApiException.conflict(
        'Only an active doctor can be invited.',
      );
    }
    final hasBranch = await _d.store.query(
      DocQuery(
        _d.path(t, DoctorService.assignments),
        filters: [
          QueryFilter('doctorId', FilterOp.eq, doctorId),
          const QueryFilter('status', FilterOp.eq, 'active'),
        ],
        limit: 1,
      ),
    );
    if (hasBranch.isEmpty) {
      throw const ApiException.conflict(
        'Assign the doctor to at least one branch first.',
      );
    }
    final login = await _provision(t, headEmail, head['fullName'] as String?);
    final invId = 'inv_${newId(length: 12)}';
    final token = newInvitationToken();
    final now = _d.now;
    final created = await _d.store.transaction((tx) async {
      final doc = await tx.get(_d.path(t, 'doctors', doctorId));
      if (doc == null) throw const ApiException.notFound('Doctor not found.');
      if (doc['status'] != 'active') {
        throw const ApiException.conflict(
          'Only an active doctor can be invited.',
        );
      }
      if (doc['uid'] != null) {
        throw const ApiException.conflict(
          'This doctor already has a linked account.',
        );
      }
      if (doc['accountStatus'] == 'invited') {
        throw const ApiException.conflict(
          'An invitation already exists. Resend or revoke it instead.',
        );
      }
      // The invitation goes to the e-mail on the profile only; an admin cannot
      // aim it at a different address, so they cannot capture someone else's
      // account.
      final email = '${doc['email'] ?? ''}'.toLowerCase();
      if (email != headEmail) {
        throw const ApiException.conflict(
          'The profile changed. Please try again.',
        );
      }
      final assigned = await tx.query(
        DocQuery(
          _d.path(t, DoctorService.assignments),
          filters: [
            QueryFilter('doctorId', FilterOp.eq, doctorId),
            const QueryFilter('status', FilterOp.eq, 'active'),
          ],
          limit: 100,
        ),
      );
      if (assigned.isEmpty) {
        throw const ApiException.conflict(
          'Assign the doctor to at least one branch first.',
        );
      }
      final inv = <String, Object?>{
        'invitationId': invId,
        'tenantId': t.tenantId,
        'kind': 'doctor',
        'subjectId': doctorId,
        'email': email,
        'uid': login.uid,
        'accountState': login.isNew ? 'new' : 'existing',
        'role': ClinicRole.doctor.wireName,
        'allBranches': false,
        'branchIds': [for (final a in assigned) a.data['branchId']],
        'tokenHash': hashInvitationToken(token),
        'status': 'pending',
        'expiresAt': now.add(invitationTtl),
        'resendCount': 0,
        'createdAt': now,
        'createdBy': t.uid,
      };
      tx.write([
        CreateOp(_d.path(t, collection, invId), inv),
        UpdateOp(_d.path(t, 'doctors', doctorId), {
          'accountStatus': 'invited',
          'invitationId': invId,
          'updatedAt': now,
          'updatedBy': t.uid,
        }),
        _d.audit.op(
          AuditEntry(
            actor: _d.actorOf(t),
            action: 'invitation.created',
            targetType: 'invitation',
            targetId: invId,
            tenantId: t.tenantId,
            requestId: requestId,
            after: {'kind': 'doctor', 'accountState': inv['accountState']},
          ),
        ),
      ]);
      return _withSecret(inv, token);
    });
    return _deliver(t.tenantId, created, send: sendEmail);
  }

  // ------------------------------------------------------ resend / revoke

  Future<Map<String, Object?>> _loadForAdmin(TenantContext t, String id) async {
    t.require(ClinicPermission.staffInvite);
    final inv = await _d.store.get(_d.path(t, collection, id));
    if (inv == null) throw const ApiException.notFound('Invitation not found.');
    if (inv['kind'] == 'staff') {
      final s = await _staff.load(t, '${inv['subjectId']}');
      _staff.manageCheck(t, s);
    } else {
      t.require(ClinicPermission.doctorsUpdate);
      await _doctors.loadVisible(t, '${inv['subjectId']}');
    }
    return inv;
  }

  Future<Map<String, Object?>> resend(
    TenantContext t,
    String id, {
    String? requestId,
  }) async {
    final head = await _loadForAdmin(t, id);
    if (head['status'] != 'pending') {
      throw const ApiException.conflict(
        'Only a pending invitation can be resent.',
      );
    }
    // Invitations from before ADR 117 have no login yet: provision it now.
    // Otherwise only re-send the e-mail while nobody has set a password.
    final ProvisionedLogin login = head['uid'] == null
        ? await _provision(t, '${head['email']}', null)
        : ProvisionedLogin(
            uid: '${head['uid']}',
            isNew:
                head['accountState'] != 'existing' &&
                await _provisioner.stillWithoutPassword('${head['uid']}'),
          );
    final token = newInvitationToken();
    final now = _d.now;
    final updated = await _d.store.transaction((tx) async {
      final cur = await tx.get(_d.path(t, collection, id));
      if (cur == null || cur['status'] != 'pending') {
        throw const ApiException.conflict(
          'Only a pending invitation can be resent.',
        );
      }
      final patch = {
        // a new secret replaces the old one: the previous link stops working
        'tokenHash': hashInvitationToken(token),
        'expiresAt': now.add(invitationTtl),
        'resendCount': ((cur['resendCount'] as int?) ?? 0) + 1,
        'lastSentAt': now,
        'uid': login.uid,
        'accountState':
            cur['accountState'] ?? (login.isNew ? 'new' : 'existing'),
      };
      tx.write([
        UpdateOp(_d.path(t, collection, id), patch),
        if (cur['kind'] == 'staff')
          UpdateOp(_d.path(t, 'staff', '${cur['subjectId']}'), {
            'status': 'invited',
            'invitationExpiresAt': patch['expiresAt'],
            'updatedAt': now,
          }),
        _d.audit.op(
          AuditEntry(
            actor: _d.actorOf(t),
            action: 'invitation.resent',
            targetType: 'invitation',
            targetId: id,
            tenantId: t.tenantId,
            requestId: requestId,
          ),
        ),
      ]);
      return _withSecret({...cur, ...patch}, token);
    });
    return _deliver(t.tenantId, updated, send: login.isNew);
  }

  Future<Map<String, Object?>> revoke(
    TenantContext t,
    String id, {
    String? requestId,
  }) async {
    await _loadForAdmin(t, id);
    final now = _d.now;
    return _d.store.transaction((tx) async {
      final cur = await tx.get(_d.path(t, collection, id));
      if (cur == null || cur['status'] != 'pending') {
        throw const ApiException.conflict(
          'Only a pending invitation can be revoked.',
        );
      }
      final patch = {
        'status': 'revoked',
        'tokenHash': null,
        'revokedAt': now,
        'revokedBy': t.uid,
      };
      tx.write([
        UpdateOp(_d.path(t, collection, id), patch),
        ...await _releaseOps(tx, t.tenantId, cur, now),
        _d.audit.op(
          AuditEntry(
            actor: _d.actorOf(t),
            action: 'invitation.revoked',
            targetType: 'invitation',
            targetId: id,
            tenantId: t.tenantId,
            requestId: requestId,
          ),
        ),
      ]);
      return present({...cur, ...patch});
    });
  }

  /// Puts the staff / doctor profile back to "no login" when an invitation
  /// ends without being accepted (revoked or declined).
  Future<List<WriteOp>> _releaseOps(
    TxContext tx,
    String tenantId,
    Map<String, Object?> inv,
    DateTime now,
  ) async {
    final subject = '${inv['subjectId']}';
    if (inv['kind'] == 'staff') {
      final s = await tx.get('tenants/$tenantId/staff/$subject');
      final release = _d.seats.release(
        tenantId,
        SeatKind.staff,
        s?['seatSlot'],
      );
      return [
        UpdateOp('tenants/$tenantId/staff/$subject', {
          'status': 'inactive',
          'seatSlot': null,
          'invitationId': null,
          'invitationExpiresAt': null,
          'updatedAt': now,
        }),
        ?release,
      ];
    }
    return [
      UpdateOp('tenants/$tenantId/doctors/$subject', {
        'accountStatus': 'none',
        'invitationId': null,
        'updatedAt': now,
      }),
    ];
  }

  // ----------------------------------------------------------------- reads

  /// Never includes the hash or the token.
  Map<String, Object?> present(Map<String, Object?> inv) {
    // neither the secret's hash nor the bound login's uid leaves the server
    final m = (jsonSafe(inv)! as Map<String, Object?>)
      ..remove('tokenHash')
      ..remove('uid');
    final exp = inv['expiresAt'];
    m['effectiveStatus'] =
        m['status'] == 'pending' && exp is DateTime && !exp.isAfter(_d.now)
        ? 'expired'
        : m['status'];
    return m;
  }

  Future<Paged> list(
    TenantContext t,
    Request request, {
    String? status,
    String? kind,
  }) async {
    t.require(ClinicPermission.staffInvite);
    if (status != null &&
        !const {'pending', 'accepted', 'revoked'}.contains(status)) {
      throw const ApiException.badRequest('status has an unsupported value.');
    }
    if (kind != null && kind != 'staff' && kind != 'doctor') {
      throw const ApiException.badRequest('kind has an unsupported value.');
    }
    final page = await runPaged(
      _d.store,
      DocQuery(
        _d.path(t, collection),
        filters: [
          if (status != null) QueryFilter('status', FilterOp.eq, status),
          if (kind != null) QueryFilter('kind', FilterOp.eq, kind),
        ],
        orderBy: const OrderBy('createdAt', descending: true),
      ),
      request,
    );
    if (t.scope.allBranches) return page;
    // scoped managers only see invitations whose scope is inside theirs
    return Paged(
      page.docs
          .where(
            (d) =>
                d.data['allBranches'] != true &&
                t.scope.containsAll(
                  ((d.data['branchIds'] as List?) ?? const []).cast<String>(),
                ),
          )
          .toList(),
      page.meta,
    );
  }

  // ---------------------------------------------------------------- accept

  /// Accepts an invitation for the authenticated caller by its token. There
  /// is no tenant context yet: the invitation itself carries the tenant, role
  /// and branch scope, and the caller can change none of them.
  Future<Map<String, Object?>> accept(
    AuthContext caller,
    String token, {
    String? requestId,
  }) async {
    final found = await _findByToken(token);
    if (found == null) throw _invalidInvitation;
    return _acceptGuarded(
      caller,
      found.tenantId,
      found.invId,
      requestId: requestId,
      tokenHash: hashInvitationToken(token),
    );
  }

  /// Pending invitations bound to the caller's login (an existing login a
  /// clinic added, or a new one not activated yet).
  Future<List<Map<String, Object?>>> pendingFor(AuthContext caller) async {
    final docs = await _boundTo(caller.user.uid);
    final out = <Map<String, Object?>>[];
    for (final d in docs) {
      final segs = d.path.split('/');
      final tenant = await _d.store.get('tenants/${segs[1]}');
      out.add({
        'invitationId': d.data['invitationId'],
        'tenantId': segs[1],
        'clinicName': tenant?['clinicName'],
        'kind': d.data['kind'],
        'role': d.data['role'],
        'expiresAt': (d.data['expiresAt'] as DateTime?)
            ?.toUtc()
            .toIso8601String(),
      });
    }
    return out;
  }

  /// The caller accepts an invitation bound to their login (no token needed:
  /// the binding to their uid, set by the clinic, is the proof).
  Future<Map<String, Object?>> acceptOwn(
    AuthContext caller,
    String tenantId,
    String invId, {
    String? requestId,
  }) => _acceptGuarded(caller, tenantId, invId, requestId: requestId);

  /// The caller turns down an invitation bound to their login.
  Future<void> declineOwn(
    AuthContext caller,
    String tenantId,
    String invId, {
    String? requestId,
  }) async {
    final now = _d.now;
    final uid = caller.user.uid;
    await _d.store.transaction((tx) async {
      final path = 'tenants/$tenantId/$collection/$invId';
      final inv = await tx.get(path);
      if (inv == null || inv['status'] != 'pending' || inv['uid'] != uid) {
        throw const ApiException.notFound('Invitation not found.');
      }
      tx.write([
        UpdateOp(path, {
          'status': 'declined',
          'tokenHash': null,
          'declinedAt': now,
        }),
        ...await _releaseOps(tx, tenantId, inv, now),
        _d.audit.op(
          AuditEntry(
            actor: Actor(uid, 'invitee'),
            action: 'invitation.declined',
            targetType: 'invitation',
            targetId: invId,
            tenantId: tenantId,
            requestId: requestId,
          ),
        ),
      ]);
    });
  }

  /// Sign-in hook (ADR 117): accepts every pending invitation that a clinic
  /// created together with this login (`accountState: new`). Invitations for
  /// a login that already existed wait for an explicit [acceptOwn]. Returns
  /// how many were accepted; a single failure never blocks the sign-in.
  Future<int> autoActivate(AuthContext caller, {String? requestId}) async {
    var accepted = 0;
    for (final d in await _boundTo(caller.user.uid)) {
      if (d.data['accountState'] != 'new') continue;
      final segs = d.path.split('/');
      try {
        await _acceptGuarded(caller, segs[1], segs[3], requestId: requestId);
        accepted++;
      } on ApiException {
        // denied and audited; the clinic sees it as still pending
      }
    }
    return accepted;
  }

  // ------------------------------------------------------- activation link

  /// What the public activation page shows for [token]: whether its holder
  /// may choose the first password, or must sign in.
  Future<Map<String, Object?>?> activationInfo(String token) async {
    final found = await _findByToken(token);
    if (found == null) return null;
    final inv = found.data;
    final exp = inv['expiresAt'];
    if (inv['status'] != 'pending' ||
        exp is! DateTime ||
        !exp.isAfter(_d.now)) {
      return null;
    }
    final uid = inv['uid'] as String?;
    final canSetPassword =
        uid != null &&
        inv['accountState'] == 'new' &&
        await _provisioner.stillWithoutPassword(uid);
    final tenant = await _d.store.get('tenants/${found.tenantId}');
    return {
      'kind': inv['kind'],
      'email': inv['email'],
      'clinicName': tenant?['clinicName'],
      'role': inv['role'],
      'next': canSetPassword ? 'set_password' : 'sign_in',
      'uid': uid, // internal; stripped by the route
    };
  }

  Future<({String tenantId, String invId, DocData data})?> _findByToken(
    String token,
  ) async {
    if (!token.startsWith('ecinv_') ||
        token.length < 20 ||
        token.length > 120) {
      return null;
    }
    final found = await _d.store.query(
      DocQuery(
        collection,
        collectionGroup: true,
        filters: [
          QueryFilter('tokenHash', FilterOp.eq, hashInvitationToken(token)),
        ],
        limit: 2,
      ),
    );
    if (found.length != 1) return null;
    final segs = found.single.path.split('/');
    if (segs.length != 4 || segs[0] != 'tenants') return null;
    return (tenantId: segs[1], invId: segs[3], data: found.single.data);
  }

  /// Pending, unexpired invitations bound to [uid], across clinics.
  Future<List<StoredDoc>> _boundTo(String uid) async {
    final docs = await _d.store.query(
      DocQuery(
        collection,
        collectionGroup: true,
        filters: [QueryFilter('uid', FilterOp.eq, uid)],
        limit: 50,
      ),
    );
    final now = _d.now;
    return [
      for (final d in docs)
        if (d.data['status'] == 'pending' &&
            d.data['expiresAt'] is DateTime &&
            (d.data['expiresAt'] as DateTime).isAfter(now) &&
            d.path.split('/').length == 4)
          d,
    ];
  }

  Future<Map<String, Object?>> _acceptGuarded(
    AuthContext caller,
    String tenantId,
    String invId, {
    String? requestId,
    String? tokenHash,
  }) async {
    final uid = caller.user.uid;
    try {
      return await _activate(
        caller,
        tenantId,
        invId,
        requestId: requestId,
        tokenHash: tokenHash,
      );
    } on _Denied catch (e) {
      await _d.audit.record(
        AuditEntry(
          actor: Actor(uid, 'invitee'),
          action: 'invitation.accept_denied',
          targetType: 'invitation',
          targetId: invId,
          tenantId: tenantId,
          reason: e.reason,
          requestId: requestId,
        ),
      );
      throw _invalidInvitation;
    }
  }

  /// Accepts invitation [invId] of [tenantId] for [caller]. With [tokenHash]
  /// the caller proved possession of the link; without it the invitation
  /// must be bound to the caller's uid.
  Future<Map<String, Object?>> _activate(
    AuthContext caller,
    String tenantId,
    String invId, {
    String? requestId,
    String? tokenHash,
  }) {
    final now = _d.now;
    final uid = caller.user.uid;
    final email = (caller.identity.email ?? '').toLowerCase();
    return _d.store.transaction((tx) async {
      final inv = await tx.get('tenants/$tenantId/$collection/$invId');
      if (inv == null ||
          inv['status'] != 'pending' ||
          (tokenHash != null && inv['tokenHash'] != tokenHash)) {
        throw const _Denied('not_pending');
      }
      final exp = inv['expiresAt'] as DateTime?;
      if (exp == null || !exp.isAfter(now)) throw const _Denied('expired');
      final bound = inv['uid'] as String?;
      if (!caller.identity.emailVerified ||
          email.isEmpty ||
          email != '${inv['email']}'.toLowerCase() ||
          // bound to a login: only that login may accept, link or not
          (bound != null && bound != uid) ||
          (bound == null && tokenHash == null)) {
        throw const _Denied('identity_mismatch');
      }
      final memberPath = 'tenants/$tenantId/members/$uid';
      if (await tx.get(memberPath) != null) {
        throw const _Denied('already_member');
      }

      final kind = inv['kind'] as String;
      final subject = '${inv['subjectId']}';
      var branchIds = ((inv['branchIds'] as List?) ?? const []).cast<String>();
      final allBranches = inv['allBranches'] == true;
      final role = inv['role'] as String;
      final ops = <WriteOp>[];
      if (kind == 'staff') {
        final s = await tx.get('tenants/$tenantId/staff/$subject');
        if (s == null ||
            s['status'] != 'invited' ||
            s['invitationId'] != invId ||
            s['uid'] != null) {
          throw const _Denied('profile_changed');
        }
        ops.add(
          UpdateOp('tenants/$tenantId/staff/$subject', {
            'uid': uid,
            'status': 'active',
            'invitationExpiresAt': null,
            'updatedAt': now,
            'updatedBy': uid,
          }),
        );
      } else {
        final doc = await tx.get('tenants/$tenantId/doctors/$subject');
        if (doc == null ||
            doc['status'] != 'active' ||
            doc['invitationId'] != invId ||
            doc['uid'] != null) {
          throw const _Denied('profile_changed');
        }
        // the doctor's branches are whatever they are assigned to right now
        final assigned = await tx.query(
          DocQuery(
            'tenants/$tenantId/${DoctorService.assignments}',
            filters: [
              QueryFilter('doctorId', FilterOp.eq, subject),
              const QueryFilter('status', FilterOp.eq, 'active'),
            ],
            limit: 100,
          ),
        );
        branchIds = [for (final a in assigned) a.data['branchId']! as String];
        if (branchIds.isEmpty) throw const _Denied('no_branches');
        ops.add(
          UpdateOp('tenants/$tenantId/doctors/$subject', {
            'uid': uid,
            'accountStatus': 'linked',
            'invitationId': null,
            'updatedAt': now,
            'updatedBy': uid,
          }),
        );
      }
      tx.write([
        CreateOp(memberPath, {
          'uid': uid,
          'role': role,
          'status': 'active',
          'allBranches': allBranches,
          'branchIds': branchIds,
          'permissionOverrides': <String, Object?>{},
          if (kind == 'staff') 'staffId': subject else 'doctorId': subject,
          'displayName': caller.user.displayName,
          'email': email,
          'source': 'invitation',
          'invitationId': invId,
          'createdAt': now,
          'createdBy': inv['createdBy'],
        }),
        UpdateOp('tenants/$tenantId/$collection/$invId', {
          'status': 'accepted',
          'tokenHash': null,
          'acceptedAt': now,
          'acceptedBy': uid,
        }),
        ...ops,
        _d.audit.op(
          AuditEntry(
            actor: Actor(uid, role),
            action: 'invitation.accepted',
            targetType: 'invitation',
            targetId: invId,
            tenantId: tenantId,
            requestId: requestId,
            after: {
              'role': role,
              'kind': kind,
              'via': tokenHash != null ? 'link' : 'login',
            },
          ),
        ),
      ]);
      return {
        'tenantId': tenantId,
        'role': role,
        'allBranches': allBranches,
        'branchIds': branchIds,
      };
    });
  }
}

class _Denied implements Exception {
  const _Denied(this.reason);
  final String reason;
}
