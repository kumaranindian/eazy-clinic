import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart' show noRetry;
import '../shared/async_body.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'import_flow.dart';

/// Picks a CSV file (replaceable in tests).
final csvPickerProvider =
    Provider<Future<({String name, Uint8List bytes})?> Function()>(
      (ref) => () async {
        final file = await openFile(
          acceptedTypeGroups: const [
            XTypeGroup(
              label: 'CSV',
              extensions: ['csv'],
              mimeTypes: ['text/csv'],
            ),
          ],
        );
        if (file == null) return null;
        return (name: file.name, bytes: await file.readAsBytes());
      },
    );

/// Saves a CSV file to the user's device (replaceable in tests).
final csvSaverProvider =
    Provider<Future<void> Function(String name, String csv)>(
      (ref) => (name, csv) async {
        await XFile.fromData(
          Uint8List.fromList(utf8.encode(csv)),
          name: name,
          mimeType: 'text/csv',
        ).saveTo(name);
      },
    );

final importSpecProvider = FutureProvider.autoDispose.family<Json, String>(
  retry: noRetry,
  (ref, kind) =>
      ref.watch(controlPlaneRepositoryProvider).getMap('/imports/$kind/spec'),
);

final recentImportsProvider = FutureProvider.autoDispose
    .family<List<Json>, String>(
      retry: noRetry,
      (ref, kind) => ref.watch(controlPlaneRepositoryProvider).getList(
        '/imports',
        {'kind': kind},
      ),
    );

/// The "Import" button of a list screen (shown with the create permission).
class ImportButton extends ConsumerWidget {
  const ImportButton(this.target, {super.key});

  final ImportTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!can(ref, target.permission)) return const SizedBox.shrink();
    return IntrinsicWidth(
      child: EcSecondaryButton(
        key: Key('import-${target.kind}'),
        label: context.l10n.actionImportCsv,
        icon: Icons.upload_file,
        compact: true,
        onPressed: () => context.go('/clinic/import/${target.kind}'),
      ),
    );
  }
}

enum _Phase { choose, checking, review, importing, done }

/// Bulk import: download the template, upload the filled file, review the
/// problems, import the valid rows, download a report of the rest.
class ImportPage extends ConsumerStatefulWidget {
  const ImportPage({required this.kind, super.key});

  final String kind;

  @override
  ConsumerState<ImportPage> createState() => _ImportPageState();
}

class _ImportPageState extends ConsumerState<ImportPage> {
  _Phase _phase = _Phase.choose;
  ImportFile? _file;
  String? _fileError;
  String? _failure;

  /// Progress of the current check or import, in rows.
  int _done = 0;
  int _total = 0;
  bool _stop = false;

  /// Check results by line, then import results by line.
  Map<int, RowResult> _checked = {};
  Map<int, RowResult> _imported = {};
  bool _consent = false;
  bool _downloadingTemplate = false;

  ImportTarget get _target => ImportTarget.fromKind(widget.kind)!;
  ControlPlaneRepository get _repo => ref.read(controlPlaneRepositoryProvider);

  List<RowResult> get _valid => [
    for (final r in _checked.values)
      if (r.ok) r,
  ];
  List<RowResult> get _problems => [
    for (final r in _checked.values)
      if (!r.ok) r,
  ];

  void _reset() => setState(() {
    _phase = _Phase.choose;
    _file = null;
    _fileError = null;
    _failure = null;
    _checked = {};
    _imported = {};
    _consent = false;
    _done = 0;
    _total = 0;
  });

