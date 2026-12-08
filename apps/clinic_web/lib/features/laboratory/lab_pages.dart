import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../finance/finance_kit.dart';
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider);
}

/// Statuses of a laboratory order, in lifecycle order.
const labOrderStatuses = [
  'requested',
  'accepted',
  'sample_pending',
  'recollection_required',
  'sample_collected',
  'processing',
  'result_entered',
  'verification_pending',
  'verified',
  'published',
  'rejected',
  'cancelled',
];

const _priorities = ['routine', 'urgent', 'emergency'];

/// Picks the external report file (replaceable in tests).
final externalReportPickerProvider =
    Provider<Future<({String name, Uint8List bytes})?> Function()>(
      (ref) => () async {
        final file = await openFile(
          acceptedTypeGroups: const [
            XTypeGroup(
              label: 'Reports',
              extensions: ['pdf', 'png', 'jpg', 'jpeg', 'webp'],
            ),
          ],
        );
        if (file == null) return null;
        return (name: file.name, bytes: await file.readAsBytes());
      },
    );

/// Saves a downloaded report (replaceable in tests).
final reportSaverProvider =
    Provider<Future<void> Function(String name, Uint8List bytes)>(
      (ref) => (name, bytes) async {
        await XFile.fromData(
          bytes,
          name: name,
          mimeType: 'application/pdf',
        ).saveTo(name);
      },
    );

String flagLabel(AppLocalizations t, Object? f) => switch ('$f') {
  'low' => t.labFlagLow,
  'high' => t.labFlagHigh,
  'abnormal' => t.labFlagAbnormal,
  'critical_low' => t.labFlagCriticalLow,
  'critical_high' => t.labFlagCriticalHigh,
  'critical' => t.labFlagCritical,
  'unit_mismatch' => t.labFlagUnitMismatch,
  'not_assessed' => t.labFlagNoRange,
  'normal' => t.labFlagNormal,
  _ => '',
};

String _priorityLabel(AppLocalizations t, Object? p) => switch ('$p') {
  'routine' => t.labPriorityRoutine,
  'urgent' => t.labPriorityUrgent,
  'emergency' => t.labPriorityEmergency,
  _ => Fmt.humanize(p),
};

const _testCategories = [
  'hematology',
  'biochemistry',
  'clinical_pathology',
  'microbiology',
  'serology',
  'immunology',
  'other',
];

String _categoryLabel(AppLocalizations t, Object? c) => switch ('$c') {
  'hematology' => t.labCategoryHematology,
  'biochemistry' => t.labCategoryBiochemistry,
  'clinical_pathology' => t.labCategoryClinicalPathology,
  'microbiology' => t.labCategoryMicrobiology,
  'serology' => t.labCategorySerology,
  'immunology' => t.labCategoryImmunology,
  'other' => t.labCategoryOther,
  _ => Fmt.humanize(c),
};

const _sampleTypes = [
  'blood',
  'serum',
  'plasma',
  'urine',
  'stool',
  'swab',
  'sputum',
  'tissue',
  'csf',
  'other',
];

String _sampleTypeLabel(AppLocalizations t, Object? s) => switch ('$s') {
  'blood' => t.labSampleBlood,
  'serum' => t.labSampleSerum,
  'plasma' => t.labSamplePlasma,
  'urine' => t.labSampleUrine,
  'stool' => t.labSampleStool,
  'swab' => t.labSampleSwab,
  'sputum' => t.labSampleSputum,
  'tissue' => t.labSampleTissue,
  'csf' => t.labSampleCsf,
  'other' => t.labCategoryOther,
  _ => Fmt.humanize(s),
};

Color flagColor(Object? f) {
  final s = '$f';
  if (s.startsWith('critical')) return EcColors.error;
  if (s == 'low' || s == 'high' || s == 'abnormal') return EcColors.warning;
  return EcColors.textSecondary;
}

// ---------------------------------------------------------------- dashboard

class LabDashboardPage extends ConsumerWidget {
  const LabDashboardPage({super.key});

  static const _tiles = [
    'ordersInPeriod',
    'pendingOrders',
    'samplesAwaitingCollection',
    'processing',
    'awaitingVerification',
    'publishedInPeriod',
    'recollections',
    'rejectedSamplesInPeriod',
    'urgentOpen',
    'overdue',
  ];

