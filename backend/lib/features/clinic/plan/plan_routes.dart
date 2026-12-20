import 'package:api_contracts/api_contracts.dart';
import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../../core/responses/responses.dart';
import '../../platform/common/body_reader.dart';
import '../../platform/common/paging.dart' show jsonSafe;
import '../../platform/plan_requests/plan_change_service.dart';
import '../clinic_module.dart';
import '../common/tenant_context.dart';

const String _v1 = apiV1Prefix;

/// The clinic's own plan page (ADR 119): the current plan and usage, the
/// plans it may move to, and requests to the platform team. Every route needs
/// `plan.manage` (owner and clinic admin by default) and works while the
/// subscription has lapsed, so a clinic can always ask for another plan.
/// Only a platform administrator changes the plan.
void registerPlanRoutes(ClinicModule m, PlanChangeService s, Router r) {
  r.get(
    '$_v1/clinics/current/plan',
    m.secured((Request req, TenantContext t) async {
      t.require(ClinicPermission.planManage);
      return ok(req, jsonSafe(await s.overview(t.tenantId)));
    }, subscriptionExempt: true),
  );
  r.post(
    '$_v1/clinics/current/plan-change-requests',
    m.secured(
      (Request req, TenantContext t) async {
        t.require(ClinicPermission.planManage);
        final reader = BodyReader(await m.body(req))
          ..rejectUnknown({'planId', 'note'});
        final planId = reader.str('planId', min: 3, max: 64);
        final note = reader.str('note', min: 0, max: 500, required: false);
        reader.throwIfInvalid();
        return ok(
          req,
          jsonSafe(
            await s.submit(
              t.tenantId,
              m.actor(t),
              planId: m.id(planId!),
              note: (note == null || note.trim().isEmpty) ? null : note.trim(),
              requestId: m.rid(req),
            ),
          ),
          status: 201,
        );
      },
      write: true,
      subscriptionExempt: true,
    ),
  );
  r.post(
    '$_v1/clinics/current/plan-change-requests/<id>/cancel',
    m.secured(
      (Request req, TenantContext t, String id) async {
        t.require(ClinicPermission.planManage);
        return ok(
          req,
          jsonSafe(
            await s.cancel(
              t.tenantId,
              m.id(id),
              m.actor(t),
              requestId: m.rid(req),
            ),
          ),
        );
      },
      write: true,
      subscriptionExempt: true,
    ),
  );
}
