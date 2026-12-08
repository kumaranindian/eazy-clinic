import 'package:api_contracts/api_contracts.dart';
import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';

import '../../core/data/document_store.dart';
import '../../core/errors/api_exception.dart';
import '../../core/ids.dart';
import '../clinic/common/tenant_context.dart';
import '../platform/audit/audit_service.dart';
import '../platform/common/body_reader.dart';
import '../platform/common/paging.dart';
import 'scheduling_support.dart';

/// Tenant-specific appointment types (duration, buffer, optional fee).
///
/// A type may be limited to doctors of some `specialities` and/or to named
/// `doctorIds`. A type with neither is open to every doctor. The rule is
/// checked here, for every booking path (front desk, walk-in, reschedule,
/// patient portal, available slots), never only in a client.
class AppointmentTypeService {
  AppointmentTypeService(this._s);

  final SchedulingSupport _s;

  static const String collection = 'appointment_types';

  static String _key(String name) =>
      name.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();

  Map<String, Object?> _parse(
    Map<String, Object?> body, {
    required bool partial,
  }) {
    final r = BodyReader(body, partial: partial)
      ..rejectUnknown({
        'name',
        'description',
        'durationMinutes',
        'bufferMinutes',
        'defaultFeeMinor',
        'specialities',
        'doctorIds',
      });
    final name = r.str('name', min: 2, max: 60);
    final description = r.str('description', max: 300, required: false);
    final duration = r.integer('durationMinutes', min: 5, max: 240);
    final buffer = r.integer(
      'bufferMinutes',
      min: 0,
      max: 120,
      required: false,
    );
    final fee = r.integer(
      'defaultFeeMinor',
      min: 0,
      max: 100000000,
      required: false,
    );
    List<String>? specialities;
    if (r.has('specialities')) {
      final raw = r.body['specialities'];
      if (raw is! List ||
          raw.length > 10 ||
          raw.any(
            (e) => e is! String || e.trim().length < 2 || e.length > 40,
          )) {
        r.addIssue(
          'specialities',
          'invalid_value',
          'Give up to 10 speciality names (2-40 characters).',
        );
      } else {
        specialities = raw.map((e) => (e as String).trim()).toSet().toList();
      }
    }
    List<String>? doctorIds;
    if (r.has('doctorIds')) {
      final raw = r.body['doctorIds'];
      if (raw is! List ||
          raw.length > 50 ||
          raw.any((e) => e is! String || e.length < 3 || e.length > 64)) {
        r.addIssue('doctorIds', 'invalid_value', 'Give up to 50 doctor ids.');
      } else {
        doctorIds = raw.cast<String>().toSet().toList();
      }
    }
    r.throwIfInvalid();
    return {
      'name': ?name,
      'description': ?description,
      'durationMinutes': ?duration,
      'bufferMinutes': ?buffer,
      'defaultFeeMinor': ?fee,
      'specialities': ?specialities,
      'doctorIds': ?doctorIds,
    };
  }

  /// Every listed doctor must be a doctor of this clinic.
  Future<void> _checkDoctors(TenantContext t, Object? ids) async {
    for (final id in (ids as List?) ?? const []) {
      if (await _s.d.store.get(_s.d.path(t, 'doctors', '$id')) == null) {
        throw ApiException.validation([
          FieldIssue(
            field: 'doctorIds',
            code: 'not_found',
            message: 'Doctor $id was not found.',
          ),
        ]);
      }
    }
  }

  /// Whether [type] may be booked with [doctor]: open to all when it names
  /// no specialities and no doctors; otherwise the doctor must be listed or
  /// have one of the specialities (speciality or sub-speciality, any case).
  static bool allowsDoctor(DocData type, DocData doctor) {
    final specs = ((type['specialities'] as List?) ?? const [])
        .map((e) => '$e'.trim().toLowerCase())
        .toSet();
    final ids = ((type['doctorIds'] as List?) ?? const []).toSet();
    if (specs.isEmpty && ids.isEmpty) return true;
    if (ids.contains(doctor['doctorId'])) return true;
    return [
      doctor['specialty'],
      doctor['subSpecialty'],
    ].whereType<String>().any((s) => specs.contains(s.trim().toLowerCase()));
  }

  /// An active type that [doctor] offers; otherwise 404/409, or 422 on
  /// `typeId` when the type is limited to other specialities or doctors.
  Future<DocData> activeTypeFor(
    TenantContext t,
    String id,
    DocData doctor,
  ) async {
    final type = await activeType(t, id);
    if (!allowsDoctor(type, doctor)) {
      throw ApiException.validation([
        FieldIssue(
          field: 'typeId',
          code: 'not_offered_by_doctor',
          message:
              '${type['name']} is not offered by ${doctor['fullName']}. '
              'Choose another appointment type.',
        ),
      ]);
    }
    return type;
  }

