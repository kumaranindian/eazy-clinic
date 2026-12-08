import 'package:api_contracts/api_contracts.dart';
import 'package:common_models/common_models.dart';
import 'package:utilities/utilities.dart';

import '../../core/data/document_store.dart';
import '../../core/errors/api_exception.dart';
import '../../core/ids.dart';
import '../clinic/common/clinic_deps.dart';
import '../clinic/common/seat_service.dart';
import '../clinic/common/tenant_context.dart';
import '../platform/audit/audit_service.dart';
import 'import_specs.dart';

/// The create operation of one kind. With `dryRun` it only validates.
typedef ImportCreate =
    Future<Map<String, Object?>> Function(
      TenantContext t,
      Map<String, Object?> body, {
      required bool dryRun,
      String? requestId,
      String? idempotencyKey,
    });

/// Bulk import of patients, doctors, staff, services and appointment types
/// from CSV.
///
/// The client reads the file and sends rows in chunks; every row goes through
/// the same create operation as the single-record screens (validation,
/// permission, branch scope, plan limits, duplicate rules, audit). Nothing is
/// merged or overwritten: a row either creates a new record or is reported.
///
/// 1. `check`: validates rows without writing (preview).
/// 2. `start` → `chunk` × n → `complete`: imports. Each chunk is recorded
///    once, so a retried request returns the first result instead of creating
///    records twice.
///
/// Stored results hold line numbers, record ids and messages only, never the
/// imported personal data.
class ImportService {
  ImportService(
    this._d, {
    required Map<ImportKind, ImportCreate> targets,
    required Future<String> Function(TenantContext t) currency,
  }) : _targets = targets,
       _currency = currency;

  final ClinicDeps _d;
  final Map<ImportKind, ImportCreate> _targets;
  final Future<String> Function(TenantContext t) _currency;

  static const String jobs = 'imports';
  static const String chunks = 'import_chunks';

  /// A chunk left "processing" longer than this (crashed request) may be
  /// taken over by a retry.
  static const Duration staleChunk = Duration(minutes: 10);

  static const Map<String, int> _exponents = {'INR': 2, 'AED': 2};

  // ------------------------------------------------------------------ spec

  Future<Map<String, Object?>> spec(TenantContext t, ImportKind kind) async {
    t.require(kind.permission);
    final env = await _env(t, kind);
    final seats = switch (kind) {
      ImportKind.doctors => await _seats(t, SeatKind.doctors),
      ImportKind.patients => await _seats(t, SeatKind.patients),
      _ => null,
    };
    return {...ImportSpec.of(kind).toJson(env), 'seats': seats};
  }

  Future<Map<String, Object?>?> _seats(TenantContext t, SeatKind kind) async {
    final limit =
        t.entitlements.limits[switch (kind) {
          SeatKind.doctors => LimitKey.maxDoctors,
          _ => LimitKey.maxPatients,
        }];
    if (limit == null) return null;
    return {'limit': limit, 'used': await _d.seats.used(t.tenantId, kind)};
  }

  /// The CSV template: the header, a note and one example row. Rows whose
  /// first cell starts with `#` are never imported.
  Future<String> template(TenantContext t, ImportKind kind) async {
    t.require(kind.permission);
    final env = await _env(t, kind);
    final spec = ImportSpec.of(kind);
    final example = [
      for (final c in spec.columns)
        c.example == 'MAIN' ? env.exampleBranch : c.example,
    ];
    example[0] = '#${example[0]}';
    return writeCsv(spec.names, [
      [
        '# Rows starting with # are not imported. Replace the example below '
            'with your data. Required columns: '
            '${spec.columns.where((c) => c.required).map((c) => c.name).join(', ')}. '
            'Dates: YYYY-MM-DD. Lists: separate with ";".',
      ],
      example,
    ]);
  }

  // ----------------------------------------------------------------- check

  /// Validates a chunk of rows; writes nothing.
  Future<Map<String, Object?>> check(
    TenantContext t,
    ImportKind kind,
    Map<String, Object?> body, {
    String? requestId,
  }) async {
    t.require(kind.permission);
    final input = _Chunk.parse(body, ImportSpec.of(kind));
    final env = await _env(t, kind);
    final results = await _pool(
      input.rows,
      (row) =>
          _row(t, kind, env, input, row, dryRun: true, requestId: requestId),
      concurrency: 6,
    );
    return _summary(results);
  }

  // ---------------------------------------------------------------- import