  /// Label of a dashboard figure; definitions use the same keys.
  static String? _tileLabel(AppLocalizations t, String k) => switch (k) {
    'ordersInPeriod' => t.labTileOrdersToday,
    'pendingOrders' => t.labTileOpenOrders,
    'samplesAwaitingCollection' => t.labTileSamplesToCollect,
    'processing' => t.labTileInProcessing,
    'awaitingVerification' => t.labTileAwaitingVerification,
    'publishedInPeriod' => t.labTileReportsPublished,
    'recollections' => t.labTileRecollections,
    'rejectedSamplesInPeriod' => t.labTileSamplesRejected,
    'urgentOpen' => t.labTileUrgentOpen,
    'overdue' => t.statusOverdue,
    _ => null,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final q = Query('/laboratory/dashboard', {'branchId': branch ?? ''});
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (d) {
        final defs = ((d['definitions'] as Map?) ?? const {})
            .cast<String, Object?>();
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.navLaboratory,
              subtitle: t.labDashboardSubtitle,
            ),
            if (d['truncated'] == true)
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.labTruncated,
              ),
            Wrap(
              spacing: EcSpacing.md,
              runSpacing: EcSpacing.md,
              children: [
                for (final k in _tiles)
                  SizedBox(
                    width: 220,
                    child: EcCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d[k] is num
                                ? RegionalDisplay.number(d[k]! as num)
                                : '${d[k] ?? 0}',
                            key: Key('lab-tile-$k'),
                            style: EcTypography.sectionTitle,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _tileLabel(t, k)!,
                            style: EcTypography.bodySecondary,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: EcSpacing.lg),
            Section(
              title: t.labDefinitions,
              child: KeyValues([
                for (final e in defs.entries)
                  (_tileLabel(t, e.key) ?? Fmt.humanize(e.key), e.value),
              ]),
            ),
          ],
        );
      },
    );
  }
}

// ------------------------------------------------------------------- orders

class LabOrdersPage extends ConsumerWidget {
  const LabOrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final canCreate = can(ref, ClinicPermission.labOrdersManage);
    final t = context.l10n;
    return ListScreen(
      title: t.labOrdersTitle,
      subtitle: t.labOrdersSubtitle,
      path: '/laboratory/orders',
      statusOptions: labOrderStatuses,
      searchHint: t.labOrderSearchHint,
      extraParams: {'branchId': ?branch},
      extraDropdown: (t.labPriority, 'priority', _priorities),
      extraOptionLabel: (context, v) => _priorityLabel(context.l10n, v),
      emptyTitle: t.labOrdersEmptyTitle,
      emptyMessage: t.labOrdersEmptyMessage,
      actions: [
        if (canCreate)
          sized(
            EcPrimaryButton(
              key: const Key('new-lab-order'),
              label: t.labNewOrder,
              onPressed: () => _newOrder(context, ref),
            ),
          ),
      ],
      rowBuilder: (context, r) => RowCard(
        title: '${context.ltr(r['orderNumber'])} · ${r['patientName'] ?? ''}',
        subtitle:
            '${((r['tests'] as List?) ?? const []).join(', ')} · ${Fmt.dateTime(r['createdAt'])}'
            '${r['priority'] == 'routine' ? '' : ' · ${_priorityLabel(t, r['priority'])}'}',
        status: r['status'],
        onTap: () => context.go('/clinic/laboratory/orders/${r['orderId']}'),
      ),
    );
  }

  Future<void> _newOrder(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(controlPlaneRepositoryProvider);
    final patient = await pickPatient(context);
    if (patient == null || !context.mounted) return;
    final tests = await repo.getList('/laboratory/tests', {
      'status': 'active',
      'limit': '100',
    });
    if (!context.mounted) return;
    final l = context.l10n;
    if (tests.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.labAddTestsFirst)));
      return;
    }
    final priorities = LabeledChoices(_priorities, (p) => _priorityLabel(l, p));
    final v = await showRecordDialog(
      context,
      title: l.labNewOrderFor('${patient['fullName']}'),
      confirmLabel: l.labCreateOrder,
      fields: [
        FieldSpec(
          'test',
          l.labTest,
          kind: FieldKind.choice,
          required: true,
          options: [for (final t in tests) '${t['code']} · ${t['name']}'],
        ),
        FieldSpec(
          'priority',
          l.labPriority,
          kind: FieldKind.choice,
          options: priorities.options,
        ),
      ],
    );
    if (v == null || !context.mounted) return;
    final code = '${v['test']}'.split(' · ').first;
    final test = tests.firstWhere((t) => t['code'] == code);
    final branch =
        ref.read(activeBranchProvider) ?? '${patient['branchId'] ?? ''}';
    await runAction(
      context,
      action: () async {
        final o = await repo.sendMap(
          'POST',
          '/laboratory/orders',
          {
            'patientId': patient['patientId'],
            'branchId': branch,
            'priority': priorities.valueOf(v['priority']) ?? 'routine',
            'tests': [
              {'testId': test['testId']},
            ],
          },
          {
            'Idempotency-Key':
                'lab-${DateTime.now().microsecondsSinceEpoch}-${patient['patientId']}',
          },
        );
        if (context.mounted) {
          context.go('/clinic/laboratory/orders/${o['orderId']}');
        }
      },
      success: l.labOrderCreated,
      after: () => _refresh(ref),
    );
  }
}