  Future<void> _downloadTemplate() async {
    setState(() => _downloadingTemplate = true);
    final messenger = ScaffoldMessenger.of(context);
    final t = context.l10n;
    try {
      final bytes = await _repo.downloadBytes(
        '/imports/${widget.kind}/template',
      );
      await ref.read(csvSaverProvider)(
        '${widget.kind}-import-template.csv',
        utf8.decode(bytes, allowMalformed: true),
      );
      messenger.showSnackBar(
        SnackBar(content: Text(t.importTemplateDownloaded)),
      );
    } on Object catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(failureText(e, t)),
          backgroundColor: EcColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _downloadingTemplate = false);
    }
  }

  Future<void> _choose(Json spec) async {
    final picked = await ref.read(csvPickerProvider)();
    if (picked == null || !mounted) return;
    _reset();
    final ImportFile file;
    try {
      file = ImportFile.read(
        picked.name,
        picked.bytes,
        maxRows: (spec['maxRows'] as int?) ?? 1000,
      );
    } on ImportFileException catch (e) {
      setState(() => _fileError = e.messageIn(context.l10n));
      return;
    }
    setState(() {
      _file = file;
      _phase = _Phase.checking;
      _done = 0;
      _total = file.rows.length;
    });
    await _check(file, spec);
  }

  /// Validates every row on the server, chunk by chunk (nothing is saved).
  Future<void> _check(ImportFile file, Json spec) async {
    final dups = duplicatesInFile(file, spec, context.l10n);
    final results = <int, RowResult>{};
    try {
      for (final part in chunksOf(file.rows, _chunkSize(spec))) {
        final r = await _repo.sendMap(
          'POST',
          '/imports/${widget.kind}/check',
          chunkBody(file, part),
        );
        for (final row in (r['rows'] as List? ?? const [])) {
          final res = RowResult.fromJson((row as Map).cast<String, Object?>());
          final dup = dups[res.line];
          results[res.line] =
              dup == null || res.errors.any((e) => e.message == dup.message)
              ? res
              : res.withError(dup);
        }
        if (!mounted) return;
        setState(() => _done += part.length);
      }
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _phase = _Phase.choose;
        _fileError = failureText(e, context.l10n);
      });
      return;
    }
    if (!mounted) return;
    setState(() {
      _checked = results;
      _phase = _Phase.review;
    });
  }

  int _chunkSize(Json spec) => (spec['chunkSize'] as int?) ?? 25;

  /// Imports the rows that passed the check, chunk by chunk.
  Future<void> _import(Json spec) async {
    final file = _file!;
    final lines = {for (final r in _valid) r.line};
    final rows = [
      for (final r in file.rows)
        if (lines.contains(r.line)) r,
    ];
    setState(() {
      _phase = _Phase.importing;
      _failure = null;
      _stop = false;
      _done = 0;
      _total = rows.length;
      _imported = {};
    });
    try {
      final job = await _repo.sendMap('POST', '/imports', {
        'kind': widget.kind,
        'fileName': file.name,
        'totalRows': rows.length,
      });
      final id = job['importId']! as String;
      final parts = chunksOf(rows, _chunkSize(spec));
      for (var n = 0; n < parts.length && !_stop; n++) {
        final r = await _sendChunk(id, n, chunkBody(file, parts[n]));
        for (final row in (r['rows'] as List? ?? const [])) {
          final res = RowResult.fromJson((row as Map).cast<String, Object?>());
          _imported[res.line] = res;
        }
        if (!mounted) return;
        setState(() => _done += parts[n].length);
      }
      await _repo.sendMap('POST', '/imports/$id/complete');
    } on Object catch (e) {
      if (mounted) {
        _failure = context.l10n.importFailureKept(failureText(e, context.l10n));
      }
    }
    if (!mounted) return;
    ref
      ..invalidate(pagedListProvider)
      ..invalidate(tablePageProvider)
      ..invalidate(recentImportsProvider(widget.kind));
    setState(() => _phase = _Phase.done);
  }

  /// One chunk, retried after a network failure or while an earlier attempt
  /// is still finishing (the server never imports a chunk twice).
  Future<Json> _sendChunk(String id, int n, Json body) async {
    for (var attempt = 1; ; attempt++) {
      try {
        return await _repo.sendMap('POST', '/imports/$id/chunks/$n', body);
      } on ApiFailure catch (e) {
        final stillRunning =
            e.code == ApiErrorCode.conflict &&
            e.message.contains('still being imported');
        if (attempt >= 4 || !(e.isNetwork || stillRunning)) rethrow;
        await Future<void>.delayed(Duration(seconds: 2 * attempt));
      }
    }
  }

  Future<void> _downloadReport(Iterable<RowResult> results, String name) async {
    final messenger = ScaffoldMessenger.of(context);
    final t = context.l10n;
    try {
      await ref.read(csvSaverProvider)(name, errorReport(_file!, results));
      messenger.showSnackBar(SnackBar(content: Text(t.importReportDownloaded)));
    } on Object {
      messenger.showSnackBar(
        SnackBar(
          content: Text(t.importCouldNotSave),
          backgroundColor: EcColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final target = ImportTarget.fromKind(widget.kind);
    final t = context.l10n;
    if (target == null) {
      return EcErrorState(
        title: t.importNothingHereTitle,
        message: t.importTypeMissing,
      );
    }
    return AsyncBody(
      value: ref.watch(importSpecProvider(widget.kind)),
      onRetry: () => ref.invalidate(importSpecProvider(widget.kind)),
      builder: (spec) => ListView(
        padding: const EdgeInsets.all(EcSpacing.lg),
        children: [
          PageHeader(
            title: t.importTitle(target.pluralIn(t)),
            subtitle: t.importSubtitle(target.pluralIn(t)),
            actions: [
              TextButton(
                onPressed: () => context.go(target.listRoute),
                child: Text(t.importBackTo(target.listNameIn(t))),
              ),
            ],
          ),
          _templateSection(spec),
          _fileSection(spec),
          if (_phase == _Phase.review) _reviewSection(spec),
          if (_phase == _Phase.importing || _phase == _Phase.done)
            _resultSection(),
          _recentSection(),
        ],
      ),
    );
  }

  Widget _templateSection(Json spec) {
    final columns = (spec['columns'] as List? ?? const [])
        .cast<Map<String, Object?>>();
    final seats = spec['seats'] as Map?;
    final t = context.l10n;
    return Section(
      title: t.importStep1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.importTemplateHelp(_target.nounIn(t)),
            style: EcTypography.bodySecondary,
          ),
          if (seats != null) ...[
            const SizedBox(height: EcSpacing.md),
            EcInlineMessage(
              tone: EcStatusTone.info,
              message: t.importSeats(
                '${seats['limit']}',
                _target.pluralIn(t),
                '${seats['used']}',
              ),
            ),
          ],
          const SizedBox(height: EcSpacing.md),
          Wrap(
            spacing: EcSpacing.md,
            runSpacing: EcSpacing.sm,
            children: [
              IntrinsicWidth(
                child: EcPrimaryButton(
                  key: const Key('download-template'),
                  label: t.importDownloadTemplate,
                  icon: Icons.download,
                  isLoading: _downloadingTemplate,
                  onPressed: _downloadingTemplate ? null : _downloadTemplate,
                ),
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.md),
          ExpansionTile(
            key: const Key('column-guide'),
            tilePadding: EdgeInsets.zero,
            title: Text(
              t.importColumnGuide(columns.length),
              style: EcTypography.body,
            ),
            children: [
              EcDataTable<Map<String, Object?>>(
                minWidth: 720,
                columns: [
                  EcTableColumn(
                    label: t.importColColumn,
                    width: 200,
                    cell: (c) => EcTableText('${c['name']}'),
                  ),
                  EcTableColumn(
                    label: t.importColRequired,
                    width: 100,
                    cell: (c) => EcTableText(
                      c['required'] == true ? t.actionYes : t.actionNo,
                    ),
                  ),
                  EcTableColumn(
                    label: t.importColWhatToEnter,
                    flex: 3,
                    cell: (c) => EcTableText(
                      [
                        c['help'],
                        if (c['values'] != null)
                          t.importValues((c['values']! as List).join(', ')),
                      ].join(' '),
                    ),
                  ),
                ],
                rows: columns,
              ),
              if ((spec['branches'] as List? ?? const []).isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: EcSpacing.sm),
                  child: Text(
                    t.importBranchesYouCanUse(
                      [
                        for (final b in spec['branches']! as List)
                          '${context.ltr((b as Map)['code'])} (${b['name']})',
                      ].join(', '),
                    ),
                    style: EcTypography.bodySecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _fileSection(Json spec) {
    final busy = _phase == _Phase.checking || _phase == _Phase.importing;
    final t = context.l10n;
    return Section(
      title: t.importStep2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.md,
            runSpacing: EcSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              IntrinsicWidth(
                child: EcSecondaryButton(
                  key: const Key('choose-file'),
                  label: _file == null
                      ? t.importChooseCsv
                      : t.importChooseAnother,
                  icon: Icons.upload_file,
                  onPressed: busy ? null : () => _choose(spec),
                ),
              ),
              if (_file != null)
                Text(
                  t.importFileLine(
                    context.ltr(_file!.name),
                    _target.countIn(t, _file!.rows.length),
                  ),
                  style: EcTypography.body,
                ),
            ],
          ),
          if (_fileError != null) ...[
            const SizedBox(height: EcSpacing.md),
            EcInlineMessage(key: const Key('file-error'), message: _fileError!),
          ],
          if (_phase == _Phase.checking) ...[
            const SizedBox(height: EcSpacing.md),
            _progress(t.importCheckingRows, _done, _total),
          ],
        ],
      ),
    );
  }

  Widget _progress(String label, int done, int total) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        context.l10n.importProgress(label, done, total),
        style: EcTypography.bodySecondary,
      ),
      const SizedBox(height: EcSpacing.xs),
      LinearProgressIndicator(
        value: total == 0 ? null : done / total,
        semanticsLabel: label,
      ),
    ],
  );

  Widget _reviewSection(Json spec) {
    final valid = _valid.length;
    final problems = _problems;
    final needsConsent = widget.kind == 'patients';
    final canImport = valid > 0 && (!needsConsent || _consent);
    final t = context.l10n;
    return Section(
      title: t.importStep3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.sm,
            children: [
              EcStatusChip(
                key: const Key('ready-count'),
                label: t.importReadyCount(valid),
                tone: valid > 0 ? EcStatusTone.success : EcStatusTone.neutral,
              ),
              if (problems.isNotEmpty)
                EcStatusChip(
                  key: const Key('problem-count'),
                  label: t.importNeedFixingCount(problems.length),
                  tone: EcStatusTone.warning,
                ),
            ],
          ),
          if (problems.isNotEmpty) ...[
            const SizedBox(height: EcSpacing.md),
            Text(t.importFixingHelp, style: EcTypography.bodySecondary),
            const SizedBox(height: EcSpacing.sm),
            _problemTable(problems),
            const SizedBox(height: EcSpacing.sm),
            IntrinsicWidth(
              child: EcSecondaryButton(
                key: const Key('download-problems'),
                label: t.importDownloadProblems,
                icon: Icons.download,
                onPressed: () =>
                    _downloadReport(problems, '${widget.kind}-to-fix.csv'),
              ),
            ),
          ],
          if (needsConsent && valid > 0) ...[
            const SizedBox(height: EcSpacing.md),
            CheckboxListTile(
              key: const Key('consent-confirm'),
              value: _consent,
              onChanged: (v) => setState(() => _consent = v ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(t.importConsent, style: EcTypography.body),
            ),
          ],
          const SizedBox(height: EcSpacing.md),
          IntrinsicWidth(
            child: EcPrimaryButton(
              key: const Key('start-import'),
              label: valid == 0
                  ? t.importNothingToImport
                  : t.importAction(_target.countIn(t, valid)),
              icon: Icons.playlist_add_check,
              onPressed: canImport ? () => _import(spec) : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _problemTable(List<RowResult> rows) {
    const shown = 200;
    final t = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EcDataTable<RowResult>(
          key: const Key('problem-table'),
          minWidth: 640,
          columns: [
            EcTableColumn(
              label: t.importColLine,
              width: 80,
              numeric: true,
              cell: (r) => EcTableText('${r.line}'),
            ),
            EcTableColumn(
              label: t.importColProblem,
              flex: 4,
              cell: (r) => EcTableText(r.message),
            ),
          ],
          rows: rows.take(shown).toList(),
        ),
        if (rows.length > shown)
          Padding(
            padding: const EdgeInsets.only(top: EcSpacing.xs),
            child: Text(
              t.importShowingFirst(shown, rows.length),
              style: EcTypography.bodySecondary,
            ),
          ),
      ],
    );
  }

  Widget _resultSection() {
    final results = _imported.values.toList()
      ..sort((a, b) => a.line.compareTo(b.line));
    final created = results.where((r) => r.status == 'created').length;
    final failed = results.where((r) => !r.ok).toList();
    final notSent = _total - results.length;
    final skipped = _problems;
    final t = context.l10n;
    return Section(
      title: _phase == _Phase.importing ? t.importImporting : t.importFinished,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_phase == _Phase.importing) ...[
            _progress(t.importImportingRows, _done, _total),
            const SizedBox(height: EcSpacing.sm),
            Text(t.importKeepOpen, style: EcTypography.bodySecondary),
            const SizedBox(height: EcSpacing.sm),
            TextButton(
              onPressed: _stop ? null : () => setState(() => _stop = true),
              child: Text(_stop ? t.importStopping : t.importStop),
            ),
          ] else ...[
            if (_failure != null) ...[
              EcInlineMessage(message: _failure!),
              const SizedBox(height: EcSpacing.md),
            ],
            Text(
              [
                t.importSummaryImported(_target.countIn(t, created)),
                if (failed.isNotEmpty) t.importSummaryFailed(failed.length),
                if (skipped.isNotEmpty) t.importSummarySkipped(skipped.length),
                if (notSent > 0) t.importSummaryNotSent(notSent),
              ].join(' '),
              key: const Key('import-summary'),
              style: EcTypography.body,
            ),
            if (failed.isNotEmpty) ...[
              const SizedBox(height: EcSpacing.md),
              _problemTable(failed),
            ],
            const SizedBox(height: EcSpacing.md),
            Wrap(
              spacing: EcSpacing.md,
              runSpacing: EcSpacing.sm,
              children: [
                if (failed.isNotEmpty || skipped.isNotEmpty)
                  IntrinsicWidth(
                    child: EcSecondaryButton(
                      key: const Key('download-report'),
                      label: t.importDownloadNotImported,
                      icon: Icons.download,
                      onPressed: () => _downloadReport([
                        ...skipped,
                        ...failed,
                      ], '${widget.kind}-not-imported.csv'),
                    ),
                  ),
                IntrinsicWidth(
                  child: EcPrimaryButton(
                    key: const Key('view-list'),
                    label: t.importView(_target.pluralIn(t)),
                    onPressed: () => context.go(_target.listRoute),
                  ),
                ),
                TextButton(onPressed: _reset, child: Text(t.importAnother)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  static int _int(Object? v) => v is int ? v : 0;

  Widget _recentSection() {
    final value = ref.watch(recentImportsProvider(widget.kind));
    final rows = value.asData?.value ?? const [];
    if (rows.isEmpty) return const SizedBox.shrink();
    final t = context.l10n;
    return Section(
      title: t.importRecent,
      child: EcDataTable<Json>(
        minWidth: 720,
        columns: [
          EcTableColumn(
            label: t.importColStarted,
            flex: 2,
            cell: (r) => EcTableText(Fmt.dateTime(r['startedAt'])),
          ),
          EcTableColumn(
            label: t.importColFile,
            flex: 2,
            cell: (r) => EcTableText('${r['fileName'] ?? '—'}'),
          ),
          EcTableColumn(
            label: t.importColBy,
            flex: 2,
            cell: (r) => EcTableText('${r['createdByLabel'] ?? '—'}'),
          ),
          EcTableColumn(
            label: t.importColImported,
            width: 100,
            numeric: true,
            cell: (r) =>
                EcTableText(RegionalDisplay.number(_int(r['created']))),
          ),
          EcTableColumn(
            label: t.importColNotImported,
            width: 120,
            numeric: true,
            cell: (r) => EcTableText(RegionalDisplay.number(_int(r['failed']))),
          ),
          EcTableColumn(
            label: t.fieldStatus,
            width: 130,
            cell: (r) => EcStatusChip(
              label: r['status'] == 'completed'
                  ? t.importStatusFinished
                  : t.importStatusNotFinished,
              tone: r['status'] == 'completed'
                  ? EcStatusTone.success
                  : EcStatusTone.warning,
            ),
          ),
        ],
        rows: rows,
      ),
    );
  }
}
