import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../core/data/document_store.dart';
import '../../core/errors/api_exception.dart';
import '../../core/logging/app_logger.dart';
import '../../core/middleware/rate_limit_middleware.dart' show clientKeyOf;
import '../../core/responses/responses.dart';
import '../../core/security/rate_limiter.dart';
import '../../core/validation/request_validator.dart';
import '../auth/application/account_provisioner.dart';
import '../auth/application/auth_context_keys.dart';
import '../auth/domain/auth_context.dart';
import '../auth/presentation/auth_routes.dart';
import '../billing/billing_module.dart';
import '../billing/gateway/provider.dart';
import '../clinical/clinical_module.dart';
import '../compliance/compliance_profile_service.dart';
import '../compliance/compliance_routes.dart';
import '../compliance/tenant_compliance_service.dart';
import '../imports/import_routes.dart';
import '../imports/import_service.dart';
import '../imports/import_specs.dart';
import '../laboratory/lab_module.dart';
import '../notifications/notification_core.dart';
import '../notifications/notification_hub.dart';
import '../notifications/notification_module.dart';
import '../notifications/notification_service.dart';
import '../patients/patient_module.dart';
import '../platform/audit/audit_service.dart';
import '../platform/common/paging.dart';
import '../platform/countries/country_resolver.dart';
import '../platform/entitlements/entitlement_service.dart';
import '../platform/plan_requests/plan_change_service.dart';
import '../platform/subscriptions/subscription_service.dart';
import '../portal/portal_module.dart';
import '../reports/export_service.dart';
import '../reports/report_module.dart';
import '../reports/report_service.dart';
import '../scheduling/scheduling_module.dart';
import 'branches/branch_service.dart';
import 'common/clinic_deps.dart';
import 'common/object_storage.dart';
import 'common/seat_service.dart';
import 'common/tenant_context.dart';
import 'doctors/doctor_service.dart';
import 'invitations/invitation_service.dart';
import 'members/member_service.dart';
import 'plan/plan_routes.dart';
import 'roles/role_permission_service.dart';
import 'settings/clinic_service.dart';
import 'staff/staff_service.dart';

final RegExp _idPattern = RegExp(r'^[A-Za-z0-9_\-]{3,64}$');