  Future<Map<String, Object?>> start(
    TenantContext t,
    Map<String, Object?> body, {
    String? requestId,
  }) async {
    final kind = ImportKind.tryParse(body['kind'] as String?);
    if (kind == null) {
      throw ApiException.validation([
        FieldIssue(
          field: 'kind',
          code: 'invalid_value',
          message:
              'kind must be one of: ${ImportKind.values.map((k) => k.wireName).join(', ')}.',
        ),
      ]);
    }
    t.require(kind.permission);
    final total = body['totalRows'];
    if (total is! int || total < 1 || total > maxImportRows) {
      throw ApiException.validation([
        FieldIssue(
          field: 'totalRows',
          code: 'out_of_range',
          message: 'A file can have 1-$maxImportRows rows.',
        ),
      ]);
    }
    final rawName = body['fileName'];
    final fileName = rawName is String
        ? rawName.replaceAll(RegExp(r'[\u0000-\u001F]'), '').trim()
        : '';
    final id = 'imp_${newId(length: 12)}';
    final now = _d.now;
    final job = <String, Object?>{
      'importId': id,
      'tenantId': t.tenantId,
      'kind': kind.wireName,
      'fileName': fileName.isEmpty
          ? null
          : fileName.substring(0, fileName.length.clamp(0, 120)),
      'totalRows': total,
      'processedRows': 0,
      'created': 0,
      'failed': 0,
      'status': 'running',
      'startedAt': now,
      'completedAt': null,
      'createdBy': t.uid,
      'createdByLabel': t.actorLabel,
    };
    await _d.store.commit([CreateOp(_d.path(t, jobs, id), job)]);
    return _present(job);
  }

  /// Imports chunk [n] of an import started by the caller.
  Future<Map<String, Object?>> chunk(
    TenantContext t,
    String importId,
    int n,
    Map<String, Object?> body, {
    String? requestId,
  }) async {
    final job = await _ownJob(t, importId);
    final kind = ImportKind.tryParse('${job['kind']}')!;
    t.require(kind.permission);
    if (job['status'] != 'running') {
      throw const ApiException.conflict('This import has already finished.');
    }
    if (n < 0 || n >= maxImportRows) throw const ApiException.notFound();
    final input = _Chunk.parse(body, ImportSpec.of(kind));
    final lockPath = _d.path(t, chunks, '${importId}_$n');
    final now = _d.now;

    // Take the chunk, or return what an earlier attempt already did.
    try {
      await _d.store.commit([
        CreateOp(lockPath, {
          'importId': importId,
          'chunk': n,
          'status': 'processing',
          'startedAt': now,
          'expiresAt': now.add(const Duration(days: 30)),
        }),
      ]);
    } on AlreadyExistsException {
      final prior = await _d.store.get(lockPath);
      if (prior?['status'] == 'done') {
        return {
          ..._summary(
            ((prior!['results'] as List?) ?? const [])
                .map((e) => (e as Map).cast<String, Object?>())
                .toList(),
          ),
          'replayed': true,
        };
      }
      final started = prior?['startedAt'];
      if (started is DateTime && now.difference(started) < staleChunk) {
        throw const ApiException.conflict(
          'This part of the file is still being imported. Try again shortly.',
        );
      }
      await _d.store.commit([
        UpdateOp(lockPath, {'status': 'processing', 'startedAt': now}),
      ]);
    }

    final env = await _env(t, kind);
    final results = <Map<String, Object?>>[];
    for (final row in input.rows) {
      results.add(
        await _row(
          t,
          kind,
          env,
          input,
          row,
          dryRun: false,
          requestId: requestId,
          idempotencyKey: 'imp-$importId-${row.line}',
        ),
      );
    }
    final created = results.where((r) => r['status'] == 'created').length;
    final failed = results.length - created;
    await _d.store.transaction((tx) async {
      final cur = await tx.get(_d.path(t, jobs, importId));
      tx.write([
        UpdateOp(lockPath, {
          'status': 'done',
          'results': results,
          'finishedAt': _d.now,
        }),
        UpdateOp(_d.path(t, jobs, importId), {
          'processedRows':
              ((cur?['processedRows'] as int?) ?? 0) + results.length,
          'created': ((cur?['created'] as int?) ?? 0) + created,
          'failed': ((cur?['failed'] as int?) ?? 0) + failed,
          'updatedAt': _d.now,
        }),
      ]);
    });
    return _summary(results);
  }

