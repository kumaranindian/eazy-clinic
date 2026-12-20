import 'dart:async';
import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/overview_pages.dart' show clinicTypeLabel;
import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../scheduling/scheduling_providers.dart' show isoDate;
import '../shared/async_body.dart' show failureText;
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart' show statusChip;
import 'overview_logic.dart';

// ------------------------------------------------------------------ data

/// Keeps a result for [d] after the page is left, so moving between pages
/// does not flash skeletons; the page refreshes it in the background when
/// it is opened again.
void _cacheBriefly(Ref ref, [Duration d = const Duration(seconds: 60)]) {
  final link = ref.keepAlive();
  Timer? timer;
  ref.onCancel(() => timer = Timer(d, link.close));
  ref.onResume(() => timer?.cancel());
  ref.onDispose(() => timer?.cancel());
}

/// `GET /front-desk/today` for a branch.
final overviewTodayProvider = FutureProvider.autoDispose.family<Json, String>(
  retry: noRetry,
  (ref, branch) {
    _cacheBriefly(ref);
    return ref.watch(controlPlaneRepositoryProvider).getMap(
      '/front-desk/today',
      {'branchId': branch},
    );
  },
);

/// `GET /front-desk/week` for a branch.
final overviewWeekProvider = FutureProvider.autoDispose.family<Json, String>(
  retry: noRetry,
  (ref, branch) {
    _cacheBriefly(ref);
    return ref.watch(controlPlaneRepositoryProvider).getMap(
      '/front-desk/week',
      {'branchId': branch, 'days': '8'},
    );
  },
);

/// Payments received at a branch on one (clinic-local) date.
final overviewPaymentsProvider = FutureProvider.autoDispose
    .family<List<Json>, (String, String)>(retry: noRetry, (ref, key) {
      _cacheBriefly(ref);
      final (branch, date) = key;
      return ref.watch(controlPlaneRepositoryProvider).getList(
        '/billing/payments',
        {'branchId': branch, 'from': date, 'to': date, 'limit': '100'},
      );
    });

/// Draft invoices of a branch (first page: the strip says "100+").
final overviewDraftsProvider = FutureProvider.autoDispose
    .family<List<Json>, String>(retry: noRetry, (ref, branch) {
      _cacheBriefly(ref);
      return ref.watch(controlPlaneRepositoryProvider).getList(
        '/billing/invoices',
        {'branchId': branch, 'status': 'draft', 'limit': '100'},
      );
    });

// ---------------------------------------------------------------- layout

const double _gap = EcSpacing.lg + EcSpacing.xs; // 20
const EdgeInsets _cardPadding = EdgeInsets.all(EcSpacing.lg + EcSpacing.xs);

/// Content breakpoints of the overview (of its own width, not the window).
enum _Width { phone, tablet, desktop }

_Width _widthOf(double w) => w < 600
    ? _Width.phone
    : w < 980
    ? _Width.tablet
    : _Width.desktop;

/// Clinic overview: the owner / front-desk dashboard for the selected
/// branch. Every card loads on its own, so one failure never blanks the
/// page; cards the user may not open are not shown.
class ClinicOverviewPage extends ConsumerStatefulWidget {
  const ClinicOverviewPage({super.key});

  @override
  ConsumerState<ClinicOverviewPage> createState() => _OverviewState();
}

class _OverviewState extends ConsumerState<ClinicOverviewPage> {
  String? _picked;

  /// Set once the first build knows the branch: whether its data was still
  /// cached from an earlier visit (then it is shown at once and refreshed).
  bool _returnChecked = false;