/// Clinic administration: profile, settings, branches, doctors, staff,
/// invitations, roles and members. Every route sits behind
/// `AuthModule.protect()` and then resolves the caller's tenant context from
/// server-side memberships; permission and branch checks happen in the
/// services (never in the client).
class ClinicModule {
  ClinicModule({
    required this.auth,
    required DocumentStore store,
    required ObjectStorage storage,
    FcmSender fcm = const UnconfiguredFcmSender(),
    Map<String, MessageProvider> messageProviders = const {},
    Map<String, PaymentProvider>? paymentProviders,
    CredentialResolver? paymentCredentials,
    DateTime Function()? clock,
    AppLogger? logger,
    String? deploymentRegion,
    RateLimiter? writeLimiter,
    RateLimiter? inviteLimiter,
    RateLimiter? acceptLimiter,
    RateLimiter? identityLimiter,
    RateLimiter? familyLimiter,
    RateLimiter? activationLimiter,
    this.allowPatientSelfSignup = false,
  }) : deps = ClinicDeps(
         store: store,
         audit: AuditService(store, clock: clock),
         seats: SeatService(store, clock: clock),
         entitlements: EntitlementService(store, clock: clock),
         clock: clock,
         logger: logger,
       ),
       writes =
           writeLimiter ??
           RateLimiter(maxRequests: 120, window: const Duration(minutes: 1)),
       identityLimits =
           identityLimiter ??
           RateLimiter(maxRequests: 10, window: const Duration(hours: 1)),
       familyLimits =
           familyLimiter ??
           RateLimiter(maxRequests: 60, window: const Duration(hours: 1)),
       activations =
           activationLimiter ??
           RateLimiter(maxRequests: 20, window: const Duration(minutes: 15)),
       accepts =
           acceptLimiter ??
           RateLimiter(maxRequests: 10, window: const Duration(hours: 1)),
       invites =
           inviteLimiter ??
           RateLimiter(maxRequests: 30, window: const Duration(hours: 1)) {
    compliance = TenantComplianceService(
      store,
      deps.audit,
      ComplianceProfileService(store, deps.audit, clock: clock),
      storage,
      clock: clock,
    );
    countryConfig = CountryConfigResolver(
      store,
      deps.countries,
      deploymentRegion: deploymentRegion,
    );
    clinic = ClinicService(deps, storage);
    branches = BranchService(deps);
    doctors = DoctorService(deps, branches);
    staff = StaffService(deps, branches);
    provisioner = AccountProvisioner(auth.authAdmin, logger: logger);
    invitations = InvitationService(deps, staff, doctors, provisioner);
    auth.activationHooks.add(invitations.autoActivate);
    rolePermissions = RolePermissionService(deps);
    members = MemberService(deps, staff, branches, rolePermissions);
    patients = PatientModule(deps, storage, provisioner: provisioner);
    auth.activationHooks.add(patients.appAccess.autoActivate);
    scheduling = SchedulingModule(deps, patients.support);
    clinical = ClinicalModule(deps, patients.support, scheduling);
    billing = BillingModule(
      deps,
      patients.support,
      scheduling.support,
      paymentProviders: paymentProviders,
      credentials: paymentCredentials,
    );
    lab = LabModule(
      deps,
      patients.support,
      scheduling.support,
      clinical.support,
      storage,
    );
    portal = PortalModule(deps, patients, scheduling, storage);
    lab.support.notifier = portal.notifier;
    hub = NotificationHub(deps, fcm: fcm, providers: messageProviders);
    portal.notifier.hub = hub;
    compliance.notifier =
        ({
          required tenantId,
          required staffUid,
          required dedupeKey,
          required title,
          required body,
        }) async {
          await hub.emit(
            tenantId: tenantId,
            type: 'compliance_expiry',
            dedupeKey: dedupeKey,
            staffUid: staffUid,
            resourceType: 'compliance',
            fallbackTitle: title,
            fallbackBody: body,
          );
        };
    hub.tenantScans.add((tenantId) async {
      await compliance.scanExpiries(tenantId);
    });
    scheduling.onEvent = (t, type, d) async {
      final pid = d['patientId'];
      final id = '${d['appointmentId'] ?? d['entryId']}';
      final resourceType = d['appointmentId'] != null ? 'appointment' : 'queue';
      final when = '${d['startUtc'] ?? ''}:${d['recallCount'] ?? ''}';
      final patientText = _patientEventText[type];
      if (pid != null && patientText != null) {
        final eventId = await hub.emit(
          tenantId: t.tenantId,
          type: type,
          dedupeKey: 'staff:$type:$id:$when',
          branchId: d['branchId'] as String?,
          patientId: '$pid',
          resourceType: resourceType,
          resourceId: id,
          fallbackTitle: patientText.$1,
          fallbackBody: patientText.$2,
        );
        await hub.processNow(t.tenantId, eventId);
      }
      // the appointment's doctor hears about changes to their day, unless
      // they made the change themselves
      final doctorText = doctorAppointmentText[type];
      final doctorId = d['doctorId'];
      if (doctorId is String && doctorText != null) {
        final eventId = await hub.emit(
          tenantId: t.tenantId,
          type: type,
          dedupeKey: 'doctor:$type:$id:$when',
          branchId: d['branchId'] as String?,
          staffDoctorId: doctorId,
          actorUid: t.uid,
          resourceType: resourceType,
          resourceId: id,
          fallbackTitle: doctorText.$1,
          fallbackBody: doctorText.$2,
        );
        await hub.processNow(t.tenantId, eventId);
      }
    };
    notifications = NotificationService(deps, hub, fcm, messageProviders);
    planChanges = PlanChangeService(
      store,
      deps.audit,
      SubscriptionService(store, deps.audit, clock: clock),
      deps.entitlements,
      clock: clock,
    );
    reports = ReportService(deps, scheduling.support);
    exports = ExportService(deps, reports, storage);
    clinical.support.notifier = portal.notifier;
    billing.support.notifier = portal.notifier;
    imports = ImportService(
      deps,
      currency: billing.support.currency,
      targets: {
        ImportKind.patients:
            (t, body, {required dryRun, requestId, idempotencyKey}) =>
                patients.patients.create(
                  t,
                  body,
                  requestId: requestId,
                  idempotencyKey: idempotencyKey,
                  dryRun: dryRun,
                ),
        ImportKind.doctors:
            (t, body, {required dryRun, requestId, idempotencyKey}) =>
                doctors.create(t, body, requestId: requestId, dryRun: dryRun),
        ImportKind.staff:
            (t, body, {required dryRun, requestId, idempotencyKey}) =>
                staff.create(t, body, requestId: requestId, dryRun: dryRun),
        ImportKind.services:
            (t, body, {required dryRun, requestId, idempotencyKey}) => billing
                .catalogue
                .create(t, body, requestId: requestId, dryRun: dryRun),
        ImportKind.appointmentTypes:
            (t, body, {required dryRun, requestId, idempotencyKey}) =>
                scheduling.types.create(
                  t,
                  body,
                  requestId: requestId,
                  dryRun: dryRun,
                ),
      },
    );
  }

