import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../finance/finance_kit.dart';
import '../laboratory/lab_pages.dart' show reportSaverProvider;
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

const _kinds = [
  ('appointments', 'Appointments'),
  ('queues', 'Queues'),
  ('patients', 'Patients'),
  ('consultations', 'Consultations'),
  ('laboratory', 'Laboratory'),
  ('billing', 'Billing'),
];

/// Report name in the user's language.
String _kindLabel(AppLocalizations t, String kind) => switch (kind) {
  'appointments' => t.navAppointments,
  'queues' => t.reportKindQueues,
  'patients' => t.navPatients,
  'consultations' => t.reportKindConsultations,
  'laboratory' => t.navLaboratory,
  'billing' => t.navBilling,
  _ => Fmt.humanize(kind),
};

/// Dashboard tile label in the user's language ([fallback] is the English).
String _tileLabel(
  AppLocalizations t,
  String kind,
  String key,
  String fallback,
) => switch ((kind, key)) {
  ('appointments', 'total') => t.navAppointments,
  ('appointments', 'completed') => t.statusCompleted,
  ('appointments', 'cancelled') => t.statusCancelled,
  ('appointments', 'noShowRate') => t.reportNoShowRate,
  ('queues', 'tokens') => t.reportQueueTokens,
  ('patients', 'registrations') => t.reportNewRegistrations,
  ('patients', 'activePatients') => t.reportActivePatients,
  ('consultations', 'total') => t.reportKindConsultations,
  ('laboratory', 'ordersCreated') => t.navLabOrders,
  ('laboratory', 'reportsPublished') => t.reportReportsPublished,
  ('billing', 'grossBilled') => t.reportGrossBilled,
  ('billing', 'collected') => t.statusCollected,
  ('billing', 'refunded') => t.statusRefunded,
  ('billing', 'outstandingOnInvoicesInRange') => t.reportOutstandingOnInvoices,
  _ => fallback,
};

String _pct(AppLocalizations t, Object? v) => v is num
    ? '${RegionalDisplay.number(v * 100, decimalDigits: 1)}%'
    : t.reportNotEnoughData;

/// A count from the API in the user's number format.
String _num(Object? v) => v is num ? RegionalDisplay.number(v) : '${v ?? '—'}';

/// Date range filters shared by the report screens.
class _RangeBar extends StatefulWidget {
  const _RangeBar({
    required this.from,
    required this.to,
    required this.onApply,
  });

  final String from;
  final String to;
  final void Function(String from, String to) onApply;

  @override
  State<_RangeBar> createState() => _RangeBarState();
}

class _RangeBarState extends State<_RangeBar> {
  late final _f = TextEditingController(text: widget.from);
  late final _t = TextEditingController(text: widget.to);

  @override
  void dispose() {
    _f.dispose();
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: EcSpacing.md,
    runSpacing: EcSpacing.sm,
    crossAxisAlignment: WrapCrossAlignment.end,
    children: [
      SizedBox(
        width: 190,
        child: EcTextField(label: context.l10n.reportFromIso, controller: _f),
      ),
      SizedBox(
        width: 190,
        child: EcTextField(label: context.l10n.reportToIso, controller: _t),
      ),
      sized(
        EcSecondaryButton(
          key: const Key('apply-range'),
          label: context.l10n.actionApply,
          onPressed: () {
            final ok = RegExp(r'^\d{4}-\d{2}-\d{2}$');
            if (!ok.hasMatch(_f.text.trim()) || !ok.hasMatch(_t.text.trim())) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    context.l10n.reportDateFormatHint(
                      context.ltr('2026-06-01'),
                    ),
                  ),
                ),
              );
              return;
            }
            widget.onApply(_f.text.trim(), _t.text.trim());
          },
        ),
      ),
    ],
  );
}

String _monthStart() {
  final n = DateTime.now();
  return isoDate(DateTime(n.year, n.month, 1));
}

// -------------------------------------------------------------------- dashboard