  void _refreshIfCached(String branch) {
    if (_returnChecked) return;
    _returnChecked = true;
    if (ref.exists(overviewTodayProvider(branch)) ||
        ref.exists(overviewWeekProvider(branch))) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_refresh(branch));
      });
    }
  }

  String? _branch(String? active, List<Json>? choices) {
    if (active != null) return active;
    final open = [
      for (final b in choices ?? const <Json>[])
        if (b['status'] == 'active') '${b['branchId']}',
    ];
    if (_picked != null && open.contains(_picked)) return _picked;
    return open.isEmpty ? null : open.first;
  }

  Future<void> _refresh(String? branch) async {
    ref
      ..invalidate(clinicProfileProvider)
      ..invalidate(entitlementsProvider)
      ..invalidate(overviewPaymentsProvider)
      ..invalidate(overviewDraftsProvider);
    if (branch == null) return;
    ref
      ..invalidate(overviewTodayProvider(branch))
      ..invalidate(overviewWeekProvider(branch));
    try {
      await Future.wait([
        ref.read(overviewTodayProvider(branch).future),
        ref.read(overviewWeekProvider(branch).future),
      ]);
    } on Object {
      // each card shows its own error and retry
    }
  }

  @override
  Widget build(BuildContext context) {
    final access = ref.watch(clinicAccessProvider).asData?.value ?? const {};
    final perms = ((access['permissions'] as List?) ?? const [])
        .cast<String>()
        .toSet();
    bool can(String p) => perms.contains(p);
    final active = ref.watch(activeBranchProvider);
    final choices = ref.watch(branchChoicesProvider).asData?.value;
    final branch = _branch(active, choices);
    final openBranches = [
      for (final b in choices ?? const <Json>[])
        if (b['status'] == 'active') b,
    ];
    final ent = ref.watch(entitlementsProvider);
    final scheduling =
        ((ent.asData?.value['features'] as Map?)?['appointments']) != false;
    final seeAppointments =
        scheduling && can(ClinicPermission.appointmentsView) && branch != null;
    if (seeAppointments) _refreshIfCached(branch);
    final today = seeAppointments
        ? ref.watch(overviewTodayProvider(branch))
        : null;
    final week = seeAppointments
        ? ref.watch(overviewWeekProvider(branch))
        : null;
    final date =
        today?.asData?.value['date'] as String? ??
        week?.asData?.value['today'] as String?;
    final payDate =
        date ??
        ((today?.hasError ?? true) && (week?.hasError ?? true)
            ? isoDate(DateTime.now())
            : null);
    final payments =
        can(ClinicPermission.paymentView) && branch != null && payDate != null
        ? ref.watch(overviewPaymentsProvider((branch, payDate)))
        : null;
    final drafts = can(ClinicPermission.billingView) && branch != null
        ? ref.watch(overviewDraftsProvider(branch))
        : null;
    final profile = ref.watch(clinicProfileProvider);
    final branchName =
        openBranches
            .where((b) => b['branchId'] == branch)
            .map((b) => b['name'] as String?)
            .firstOrNull ??
        today?.asData?.value['branchName'] as String?;

    final auth = ref.watch(authControllerProvider);
    final name = auth is Authenticated ? auth.user.displayName : null;

    final attention = attentionRows(
      permissions: perms,
      verificationStatus:
          profile.asData?.value['verificationStatus'] as String?,
      doctorsWithoutSchedule:
          ((week?.asData?.value['attention'] as Map?)?['doctorsWithoutSchedule']
                  as List?)
              ?.length,
      clashes:
          (week?.asData?.value['attention'] as Map?)?['clashingAppointments']
              as int?,
      drafts: drafts?.asData?.value.length,
      t: context.l10n,
    );

    return LayoutBuilder(
      builder: (context, box) {
        final width = _widthOf(
          math.min(box.maxWidth, EcSizes.maxContentWidth) - 2 * EcSpacing.lg,
        );
        final wide = width == _Width.desktop;
        final kpis = <Widget>[
          if (today != null) ...[
            _AppointmentsKpi(today, onRetry: () => _retryToday(branch!)),
            _NextPatientKpi(today, onRetry: () => _retryToday(branch!)),
            _WalkInsKpi(today, onRetry: () => _retryToday(branch!)),
          ],
          if (payments != null)
            _CollectedKpi(
              payments,
              drafts: drafts?.asData?.value.length,
              onRetry: () => ref.invalidate(overviewPaymentsProvider),
            ),
          if (payments == null && can(ClinicPermission.paymentView))
            _KpiShell(
              keyName: 'kpi-collected',
              label: context.l10n.dashCollectedToday,
              child: const _Skeleton(lines: 2),
            ),
        ];
        final schedule = today == null
            ? null
            : _ScheduleCard(
                value: today,
                canBook: can(ClinicPermission.appointmentsBook),
                canQueue: can(ClinicPermission.queueView),
                onRetry: () => _retryToday(branch!),
              );
        final side = week == null
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _DoctorsTodayCard(
                    value: week,
                    onRetry: () => _retryWeek(branch!),
                  ),
                  const SizedBox(height: _gap),
                  _ComingUpCard(
                    value: week,
                    onRetry: () => _retryWeek(branch!),
                  ),
                ],
              );
        final weekCard = week == null
            ? null
            : _WeekCard(value: week, onRetry: () => _retryWeek(branch!));
        final plan = _PlanCard(
          entitlements: ent,
          profile: profile,
          canEdit: can(ClinicPermission.clinicUpdate),
          canChangePlan: can(ClinicPermission.planManage),
          onRetry: () => ref
            ..invalidate(entitlementsProvider)
            ..invalidate(clinicProfileProvider),
        );

        return RefreshIndicator(
          onRefresh: () => _refresh(branch),
          child: ListView(
            key: const PageStorageKey('clinic-overview'),
            padding: const EdgeInsets.all(EcSpacing.lg),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: EcSizes.maxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(
                        dateLine: [
                          longDate(date ?? isoDate(DateTime.now())),
                          ?branchName,
                        ].join(' · '),
                        greeting: firstName(name).isEmpty
                            ? greeting(DateTime.now().hour, t: context.l10n)
                            : context.l10n.dashGreetingName(
                                greeting(DateTime.now().hour, t: context.l10n),
                                firstName(name),
                              ),
                        branchPicker: active == null && openBranches.length > 1
                            ? _BranchPicker(
                                branches: openBranches,
                                value: branch,
                                onChanged: (v) => setState(() => _picked = v),
                              )
                            : null,
                        canBook:
                            scheduling &&
                            can(ClinicPermission.appointmentsBook),
                        canRegister: can(ClinicPermission.patientsCreate),
                        branch: branch,
                        onRefresh: () => _refresh(branch),
                      ),
                      if (scheduling && branch == null && choices != null) ...[
                        const SizedBox(height: _gap),
                        EcCard(
                          child: EcEmptyState(
                            icon: Icons.account_tree_outlined,
                            title: context.l10n.dashNoActiveBranch,
                            message: context.l10n.dashNoActiveBranchMessage,
                            actionLabel: can(ClinicPermission.branchesCreate)
                                ? context.l10n.dashAddBranch
                                : null,
                            onAction: () => context.go('/clinic/branches/new'),
                          ),
                        ),
                      ],
                      if (attention.isNotEmpty) ...[
                        const SizedBox(height: _gap),
                        _AttentionStrip(
                          rows: attention,
                          columns: width == _Width.phone ? 1 : 2,
                        ),
                      ],
                      if (kpis.isNotEmpty) ...[
                        const SizedBox(height: _gap),
                        _Grid(
                          columns: switch (width) {
                            _Width.phone => 1,
                            _Width.tablet => 2,
                            _Width.desktop => 4,
                          },
                          children: kpis,
                        ),
                      ],
                      if (schedule != null || side != null) ...[
                        const SizedBox(height: _gap),
                        _TwoOne(wide: wide, left: schedule, right: side),
                      ],
                      const SizedBox(height: _gap),
                      _TwoOne(wide: wide, left: weekCard, right: plan),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _retryToday(String branch) =>
      ref.invalidate(overviewTodayProvider(branch));

  void _retryWeek(String branch) =>
      ref.invalidate(overviewWeekProvider(branch));
}

/// Equal columns with [_gap] between them; rows as tall as their tallest.
class _Grid extends StatelessWidget {
  const _Grid({required this.columns, required this.children});

  final int columns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += columns) {
      final slice = children.sublist(i, math.min(i + columns, children.length));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var j = 0; j < columns; j++) ...[
                if (j > 0) const SizedBox(width: _gap),
                Expanded(
                  child: j < slice.length ? slice[j] : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) const SizedBox(height: _gap),
          rows[i],
        ],
      ],
    );
  }
}