  final AuthModule auth;
  final ClinicDeps deps;
  final RateLimiter writes;
  final RateLimiter invites;
  final RateLimiter accepts;

  /// Per-IP limit for the public activation-link endpoints.
  final RateLimiter activations;

  /// Whether signed-in users may create their own patient account. Off by
  /// default: patients get access from a clinic (ADR 117).
  final bool allowPatientSelfSignup;
  final RateLimiter identityLimits;
  final RateLimiter familyLimits;
  late final PatientModule patients;
  late final SchedulingModule scheduling;
  late final ClinicalModule clinical;
  late final BillingModule billing;
  late final LabModule lab;
  late final NotificationHub hub;
  late final NotificationService notifications;

  /// The clinic side of plan change requests (ADR 119). Decisions are made
  /// by the platform module, which calls [notifyPlanChangeDecided].
  late final PlanChangeService planChanges;
  late final ReportService reports;
  late final ExportService exports;
  late final ImportService imports;
  late final PortalModule portal;
  late final ClinicService clinic;
  late final BranchService branches;
  late final CountryConfigResolver countryConfig;
  late final TenantComplianceService compliance;
  late final DoctorService doctors;
  late final StaffService staff;
  late final InvitationService invitations;
  late final AccountProvisioner provisioner;
  late final MemberService members;
  late final RolePermissionService rolePermissions;

  static const String _v1 = apiV1Prefix;

  // --------------------------------------------------------------- plumbing

  /// Wraps [h] `(Request, TenantContext[, String pathParam…])`.
  Handler secured(
    Function h, {
    bool write = false,
    RateLimiter? limiter,
    bool subscriptionExempt = false,
  }) {
    Future<Response> dispatch(Request req) async {
      final authCtx = authContextOf(req);
      final limit = (limiter ?? (write ? writes : null))?.hit(authCtx.user.uid);
      if (limit != null) {
        throw const ApiException(
          ApiErrorCode.rateLimited,
          'Too many requests. Please slow down.',
        );
      }
      final t = await resolveTenantContext(
        auth: authCtx,
        request: req,
        entitlements: deps.entitlements,
        write: write,
        rolePermissions: rolePermissions.effective,
        subscriptionExempt: subscriptionExempt,
      );
      final r = Function.apply(h, [req, t, ...req.params.values]);
      return await r as Response;
    }

    return const Pipeline().addMiddleware(auth.protect()).addHandler(dispatch);
  }

  /// For callers who may not belong to any clinic yet (accepting an
  /// invitation): authenticated, active account, no tenant context.
  Handler userSecured(
    Future<Response> Function(Request, AuthContext) h, {
    required RateLimiter limiter,
  }) {
    Future<Response> dispatch(Request req) async {
      final ctx = authContextOf(req);
      if (limiter.hit(ctx.user.uid) != null) {
        throw const ApiException(
          ApiErrorCode.rateLimited,
          'Too many attempts. Please try again later.',
        );
      }
      return h(req, ctx);
    }

    return const Pipeline().addMiddleware(auth.protect()).addHandler(dispatch);
  }

