import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../patients/dialogs.dart';
import '../shared/async_body.dart';
import '../shared/ui_kit.dart';
import 'appointments_pages.dart';
import 'scheduling_providers.dart';

/// Live queue of one doctor at one branch for one day, where the front desk
/// calls, skips and completes patients (opened from the queue board). The
/// backend owns every state change; the page reads a fresh snapshot every
/// [pollSeconds] seconds and ignores a snapshot older than the one it shows.
class DoctorQueuePage extends ConsumerStatefulWidget {
  const DoctorQueuePage({
    this.pollSeconds = 10,
    this.initialBranch,
    this.initialDoctor,
    super.key,
  });

  final int pollSeconds;
  final String? initialBranch;
  final String? initialDoctor;

  @override
  ConsumerState<DoctorQueuePage> createState() => _QueueState();
}

class _QueueState extends ConsumerState<DoctorQueuePage> {
  late String? _branch = widget.initialBranch;
  late String? _doctor = widget.initialDoctor;
  Timer? _timer;
  int _shownVersion = -1;
  Json? _shown;
  DateTime? _updated;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: widget.pollSeconds), (_) {
      if (mounted) _refresh();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _refresh() {
    ref.invalidate(mapProvider);
    ref
      ..invalidate(listProvider)
      ..invalidate(rangeProvider);
  }

  @override
  Widget build(BuildContext context) {
    final active = ref.watch(activeBranchProvider);
    final branches =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const <Json>[];
    final branch =
        _branch ??
        active ??
        (branches.length == 1 ? '${branches.single['branchId']}' : null);
    final doctors =
        ref.watch(doctorChoicesProvider(branch)).asData?.value ??
        const <Json>[];
    final doctor = doctors.any((d) => d['doctorId'] == _doctor)
        ? _doctor
        : null;
    final queueQ = branch == null || doctor == null
        ? null
        : Query('/queues/current', {'branchId': branch, 'doctorId': doctor});
    final repo = ref.read(controlPlaneRepositoryProvider);
    final l = context.l10n;

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: l.crumbDoctorQueue,
          subtitle: l.queueDoctorSubtitle,
          actions: [
            TextButton.icon(
              onPressed: () => context.go('/clinic/queue'),
              icon: const Icon(Icons.view_carousel_outlined),
              label: Text(l.filterAllDoctors),
            ),
            Tooltip(
              message: l.queueLiveTooltip,
              child: EcStatusChip(
                label: l.queueLive,
                tone: EcStatusTone.success,
              ),
            ),
            IconButton(
              tooltip: l.queueRefreshNow,
              onPressed: _refresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        Wrap(
          spacing: EcSpacing.lg,
          runSpacing: EcSpacing.md,
          children: [
            if (active == null)
              SizedBox(
                width: 240,
                child: EcDropdown<String>(
                  label: l.fieldBranch,
                  items: [for (final b in branches) '${b['branchId']}'],
                  value: branch,
                  itemLabel: (id) =>
                      '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                  onChanged: (v) => setState(() {
                    _branch = v;
                    _doctor = null;
                    _shownVersion = -1;
                  }),
                ),
              ),
            SizedBox(
              width: 280,
              child: EcDropdown<String>(
                label: l.fieldDoctor,
                items: [for (final d in doctors) '${d['doctorId']}'],
                value: doctor,
                itemLabel: (id) =>
                    '${doctors.firstWhere((d) => d['doctorId'] == id)['fullName']}',
                onChanged: (v) => setState(() {
                  _doctor = v;
                  _shownVersion = -1;
                  _shown = null;
                }),
              ),
            ),
          ],
        ),
        const SizedBox(height: EcSpacing.lg),
        if (queueQ == null)
          EcEmptyState(
            title: l.schedChooseDoctorTitle,
            message: l.queueChooseDoctorMessage,
          )
        else
          AsyncBody(
            value: ref.watch(mapProvider(queueQ)),
            onRetry: () => ref.invalidate(mapProvider(queueQ)),
            builder: (fresh) {
              // out-of-order or repeated snapshots never move the screen back
              final v = (fresh['version'] as int?) ?? 0;
              if (v >= _shownVersion || _shown == null) {
                _shown = fresh;
                _shownVersion = v;
                _updated = DateTime.now();
              }
              final q = _shown!;
              final entriesQ = q['queueId'] != null && q['version'] != 0
                  ? Query('/queues/${q['queueId']}/entries', {
                      'v': '${q['version']}',
                    })
                  : null;
              return _QueueBody(
                summary: q,
                entriesQuery: entriesQ,
                updated: _updated,
                onChanged: _refresh,
                repo: repo,
              );
            },
          ),
      ],
    );
  }
}

class _QueueBody extends ConsumerWidget {
  const _QueueBody({
    required this.summary,
    required this.entriesQuery,
    required this.updated,
    required this.onChanged,
    required this.repo,
  });