class ReportsDashboardPage extends ConsumerStatefulWidget {
  const ReportsDashboardPage({super.key});

  @override
  ConsumerState<ReportsDashboardPage> createState() => _DashState();
}

class _DashState extends ConsumerState<ReportsDashboardPage> {
  late String _from = _monthStart();
  late String _to = isoDate(DateTime.now());

  static const _tiles = <String, List<(String, String, String)>>{
    'appointments': [
      ('total', 'Appointments', 'n'),
      ('completed', 'Completed', 'n'),
      ('cancelled', 'Cancelled', 'n'),
      ('noShowRate', 'No-show rate', 'pct'),
    ],
    'queues': [('tokens', 'Queue tokens', 'n')],
    'patients': [
      ('registrations', 'New registrations', 'n'),
      ('activePatients', 'Active patients', 'n'),
    ],
    'consultations': [('total', 'Consultations', 'n')],
    'laboratory': [
      ('ordersCreated', 'Lab orders', 'n'),
      ('reportsPublished', 'Reports published', 'n'),
    ],
    'billing': [
      ('grossBilled', 'Gross billed', 'money'),
      ('collected', 'Collected', 'money'),
      ('refunded', 'Refunded', 'money'),
      (
        'outstandingOnInvoicesInRange',
        'Outstanding on these invoices',
        'money',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final branch = ref.watch(activeBranchProvider);
    final q = Query('/reports/dashboard', {
      'from': _from,
      'to': _to,
      'branchId': branch ?? '',
    });
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(title: t.navReports, subtitle: t.reportsSubtitle),
        _RangeBar(
          from: _from,
          to: _to,
          onApply: (f, to) => setState(() {
            _from = f;
            _to = to;
          }),
        ),
        const SizedBox(height: EcSpacing.lg),
        AsyncBody(
          value: ref.watch(mapProvider(q)),
          onRetry: () => ref.invalidate(mapProvider(q)),
          builder: (d) {
            final sections = ((d['sections'] as Map?) ?? const {})
                .cast<String, Object?>();
            final trend = d['trend'] as Map?;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.reportFreshness(
                    Fmt.dateTime(d['generatedAt']),
                    RegionalDisplay.shortDate(d['from']),
                    RegionalDisplay.shortDate(d['to']),
                    context.ltr(d['timezone']),
                  ),
                  key: const Key('freshness'),
                  style: EcTypography.bodySecondary,
                ),
                const SizedBox(height: EcSpacing.md),
                for (final (kind, _) in _kinds)
                  _SectionCard(
                    kind: kind,
                    label: _kindLabel(t, kind),
                    section: (sections[kind] as Map?)?.cast<String, Object?>(),
                    tiles: _tiles[kind] ?? const [],
                    from: _from,
                    to: _to,
                  ),
                if (trend != null)
                  Section(
                    title: t.reportPerDay,
                    child: Column(
                      children: [
                        for (final p
                            in (trend['points'] as List)
                                .cast<Map<String, Object?>>())
                          ListTile(
                            dense: true,
                            title: Text(RegionalDisplay.shortDate(p['date'])),
                            trailing: Text(_num(p['value'])),
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.kind,
    required this.label,
    required this.section,
    required this.tiles,
    required this.from,
    required this.to,
  });

  final String kind;
  final String label;
  final Map<String, Object?>? section;
  final List<(String, String, String)> tiles;
  final String from;
  final String to;

  @override
  Widget build(BuildContext context) {
    final available = section?['available'] == true;
    final summary = ((section?['summary'] as Map?) ?? const {})
        .cast<String, Object?>();
    final t = context.l10n;
    return Section(
      title: label,
      trailing: available
          ? TextButton(
              key: Key('open-$kind'),
              onPressed: () =>
                  context.go('/clinic/reports/$kind?from=$from&to=$to'),
              child: Text(t.reportOpen),
            )
          : null,
      child: !available
          ? Text(
              t.reportUnavailable,
              key: Key('unavailable-$kind'),
              style: EcTypography.bodySecondary,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (section?['truncated'] == true)
                  EcInlineMessage(
                    tone: EcStatusTone.warning,
                    message: t.reportTruncated,
                  ),
                Wrap(
                  spacing: EcSpacing.md,
                  runSpacing: EcSpacing.md,
                  children: [
                    for (final (k, l, f) in tiles)
                      SizedBox(
                        width: 210,
                        child: EcCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                switch (f) {
                                  'pct' => _pct(t, summary[k]),
                                  'money' => Fmt.money(summary[k]),
                                  _ => _num(summary[k]),
                                },
                                key: Key('kpi-$kind-$k'),
                                style: EcTypography.sectionTitle,
                              ),
                              Text(
                                _tileLabel(t, kind, k, l),
                                style: EcTypography.bodySecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

// ------------------------------------------------------------------- one report

class ReportDetailPage extends ConsumerStatefulWidget {
  const ReportDetailPage({required this.kind, this.from, this.to, super.key});

  final String kind;
  final String? from;
  final String? to;

  @override
  ConsumerState<ReportDetailPage> createState() => _DetailState();
}

class _DetailState extends ConsumerState<ReportDetailPage> {
  late String _from = widget.from ?? _monthStart();
  late String _to = widget.to ?? isoDate(DateTime.now());

  bool _isMoney(String col) =>
      const {'billed', 'collected', 'refunded'}.contains(col);

  @override
  Widget build(BuildContext context) {
    final branch = ref.watch(activeBranchProvider);
    final q = Query('/reports/${widget.kind}', {
      'from': _from,
      'to': _to,
      'branchId': branch ?? '',
    });
    final canExport = can(ref, ClinicPermission.reportsExport);
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    final label = _kindLabel(t, widget.kind);

    Future<void> export(String format) async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        final e = await repo.sendMap('POST', '/reports/exports', {
          'report': widget.kind,
          'format': format,
          'from': _from,
          'to': _to,
          if (branch != null) 'branchId': branch,
        });
        final bytes = await repo.exportBytes('${e['exportId']}');
        await ref.read(reportSaverProvider)(
          '${widget.kind}-$_from-$_to.$format',
          bytes,
        );
        messenger.showSnackBar(
          SnackBar(content: Text(t.reportExportDownloadedExpiry)),
        );
        ref.invalidate(listProvider);
      } on Object catch (e) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(failureText(e, t)),
            backgroundColor: EcColors.error,
          ),
        );
      }
    }

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: label,
          subtitle: t.reportPeriod(
            RegionalDisplay.shortDate(_from),
            RegionalDisplay.shortDate(_to),
          ),
          actions: [
            TextButton(
              onPressed: () => context.go('/clinic/reports'),
              child: Text(t.reportAll),
            ),
            if (canExport) ...[
              sized(
                EcSecondaryButton(
                  key: const Key('export-csv'),
                  label: t.reportExportCsv,
                  onPressed: () => export('csv'),
                ),
              ),
              sized(
                EcSecondaryButton(
                  key: const Key('export-pdf'),
                  label: t.reportExportPdf,
                  onPressed: () => export('pdf'),
                ),
              ),
            ],
          ],
        ),
        _RangeBar(
          from: _from,
          to: _to,
          onApply: (f, to) => setState(() {
            _from = f;
            _to = to;
          }),
        ),
        const SizedBox(height: EcSpacing.lg),
        AsyncBody(
          value: ref.watch(mapProvider(q)),
          onRetry: () => ref.invalidate(mapProvider(q)),
          builder: (d) {
            final cols = ((d['columns'] as List?) ?? const []).cast<String>();
            final rows = ((d['rows'] as List?) ?? const [])
                .cast<Map<String, Object?>>();
            final summary = ((d['summary'] as Map?) ?? const {})
                .cast<String, Object?>();
            final defs = ((d['definitions'] as Map?) ?? const {})
                .cast<String, Object?>();
            final notes = ((d['notes'] as List?) ?? const []).cast<String>();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.reportLastUpdated(Fmt.dateTime(d['generatedAt'])),
                  key: const Key('freshness'),
                  style: EcTypography.bodySecondary,
                ),
                for (final n in notes)
                  EcInlineMessage(
                    tone: d['truncated'] == true
                        ? EcStatusTone.warning
                        : EcStatusTone.info,
                    message: n,
                  ),
                Section(
                  title: t.reportSummary,
                  child: KeyValues([
                    for (final e in summary.entries)
                      if (e.value is num ||
                          e.value == null ||
                          e.value is String)
                        (
                          Fmt.humanize(
                            e.key.replaceAllMapped(
                              RegExp('[A-Z]'),
                              (m) => '_${m[0]!.toLowerCase()}',
                            ),
                          ),
                          e.key.toLowerCase().contains('rate')
                              ? _pct(t, e.value)
                              : (e.value is int &&
                                    widget.kind == 'billing' &&
                                    e.key != 'invoices')
                              ? Fmt.money(e.value)
                              : e.value is num
                              ? _num(e.value)
                              : e.value,
                        ),
                  ]),
                ),
                Section(
                  title: t.reportTable,
                  child: rows.isEmpty
                      ? Text(t.reportNoRows, key: const Key('no-rows'))
                      : SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            columns: [
                              for (final c in cols)
                                DataColumn(label: Text(Fmt.humanize(c))),
                            ],
                            rows: [
                              for (final r in rows)
                                DataRow(
                                  cells: [
                                    for (final c in cols)
                                      DataCell(
                                        Text(
                                          _isMoney(c) && r[c] is int
                                              ? Fmt.money(r[c])
                                              : '${r[c] ?? ''}',
                                        ),
                                      ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                ),
                Section(
                  title: t.reportHowCalculated,
                  child: KeyValues([
                    for (final e in defs.entries)
                      (
                        Fmt.humanize(
                          e.key.replaceAllMapped(
                            RegExp('[A-Z]'),
                            (m) => '_${m[0]!.toLowerCase()}',
                          ),
                        ),
                        e.value,
                      ),
                  ]),
                ),
              ],
            );
          },
        ),
        if (canExport) const _ExportHistory(),
      ],
    );
  }
}

class _ExportHistory extends ConsumerWidget {
  const _ExportHistory();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/reports/exports', const {'limit': '10'});
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return Section(
      title: t.reportRecentExports,
      child: AsyncBody(
        value: ref.watch(listProvider(q)),
        onRetry: () => ref.invalidate(listProvider(q)),
        builder: (items) {
          if (items.isEmpty) return Text(t.reportNoExports);
          return Column(
            children: [
              for (final e in items)
                ListTile(
                  key: Key('export-${e['exportId']}'),
                  dense: true,
                  title: Text(
                    '${_kindLabel(t, '${e['report']}')} · ${('${e['format']}').toUpperCase()}',
                  ),
                  subtitle: Text(
                    t.reportExportRows(
                      Fmt.dateTime(e['requestedAt']),
                      e['rows'] is num ? (e['rows']! as num).toInt() : 0,
                    ),
                  ),
                  leading: statusChip(
                    e['expired'] == true ? 'expired' : e['status'],
                  ),
                  trailing: e['status'] == 'ready' && e['expired'] != true
                      ? TextButton(
                          key: Key('download-export-${e['exportId']}'),
                          onPressed: () => runAction(
                            context,
                            action: () async {
                              final b = await repo.exportBytes(
                                '${e['exportId']}',
                              );
                              await ref.read(reportSaverProvider)(
                                '${e['report']}.${e['format']}',
                                b,
                              );
                            },
                            success: t.reportExportDownloaded,
                          ),
                          child: Text(t.actionDownload),
                        )
                      : null,
                ),
            ],
          );
        },
      ),
    );
  }
}