  String? rid(Request r) => requestIdOf(r);

  String id(String raw) {
    if (!_idPattern.hasMatch(raw)) throw const ApiException.notFound();
    return raw;
  }

  Future<Map<String, Object?>> body(Request r) => readJsonObject(r);

  Future<Map<String, Object?>> optionalBody(Request r) async =>
      r.contentLength == 0 ? {} : readJsonObject(r);

  String? query(Request r, String name, {int max = 100}) {
    final v = r.url.queryParameters[name]?.trim();
    if (v == null || v.isEmpty) return null;
    if (v.length > max) throw ApiException.badRequest('$name is too long.');
    return v;
  }

  Response list(
    Request request,
    Paged page,
    Map<String, Object?> Function(StoredDoc) map,
  ) => ok(request, page.docs.map(map).toList(), page: page.meta);

  Actor actor(TenantContext t) => deps.actorOf(t);

  /// Tells the person who asked for a plan change what the platform team
  /// decided (in-app, and push where the clinic has it). No prices in the
  /// text; the Plan page shows the details.
  Future<void> notifyPlanChangeDecided(Map<String, Object?> request) async {
    final tenantId = request['tenantId'] as String?;
    final uid = request['requestedBy'] as String?;
    final id = request['requestId'] as String?;
    if (tenantId == null || uid == null || id == null) return;
    final approved = request['status'] == PlanChangeStatus.approved;
    final eventId = await hub.emit(
      tenantId: tenantId,
      type: 'plan_change_decided',
      dedupeKey: 'plan_change:$id:${request['status']}',
      staffUid: uid,
      resourceType: 'plan_change_request',
      resourceId: id,
      fallbackTitle: approved
          ? 'Plan change approved'
          : 'Plan change not approved',
      fallbackBody: approved
          ? 'Your clinic has moved to the plan you asked for.'
          : 'The platform team did not approve your plan change. Open Plan '
                'for their note.',
    );
    await hub.processNow(tenantId, eventId);
  }

  // ----------------------------------------------------- activation link

  /// Public endpoints behind the activation link a clinic shares by hand
  /// (ADR 117): `GET` says what the link allows, `POST` lets the holder of a
  /// link for a **new** login choose its first password. Nobody is signed in
  /// here, so requests are limited per IP and every failure looks the same.
  void _registerActivationRoutes(Router r) {
    const invalid = ApiException.badRequest(
      'This link is invalid or has expired. Ask your clinic for a new one.',
    );

    void limit(Request req) {
      final key = clientKeyOf(req, trustForwardedFor: auth.trustForwardedFor);
      if (activations.hit(key) != null) {
        throw const ApiException(
          ApiErrorCode.rateLimited,
          'Too many attempts. Please try again later.',
        );
      }
    }

    Future<Map<String, Object?>> info(String token) async {
      final found = token.startsWith('ecpat_')
          ? await patients.appAccess.activationInfo(token)
          : await invitations.activationInfo(token);
      if (found == null) throw invalid;
      return found;
    }

    Map<String, Object?> public(Map<String, Object?> i) =>
        Map.of(i)..remove('uid');

    r.get('$_v1/account-activation', (Request req) async {
      limit(req);
      final token = req.url.queryParameters['token'] ?? '';
      return ok(req, public(await info(token)));
    });
    r.post('$_v1/account-activation', (Request req) async {
      limit(req);
      final payload = await body(req);
      final token = payload['token'];
      final password = payload['password'];
      if (payload.keys.any((k) => k != 'token' && k != 'password') ||
          token is! String ||
          password is! String) {
        throw invalid;
      }
      if (password.length < 8 || password.length > 128) {
        throw ApiException.validation([
          const FieldIssue(
            field: 'password',
            code: 'invalid_length',
            message: 'Use 8 to 128 characters.',
          ),
        ]);
      }
      final i = await info(token);
      if (i['next'] != 'set_password') {
        throw const ApiException.conflict(
          'A password is already set for this login. Sign in instead.',
        );
      }
      final uid = '${i['uid']}';
      await provisioner.setFirstPassword(uid, password);
      await deps.audit.record(
        AuditEntry(
          actor: Actor(uid, 'invitee'),
          action: 'account.first_password_set',
          targetType: 'account',
          targetId: uid,
          reason: 'activation_link',
          requestId: rid(req),
        ),
      );
      // the e-mail still has to be verified at the first sign-in
      return ok(req, {...public(i), 'next': 'sign_in'});
    });
  }