  final Json summary;
  final Query? entriesQuery;
  final DateTime? updated;
  final VoidCallback onChanged;
  final ControlPlaneRepository repo;

  Widget _tile(String label, Object? value, {Key? key}) => SizedBox(
    width: 150,
    child: EcCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value is num ? RegionalDisplay.number(value) : '${value ?? 0}',
            key: key,
            style: EcTypography.sectionTitle,
          ),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: EcTypography.bodySecondary,
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = summary['currentToken'] as Map<String, Object?>?;
    final next = summary['nextToken'] as Map<String, Object?>?;
    final operate = can(ref, ClinicPermission.queueOperate);
    final consult = can(ref, ClinicPermission.queueConsult);
    final priority = can(ref, ClinicPermission.queuePriority);
    final cancelCheckedIn = can(
      ref,
      ClinicPermission.appointmentsCancelCheckedIn,
    );
    Future<void> act(
      String entryId,
      String action,
      String done, {
      Json? body,
    }) => runAction(
      context,
      action: () =>
          repo.sendMap('POST', '/queue-entries/$entryId/$action', body),
      success: done,
      after: onChanged,
    );
    final entries = entriesQuery == null
        ? const AsyncData<List<Json>>([])
        : ref.watch(listProvider(entriesQuery!));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: EcSpacing.md,
          runSpacing: EcSpacing.md,
          children: [
            _tile(l.statusScheduled, summary['scheduledAppointments']),
            _tile(l.statusCheckedIn, summary['checkedIn']),
            _tile(
              l.statusWaiting,
              summary['waiting'],
              key: const Key('count-waiting'),
            ),
            _tile(l.statusInConsultation, summary['inConsultation']),
            _tile(l.statusCompleted, summary['completed']),
            _tile(l.queueNoShow, summary['noShow']),
          ],
        ),
        const SizedBox(height: EcSpacing.lg),
        EcCard(
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.queueNowServing, style: EcTypography.bodySecondary),
                  Text(
                    current == null
                        ? '—'
                        : context.ltr(current['displayToken']),
                    key: const Key('current-token'),
                    style: EcTypography.pageTitle,
                  ),
                  if (current != null) Text('${current['patientName']}'),
                ],
              ),
              const SizedBox(width: EcSpacing.xl),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.queueNext, style: EcTypography.bodySecondary),
                  Text(
                    next == null ? '—' : context.ltr(next['displayToken']),
                    key: const Key('next-token'),
                    style: EcTypography.sectionTitle,
                  ),
                  if (next != null) Text('${next['patientName']}'),
                ],
              ),
              const Spacer(),
              if (operate && (summary['waiting'] as int? ?? 0) > 0)
                SizedBox(
                  width: 300,
                  child: EcPrimaryButton(
                    label: l.queueCallNext,
                    compact: true,
                    icon: Icons.campaign_outlined,
                    onPressed: () => runAction(
                      context,
                      action: () => repo.sendMap(
                        'POST',
                        '/queues/${summary['queueId']}/call-next',
                      ),
                      success: l.queueNextCalled,
                      after: onChanged,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: EcSpacing.lg),
        Text(
          updated == null
              ? ''
              : l.queueUpdatedAt(
                  '${updated!.hour.toString().padLeft(2, '0')}:${updated!.minute.toString().padLeft(2, '0')}:${updated!.second.toString().padLeft(2, '0')}',
                ),
          style: EcTypography.helper,
        ),
        const SizedBox(height: EcSpacing.sm),
        AsyncBody(
          value: entries,
          onRetry: () => ref.invalidate(listProvider(entriesQuery!)),
          builder: (rows) {
            if (rows.isEmpty) {
              return EcEmptyState(
                title: l.queueEmptyTitle,
                message: l.queueEmptyMessage,
              );
            }
            return Column(
              children: [
                for (final e in rows)
                  Padding(
                    padding: const EdgeInsets.only(bottom: EcSpacing.sm),
                    child: EcCard(
                      child: Row(
                        children: [
                          SizedBox(
                            width: 70,
                            child: EcLtrText(
                              '${e['displayToken']}',
                              style: EcTypography.sectionTitle,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${e['patientName']}',
                                  style: EcTypography.bodyStrong,
                                ),
                                Text(
                                  [
                                    if (e['queuePosition'] != null)
                                      l.queuePosition(e['queuePosition']!),
                                    e['source'] == 'walk_in'
                                        ? l.apptWalkIn
                                        : l.statusScheduled,
                                    if (e['priority'] == 'priority')
                                      l.queuePriority,
                                  ].join(' · '),
                                  style: EcTypography.bodySecondary,
                                ),
                              ],
                            ),
                          ),
                          statusChip(e['status']),
                          const SizedBox(width: EcSpacing.sm),
                          ..._actions(
                            context,
                            e,
                            operate,
                            consult,
                            priority,
                            cancelCheckedIn,
                            act,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  List<Widget> _actions(
    BuildContext context,
    Map<String, Object?> e,
    bool operate,
    bool consult,
    bool priority,
    bool cancelCheckedIn,
    Future<void> Function(String, String, String, {Json? body}) act,
  ) {
    final l = context.l10n;
    final id = '${e['entryId']}';
    final status = '${e['status']}';
    Widget b(String label, VoidCallback f) => Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: TextButton(onPressed: f, child: Text(label)),
    );
    Future<void> withReason(
      String action,
      String title,
      String done,
      String confirm,
    ) async {
      final reason = await askReason(
        context,
        title: title,
        message: l.queueReasonRecorded,
        confirmLabel: confirm,
      );
      if (reason == null || !context.mounted) return;
      await act(id, action, done, body: {'reason': reason});
    }

    return [
      if (status == 'waiting' && operate)
        b(l.queueActionCall, () => act(id, 'call', l.queuePatientCalled)),
      if (status == 'waiting' && operate)
        b(l.queueActionSkip, () => act(id, 'skip', l.queuePatientSkipped)),
      if (status == 'waiting' && priority)
        b(l.queuePriority, () async {
          final reason = await askReason(
            context,
            title: l.queueGivePriorityTitle,
            message: l.queueGivePriorityMessage,
            confirmLabel: l.queueGivePriority,
          );
          if (reason == null || !context.mounted) return;
          await act(
            id,
            'priority',
            l.queuePrioritySet,
            body: {'priority': 'priority', 'reason': reason},
          );
        }),
      if (status == 'called' && operate)
        b(l.queueActionRecall, () => act(id, 'recall', l.queuePatientRecalled)),
      if (status == 'called' && consult)
        b(
          l.queueActionStart,
          () => act(id, 'start', l.queueConsultationStarted),
        ),
      if (status == 'called' && operate)
        b(l.queueActionSkip, () => act(id, 'skip', l.queuePatientSkipped)),
      if (status == 'called' && operate)
        b(
          l.queueNoShow,
          () => withReason(
            'no-show',
            l.apptMarkNoShowTitle,
            l.apptMarkedNoShow,
            l.apptMarkNoShow,
          ),
        ),
      if (status == 'skipped' && operate)
        b(
          l.queueActionRestore,
          () => act(id, 'restore', l.queuePatientRestored),
        ),
      if (status == 'in_progress' && consult)
        b(
          l.queueActionComplete,
          () => act(id, 'complete', l.queueConsultationCompleted),
        ),
      if ((status == 'waiting' || status == 'called' || status == 'skipped') &&
          operate &&
          cancelCheckedIn)
        b(
          l.cancel,
          () => withReason(
            'cancel',
            l.queueRemoveTitle,
            l.queueRemoved,
            l.actionRemove,
          ),
        ),
    ];
  }
}

/// Appointment history of one patient (timeline tab).
class PatientAppointmentsTab extends ConsumerWidget {
  const PatientAppointmentsTab({required this.patientId, super.key});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/patients/$patientId/appointments', {'limit': '50'});
    final l = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.apptPatientTabIntro,
                style: EcTypography.bodySecondary,
              ),
            ),
            if (can(ref, ClinicPermission.appointmentsBook))
              SizedBox(
                width: 300,
                child: EcSecondaryButton(
                  label: l.apptBook,
                  compact: true,
                  onPressed: () => context.go(
                    '/clinic/appointments/new?patientId=$patientId',
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: EcSpacing.md),
        AsyncBody(
          value: ref.watch(listProvider(q)),
          onRetry: () => ref.invalidate(listProvider(q)),
          builder: (rows) => rows.isEmpty
              ? EcEmptyState(
                  title: l.apptNoAppointmentsTitle,
                  message: l.apptPatientNoBookings,
                )
              : Column(
                  children: [
                    for (final a in rows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: EcSpacing.sm),
                        child: EcCard(
                          onTap: () => context.go(
                            '/clinic/appointments/${a['appointmentId']}',
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${RegionalDisplay.shortDate(a['localDate'])} '
                                      '${RegionalDisplay.clock(a['startTime'])} · '
                                      '${a['doctorName']}',
                                      style: EcTypography.bodyStrong,
                                    ),
                                    Text(
                                      [
                                        '${a['typeName']}',
                                        appointmentSourceLabel(l, a['source']),
                                        if (a['tokenDisplay'] != null)
                                          l.apptToken(
                                            context.ltr(a['tokenDisplay']),
                                          ),
                                        if (a['cancelReason'] != null)
                                          '${a['cancelReason']}',
                                        if (a['rescheduledToId'] != null)
                                          l.apptRescheduledNote,
                                      ].join(' · '),
                                      style: EcTypography.bodySecondary,
                                    ),
                                  ],
                                ),
                              ),
                              apptStatus(a['status']),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
