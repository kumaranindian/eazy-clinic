import 'dart:async';
import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/ui_kit.dart';
import 'scheduling_providers.dart';

/// Width of one doctor card in the carousel (narrower on phones).
const double queueBoardCardWidth = 340;

double _cardWidth(BuildContext context) =>
    math.min(queueBoardCardWidth, MediaQuery.sizeOf(context).width - 56);

/// The day at one branch, one card per doctor, side by side: who is being
/// seen, who is waiting and every appointment of the day in time order. The
/// branch is the one chosen in the header (or the only one). The backend
/// builds the board; the page reads a fresh copy every [pollSeconds].
class QueuePage extends ConsumerStatefulWidget {
  const QueuePage({this.pollSeconds = 15, super.key});

  final int pollSeconds;

  @override
  ConsumerState<QueuePage> createState() => _QueueBoardState();
}

class _QueueBoardState extends ConsumerState<QueuePage> {
  final _scroll = ScrollController();
  Timer? _timer;
  String? _branch;
  DateTime? _updated;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: widget.pollSeconds), (_) {
      if (mounted) ref.invalidate(mapProvider);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _slide(int direction) {
    if (!_scroll.hasClients) return;
    final step = _cardWidth(context) + EcSpacing.lg;
    final target = (_scroll.offset + direction * step).clamp(
      0.0,
      _scroll.position.maxScrollExtent,
    );
    _scroll.animateTo(
      target,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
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
        active ??
        (branches.any((b) => b['branchId'] == _branch) ? _branch : null) ??
        (branches.length == 1 ? '${branches.single['branchId']}' : null);
    final query = branch == null
        ? null
        : Query('/queues/board', {'branchId': branch});
    final l = context.l10n;

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: l.navQueue,
          subtitle: l.boardSubtitle,
          actions: [
            Tooltip(
              message: l.boardLiveTooltip,
              child: EcStatusChip(
                label: l.queueLive,
                tone: EcStatusTone.success,
              ),
            ),
            IconButton(
              tooltip: l.queueRefreshNow,
              onPressed: () => ref.invalidate(mapProvider),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (active == null && branches.length > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: SizedBox(
              width: 280,
              child: EcDropdown<String>(
                key: const Key('queue-branch'),
                label: l.fieldBranch,
                items: [for (final b in branches) '${b['branchId']}'],
                value: branch,
                itemLabel: (id) =>
                    '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                onChanged: (v) => setState(() => _branch = v),
              ),
            ),
          ),
        if (query == null)
          EcEmptyState(
            icon: Icons.storefront_outlined,
            title: l.boardChooseBranchTitle,
            message: l.boardChooseBranchMessage,
          )
        else
          AsyncBody(
            value: ref.watch(mapProvider(query)),
            onRetry: () => ref.invalidate(mapProvider(query)),
            builder: (board) {
              _updated = DateTime.now();
              return _Board(
                board: board,
                scroll: _scroll,
                updated: _updated!,
                onSlide: _slide,
              );
            },
          ),
      ],
    );
  }
}

class _Board extends StatelessWidget {
  const _Board({
    required this.board,
    required this.scroll,
    required this.updated,
    required this.onSlide,
  });

  final Json board;
  final ScrollController scroll;
  final DateTime updated;
  final ValueChanged<int> onSlide;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final doctors = ((board['doctors'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final totals = (board['totals'] as Map?)?.cast<String, Object?>() ?? {};
    final date = DateTime.tryParse('${board['date']}');
    // The cards fill the window below the summary, so a whole day is in view.
    final height = math.max(380.0, MediaQuery.sizeOf(context).height - 330);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EcCard(
          child: Wrap(
            spacing: EcSpacing.xl,
            runSpacing: EcSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    [
                      '${board['branchName'] ?? l.fieldBranch}',
                      if (date != null)
                        board['isToday'] == true
                            ? l.boardTodayDate(
                                RegionalDisplay.shortDate(board['date']),
                              )
                            : RegionalDisplay.shortDate(board['date']),
                    ].join(' · '),
                    key: const Key('board-title'),
                    style: EcTypography.subsectionTitle,
                  ),
                  Text(
                    l.queueUpdatedAt(_hms(updated)),
                    style: EcTypography.helper,
                  ),
                ],
              ),
              for (final (label, key) in [
                (l.navDoctors, 'doctors'),
                (l.navAppointments, 'total'),
                (l.boardYetToArrive, 'upcoming'),
                (l.statusWaiting, 'waiting'),
                (l.statusInConsultation, 'inConsultation'),
                (l.statusCompleted, 'completed'),
                (l.queueNoShow, 'noShow'),
              ])
                Semantics(
                  container: true,
                  label: l.boardTotalSemantics(label, _count(totals[key])),
                  excludeSemantics: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _count(totals[key]),
                        key: Key('total-$key'),
                        style: EcTypography.statValue,
                      ),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: EcTypography.helper,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        if (board['truncated'] == true) ...[
          const SizedBox(height: EcSpacing.md),
          EcInlineMessage(
            tone: EcStatusTone.warning,
            message: l.boardTruncated,
          ),
        ],
        const SizedBox(height: EcSpacing.md),
        if (doctors.isEmpty)
          EcEmptyState(
            icon: Icons.medical_services_outlined,
            title: l.boardNoDoctorsTitle,
            message: l.boardNoDoctorsMessage,
          )
        else ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  l.boardDoctorCount(doctors.length),
                  style: EcTypography.bodySecondary,
                ),
              ),
              IconButton.outlined(
                key: const Key('board-previous'),
                tooltip: l.boardPreviousDoctors,
                onPressed: () => onSlide(-1),
                icon: const Icon(Icons.chevron_left),
              ),
              const SizedBox(width: EcSpacing.sm),
              IconButton.outlined(
                key: const Key('board-next'),
                tooltip: l.boardMoreDoctors,
                onPressed: () => onSlide(1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.sm),
          SizedBox(
            height: height,
            child: Scrollbar(
              controller: scroll,
              thumbVisibility: true,
              child: ListView.separated(
                key: const PageStorageKey('queue-board'),
                controller: scroll,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                itemCount: doctors.length,
                separatorBuilder: (_, _) => const SizedBox(width: EcSpacing.lg),
                itemBuilder: (context, i) => SizedBox(
                  width: _cardWidth(context),
                  child: _DoctorCard(
                    doctor: doctors[i],
                    branchId: '${board['branchId']}',
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// A count from the API in the active language (`—` style fallback 0).
String _count(Object? v) => v is num ? RegionalDisplay.number(v) : '${v ?? 0}';

String _hms(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}:${d.second.toString().padLeft(2, '0')}';

/// One doctor's day: header, now serving / next, appointments in time order
/// and a link to run their queue.
class _DoctorCard extends ConsumerWidget {
  const _DoctorCard({required this.doctor, required this.branchId});

  final Map<String, Object?> doctor;
  final String branchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final id = '${doctor['doctorId']}';
    final name = '${doctor['fullName'] ?? l.fieldDoctor}';
    final counts = (doctor['counts'] as Map?)?.cast<String, Object?>() ?? {};
    final appts = ((doctor['appointments'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final current = doctor['currentToken'] as Map?;
    final next = doctor['nextToken'] as Map?;
    final words = name
        .replaceFirst(RegExp(r'^Dr\.?\s+', caseSensitive: false), '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty);
    final initials = words.isEmpty
        ? 'D'
        : words.take(2).map((w) => w[0]).join().toUpperCase();
    return Semantics(
      container: true,
      label: l.boardDoctorSemantics(name, _int(counts['total'])),
      child: DecoratedBox(
        key: Key('doctor-card-$id'),
        decoration: BoxDecoration(
          color: EcColors.surface,
          borderRadius: EcRadii.card,
          border: Border.fromBorderSide(EcBorders.standard),
          boxShadow: EcShadows.card,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(EcSpacing.lg),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: EcColors.navy,
                    child: Text(
                      initials,
                      style: EcTypography.buttonSmall.copyWith(
                        color: EcColors.surface,
                      ),
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EcTypography.subsectionTitle,
                        ),
                        Text(
                          [
                                doctor['specialty'] ?? doctor['designation'],
                                if (doctor['status'] != 'active')
                                  l.statusInactive,
                              ]
                              .whereType<String>()
                              .join(' · ')
                              .ifEmpty(l.fieldDoctor),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EcTypography.helper,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: EcSpacing.lg),
              child: Wrap(
                spacing: EcSpacing.xs,
                runSpacing: EcSpacing.xs,
                children: [
                  EcStatusChip(label: l.apptBookedCount(_int(counts['total']))),
                  EcStatusChip(
                    label: l.boardWaitingCount(_int(counts['waiting'])),
                    tone: (counts['waiting'] as int? ?? 0) > 0
                        ? EcStatusTone.warning
                        : EcStatusTone.neutral,
                  ),
                  EcStatusChip(
                    label: l.boardDoneCount(_int(counts['completed'])),
                    tone: EcStatusTone.success,
                  ),
                ],
              ),
            ),
            const SizedBox(height: EcSpacing.md),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: EcSpacing.lg),
              padding: const EdgeInsets.all(EcSpacing.md),
              decoration: BoxDecoration(
                color: EcColors.infoBackground,
                borderRadius: BorderRadius.circular(EcRadii.md),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _Token(
                      label: l.queueNowServing,
                      token: current,
                      keyName: 'serving-$id',
                      large: true,
                    ),
                  ),
                  Expanded(
                    child: _Token(
                      label: l.queueNext,
                      token: next,
                      keyName: 'next-$id',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: EcSpacing.sm),
            const Divider(height: 1),
            Expanded(
              child: appts.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(EcSpacing.lg),
                        child: Text(
                          l.boardNoAppointmentsToday,
                          textAlign: TextAlign.center,
                          style: EcTypography.bodySecondary,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: appts.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: 1, indent: EcSpacing.lg),
                      itemBuilder: (context, i) => _ApptRow(appts[i]),
                    ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(EcSpacing.md),
              child: EcSecondaryButton(
                key: Key('run-queue-$id'),
                label: l.queueOpenQueue,
                icon: Icons.format_list_numbered,
                compact: true,
                onPressed: () => context.go(
                  '/clinic/queue/doctor?branchId=$branchId&doctorId=$id',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

int _int(Object? v) => v is int ? v : 0;

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}

class _Token extends StatelessWidget {
  const _Token({
    required this.label,
    required this.token,
    required this.keyName,
    this.large = false,
  });

  final String label;
  final Map<Object?, Object?>? token;
  final String keyName;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: EcTypography.helper),
        Text(
          token == null ? '—' : context.ltr(token!['displayToken']),
          key: Key(keyName),
          style: large ? EcTypography.sectionTitle : EcTypography.bodyStrong,
        ),
        if (token != null)
          Text(
            '${token!['patientName']}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: EcTypography.helper,
          ),
      ],
    );
  }
}

/// One appointment: time, token, patient, visit type and where they are.
class _ApptRow extends StatelessWidget {
  const _ApptRow(this.a);

  final Map<String, Object?> a;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (label, tone) = boardState(l, a);
    final done = const {
      'completed',
      'cancelled',
      'rescheduled',
      'no_show',
    }.contains(a['status']);
    final token = a['tokenDisplay'];
    return InkWell(
      onTap: () => context.go('/clinic/appointments/${a['appointmentId']}'),
      child: Opacity(
        opacity: done ? 0.6 : 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: EcSpacing.lg,
            vertical: EcSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // time, and the token once checked in
              SizedBox(
                width: 52,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a['startTime'] == null
                          ? ''
                          : RegionalDisplay.clock(a['startTime']),
                      maxLines: 1,
                      style: EcTypography.bodyStrong,
                    ),
                    if (token != null)
                      Container(
                        margin: const EdgeInsets.only(top: EcSpacing.xxs),
                        padding: const EdgeInsets.symmetric(
                          horizontal: EcSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: EcColors.navy,
                          borderRadius: BorderRadius.circular(EcRadii.sm),
                        ),
                        child: Text(
                          context.ltr(token),
                          maxLines: 1,
                          style: EcTypography.helper.copyWith(
                            color: EcColors.surface,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: EcSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${a['patientName'] ?? ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EcTypography.bodyStrong,
                    ),
                    Text(
                      [
                        if (a['patientMrn'] != null)
                          context.ltr(a['patientMrn']),
                        a['typeName'],
                        if (a['source'] == 'walk_in') l.apptWalkIn,
                        if (a['priority'] == 'priority') l.queuePriority,
                      ].whereType<String>().join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EcTypography.helper,
                    ),
                    const SizedBox(height: EcSpacing.xxs),
                    EcStatusChip(label: label, tone: tone),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Where a patient is today, from the queue when they have checked in,
/// otherwise from the appointment.
(String, EcStatusTone) boardState(AppLocalizations l, Map<String, Object?> a) {
  final q = a['queueStatus'];
  final pos = a['queuePosition'];
  if (q != null && a['status'] != 'completed' && a['status'] != 'no_show') {
    return switch (q) {
      'waiting' => (
        pos == null ? l.statusWaiting : l.boardWaitingPosition(pos),
        EcStatusTone.warning,
      ),
      'called' => (l.statusCalled, EcStatusTone.info),
      'in_progress' => (l.statusInConsultation, EcStatusTone.info),
      'skipped' => (l.statusSkipped, EcStatusTone.neutral),
      'completed' => (l.statusCompleted, EcStatusTone.success),
      'cancelled' => (l.boardLeftQueue, EcStatusTone.neutral),
      _ => (statusLabel(l, q), EcStatusTone.neutral),
    };
  }
  return switch (a['status']) {
    'pending' => (l.statusPending, EcStatusTone.neutral),
    'confirmed' => (l.statusBooked, EcStatusTone.neutral),
    'checked_in' => (l.statusCheckedIn, EcStatusTone.warning),
    'in_progress' => (l.statusInConsultation, EcStatusTone.info),
    'completed' => (l.statusCompleted, EcStatusTone.success),
    'no_show' => (l.queueNoShow, EcStatusTone.error),
    'cancelled' => (l.statusCancelled, EcStatusTone.neutral),
    'rescheduled' => (l.statusRescheduled, EcStatusTone.neutral),
    _ => (statusLabel(l, a['status']), EcStatusTone.neutral),
  };
}