  // --------------------------------------------------------------- register

  void register(Router r) {
    registerSchedulingRoutes(this, scheduling, r);
    registerClinicalRoutes(this, clinical, r);
    registerBillingRoutes(this, billing, r);
    registerLabRoutes(this, lab, r);
    registerNotificationRoutes(this, notifications, r);
    registerReportRoutes(this, reports, exports, r);
    registerComplianceRoutes(this, compliance, r);
    registerImportRoutes(this, imports, r);
    registerPlanRoutes(this, planChanges, r);
    registerPortalRoutes(this, portal, r);
    registerPatientRoutes(
      this,
      patients,
      r,
      identityLimiter: identityLimits,
      familyLimiter: familyLimits,
      resendLimiter: invites,
      allowSelfSignup: allowPatientSelfSignup,
    );
    _registerActivationRoutes(r);
    // Clinic profile, settings, logo
    r.get(
      '$_v1/clinics/current',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicView);
        return ok(req, await clinic.getProfile(t));
      }),
    );
    r.patch(
      '$_v1/clinics/current',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicUpdate);
        return ok(
          req,
          await clinic.updateProfile(
            t,
            await body(req),
            actor(t),
            requestId: rid(req),
          ),
        );
      }, write: true),
    );
    r.get(
      '$_v1/clinics/current/country-config',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicView);
        final branchId = query(req, 'branchId');
        if (branchId != null) {
          t.scope.require(id(branchId));
        }
        final locale = query(req, 'locale', max: 12);
        if (locale != null &&
            !RegExp(r'^[A-Za-z]{2,3}([-_][A-Za-z]{2})?$').hasMatch(locale)) {
          throw const ApiException.badRequest('locale is invalid.');
        }
        return ok(
          req,
          await countryConfig.forTenant(
            t.tenantId,
            branchId: branchId,
            userLocale: locale,
          ),
        );
      }),
    );
    r.get(
      '$_v1/clinics/current/settings',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicView);
        return ok(req, await clinic.getSettings(t));
      }),
    );
    r.patch(
      '$_v1/clinics/current/settings',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicSettingsManage);
        return ok(
          req,
          await clinic.updateSettings(
            t,
            await body(req),
            actor(t),
            requestId: rid(req),
          ),
        );
      }, write: true),
    );
    r.put(
      '$_v1/clinics/current/logo',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicUpdate);
        // base64 of up to 512 KB plus JSON framing
        final payload = await readJsonObject(req, maxBytes: 1024 * 1024);
        return ok(
          req,
          await clinic.putLogo(t, payload, actor(t), requestId: rid(req)),
        );
      }, write: true),
    );
    r.get(
      '$_v1/clinics/current/logo',
      secured((Request req, TenantContext t) async {
        t.require(ClinicPermission.clinicView);
        final logo = await clinic.getLogo(t);
        if (logo == null) {
          throw const ApiException.notFound('No logo has been uploaded.');
        }
        return Response.ok(
          Uint8List.fromList(logo.$1),
          headers: {
            'content-type': logo.$2,
            'cache-control': 'private, no-store',
            'x-content-type-options': 'nosniff',
          },
        );
      }),
    );

    // Branches
    r.get(
      '$_v1/branches',
      secured((Request req, TenantContext t) async {
        final page = await branches.list(
          t,
          req,
          status: query(req, 'status'),
          q: query(req, 'q'),
        );
        return list(req, page, (d) => BranchService.present(d.data));
      }),
    );
    r.post(
      '$_v1/branches',
      secured((Request req, TenantContext t) async {
        final out = await branches.create(
          t,
          await body(req),
          requestId: rid(req),
          idempotencyKey: req.headers['idempotency-key'],
        );
        return ok(
          req,
          out,
          status: out['idempotentReplay'] == true ? 200 : 201,
        );
      }, write: true),
    );
    r.get(
      '$_v1/branches/<id>',
      secured(
        (Request req, TenantContext t, String bid) async =>
            ok(req, await branches.detail(t, id(bid))),
      ),
    );
    r.patch(
      '$_v1/branches/<id>',
      secured(
        (Request req, TenantContext t, String bid) async => ok(
          req,
          await branches.update(
            t,
            id(bid),
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.post(
      '$_v1/branches/<id>/activate',
      secured(
        (Request req, TenantContext t, String bid) async =>
            ok(req, await branches.activate(t, id(bid), requestId: rid(req))),
        write: true,
      ),
    );
    r.post(
      '$_v1/branches/<id>/deactivate',
      secured(
        (Request req, TenantContext t, String bid) async =>
            ok(req, await branches.deactivate(t, id(bid), requestId: rid(req))),
        write: true,
      ),
    );
    // Doctors
    r.get(
      '$_v1/doctors',
      secured((Request req, TenantContext t) async {
        final page = await doctors.list(
          t,
          req,
          q: query(req, 'q'),
          status: query(req, 'status'),
          specialty: query(req, 'specialty', max: 60),
          branchId: query(req, 'branchId', max: 64),
        );
        return list(req, page, (d) => doctors.present(t, d.data));
      }),
    );
    r.post(
      '$_v1/doctors',
      secured(
        (Request req, TenantContext t) async => ok(
          req,
          await doctors.create(t, await body(req), requestId: rid(req)),
          status: 201,
        ),
        write: true,
      ),
    );
    r.get(
      '$_v1/doctors/<id>',
      secured(
        (Request req, TenantContext t, String did) async =>
            ok(req, await doctors.detail(t, id(did))),
      ),
    );
    r.patch(
      '$_v1/doctors/<id>',
      secured(
        (Request req, TenantContext t, String did) async => ok(
          req,
          await doctors.update(
            t,
            id(did),
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.post(
      '$_v1/doctors/<id>/activate',
      secured(
        (Request req, TenantContext t, String did) async => ok(
          req,
          await doctors.setActive(
            t,
            id(did),
            active: true,
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.post(
      '$_v1/doctors/<id>/deactivate',
      secured(
        (Request req, TenantContext t, String did) async => ok(
          req,
          await doctors.setActive(
            t,
            id(did),
            active: false,
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.get(
      '$_v1/doctors/<id>/branches',
      secured(
        (Request req, TenantContext t, String did) async => ok(
          req,
          await doctors.listAssignments(
            t,
            id(did),
            status: query(req, 'status'),
          ),
        ),
      ),
    );
    r.post(
      '$_v1/doctors/<id>/branches',
      secured(
        (Request req, TenantContext t, String did) async => ok(
          req,
          await doctors.assign(
            t,
            id(did),
            await body(req),
            requestId: rid(req),
          ),
          status: 201,
        ),
        write: true,
      ),
    );
    r.delete(
      '$_v1/doctors/<id>/branches/<branchId>',
      secured((Request req, TenantContext t, String did, String bid) async {
        await doctors.unassign(t, id(did), id(bid), requestId: rid(req));
        return ok(req, {'ended': true});
      }, write: true),
    );
    // Staff
    r.get(
      '$_v1/staff',
      secured((Request req, TenantContext t) async {
        final page = await staff.list(
          t,
          req,
          q: query(req, 'q'),
          status: query(req, 'status'),
          role: query(req, 'role'),
          branchId: query(req, 'branchId', max: 64),
        );
        return list(req, page, (d) => staff.present(d.data));
      }),
    );
    r.post(
      '$_v1/staff',
      secured((Request req, TenantContext t) async {
        final payload = await body(req);
        final invite = payload['invite'] == true;
        final sendEmail = payload['sendEmail'] != false;
        final created = await staff.create(
          t,
          {...payload}
            ..remove('invite')
            ..remove('sendEmail'),
          requestId: rid(req),
        );
        if (!invite) return ok(req, created, status: 201);
        final inv = await invitations.createForStaff(
          t,
          created['staffId']! as String,
          requestId: rid(req),
          sendEmail: sendEmail,
        );
        return ok(req, {
          ...created,
          'status': 'invited',
          'invitation': inv,
        }, status: 201);
      }, write: true),
    );
    r.get(
      '$_v1/staff/<id>',
      secured(
        (Request req, TenantContext t, String sid) async =>
            ok(req, await staff.detail(t, id(sid))),
      ),
    );
    r.patch(
      '$_v1/staff/<id>',
      secured(
        (Request req, TenantContext t, String sid) async => ok(
          req,
          await staff.update(t, id(sid), await body(req), requestId: rid(req)),
        ),
        write: true,
      ),
    );
    r.post(
      '$_v1/staff/<id>/invite',
      secured(
        (Request req, TenantContext t, String sid) async => ok(
          req,
          await invitations.createForStaff(t, id(sid), requestId: rid(req)),
          status: 201,
        ),
        write: true,
        limiter: invites,
      ),
    );
    for (final (path, to) in [
      ('activate', 'active'),
      ('deactivate', 'inactive'),
      ('suspend', 'suspended'),
    ]) {
      r.post(
        '$_v1/staff/<id>/$path',
        secured(
          (Request req, TenantContext t, String sid) async => ok(
            req,
            await staff.setStatus(t, id(sid), to, requestId: rid(req)),
          ),
          write: true,
        ),
      );
    }

    // Invitations
    r.get(
      '$_v1/invitations',
      secured((Request req, TenantContext t) async {
        final page = await invitations.list(
          t,
          req,
          status: query(req, 'status'),
          kind: query(req, 'kind'),
        );
        return list(req, page, (d) => invitations.present(d.data));
      }),
    );
    r.post(
      '$_v1/invitations',
      secured(
        (Request req, TenantContext t) async {
          final payload = await body(req);
          final unknown = payload.keys.where(
            (k) => k != 'staffId' && k != 'doctorId' && k != 'sendEmail',
          );
          final staffId = payload['staffId'];
          final doctorId = payload['doctorId'];
          final sendEmail = payload['sendEmail'] ?? true;
          if (unknown.isNotEmpty ||
              sendEmail is! bool ||
              (staffId == null) == (doctorId == null) ||
              (staffId ?? doctorId) is! String) {
            throw ApiException.validation([
              const FieldIssue(
                field: 'staffId',
                code: 'invalid_value',
                message:
                    'Send exactly one of staffId or doctorId, and sendEmail as true or false.',
              ),
            ]);
          }
          final inv = staffId != null
              ? await invitations.createForStaff(
                  t,
                  id(staffId as String),
                  requestId: rid(req),
                  sendEmail: sendEmail,
                )
              : await invitations.createForDoctor(
                  t,
                  id(doctorId! as String),
                  requestId: rid(req),
                  sendEmail: sendEmail,
                );
          return ok(req, inv, status: 201);
        },
        write: true,
        limiter: invites,
      ),
    );
    r.post(
      '$_v1/invitations/accept',
      userSecured((Request req, AuthContext ctx) async {
        final payload = await body(req);
        final token = payload['token'];
        if (payload.keys.any((k) => k != 'token') || token is! String) {
          throw const ApiException.badRequest(
            'This invitation is invalid or has expired.',
          );
        }
        return ok(
          req,
          await invitations.accept(ctx, token, requestId: rid(req)),
        );
      }, limiter: accepts),
    );
    // Invitations a clinic bound to the caller's own login (ADR 117).
    r.get(
      '$_v1/me/invitations',
      userSecured(
        (Request req, AuthContext ctx) async =>
            ok(req, await invitations.pendingFor(ctx)),
        limiter: writes,
      ),
    );
    r.post(
      '$_v1/me/invitations/<tenantId>/<invId>/accept',
      userSecured((Request req, AuthContext ctx) async {
        final p = req.params;
        return ok(
          req,
          await invitations.acceptOwn(
            ctx,
            id(p['tenantId']!),
            id(p['invId']!),
            requestId: rid(req),
          ),
        );
      }, limiter: accepts),
    );
    r.post(
      '$_v1/me/invitations/<tenantId>/<invId>/decline',
      userSecured((Request req, AuthContext ctx) async {
        final p = req.params;
        await invitations.declineOwn(
          ctx,
          id(p['tenantId']!),
          id(p['invId']!),
          requestId: rid(req),
        );
        return ok(req, {'status': 'declined'});
      }, limiter: accepts),
    );
    r.post(
      '$_v1/invitations/<id>/resend',
      secured(
        (Request req, TenantContext t, String iid) async =>
            ok(req, await invitations.resend(t, id(iid), requestId: rid(req))),
        write: true,
        limiter: invites,
      ),
    );
    r.post(
      '$_v1/invitations/<id>/revoke',
      secured(
        (Request req, TenantContext t, String iid) async =>
            ok(req, await invitations.revoke(t, id(iid), requestId: rid(req))),
        write: true,
      ),
    );

    // Roles, permissions, members
    r.get(
      '$_v1/roles',
      secured(
        (Request req, TenantContext t) async => ok(req, await members.roles(t)),
      ),
    );
    r.put(
      '$_v1/roles/<role>/permissions',
      secured(
        (Request req, TenantContext t, String role) async => ok(
          req,
          await rolePermissions.set(
            t,
            role,
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.post(
      '$_v1/roles/<role>/permissions/reset',
      secured(
        (Request req, TenantContext t, String role) async => ok(
          req,
          await rolePermissions.reset(
            t,
            role,
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.get(
      '$_v1/permissions',
      secured(
        (Request req, TenantContext t) async =>
            ok(req, await members.permissionCatalog(t)),
      ),
    );
    r.get(
      '$_v1/members/current/permissions',
      secured(
        (Request req, TenantContext t) async =>
            ok(req, await members.currentPermissions(t)),
      ),
    );
    r.get(
      '$_v1/members',
      secured((Request req, TenantContext t) async {
        final page = await members.list(
          t,
          req,
          role: query(req, 'role'),
          status: query(req, 'status'),
        );
        final rows = [
          for (final d in page.docs) await members.present(t, d.data),
        ];
        return ok(req, rows, page: page.meta);
      }),
    );
    r.patch(
      '$_v1/members/<id>/role',
      secured(
        (Request req, TenantContext t, String mid) async => ok(
          req,
          await members.updateRole(
            t,
            id(mid),
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
    r.patch(
      '$_v1/members/<id>/branches',
      secured(
        (Request req, TenantContext t, String mid) async => ok(
          req,
          await members.updateBranches(
            t,
            id(mid),
            await body(req),
            requestId: rid(req),
          ),
        ),
        write: true,
      ),
    );
  }
}

/// Convenience for tests / wiring.
String b64(List<int> bytes) => base64Encode(bytes);

/// What a patient is told about an appointment or queue event made by the
/// clinic. Shown on lock screens: never a diagnosis, a name or an amount.
const Map<String, (String, String)> _patientEventText = {
  'appointment_booked': (
    'Appointment booked',
    'Your clinic booked an appointment for you. Open the app for details.',
  ),
  'appointment_confirmed': (
    'Appointment confirmed',
    'Your appointment was confirmed. Open the app for details.',
  ),
  'appointment_cancelled': (
    'Appointment cancelled',
    'Your appointment was cancelled. Open the app for details.',
  ),
  'appointment_rescheduled': (
    'Appointment changed',
    'Your appointment time changed. Open the app for details.',
  ),
  'token_generated': (
    'You are checked in',
    'Your queue token is ready. Open the app for details.',
  ),
  'doctor_calling': (
    'Your turn',
    'The doctor is ready to see you. Please come to the room.',
  ),
};