/// A 2:1 row on wide screens; stacked otherwise.
class _TwoOne extends StatelessWidget {
  const _TwoOne({required this.wide, this.left, this.right});

  final bool wide;
  final Widget? left;
  final Widget? right;

  @override
  Widget build(BuildContext context) {
    if (left == null || right == null) {
      return left ?? right ?? const SizedBox.shrink();
    }
    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          left!,
          const SizedBox(height: _gap),
          right!,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: left!),
        const SizedBox(width: _gap),
        Expanded(child: right!),
      ],
    );
  }
}

/// White card with a title row and a semantic label.
class _Panel extends StatelessWidget {
  const _Panel({
    required this.title,
    required this.child,
    required this.keyName,
    this.trailing,
  });

  final String title;
  final Widget child;
  final String keyName;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: Key(keyName),
      container: true,
      label: title,
      child: EcCard(
        padding: _cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // title and its link or summary; they wrap on narrow cards
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: EcSpacing.md,
              children: [
                Text(
                  title,
                  style: EcTypography.sectionTitle,
                  semanticsLabel: '',
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: EcSpacing.sm),
            child,
          ],
        ),
      ),
    );
  }
}

/// Grey placeholder lines while a card loads (no animation).
class _Skeleton extends StatelessWidget {
  const _Skeleton({this.lines = 3});

