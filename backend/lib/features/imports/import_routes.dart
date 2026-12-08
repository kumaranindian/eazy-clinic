import 'dart:convert';

import 'package:api_contracts/api_contracts.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../core/errors/api_exception.dart';
import '../../core/responses/responses.dart';
import '../../core/security/rate_limiter.dart';
import '../../core/validation/request_validator.dart';
import '../clinic/clinic_module.dart';
import '../clinic/common/tenant_context.dart';
import 'import_service.dart';
import 'import_specs.dart';

const String _v1 = apiV1Prefix;

/// A chunk of up to 100 rows (cells of up to 2000 characters).
const int _maxImportBodyBytes = 512 * 1024;

/// Bulk CSV import (patients, doctors, staff, services, appointment types).
/// Each endpoint needs the create permission of the kind; the per-row
/// creation is authorised again by the create service itself.
void registerImportRoutes(ClinicModule m, ImportService imports, Router r) {
  // checking reads a lot (duplicate searches) but writes nothing
  final checks = RateLimiter(
    maxRequests: 60,
    window: const Duration(minutes: 1),
  );

  ImportKind kindOf(String raw) =>
      ImportKind.tryParse(raw) ??
      (throw const ApiException.notFound('Unknown import type.'));

  Future<Map<String, Object?>> body(Request req) =>
      readJsonObject(req, maxBytes: _maxImportBodyBytes);

  r.get(
    '$_v1/imports/<kind>/spec',
    m.secured(
      (Request req, TenantContext t, String kind) async =>
          ok(req, await imports.spec(t, kindOf(kind))),
    ),
  );
  r.get(
    '$_v1/imports/<kind>/template',
    m.secured((Request req, TenantContext t, String kind) async {
      final k = kindOf(kind);
      final csv = await imports.template(t, k);
      return Response.ok(
        utf8.encode(csv),
        headers: {
          'content-type': 'text/csv; charset=utf-8',
          'content-disposition':
              'attachment; filename="${k.wireName}-import-template.csv"',
          'cache-control': 'private, no-store',
          'x-content-type-options': 'nosniff',
        },
      );
    }),
  );
  r.post(
    '$_v1/imports/<kind>/check',
    m.secured(
      (Request req, TenantContext t, String kind) async => ok(
        req,
        await imports.check(
          t,
          kindOf(kind),
          await body(req),
          requestId: m.rid(req),
        ),
      ),
      limiter: checks,
    ),
  );
  r.get(
    '$_v1/imports',
    m.secured((Request req, TenantContext t) async {
      final raw = m.query(req, 'kind', max: 40);
      return ok(
        req,
        await imports.recent(t, kind: raw == null ? null : kindOf(raw)),
      );
    }),
  );
  r.post(
    '$_v1/imports',
    m.secured(
      (Request req, TenantContext t) async => ok(
        req,
        await imports.start(t, await m.body(req), requestId: m.rid(req)),
        status: 201,
      ),
      write: true,
    ),
  );
  r.get(
    '$_v1/imports/<id>',
    m.secured(
      (Request req, TenantContext t, String id) async =>
          ok(req, await imports.detail(t, m.id(id))),
    ),
  );
  r.post(
    '$_v1/imports/<id>/chunks/<n>',
    m.secured((Request req, TenantContext t, String id, String n) async {
      final index = int.tryParse(n);
      if (index == null) throw const ApiException.notFound();
      return ok(
        req,
        await imports.chunk(
          t,
          m.id(id),
          index,
          await body(req),
          requestId: m.rid(req),
        ),
      );
    }, write: true),
  );
  r.post(
    '$_v1/imports/<id>/complete',
    m.secured(
      (Request req, TenantContext t, String id) async =>
          ok(req, await imports.complete(t, m.id(id), requestId: m.rid(req))),
      write: true,
    ),
  );
}
