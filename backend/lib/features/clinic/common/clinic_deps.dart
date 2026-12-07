import '../../../core/data/document_store.dart';
import '../../../core/data/idempotency.dart';
import '../../../core/logging/app_logger.dart';
import '../../platform/audit/audit_service.dart';
import '../../platform/countries/country_directory.dart';
import '../../platform/entitlements/entitlement_service.dart';
import 'seat_service.dart';
import 'tenant_context.dart';

/// Shared collaborators of the clinic-administration services.
class ClinicDeps {
  ClinicDeps({
    required this.store,
    required this.audit,
    required this.seats,
    required this.entitlements,
    DateTime Function()? clock,
    AppLogger? logger,
  }) : clock = clock ?? DateTime.now,
       logger = logger ?? AppLogger(sink: (_) {});

  final DocumentStore store;
  final AuditService audit;
  final SeatService seats;
  final EntitlementService entitlements;
  final DateTime Function() clock;

  /// Operational warnings (ids and codes only, never personal data).
  final AppLogger logger;

  /// Country master access (Phase 12). Created from [store] so existing
  /// construction sites keep working.
  late final CountryDirectory countries = CountryDirectory(store, clock: clock);

  DateTime get now => clock().toUtc();

  Actor actorOf(TenantContext t) => Actor(t.uid, t.actorLabel);

  /// Path of a tenant-scoped document. Every path is built from the tenant id
  /// of the caller's membership, never from request input.
  String path(TenantContext t, String collection, [String? id]) =>
      'tenants/${t.tenantId}/$collection${id == null ? '' : '/$id'}';

  /// The tenant's legal country (ISO alpha-2), resolved server-side; null for
  /// tenants created before country configuration (treated as India).
  Future<String?> countryCode(TenantContext t) async =>
      (await countries.tenantProfile(t.tenantId))?.code;

  /// The request's `Idempotency-Key`, scoped to the caller and [operation].
  IdempotencyKey? idempotency(
    TenantContext t,
    String? header,
    String operation,
    Map<String, Object?> body,
  ) => IdempotencyKey.from(
    header,
    collection: path(t, 'request_idempotency'),
    uid: t.uid,
    operation: operation,
    body: body,
  );
}