  final int lines;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.dashLoading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < lines; i++)
            Padding(
              padding: const EdgeInsets.only(top: EcSpacing.sm),
              child: FractionallySizedBox(
                widthFactor: i.isEven ? 0.9 : 0.6,
                child: Container(
                  height: EcSpacing.md,
                  decoration: BoxDecoration(
                    color: EcColors.inputFill,
                    borderRadius: BorderRadius.circular(EcRadii.sm),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Data, else a skeleton while loading, else an error with retry. A card
/// that is refreshing keeps its data on screen.
Widget _load<T>(
  AsyncValue<T> v, {
  required Widget Function(T) data,
  required VoidCallback onRetry,
  int lines = 3,
}) {
  if (v.hasValue) return data(v.requireValue);
  if (v.hasError) {
    return Builder(
      builder: (context) => EcErrorState(
        title: context.l10n.dashLoadError,
        message: failureText(v.error!, context.l10n),
        onRetry: onRetry,
      ),
    );
  }
  return _Skeleton(lines: lines);
}

/// Text link with a 44 px tap target.
class _Link extends StatelessWidget {
  const _Link(this.label, this.onTap, {this.keyName});

  final String label;
  final VoidCallback onTap;
  final String? keyName;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      key: keyName == null ? null : Key(keyName!),
      style: TextButton.styleFrom(
        minimumSize: const Size(44, 44),
        foregroundColor: EcColors.navy,
        textStyle: EcTypography.bodyStrong,
      ),
      onPressed: onTap,
      child: Text(label),
    );
  }
}

// ---------------------------------------------------------------- header

class _Header extends StatelessWidget {
  const _Header({
    required this.dateLine,
    required this.greeting,
    required this.canBook,
    required this.canRegister,
    required this.branch,
    required this.onRefresh,
    this.branchPicker,
  });

  final String dateLine;
  final String greeting;
  final bool canBook;
  final bool canRegister;
  final String? branch;
  final VoidCallback onRefresh;
  final Widget? branchPicker;

  @override
  Widget build(BuildContext context) {
    final withBranch = branch == null ? '' : '?branchId=$branch';
    return Wrap(
      spacing: EcSpacing.lg,
      runSpacing: EcSpacing.lg,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              dateLine,
              key: const Key('overview-date'),
              style: EcTypography.bodySecondary,
            ),
            const SizedBox(height: EcSpacing.xs),
            Text(
              greeting,
              key: const Key('overview-greeting'),
              style: EcTypography.display,
            ),
            if (branchPicker != null) ...[
              const SizedBox(height: EcSpacing.sm),
              branchPicker!,
            ],
          ],
        ),
        Wrap(
          spacing: EcSpacing.sm,
          runSpacing: EcSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (canBook) ...[
              SizedBox(
                height: EcSizes.minTapTarget,
                child: EcPrimaryButton(
                  key: const Key('overview-book'),
                  label: context.l10n.bookAppointment,
                  icon: Icons.add,
                  compact: true,
                  onPressed: () =>
                      context.go('/clinic/appointments/new$withBranch'),
                ),
              ),
              SizedBox(
                height: EcSizes.minTapTarget,
                child: EcSecondaryButton(
                  key: const Key('overview-walk-in'),
                  label: context.l10n.dashWalkInButton,
                  icon: Icons.directions_walk,
                  compact: true,
                  onPressed: () =>
                      context.go('/clinic/appointments/walk-in$withBranch'),
                ),
              ),
            ],
            if (canRegister)
              SizedBox(
                height: EcSizes.minTapTarget,
                child: EcSecondaryButton(
                  key: const Key('overview-register'),
                  label: context.l10n.patientRegister,
                  icon: Icons.person_add_alt_1_outlined,
                  compact: true,
                  onPressed: () => context.go('/clinic/patients/new'),
                ),
              ),
            IconButton(
              key: const Key('overview-refresh'),
              tooltip: context.l10n.actionRefresh,
              constraints: const BoxConstraints(
                minWidth: EcSizes.minTapTarget,
                minHeight: EcSizes.minTapTarget,
              ),
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh, color: EcColors.navy),
            ),
          ],
        ),
      ],
    );
  }
}

class _BranchPicker extends StatelessWidget {
  const _BranchPicker({
    required this.branches,
    required this.value,
    required this.onChanged,
  });

  final List<Json> branches;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: EcDropdown<String>(
        key: const Key('overview-branch'),
        label: context.l10n.fieldBranch,
        items: [for (final b in branches) '${b['branchId']}'],
        value: value,
        itemLabel: (id) =>
            '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
        onChanged: onChanged,
      ),
    );
  }
}

// -------------------------------------------------------- needs attention

class _AttentionStrip extends StatelessWidget {
  const _AttentionStrip({required this.rows, required this.columns});