class LabOrderDetailPage extends ConsumerWidget {
  const LabOrderDetailPage({required this.orderId, super.key});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/laboratory/orders/$orderId');
    final rq = Query('/laboratory/orders/$orderId/results');
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (o) {
        final status = '${o['status']}';
        final external = o['external'] == true;
        final items = ((o['items'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final samples = ((o['samples'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final history = ((o['history'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final manage = can(ref, ClinicPermission.labOrdersManage);
        final collect = can(ref, ClinicPermission.labSamplesManage);
        final enter = can(ref, ClinicPermission.labResultsEnter);
        final verify = can(ref, ClinicPermission.labResultsVerify);
        final publish = can(ref, ClinicPermission.labReportsPublish);
        final ext = can(ref, ClinicPermission.labExternalManage);
        final seeResults = can(ref, ClinicPermission.labResultsView);
        final t = context.l10n;

        Future<void> post(String path, Map<String, Object?>? body, String ok) =>
            runAction(
              context,
              action: () async => repo.sendMap('POST', path, body ?? {}),
              success: ok,
              after: () => _refresh(ref),
            );

        Future<void> askReason(String title, String path, String ok) async {
          final v = await showRecordDialog(
            context,
            title: title,
            confirmLabel: t.confirm,
            fields: [
              FieldSpec(
                'reason',
                t.fieldReason,
                kind: FieldKind.multiline,
                required: true,
                maxLength: 300,
              ),
            ],
          );
          if (v == null || !context.mounted) return;
          await post(path, v, ok);
        }

        final actions = <Widget>[
          if (manage && status == 'requested') ...[
            sized(
              EcPrimaryButton(
                key: const Key('lab-accept'),
                label: t.labAccept,
                onPressed: () => post(
                  '/laboratory/orders/$orderId/accept',
                  {},
                  t.statusAccepted,
                ),
              ),
            ),
            sized(
              EcSecondaryButton(
                key: const Key('lab-reject'),
                label: t.finReject,
                onPressed: () => askReason(
                  t.labRejectOrder,
                  '/laboratory/orders/$orderId/reject',
                  t.statusRejected,
                ),
              ),
            ),
          ],
          if (collect && (status == 'accepted' || status == 'sample_pending'))
            sized(
              EcPrimaryButton(
                key: const Key('lab-add-sample'),
                label: t.labAddSample,
                onPressed: () => post(
                  '/laboratory/orders/$orderId/samples',
                  {},
                  t.labSampleAdded,
                ),
              ),
            ),
          if (verify && status == 'verification_pending') ...[
            sized(
              EcPrimaryButton(
                key: const Key('lab-verify'),
                label: t.labVerifyResults,
                onPressed: () => post(
                  '/laboratory/orders/$orderId/verify',
                  {},
                  t.statusVerified,
                ),
              ),
            ),
            sized(
              EcSecondaryButton(
                key: const Key('lab-return'),
                label: t.labReturnForCorrection,
                onPressed: () => askReason(
                  t.labReturnForCorrection,
                  '/laboratory/orders/$orderId/return',
                  t.labReturned,
                ),
              ),
            ),
          ],
          if (publish && status == 'verified')
            sized(
              EcPrimaryButton(
                key: const Key('lab-publish'),
                label: t.labPublishReport,
                onPressed: () => post(
                  '/laboratory/orders/$orderId/publish',
                  {},
                  t.labReportPublished,
                ),
              ),
            ),
          if (enter && !external && status == 'processing')
            sized(
              EcPrimaryButton(
                key: const Key('lab-submit'),
                label: t.labSubmitForVerification,
                onPressed: () => post(
                  '/laboratory/orders/$orderId/submit-verification',
                  {},
                  t.labSubmittedForVerification,
                ),
              ),
            ),
          if (ext &&
              external &&
              (status == 'sample_collected' || status == 'processing'))
            sized(
              EcPrimaryButton(
                key: const Key('lab-upload-external'),
                label: t.labUploadExternal,
                onPressed: () => _uploadExternal(context, ref, orderId),
              ),
            ),
          if (manage &&
              const {
                'requested',
                'accepted',
                'sample_pending',
                'recollection_required',
                'sample_collected',
              }.contains(status))
            sized(
              EcSecondaryButton(
                key: const Key('lab-cancel'),
                label: t.labCancelOrder,
                onPressed: () => askReason(
                  t.labCancelThisOrder,
                  '/laboratory/orders/$orderId/cancel',
                  t.labOrderCancelled,
                ),
              ),
            ),
        ];

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: context.ltr(o['orderNumber']),
              subtitle:
                  '${o['patientName']} · ${context.ltr(o['patientMrn'])} · ${o['branchName']}',
              actions: [statusChip(status)],
            ),
            Section(
              title: t.labOrder,
              child: KeyValues([
                (t.labPriority, _priorityLabel(t, o['priority'])),
                (t.labRequestedBy, o['doctorName'] ?? t.labDesk),
                (t.labCreated, Fmt.dateTime(o['createdAt'])),
                (t.labSource, external ? t.labExternalLab : t.labInHouseLab),
                (
                  t.labRejectedCancelled,
                  o['rejectReason'] ?? o['cancelReason'],
                ),
              ]),
            ),
            if (actions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: Wrap(
                  spacing: EcSpacing.md,
                  runSpacing: EcSpacing.md,
                  children: actions,
                ),
              ),
            Section(
              title: t.labTests,
              child: Column(
                children: [
                  for (final i in items)
                    ListTile(
                      key: Key('lab-item-${i['itemId']}'),
                      title: Text('${i['name']} (${context.ltr(i['code'])})'),
                      subtitle: Text(
                        [
                          _sampleTypeLabel(t, i['sampleType']),
                          if (i['fastingRequired'] == true)
                            t.labFastingRequired,
                          if (i['indication'] != null) '${i['indication']}',
                        ].join(' · '),
                      ),
                      trailing:
                          enter &&
                              !external &&
                              (status == 'sample_collected' ||
                                  status == 'processing')
                          ? TextButton(
                              key: Key('enter-${i['itemId']}'),
                              onPressed: () =>
                                  _enterResults(context, ref, orderId, i, rq),
                              child: Text(t.labEnterResults),
                            )
                          : null,
                    ),
                ],
              ),
            ),
            Section(
              title: t.labSamples,
              child: samples.isEmpty
                  ? Text(t.labNoSamples)
                  : Column(
                      children: [
                        for (final s in samples)
                          _SampleTile(
                            sample: s,
                            orderId: orderId,
                            canManage: collect,
                          ),
                      ],
                    ),
            ),
            if (seeResults && !external)
              _ResultsSection(
                orderId: orderId,
                orderStatus: status,
                canAmend: enter,
                items: items,
              ),
            if (ext || status == 'published' || external)
              _ReportsSection(orderId: orderId),
            Section(
              title: t.finHistory,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(statusLabel(t, h['status'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${memberRoleLabel(t, h['role'])}${h['reason'] == null ? '' : ' · ${h['reason']}'}',
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _uploadExternal(
    BuildContext context,
    WidgetRef ref,
    String orderId,
  ) async {
    final pick = ref.read(externalReportPickerProvider);
    final repo = ref.read(controlPlaneRepositoryProvider);
    final f = await pick();
    if (f == null || !context.mounted) return;
    await runAction(
      context,
      action: () async => repo.sendMap(
        'POST',
        '/laboratory/orders/$orderId/external-report',
        {'fileName': f.name, 'contentBase64': base64.encode(f.bytes)},
      ),
      success: context.l10n.labReportUploaded,
      after: () => _refresh(ref),
    );
  }

  Future<void> _enterResults(
    BuildContext context,
    WidgetRef ref,
    String orderId,
    Map<String, Object?> item,
    Query results,
  ) async {
    final repo = ref.read(controlPlaneRepositoryProvider);
    final existing = await repo.getMap('/laboratory/orders/$orderId/results');
    if (!context.mounted) return;
    final cur = ((existing['results'] as List?) ?? const [])
        .cast<Map<String, Object?>>()
        .where((r) => r['itemId'] == item['itemId']);
    final obs = cur.isEmpty
        ? const <Map<String, Object?>>[]
        : ((cur.first['observations'] as List?) ?? const [])
              .cast<Map<String, Object?>>();
    final body = await showDialog<Map<String, Object?>>(
      context: context,
      builder: (_) => _ResultDialog(item: item, existing: obs),
    );
    if (body == null || !context.mounted) return;
    await runAction(
      context,
      action: () async => repo.sendMap(
        'PUT',
        '/laboratory/orders/$orderId/results/${item['itemId']}',
        body,
      ),
      success: context.l10n.labResultsSavedDraft,
      after: () => _refresh(ref),
    );
  }
}

class _SampleTile extends ConsumerWidget {
  const _SampleTile({
    required this.sample,
    required this.orderId,
    required this.canManage,
  });

  final Map<String, Object?> sample;
  final String orderId;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(controlPlaneRepositoryProvider);
    final id = '${sample['sampleId']}';
    final status = '${sample['status']}';
    final t = context.l10n;
    Future<void> collect() async {
      final v = await showRecordDialog(
        context,
        title: t.labCollectSample(context.ltr(sample['sampleNumber'])),
        confirmLabel: t.labRecordCollection,
        note: t.labCollectNote,
        fields: [
          FieldSpec(
            'confirmedMrn',
            t.labConfirmMrn,
            required: true,
            maxLength: 30,
          ),
          FieldSpec(
            'identifier',
            t.labSampleLabel,
            required: true,
            maxLength: 40,
          ),
          FieldSpec(
            'notes',
            t.fieldNotes,
            kind: FieldKind.multiline,
            maxLength: 300,
          ),
        ],
      );
      if (v == null || !context.mounted) return;
      await runAction(
        context,
        action: () async =>
            repo.sendMap('POST', '/laboratory/samples/$id/collect', v),
        success: t.labSampleCollectedMsg,
        after: () => _refresh(ref),
      );
    }

    Future<void> reject() async {
      final v = await showRecordDialog(
        context,
        title: t.labRejectSampleTitle(context.ltr(sample['sampleNumber'])),
        confirmLabel: t.labRejectSample,
        fields: [
          FieldSpec(
            'reason',
            t.fieldReason,
            kind: FieldKind.multiline,
            required: true,
            maxLength: 300,
          ),
        ],
      );
      if (v == null || !context.mounted) return;
      await runAction(
        context,
        action: () async =>
            repo.sendMap('POST', '/laboratory/samples/$id/reject', v),
        success: t.labSampleRejectedMsg,
        after: () => _refresh(ref),
      );
    }

    return ListTile(
      key: Key('sample-$id'),
      title: Text(
        '${context.ltr(sample['sampleNumber'])} · ${_sampleTypeLabel(t, sample['sampleType'])}',
      ),
      subtitle: Text(
        [
          if (sample['identifier'] != null)
            t.labSampleLabelValue(context.ltr(sample['identifier'])),
          if (sample['collectedAt'] != null)
            t.labSampleCollectedAt(Fmt.dateTime(sample['collectedAt'])),
          if (sample['rejectReason'] != null) '${sample['rejectReason']}',
        ].join(' · '),
      ),
      leading: statusChip(status),
      trailing: !canManage
          ? null
          : Wrap(
              spacing: EcSpacing.xs,
              children: [
                if (status == 'pending')
                  TextButton(
                    key: Key('collect-$id'),
                    onPressed: collect,
                    child: Text(t.labCollect),
                  ),
                if (status == 'pending' || status == 'collected')
                  TextButton(
                    key: Key('reject-sample-$id'),
                    onPressed: reject,
                    child: Text(t.finReject),
                  ),
                if (status == 'rejected' && sample['recollectedAs'] == null)
                  TextButton(
                    key: Key('recollect-$id'),
                    onPressed: () => runAction(
                      context,
                      action: () async => repo.sendMap(
                        'POST',
                        '/laboratory/samples/$id/recollect',
                        {},
                      ),
                      success: t.labRecollectionRequested,
                      after: () => _refresh(ref),
                    ),
                    child: Text(t.labRequestRecollection),
                  ),
              ],
            ),
    );
  }
}

class _ResultDialog extends StatefulWidget {
  const _ResultDialog({required this.item, required this.existing});

  final Map<String, Object?> item;
  final List<Map<String, Object?>> existing;

  @override
  State<_ResultDialog> createState() => _ResultDialogState();
}

class _ResultDialogState extends State<_ResultDialog> {
  late final List<Map<String, Object?>> _params;
  final Map<String, TextEditingController> _c = {};
  final Map<String, String?> _choice = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _params = ((widget.item['parameters'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    for (final p in _params) {
      final code = '${p['code']}';
      final prior = widget.existing.where((o) => o['code'] == code);
      final value = prior.isEmpty ? null : prior.first['value'];
      if (p['valueType'] == 'qualitative') {
        _choice[code] = value as String?;
      } else {
        _c[code] = TextEditingController(text: value == null ? '' : '$value');
      }
    }
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final obs = <Map<String, Object?>>[];
    for (final p in _params) {
      final code = '${p['code']}';
      if (p['valueType'] == 'qualitative') {
        final v = _choice[code];
        if (v != null) obs.add({'code': code, 'value': v});
      } else {
        final t = _c[code]!.text.trim();
        if (t.isEmpty) continue;
        if (p['valueType'] == 'numeric') {
          final n = num.tryParse(t);
          if (n == null) {
            setState(
              () => _error = context.l10n.labMustBeNumber('${p['name']}'),
            );
            return;
          }
          obs.add({'code': code, 'value': n});
        } else {
          obs.add({'code': code, 'value': t});
        }
      }
    }
    if (obs.isEmpty) {
      setState(() => _error = context.l10n.labEnterOneValue);
      return;
    }
    Navigator.of(context).pop({'observations': obs});
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.labResultsTitle('${widget.item['name']}')),
    content: SizedBox(
      width: 460,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_error != null)
              EcInlineMessage(tone: EcStatusTone.error, message: _error!),
            for (final p in _params)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: p['valueType'] == 'qualitative'
                    ? DropdownButtonFormField<String>(
                        key: Key('param-${p['code']}'),
                        value: _choice['${p['code']}'],
                        decoration: InputDecoration(labelText: '${p['name']}'),
                        items: [
                          for (final o
                              in ((p['qualitativeOptions'] as List?) ??
                                      const [])
                                  .cast<Map<String, Object?>>())
                            DropdownMenuItem(
                              value: '${o['value']}',
                              child: Text('${o['value']}'),
                            ),
                        ],
                        onChanged: (v) =>
                            setState(() => _choice['${p['code']}'] = v),
                      )
                    : TextField(
                        key: Key('param-${p['code']}'),
                        controller: _c['${p['code']}'],
                        decoration: InputDecoration(
                          labelText:
                              '${p['name']}${p['unit'] == null ? '' : ' (${p['unit']})'}',
                        ),
                      ),
              ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancel),
      ),
      FilledButton(
        key: const Key('save-results'),
        onPressed: _save,
        child: Text(context.l10n.labSaveDraft),
      ),
    ],
  );
}

class _ResultsSection extends ConsumerWidget {
  const _ResultsSection({
    required this.orderId,
    required this.orderStatus,
    required this.canAmend,
    required this.items,
  });

  final String orderId;
  final String orderStatus;
  final bool canAmend;
  final List<Map<String, Object?>> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/laboratory/orders/$orderId/results');
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (d) {
        final results = ((d['results'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        if (results.isEmpty) return const SizedBox.shrink();
        final t = context.l10n;
        return Section(
          title: t.labResults,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final r in results) ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${r['testName']}',
                        style: EcTypography.bodyStrong,
                      ),
                    ),
                    statusChip(r['status']),
                    if (canAmend &&
                        (orderStatus == 'verified' ||
                            orderStatus == 'published'))
                      TextButton(
                        key: Key('amend-${r['itemId']}'),
                        onPressed: () => _amend(context, ref, repo, r),
                        child: Text(t.labAmend),
                      ),
                  ],
                ),
                for (final o
                    in ((r['observations'] as List?) ?? const [])
                        .cast<Map<String, Object?>>())
                  ListTile(
                    dense: true,
                    title: Text(
                      '${o['name']}: ${o['value']}${o['unit'] == null ? '' : ' ${o['unit']}'}',
                    ),
                    subtitle: Text(_rangeText(t, o['range'])),
                    trailing:
                        flagLabel(t, o['flag']).isEmpty || o['flag'] == 'normal'
                        ? null
                        : Text(
                            flagLabel(t, o['flag']),
                            key: Key('flag-${o['code']}'),
                            style: EcTypography.bodyStrong.copyWith(
                              color: flagColor(o['flag']),
                            ),
                          ),
                  ),
                if (r['revision'] != null && (r['revision']! as int) > 1)
                  Text(
                    t.labAmendedRevision(
                      '${r['revision']}',
                      '${r['amendReason'] ?? ''}',
                    ),
                    style: EcTypography.bodySecondary,
                  ),
                const Divider(),
              ],
            ],
          ),
        );
      },
    );
  }

  String _rangeText(AppLocalizations t, Object? range) {
    if (range is! Map) return t.labNoRangeConfigured;
    final lo = range['low'];
    final hi = range['high'];
    final u = range['unit'] == null ? '' : ' ${range['unit']}';
    final span = lo != null && hi != null
        ? '$lo – $hi$u'
        : hi != null
        ? t.labRangeUpTo('$hi$u')
        : lo != null
        ? t.labRangeFrom('$lo$u')
        : '';
    return range['source'] == null
        ? t.labReferenceRange(span)
        : t.labReferenceRangeWithSource(span, '${range['source']}');
  }

  Future<void> _amend(
    BuildContext context,
    WidgetRef ref,
    ControlPlaneRepository repo,
    Map<String, Object?> r,
  ) async {
    final item = items.firstWhere((i) => i['itemId'] == r['itemId']);
    final body = await showDialog<Map<String, Object?>>(
      context: context,
      builder: (_) => _ResultDialog(
        item: item,
        existing: ((r['observations'] as List?) ?? const [])
            .cast<Map<String, Object?>>(),
      ),
    );
    if (body == null || !context.mounted) return;
    final t = context.l10n;
    final reason = await showRecordDialog(
      context,
      title: t.labAmendWhy,
      confirmLabel: t.labAmend,
      note: t.labAmendNote,
      fields: [
        FieldSpec(
          'reason',
          t.fieldReason,
          kind: FieldKind.multiline,
          required: true,
          maxLength: 300,
        ),
      ],
    );
    if (reason == null || !context.mounted) return;
    await runAction(
      context,
      action: () async => repo.sendMap(
        'POST',
        '/laboratory/orders/$orderId/results/${r['itemId']}/amend',
        {...body, ...reason},
      ),
      success: t.labAmendmentSaved,
      after: () => _refresh(ref),
    );
  }
}

class _ReportsSection extends ConsumerWidget {
  const _ReportsSection({required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/laboratory/reports', {'orderId': orderId});
    if (!can(ref, ClinicPermission.labReportsView)) {
      return const SizedBox.shrink();
    }
    return AsyncBody(
      value: ref.watch(listProvider(q)),
      onRetry: () => ref.invalidate(listProvider(q)),
      builder: (rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        final t = context.l10n;
        return Section(
          title: t.navReports,
          child: Column(
            children: [
              for (final r in rows)
                ListTile(
                  key: Key('report-${r['reportId']}'),
                  title: Text(
                    t.labReportVersion(
                      context.ltr(r['reportNumber']),
                      '${r['version']}',
                    ),
                  ),
                  subtitle: Text(
                    [
                      '${r['label'] ?? ''}',
                      if (r['external'] == true &&
                          r['verifiedByClinic'] != true)
                        t.labNotReviewed,
                      if (r['publishedAt'] != null)
                        t.labPublishedAt(Fmt.dateTime(r['publishedAt'])),
                    ].where((s) => s.isNotEmpty).join(' · '),
                  ),
                  leading: statusChip(r['status']),
                  trailing: TextButton(
                    key: Key('download-${r['reportId']}'),
                    onPressed: () => runAction(
                      context,
                      action: () async {
                        final bytes = await ref
                            .read(controlPlaneRepositoryProvider)
                            .reportBytes('${r['reportId']}');
                        await ref.read(reportSaverProvider)(
                          '${r['reportNumber']}.${r['contentType'] == 'application/pdf' ? 'pdf' : 'bin'}',
                          bytes,
                        );
                      },
                      success: t.labReportDownloaded,
                    ),
                    child: Text(t.actionDownload),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------- catalogue

class LabTestsPage extends ConsumerWidget {
  const LabTestsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manage = can(ref, ClinicPermission.labTestsManage);
    final t = context.l10n;
    return ListScreen(
      title: t.labTestsTitle,
      subtitle: t.labTestsSubtitle,
      path: '/laboratory/tests',
      statusOptions: const ['active', 'inactive'],
      searchHint: t.labTestSearchHint,
      extraDropdown: (t.finCategory, 'category', _testCategories),
      extraOptionLabel: (context, v) => _categoryLabel(context.l10n, v),
      emptyTitle: t.labNoTests,
      emptyMessage: t.labNoTestsMessage,
      actions: [
        if (manage)
          sized(
            EcPrimaryButton(
              key: const Key('new-lab-test'),
              label: t.labAddTest,
              onPressed: () => _create(context, ref),
            ),
          ),
      ],
      rowBuilder: (context, r) => RowCard(
        title: '${context.ltr(r['code'])} · ${r['name']}',
        subtitle:
            '${_categoryLabel(t, r['category'])} · ${_sampleTypeLabel(t, r['sampleType'])} · ${t.labTurnaroundHours('${r['turnaroundHours']}')}'
            '${r['priceMinor'] == null ? '' : ' · ${Fmt.money(r['priceMinor'])}'}',
        status: r['status'],
        onTap: () {},
      ),
    );
  }

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final t = context.l10n;
    final categories = LabeledChoices(
      _testCategories,
      (c) => _categoryLabel(t, c),
    );
    final sampleTypes = LabeledChoices(
      _sampleTypes,
      (s) => _sampleTypeLabel(t, s),
    );
    final v = await showRecordDialog(
      context,
      title: t.labAddTestTitle,
      confirmLabel: t.labAddTest,
      note: t.labAddTestNote,
      fields: [
        FieldSpec('code', t.labCode, required: true, maxLength: 20),
        FieldSpec('name', t.fieldName, required: true, maxLength: 120),
        FieldSpec(
          'category',
          t.finCategory,
          kind: FieldKind.choice,
          required: true,
          options: categories.options,
        ),
        FieldSpec(
          'sampleType',
          t.labSampleType,
          kind: FieldKind.choice,
          required: true,
          options: sampleTypes.options,
        ),
        FieldSpec('turnaroundHours', t.labTurnaround, required: true),
        FieldSpec(
          'price',
          t.labPrice(RegionalDisplay.currencyLabel()),
          kind: FieldKind.money,
        ),
        FieldSpec('paramName', t.labMeasuredValueName, required: true),
        FieldSpec('unit', t.labUnit, maxLength: 20),
        FieldSpec('low', t.labReferenceLow, maxLength: 12),
        FieldSpec('high', t.labReferenceHigh, maxLength: 12),
        FieldSpec('source', t.labReferenceSource, maxLength: 120),
      ],
    );
    if (v == null || !context.mounted) return;
    final tat = int.tryParse('${v['turnaroundHours']}');
    final low = num.tryParse('${v['low'] ?? ''}');
    final high = num.tryParse('${v['high'] ?? ''}');
    final price = v['price'] == null ? null : parseMinor('${v['price']}');
    if (tat == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.labTurnaroundWhole)));
      return;
    }
    final unit = v['unit'] == null ? null : '${v['unit']}';
    await runAction(
      context,
      action: () async => ref.read(controlPlaneRepositoryProvider).sendMap(
        'POST',
        '/laboratory/tests',
        {
          'code': v['code'],
          'name': v['name'],
          'category': categories.valueOf(v['category']),
          'sampleType': sampleTypes.valueOf(v['sampleType']),
          'turnaroundHours': tat,
          'priceMinor': ?price,
          'parameters': [
            {
              'code': 'V1',
              'name': v['paramName'],
              'valueType': 'numeric',
              'unit': ?unit,
              if (low != null || high != null)
                'referenceRanges': [
                  {
                    'low': ?low,
                    'high': ?high,
                    'unit': ?unit,
                    'source': v['source'] ?? 'Clinic laboratory',
                  },
                ],
            },
          ],
        },
      ),
      success: t.labTestAdded,
      after: () => _refresh(ref),
    );
  }
}

// ----------------------------------------------------------- external labs

class LabExternalLabsPage extends ConsumerWidget {
  const LabExternalLabsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/laboratory/external-labs');
    final manage = can(ref, ClinicPermission.labExternalManage);
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(listProvider(q)),
      onRetry: () => ref.invalidate(listProvider(q)),
      builder: (labs) {
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.labExternalTitle,
              subtitle: t.labExternalSubtitle,
              actions: [
                if (manage)
                  sized(
                    EcPrimaryButton(
                      key: const Key('new-external-lab'),
                      label: t.labAddLaboratory,
                      onPressed: () async {
                        final v = await showRecordDialog(
                          context,
                          title: t.labAddExternalTitle,
                          fields: [
                            FieldSpec('name', t.fieldName, required: true),
                            FieldSpec('contactPerson', t.labContactPerson),
                            FieldSpec('phone', t.fieldPhone, maxLength: 20),
                            FieldSpec('email', t.email),
                          ],
                        );
                        if (v == null || !context.mounted) return;
                        await runAction(
                          context,
                          action: () async => repo.sendMap(
                            'POST',
                            '/laboratory/external-labs',
                            v,
                          ),
                          success: t.labLaboratoryAdded,
                          after: () => _refresh(ref),
                        );
                      },
                    ),
                  ),
              ],
            ),
            if (labs.isEmpty) EcCard(child: Text(t.labNoExternal)),
            for (final l in labs)
              EcCard(
                child: ListTile(
                  title: Text('${l['name']}'),
                  subtitle: Text(
                    [
                      if (l['contactPerson'] != null) '${l['contactPerson']}',
                      if (l['phone'] != null) context.ltr(l['phone']),
                    ].join(' · '),
                  ),
                  trailing: statusChip(l['status']),
                ),
              ),
          ],
        );
      },
    );
  }
}