  /// Marks the caller's import finished and records it in the audit log.
  Future<Map<String, Object?>> complete(
    TenantContext t,
    String importId, {
    String? requestId,
  }) async {
    final job = await _ownJob(t, importId);
    if (job['status'] == 'completed') return _present(job);
    final done = {...job, 'status': 'completed', 'completedAt': _d.now};
    await _d.store.commit([
      UpdateOp(_d.path(t, jobs, importId), {
        'status': 'completed',
        'completedAt': done['completedAt'],
      }),
      _d.audit.op(
        AuditEntry(
          actor: _d.actorOf(t),
          action: 'import.completed',
          targetType: 'import',
          targetId: importId,
          tenantId: t.tenantId,
          requestId: requestId,
          after: {
            'kind': job['kind'],
            'totalRows': job['totalRows'],
            'created': job['created'],
            'failed': job['failed'],
          },
        ),
      ),
    ]);
    return _present(done);
  }

  // ---------------------------------------------------------------- history

  /// Recent imports of the kinds the caller may import.
  Future<List<Map<String, Object?>>> recent(
    TenantContext t, {
    ImportKind? kind,
  }) async {
    final allowed = {
      for (final k in ImportKind.values)
        if (t.can(k.permission) && (kind == null || k == kind)) k.wireName,
    };
    if (allowed.isEmpty) throw const ApiException.forbidden();
    final rows = await _d.store.query(
      DocQuery(
        _d.path(t, jobs),
        orderBy: const OrderBy('startedAt', descending: true),
        limit: 100,
      ),
    );
    return [
      for (final r in rows)
        if (allowed.contains(r.data['kind'])) _present(r.data),
    ].take(25).toList();
  }

  /// One import with its row results (line, status, record id, messages).
  Future<Map<String, Object?>> detail(TenantContext t, String importId) async {
    final job = await _d.store.get(_d.path(t, jobs, importId));
    final kind = ImportKind.tryParse('${job?['kind']}');
    if (job == null || kind == null || !t.can(kind.permission)) {
      throw const ApiException.notFound('Import not found.');
    }
    final parts = await _d.store.query(
      DocQuery(
        _d.path(t, chunks),
        filters: [QueryFilter('importId', FilterOp.eq, importId)],
        limit: maxImportRows,
      ),
    );
    final rows = [
      for (final p in parts)
        for (final r in (p.data['results'] as List?) ?? const [])
          (r as Map).cast<String, Object?>(),
    ]..sort((a, b) => (a['line'] as int).compareTo(b['line'] as int));
    return {..._present(job), 'rows': rows};
  }

  // -------------------------------------------------------------- internals

  Future<Map<String, Object?>> _ownJob(TenantContext t, String id) async {
    final job = await _d.store.get(_d.path(t, jobs, id));
    // only the person who started an import may continue it
    if (job == null || job['createdBy'] != t.uid) {
      throw const ApiException.notFound('Import not found.');
    }
    return job;
  }

  static Map<String, Object?> _present(Map<String, Object?> job) => {
    for (final k in const [
      'importId',
      'kind',
      'fileName',
      'totalRows',
      'processedRows',
      'created',
      'failed',
      'status',
      'startedAt',
      'completedAt',
      'createdByLabel',
    ])
      k: job[k] is DateTime ? (job[k]! as DateTime).toIso8601String() : job[k],
  };

  Map<String, Object?> _summary(List<Map<String, Object?>> rows) => {
    'rows': rows,
    'valid': rows.where((r) => r['status'] == 'valid').length,
    'invalid': rows.where((r) => r['status'] == 'invalid').length,
    'created': rows.where((r) => r['status'] == 'created').length,
    'failed': rows.where((r) => r['status'] == 'failed').length,
  };

  Future<ImportEnv> _env(TenantContext t, ImportKind kind) async {
    final branches = await _d.store.query(
      DocQuery(_d.path(t, 'branches'), limit: 200),
    );
    final usable = [
      for (final b in branches)
        if (b.data['status'] == 'active' &&
            t.scope.allows('${b.data['branchId']}'))
          ImportBranch(
            '${b.data['branchId']}',
            '${b.data['code']}',
            '${b.data['name']}',
          ),
    ]..sort((a, b) => a.code.compareTo(b.code));
    final needsMoney = kind != ImportKind.patients && kind != ImportKind.staff;
    final exponent = needsMoney ? _exponents[await _currency(t)] ?? 2 : 2;
    final taxRules = <String, String>{};
    if (kind == ImportKind.services) {
      for (final r in await _d.store.query(
        DocQuery(_d.path(t, 'tax_rules'), limit: 100),
      )) {
        if (r.data['status'] == 'active') {
          taxRules['${r.data['name']}'.trim().toLowerCase()] =
              '${r.data['taxRuleId']}';
        }
      }
    }
    return ImportEnv(
      branches: usable,
      currencyExponent: exponent,
      taxRules: taxRules,
    );
  }