  final List<AttentionRow> rows;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final cells = [
      for (final r in rows)
        Row(
          key: Key('attention-${r.id}'),
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: r.title, style: EcTypography.bodyStrong),
                    TextSpan(text: ' ${r.text}'),
                  ],
                ),
                style: EcTypography.body,
              ),
            ),
            const SizedBox(width: EcSpacing.md),
            _Link(r.action, () => context.go(r.route)),
          ],
        ),
    ];
    return Semantics(
      key: const Key('attention-strip'),
      container: true,
      label: context.l10n.dashNeedsAttention,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: EcColors.warningBackground,
          borderRadius: EcRadii.card,
          border: Border.all(color: EcColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: EcSpacing.lg,
            vertical: EcSpacing.sm,
          ),
          child: _AttentionGrid(columns: columns, cells: cells),
        ),
      ),
    );
  }
}

class _AttentionGrid extends StatelessWidget {
  const _AttentionGrid({required this.columns, required this.cells});

  final int columns;
  final List<Widget> cells;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < cells.length; i += columns)
          Row(
            children: [
              for (var j = 0; j < columns; j++) ...[
                if (j > 0) const SizedBox(width: EcSpacing.xl),
                Expanded(
                  child: i + j < cells.length
                      ? cells[i + j]
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
      ],
    );
  }
}

// ------------------------------------------------------------------- KPIs

class _KpiShell extends StatelessWidget {
  const _KpiShell({
    required this.keyName,
    required this.label,
    required this.child,
  });

  final String keyName;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: Key(keyName),
      container: true,
      child: EcCard(
        padding: _cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: EcTypography.bodySecondary),
            child,
          ],
        ),
      ),
    );
  }
}

class _KpiValue extends StatelessWidget {
  const _KpiValue(this.keyName, this.value, this.sub);