  /// Creates an appointment type.
  ///
  /// With [dryRun] the request is fully checked (fields, permissions, branch
  /// scope, uniqueness) and nothing is written: bulk imports use it to
  /// validate a file before importing it.
  Future<Map<String, Object?>> create(
    TenantContext t,
    Map<String, Object?> body, {
    String? requestId,
    bool dryRun = false,
  }) async {
    t.require(ClinicPermission.appointmentTypesManage);
    _s.requireFeature(t);
    final input = _parse(body, partial: false);
    final name = input['name']! as String;
    await _checkDoctors(t, input['doctorIds']);
    if (dryRun) {
      if (await _s.d.store.get(
            _s.d.path(t, 'appointment_type_names', _key(name)),
          ) !=
          null) {
        throw const ApiException.conflict(
          'An appointment type with this name already exists.',
        );
      }
      return const {'valid': true};
    }
    final id = 'aty_${newId(length: 12)}';
    final now = _s.d.now;
    final doc = <String, Object?>{
      'typeId': id,
      'tenantId': t.tenantId,
      'bufferMinutes': 0,
      'specialities': <String>[],
      'doctorIds': <String>[],
      ...input,
      'status': 'active',
      'createdAt': now,
      'updatedAt': now,
      'createdBy': t.uid,
    };
    try {
      await _s.d.store.commit([
        CreateOp(_s.d.path(t, 'appointment_type_names', _key(name)), {
          'typeId': id,
        }),
        CreateOp(_s.d.path(t, collection, id), doc),
        _s.d.audit.op(
          AuditEntry(
            actor: _s.d.actorOf(t),
            action: 'appointment_type.created',
            targetType: 'appointment_type',
            targetId: id,
            tenantId: t.tenantId,
            requestId: requestId,
            after: {'name': name},
          ),
        ),
      ]);
    } on AlreadyExistsException {
      throw const ApiException.conflict(
        'An appointment type with this name already exists.',
      );
    }
    return present(doc);
  }

  Future<Map<String, Object?>> update(
    TenantContext t,
    String id,
    Map<String, Object?> body, {
    String? requestId,
  }) async {
    t.require(ClinicPermission.appointmentTypesManage);
    final input = _parse(body, partial: true);
    if (input.isEmpty) {
      throw const ApiException.badRequest('No fields to update.');
    }
    await _checkDoctors(t, input['doctorIds']);
    final now = _s.d.now;
    try {
      return await _s.d.store.transaction((tx) async {
        final path = _s.d.path(t, collection, id);
        final cur = await tx.get(path);
        if (cur == null) {
          throw const ApiException.notFound('Appointment type not found.');
        }
        final ops = <WriteOp>[];
        final newName = input['name'] as String?;
        if (newName != null && _key(newName) != _key('${cur['name']}')) {
          ops
            ..add(
              CreateOp(_s.d.path(t, 'appointment_type_names', _key(newName)), {
                'typeId': id,
              }),
            )
            ..add(
              DeleteOp(
                _s.d.path(t, 'appointment_type_names', _key('${cur['name']}')),
              ),
            );
        }
        tx.write([
          UpdateOp(path, {...input, 'updatedAt': now}),
          ...ops,
          _s.d.audit.op(
            AuditEntry(
              actor: _s.d.actorOf(t),
              action: 'appointment_type.updated',
              targetType: 'appointment_type',
              targetId: id,
              tenantId: t.tenantId,
              requestId: requestId,
              after: {'fields': input.keys.toList()},
            ),
          ),
        ]);
        return present({...cur, ...input});
      });
    } on AlreadyExistsException {
      throw const ApiException.conflict(
        'An appointment type with this name already exists.',
      );
    }
  }

  Future<Map<String, Object?>> setStatus(
    TenantContext t,
    String id,
    String status, {
    String? requestId,
  }) async {
    t.require(ClinicPermission.appointmentTypesManage);
    final now = _s.d.now;
    return _s.d.store.transaction((tx) async {
      final path = _s.d.path(t, collection, id);
      final cur = await tx.get(path);
      if (cur == null) {
        throw const ApiException.notFound('Appointment type not found.');
      }
      if (cur['status'] == status) {
        throw ApiException.conflict('The type is already $status.');
      }
      tx.write([
        UpdateOp(path, {'status': status, 'updatedAt': now}),
        _s.d.audit.op(
          AuditEntry(
            actor: _s.d.actorOf(t),
            action: 'appointment_type.$status',
            targetType: 'appointment_type',
            targetId: id,
            tenantId: t.tenantId,
            requestId: requestId,
          ),
        ),
      ]);
      return present({...cur, 'status': status});
    });
  }

  /// Types, newest first. With [doctorId], only the types that doctor offers
  /// (one page: a clinic has a handful of types).
  Future<Paged> list(
    TenantContext t,
    Request req, {
    String? status,
    String? doctorId,
  }) async {
    t.require(ClinicPermission.appointmentTypesView);
    if (status != null && status != 'active' && status != 'inactive') {
      throw const ApiException.badRequest('status has an unsupported value.');
    }
    if (doctorId != null) {
      final doctor = await _s.doctor(t, doctorId);
      final rows = await _s.d.store.query(
        DocQuery(
          _s.d.path(t, collection),
          filters: [
            if (status != null) QueryFilter('status', FilterOp.eq, status),
          ],
          orderBy: const OrderBy('createdAt', descending: true),
          limit: 500,
        ),
      );
      return Paged(
        rows.where((r) => allowsDoctor(r.data, doctor)).toList(),
        const PageMeta(limit: 500, hasMore: false),
      );
    }
    return runPaged(
      _s.d.store,
      DocQuery(
        _s.d.path(t, collection),
        filters: [
          if (status != null) QueryFilter('status', FilterOp.eq, status),
        ],
        orderBy: const OrderBy('createdAt', descending: true),
      ),
      req,
    );
  }

  /// An active type of this tenant (409 when inactive, 404 when unknown).
  Future<DocData> activeType(TenantContext t, String id) async {
    final d = await _s.d.store.get(_s.d.path(t, collection, id));
    if (d == null) {
      throw const ApiException.notFound('Appointment type not found.');
    }
    if (d['status'] != 'active') {
      throw const ApiException.conflict('This appointment type is not active.');
    }
    return d;
  }

  static Map<String, Object?> present(Map<String, Object?> d) =>
      jsonSafe(d)! as Map<String, Object?>;
}