  /// Converts, checks and (unless [dryRun]) creates one row.
  Future<Map<String, Object?>> _row(
    TenantContext t,
    ImportKind kind,
    ImportEnv env,
    _Chunk input,
    _CsvRow row, {
    required bool dryRun,
    String? requestId,
    String? idempotencyKey,
  }) async {
    final spec = ImportSpec.of(kind);
    final r = ImportRow(row.line, row.cells);
    final body = spec.build(r, env);
    final dup = input.duplicates[row.line];
    if (dup != null) r.issues.add(dup);
    if (kind == ImportKind.services) await _uniqueServiceName(t, r);
    final converted = [...r.issues];
    final issues = <Map<String, Object?>>[
      for (final i in converted) {'column': i.field, 'message': i.message},
    ];
    // Conversion problems are reported as such; the create service is still
    // asked (dry run) so every other problem of the row shows up at once.
    if (converted.isEmpty || dryRun) {
      try {
        final out = await _targets[kind]!(
          t,
          body,
          dryRun: dryRun || converted.isNotEmpty,
          requestId: requestId,
          idempotencyKey: idempotencyKey,
        );
        if (converted.isEmpty && !dryRun) {
          return {
            'line': row.line,
            'status': 'created',
            'id': _idOf(kind, out),
            if (out['mrn'] != null) 'mrn': out['mrn'],
          };
        }
      } on ApiException catch (e) {
        final taken = {for (final i in converted) i.field};
        for (final x in _issuesOf(kind, spec, e)) {
          if (taken.contains(x['column'])) continue;
          if (issues.any(
            (y) => y['column'] == x['column'] && y['message'] == x['message'],
          )) {
            continue;
          }
          issues.add(x);
        }
      } on Object catch (e) {
        _d.logger.warning('import_row_failed', {
          'kind': kind.wireName,
          'error': e.runtimeType.toString(),
        });
        issues.add({
          'column': '',
          'message': 'This row could not be processed. Please try again.',
        });
      }
    }
    return {
      'line': row.line,
      'status': issues.isEmpty
          ? (dryRun ? 'valid' : 'created')
          : (dryRun ? 'invalid' : 'failed'),
      'errors': issues,
    };
  }

  Future<void> _uniqueServiceName(TenantContext t, ImportRow r) async {
    final name = r.text('name');
    if (name == null) return;
    final key = name.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
    final same = await _d.store.query(
      DocQuery(
        _d.path(t, 'service_catalogue'),
        filters: [QueryFilter('nameLower', FilterOp.eq, key)],
        limit: 1,
      ),
    );
    if (same.isNotEmpty) {
      r.issue(
        'name',
        'already_exists',
        'A service with this name already exists. Change its price on the '
            'Services screen instead.',
      );
    }
  }

  static String? _idOf(ImportKind kind, Map<String, Object?> out) =>
      switch (kind) {
            ImportKind.patients => out['patientId'],
            ImportKind.doctors => out['doctorId'],
            ImportKind.staff => out['staffId'],
            ImportKind.services => out['serviceId'],
            ImportKind.appointmentTypes => out['typeId'],
          }
          as String?;

  static List<Map<String, Object?>> _issuesOf(
    ImportKind kind,
    ImportSpec spec,
    ApiException e,
  ) {
    if (kind == ImportKind.patients &&
        e.issues.any((i) => i.code == 'duplicate_review_required')) {
      return [
        {
          'column': '',
          'message':
              'This may be a patient who is already registered. Check the '
              'possible duplicates and register them from the Patients '
              'screen if they are a different person.',
        },
      ];
    }
    if (e.issues.isEmpty) {
      return [
        {'column': '', 'message': e.message},
      ];
    }
    return [
      for (final i in e.issues)
        {
          'column': spec.columnFor(i.field),
          'message': i.code == 'not_allowed'
              ? 'This column is not accepted.'
              : i.message,
        },
    ];
  }

  static Future<List<R>> _pool<T, R>(
    List<T> items,
    Future<R> Function(T) f, {
    required int concurrency,
  }) async {
    final out = List<R?>.filled(items.length, null);
    var next = 0;
    Future<void> worker() async {
      while (next < items.length) {
        final i = next++;
        out[i] = await f(items[i]);
      }
    }

    await Future.wait([
      for (var w = 0; w < concurrency && w < items.length; w++) worker(),
    ]);
    return out.cast<R>();
  }
}