  final String keyName;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: EcSpacing.xs),
        Text(
          value,
          key: Key('$keyName-value'),
          style: EcTypography.displayLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          sub,
          key: Key('$keyName-sub'),
          style: EcTypography.bodySecondary,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

Widget _kpi(
  String keyName,
  String label,
  AsyncValue<Json> today,
  VoidCallback onRetry,
  (String, String) Function(TodayKpis k) show,
) => _KpiShell(
  keyName: keyName,
  label: label,
  child: _load(
    today,
    lines: 2,
    onRetry: onRetry,
    data: (d) {
      final k = todayKpis(
        ((d['appointments'] as List?) ?? const []).cast<Json>(),
        now: '${d['now']}',
      );
      final (value, sub) = show(k);
      return _KpiValue(keyName, value, sub);
    },
  ),
);

class _AppointmentsKpi extends StatelessWidget {
  const _AppointmentsKpi(this.today, {required this.onRetry});
  final AsyncValue<Json> today;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _kpi(
    'kpi-appointments',
    context.l10n.dashAppointmentsToday,
    today,
    onRetry,
    (k) => (
      RegionalDisplay.number(k.total),
      context.l10n.dashAppointmentsBreakdown(k.booked, k.walkIns, k.cancelled),
    ),
  );
}

class _NextPatientKpi extends StatelessWidget {
  const _NextPatientKpi(this.today, {required this.onRetry});
  final AsyncValue<Json> today;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _kpi(
    'kpi-next',
    context.l10n.dashNextPatient,
    today,
    onRetry,
    (k) => k.next == null
        ? ('—', context.l10n.dashNoMoreToday)
        : (
            RegionalDisplay.clock(k.next!['startTime']),
            [
              k.next!['patientName'],
              k.next!['typeName'],
            ].whereType<String>().join(' · '),
          ),
  );
}

class _WalkInsKpi extends StatelessWidget {
  const _WalkInsKpi(this.today, {required this.onRetry});
  final AsyncValue<Json> today;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _kpi(
    'kpi-walkins',
    context.l10n.dashWalkInsToday,
    today,
    onRetry,
    (k) => (
      RegionalDisplay.number(k.walkIns),
      k.latestWalkIn == null
          ? context.l10n.dashNoWalkInsYet
          : k.latestWalkIn!['tokenDisplay'] != null
          ? context.l10n.dashTokenSeenAround(
              context.ltr(k.latestWalkIn!['tokenDisplay']),
              RegionalDisplay.clock(k.latestWalkIn!['startTime']),
            )
          : context.l10n.dashSeenAround(
              RegionalDisplay.clock(k.latestWalkIn!['startTime']),
            ),
    ),
  );
}

class _CollectedKpi extends StatelessWidget {
  const _CollectedKpi(this.payments, {required this.onRetry, this.drafts});
  final AsyncValue<List<Json>> payments;
  final int? drafts;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _KpiShell(
    keyName: 'kpi-collected',
    label: context.l10n.dashCollectedToday,
    child: _load(
      payments,
      lines: 2,
      onRetry: onRetry,
      data: (rows) => _KpiValue(
        'kpi-collected',
        Fmt.money(
          collected(rows),
          rows.isEmpty ? null : rows.first['currency'],
        ),
        drafts == null
            ? context.l10n.dashPaymentsCount(rows.length)
            : drafts! >= 100
            ? context.l10n.dashInvoicesInDraftCapped(100)
            : context.l10n.dashInvoicesInDraft(drafts!),
      ),
    ),
  );
}

// -------------------------------------------------------------- schedule

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({
    required this.value,
    required this.canBook,
    required this.canQueue,
    required this.onRetry,
  });

  final AsyncValue<Json> value;
  final bool canBook;
  final bool canQueue;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      keyName: 'schedule-card',
      title: context.l10n.dashTodaysSchedule,
      trailing: canQueue
          ? _Link(context.l10n.dashOpenQueue, () => context.go('/clinic/queue'))
          : null,
      child: _load(
        value,
        lines: 6,
        onRetry: onRetry,
        data: (d) {
          final rows = ((d['appointments'] as List?) ?? const []).cast<Json>();
          if (rows.isEmpty) {
            return EcEmptyState(
              icon: Icons.event_available_outlined,
              title: context.l10n.dashNoAppointmentsToday,
              message: context.l10n.dashNoAppointmentsTodayMessage,
              actionLabel: canBook ? context.l10n.bookAppointment : null,
              onAction: () => context.go('/clinic/appointments/new'),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final a in rows)
                _ScheduleRow(
                  a,
                  now: '${d['now']}',
                  checkInEarly: (d['checkInEarlyMinutes'] as int?) ?? 120,
                ),
              if (d['truncated'] == true)
                Padding(
                  padding: const EdgeInsets.only(top: EcSpacing.sm),
                  child: Text(
                    context.l10n.dashShowingFirst(rows.length),
                    style: EcTypography.helper,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const _ScheduleRow(this.a, {required this.now, required this.checkInEarly});

  final Json a;
  final String now;
  final int checkInEarly;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final s = scheduleStatus(a, now: now, checkInEarly: checkInEarly, t: t);
    final muted = s.muted;
    final name = '${a['patientName'] ?? ''}';
    final detail = scheduleDetail(a, t: t);
    final time = a['startTime'] == null
        ? ''
        : RegionalDisplay.clock(a['startTime']);
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: EcColors.border)),
      ),
      child: Semantics(
        button: true,
        label: t.dashScheduleRowSemantics(time, name, detail, s.label),
        excludeSemantics: true,
        child: InkWell(
          key: Key('schedule-row-${a['appointmentId']}'),
          onTap: () => context.go('/clinic/appointments/${a['appointmentId']}'),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: EcSizes.minTapTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: EcSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 56,
                    child: Text(
                      time,
                      style: muted
                          ? EcTypography.bodySecondary
                          : EcTypography.bodyStrong,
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
                          style: muted
                              ? EcTypography.bodySecondary.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                )
                              : EcTypography.bodyStrong,
                        ),
                        Text(
                          detail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EcTypography.bodySecondary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: EcSpacing.sm),
                  EcStatusChip(label: s.label, tone: s.tone),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------- doctors and coming up

class _DoctorsTodayCard extends StatelessWidget {
  const _DoctorsTodayCard({required this.value, required this.onRetry});

  final AsyncValue<Json> value;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      keyName: 'doctors-today',
      title: context.l10n.dashDoctorsToday,
      child: _load(
        value,
        onRetry: onRetry,
        data: (w) {
          final docs = ((w['doctorsToday'] as List?) ?? const []).cast<Json>();
          if (docs.isEmpty) {
            return Text(
              context.l10n.dashNoDoctorsAssigned,
              style: EcTypography.bodySecondary,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final d in docs)
                DecoratedBox(
                  key: Key('doctor-${d['doctorId']}'),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: EcColors.border)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: EcSpacing.md),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${d['fullName'] ?? ''}',
                                style: EcTypography.bodyStrong,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (doctorDetail(d, t: context.l10n).isNotEmpty)
                                Text(
                                  doctorDetail(d, t: context.l10n),
                                  style: EcTypography.bodySecondary,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: EcSpacing.sm),
                        Builder(
                          builder: (_) {
                            final s = doctorStatus(d, t: context.l10n);
                            return EcStatusChip(label: s.label, tone: s.tone);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ComingUpCard extends StatelessWidget {
  const _ComingUpCard({required this.value, required this.onRetry});

  final AsyncValue<Json> value;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      keyName: 'coming-up',
      title: context.l10n.dashComingUp,
      child: _load(
        value,
        onRetry: onRetry,
        data: (w) {
          final items = ((w['comingUp'] as List?) ?? const []).cast<Json>();
          if (items.isEmpty) {
            return Text(
              context.l10n.dashNothingComingUp,
              style: EcTypography.bodySecondary,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final e in items)
                Padding(
                  padding: const EdgeInsets.only(top: EcSpacing.sm),
                  child: Builder(
                    builder: (_) {
                      final (date, text) = comingUpLine(e, t: context.l10n);
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 64,
                            child: Text(
                              date,
                              style: EcTypography.bodyStrong,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: EcSpacing.md),
                          Expanded(child: Text(text, style: EcTypography.body)),
                        ],
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ------------------------------------------------------------ week chart

class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.value, required this.onRetry});

  final AsyncValue<Json> value;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final w = value.asData?.value;
    final days = ((w?['days'] as List?) ?? const []).cast<Json>();
    final total = days.fold<int>(0, (s, d) => s + ((d['booked'] as int?) ?? 0));
    return _Panel(
      keyName: 'week-chart',
      title: context.l10n.dashBookingsThisWeek,
      trailing: w == null
          ? null
          : Text(
              context.l10n.dashWeekTotal(
                _range(context.l10n, w['from'], w['to']),
                total,
              ),
              key: const Key('week-total'),
              style: EcTypography.bodySecondary,
            ),
      child: _load(
        value,
        lines: 5,
        onRetry: onRetry,
        data: (w) => _BarChart(
          bars: weekBars(days, today: '${w['today']}', t: context.l10n),
        ),
      ),
    );
  }

  static String _range(AppLocalizations t, Object? from, Object? to) {
    final a = DateTime.tryParse('$from');
    final b = DateTime.tryParse('$to');
    if (a == null || b == null) return '';
    return a.month == b.month
        ? t.dashDayRangeSameMonth(RegionalDisplay.number(a.day), shortDate(to))
        : t.dashDateRange(shortDate(from), shortDate(to));
  }
}

/// One bar per day; closed days are a grey baseline with their reason.
class _BarChart extends StatelessWidget {
  const _BarChart({required this.bars});

  final List<WeekBar> bars;

  static const double _plot = 120;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final gap = box.maxWidth < 400 ? EcSpacing.xs : EcSpacing.md;
        return Padding(
          padding: const EdgeInsets.only(top: EcSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < bars.length; i++) ...[
                if (i > 0) SizedBox(width: gap),
                Expanded(child: _Bar(bars[i])),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar(this.b);

  final WeekBar b;

  @override
  Widget build(BuildContext context) {
    final closed = b.closedLabel != null;
    final color = b.fullyBooked
        ? EcColors.red
        : b.isToday
        ? EcColors.navy
        : EcColors.blue;
    final height = closed
        ? 4.0
        : b.count == 0
        ? 2.0
        : math.max(4, b.fraction * _BarChart._plot).toDouble();
    final t = context.l10n;
    var label = closed
        ? t.dashBarClosedSemantics(b.label, b.closedLabel!)
        : t.dashBarSemantics(b.label, b.count);
    if (!closed && b.fullyBooked) label = t.dashBarFullyBooked(label);
    if (!closed && b.isToday) label = t.dashBarToday(label);
    return Semantics(
      key: Key('week-bar-${b.date}'),
      container: true,
      label: label,
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: _BarChart._plot + 24,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    closed ? b.closedLabel! : RegionalDisplay.number(b.count),
                    style: closed
                        ? EcTypography.helper
                        : EcTypography.label.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                  ),
                ),
                const SizedBox(height: EcSpacing.xs),
                Container(
                  height: height,
                  decoration: BoxDecoration(
                    color: closed || b.count == 0 ? EcColors.border : color,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(EcRadii.sm),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: EcSpacing.sm),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              b.label,
              style: b.isToday ? EcTypography.label : EcTypography.helper,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------- plan & clinic

class _PlanCard extends ConsumerWidget {
  const _PlanCard({
    required this.entitlements,
    required this.profile,
    required this.canEdit,
    required this.onRetry,
    this.canChangePlan = false,
  });

  final AsyncValue<Json> entitlements;
  final AsyncValue<Json> profile;
  final bool canEdit;

  /// `plan.manage`: show the link to the Plan page (ADR 119).
  final bool canChangePlan;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final e = entitlements.asData?.value;
    final sub = (e?['subscription'] as Map?)?.cast<String, Object?>();
    final title = sub == null
        ? t.dashPlanAndClinic
        : [
            sub['planName'] ?? t.dashPlan,
            if (sub['billingInterval'] != null)
              statusLabel(t, sub['billingInterval']),
          ].join(' · ');
    final logo = ref.watch(clinicLogoProvider).asData?.value;
    return _Panel(
      keyName: 'plan-card',
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _load(
            entitlements,
            lines: 3,
            onRetry: onRetry,
            data: (e) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (e['accessLevel'] != null && e['accessLevel'] != 'full')
                  Padding(
                    padding: const EdgeInsets.only(bottom: EcSpacing.sm),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: statusChip(e['accessLevel']),
                    ),
                  ),
                for (final u in usageRows(e, t: t)) UsageBar(u),
                if (canChangePlan)
                  _Link(
                    t.subscriptionChangePlan,
                    () => context.go('/clinic/plan'),
                    keyName: 'plan-change-link',
                  ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: EcSpacing.md),
            child: Divider(height: 1, color: EcColors.border),
          ),
          _load(
            profile,
            lines: 3,
            onRetry: onRetry,
            data: (p) {
              final pr = (p['profile'] as Map?)?.cast<String, Object?>() ?? {};
              final a = (pr['address'] as Map?)?.cast<String, Object?>() ?? {};
              final specialities = ((pr['specialities'] as List?) ?? const [])
                  .join(t.listSeparator);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (logo != null) ...[
                        Image.memory(
                          logo,
                          height: 40,
                          key: const Key('clinic-logo'),
                          semanticLabel: t.dashClinicLogo,
                        ),
                        const SizedBox(width: EcSpacing.md),
                      ],
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${pr['name'] ?? ''}',
                                style: EcTypography.bodyStrong,
                              ),
                              if (pr['registrationNumber'] != null)
                                TextSpan(
                                  text:
                                      ' · ${context.ltr(pr['registrationNumber'])}',
                                ),
                            ],
                          ),
                          key: const Key('plan-clinic-name'),
                          style: EcTypography.bodySecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EcSpacing.sm),
                  Wrap(
                    spacing: EcSpacing.sm,
                    runSpacing: EcSpacing.xs,
                    children: [
                      statusChip(p['status']),
                      statusChip(p['verificationStatus']),
                    ],
                  ),
                  const SizedBox(height: EcSpacing.sm),
                  for (final line in [
                    [
                      clinicTypeLabel(t, pr['type']),
                      if (specialities.isNotEmpty) specialities,
                    ].join(' · '),
                    [
                      pr['phone'],
                      pr['email'],
                    ].whereType<String>().map(context.ltr).join(' · '),
                    [a['line1'], a['city'], a['postalCode']]
                        .whereType<String>()
                        .where((s) => s.isNotEmpty)
                        .join(t.listSeparator),
                    if (pr['website'] != null) context.ltr(pr['website']),
                    t.dashClinicIdLine(context.ltr(p['tenantId'])),
                  ])
                    if (line.isNotEmpty)
                      Text(line, style: EcTypography.bodySecondary),
                  if (canEdit)
                    _Link(
                      t.dashEditProfile,
                      () => context.go('/clinic/profile'),
                      keyName: 'plan-edit-profile',
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// One plan limit: label, "used of limit" and a bar (also on the Plan page).
class UsageBar extends StatelessWidget {
  const UsageBar(this.u, {super.key});

  final UsageRow u;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final used = RegionalDisplay.number(u.used);
    final text = u.limit == null
        ? t.dashUsageUnlimited(used)
        : t.dashUsageOf(used, RegionalDisplay.number(u.limit!));
    return Semantics(
      key: Key('usage-${u.id.isEmpty ? u.label.toLowerCase() : u.id}'),
      container: true,
      label: u.atLimit
          ? t.dashUsageAtLimit(u.label, text)
          : t.dashUsageSemantics(u.label, text),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: EcSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    u.label,
                    style: EcTypography.body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(text, style: EcTypography.bodyStrong),
              ],
            ),
            if (u.limit != null) ...[
              const SizedBox(height: EcSpacing.xs),
              ClipRRect(
                borderRadius: BorderRadius.circular(EcRadii.sm),
                child: SizedBox(
                  height: 6,
                  child: Stack(
                    children: [
                      const Positioned.fill(
                        child: ColoredBox(color: EcColors.border),
                      ),
                      FractionallySizedBox(
                        widthFactor: u.fraction,
                        child: SizedBox.expand(
                          child: ColoredBox(
                            color: u.atLimit ? EcColors.red : EcColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