class _CsvRow {
  const _CsvRow(this.line, this.cells);
  final int line;
  final Map<String, String> cells;
}

/// A validated request: rows keyed by the template's column names.
class _Chunk {
  _Chunk(this.rows, this.duplicates);

  final List<_CsvRow> rows;

  /// line → issue for rows repeating an earlier row's unique key.
  final Map<int, FieldIssue> duplicates;

  static String _norm(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[\s_\-]+'), '');

  static _Chunk parse(Map<String, Object?> body, ImportSpec spec) {
    final unknownKeys = body.keys.where((k) => k != 'header' && k != 'rows');
    if (unknownKeys.isNotEmpty) {
      throw ApiException.validation([
        for (final k in unknownKeys)
          FieldIssue(
            field: k,
            code: 'not_allowed',
            message: 'This field is not accepted.',
          ),
      ]);
    }
    final header = body['header'];
    if (header is! List ||
        header.isEmpty ||
        header.length > 80 ||
        header.any((h) => h is! String || h.length > 80)) {
      throw _bad('header', 'Send the header row (up to 80 column names).');
    }
    final byNorm = {for (final n in spec.names) _norm(n): n};
    final columns = <String?>[];
    final unknown = <String>[];
    final seen = <String>{};
    for (final h in header.cast<String>()) {
      final name = h.trim();
      if (name.isEmpty || _norm(name) == _norm(importErrorsColumn)) {
        columns.add(null);
        continue;
      }
      final canonical = byNorm[_norm(name)];
      if (canonical == null) {
        unknown.add(name);
        columns.add(null);
      } else if (!seen.add(canonical)) {
        throw _bad('header', 'The column "$canonical" appears twice.');
      } else {
        columns.add(canonical);
      }
    }
    if (unknown.isNotEmpty) {
      throw _bad(
        'header',
        'Unknown column(s): ${unknown.join(', ')}. Download the template to '
            'see the columns this import accepts.',
      );
    }
    final missing = [
      for (final c in spec.columns)
        if (c.required && !seen.contains(c.name)) c.name,
    ];
    if (missing.isNotEmpty) {
      throw _bad(
        'header',
        'Missing column(s): ${missing.join(', ')}. Download the template to '
            'see the columns this import accepts.',
      );
    }

    final raw = body['rows'];
    if (raw is! List || raw.isEmpty || raw.length > maxImportChunkRows) {
      throw _bad('rows', 'Send 1-$maxImportChunkRows rows per request.');
    }
    final rows = <_CsvRow>[];
    final lines = <int>{};
    for (final r in raw) {
      final line = r is Map ? r['line'] : null;
      final cells = r is Map ? r['cells'] : null;
      if (line is! int ||
          line < 2 ||
          line > 10000000 ||
          !lines.add(line) ||
          cells is! List ||
          cells.length > 80 ||
          cells.any((c) => c is! String || c.length > 2000)) {
        throw _bad(
          'rows',
          'Each row needs a unique line number (2 or more) and up to 80 text '
              'cells of up to 2000 characters.',
        );
      }
      final values = cells.cast<String>();
      if (values.isNotEmpty && values.first.trim().startsWith('#')) continue;
      rows.add(
        _CsvRow(line, {
          for (var i = 0; i < columns.length && i < values.length; i++)
            if (columns[i] != null) columns[i]!: values[i],
        }),
      );
    }
    if (rows.isEmpty) {
      throw _bad('rows', 'There are no rows to import in this part.');
    }

    // repeated keys inside this request (the client checks the whole file)
    final duplicates = <int, FieldIssue>{};
    for (final key in spec.uniqueKeys) {
      final first = <String, int>{};
      for (final row in rows) {
        final parts = [for (final c in key) _norm(row.cells[c] ?? '')];
        if (parts.any((p) => p.isEmpty)) continue;
        final k = parts.join('|');
        final earlier = first[k];
        if (earlier == null) {
          first[k] = row.line;
        } else {
          duplicates.putIfAbsent(
            row.line,
            () => FieldIssue(
              field: key.first,
              code: 'duplicate_in_file',
              message: 'Same ${key.join(' and ')} as line $earlier.',
            ),
          );
        }
      }
    }
    return _Chunk(rows, duplicates);
  }

  static ApiException _bad(String field, String message) =>
      ApiException.validation([
        FieldIssue(field: field, code: 'invalid_file', message: message),
      ]);
}
