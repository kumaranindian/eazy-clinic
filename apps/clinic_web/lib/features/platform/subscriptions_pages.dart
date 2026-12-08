import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/reason_dialog.dart';
import '../shared/table_list_screen.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'plans_pages.dart' show planFeatureName;

/// Statuses under which a passed end date matters (renewal is overdue).
const _running = {'trial', 'active', 'past_due'};

/// Every clinic subscription, filterable by status, plan, clinic and by the
/// date it was created or ends (renewals due).
class SubscriptionsPage extends ConsumerWidget {
  const SubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final can = ref.watch(platformPermissionsProvider);
    final counts = can.contains(Permission.readDashboard)
        ? (ref.watch(dashboardProvider).value?['subscriptions'] as Map?)
        : null;
    final plans = ref.watch(allPlansProvider).value ?? const <Json>[];
    final t = context.l10n;
    return TableListScreen(
      title: t.subscriptionsTitle,
      subtitle: t.subscriptionsSubtitle,
      path: '/platform/subscriptions',
      noun: t.subscriptionsNounMany,
      nounOne: t.subscriptionsNounOne,
      summary: counts == null
          ? null
          : SummaryStrip([
              (t.statusActive, counts['active']),
              (t.subscriptionsOnTrial, counts['trial']),
              (t.statusPastDue, counts['pastDue']),
              (t.statusExpired, counts['expired']),
              (t.statusSuspended, counts['suspended']),
            ]),
      dateFilter: DateFilter(
        label: t.fieldDateRange,
        fields: [('created', t.fieldCreated), ('ends', t.fieldEnds)],
      ),
      filters: [
        ChoiceFilter(
          t.fieldStatus,
          'status',
          allLabel: t.filterAllStatuses,
          options: [
            for (final s in SubscriptionStatus.values)
              (s.wireName, statusLabel(t, s.wireName)),
          ],
        ),
        ChoiceFilter(
          t.fieldPlan,
          'planId',
          allLabel: t.subscriptionsAllPlans,
          options: [for (final p in plans) ('${p['planId']}', '${p['name']}')],
        ),
        TextFilter(t.fieldTenantId, 'tenantId', hint: 'ten_…'),
      ],
      emptyTitle: t.subscriptionsEmptyTitle,
      emptyMessage: t.subscriptionsEmptyMessage,
      onRowTap: (s) =>
          context.go('/platform/subscriptions/${s['subscriptionId']}'),
      rowSemanticLabel: (s) => t.subscriptionRowSemantic(
        '${s['clinicName'] ?? s['tenantId']}',
        statusLabel(t, s['effectiveStatus'] ?? s['status']),
      ),
      minTableWidth: 1100,
      columns: [
        EcTableColumn(
          label: t.fieldClinic,
          flex: 3,
          cell: (s) => EcTableText(
            orDash(s['clinicName'] ?? s['tenantId']),
            strong: true,
            secondary: context.ltr(s['tenantId']),
          ),
        ),
        EcTableColumn(
          label: t.fieldPlan,
          flex: 2,
          cell: (s) => EcTableText(
            orDash(s['name']),
            secondary: t.planVersionLabel('${s['planVersion'] ?? '—'}'),
          ),
        ),
        EcTableColumn(
          label: t.fieldPrice,
          flex: 2,
          numeric: true,
          cell: (s) => EcTableText(
            Fmt.money(s['priceMinor'], s['currency']),
            secondary: statusLabel(t, s['billingInterval']),
          ),
        ),
        EcTableColumn(
          label: t.fieldStarted,
          flex: 2,
          cell: (s) => EcTableText(Fmt.date(s['startDate'])),
        ),
        EcTableColumn(
          label: t.fieldEnds,
          flex: 2,
          cell: (s) {
            final end = DateTime.tryParse('${s['endDate'] ?? ''}');
            final overdue =
                end != null &&
                end.isBefore(DateTime.now()) &&
                _running.contains(s['status']);
            return EcTableText(
              Fmt.date(s['endDate']),
              secondary: s['endDate'] == null
                  ? null
                  : overdue
                  ? t.subscriptionLapsed(relativeDays(s['endDate'], t: t))
                  : relativeDays(s['endDate'], t: t),
              secondaryTone: overdue ? EcColors.warning : null,
            );
          },
        ),
        EcTableColumn(
          label: t.fieldStatus,
          width: 150,
          cell: (s) {
            final effective = s['effectiveStatus'] ?? s['status'];
            if (effective == s['status']) return statusChip(effective);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                statusChip(effective),
                Text(
                  t.subscriptionRecorded(statusLabel(t, s['status'])),
                  style: EcTypography.helper,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            );
          },
        ),
        EcTableColumn(
          label: t.fieldCreated,
          flex: 2,
          cell: (s) => EcTableText(Fmt.date(s['createdAt'])),
        ),
      ],
    );
  }
}

class SubscriptionDetailPage extends ConsumerWidget {
  const SubscriptionDetailPage({required this.subscriptionId, super.key});

  final String subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(subscriptionDetailProvider(subscriptionId));
    final can = ref.watch(platformPermissionsProvider);
    void reload() => ref.invalidate(subscriptionDetailProvider(subscriptionId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (s) {
        final repo = ref.read(controlPlaneRepositoryProvider);
        final status = s['status'] as String;
        final effective = s['effectiveStatus'] as String;
        final history = (s['history']! as List).cast<Map<String, Object?>>();
        final overrides = (s['overrides'] as Map<String, Object?>?) ?? const {};
        final manage = can.contains(Permission.manageSubscriptions);
        final live = status != 'cancelled';
        final t = context.l10n;
        Future<void> withReason(
          String title,
          String label,
          Future<void> Function(String) call,
          String done, {
          bool destructive = false,
        }) async {
          final reason = await showReasonDialog(
            context,
            title: title,
            message: t.subscriptionAuditNote,
            confirmLabel: label,
            destructive: destructive,
          );
          if (reason != null && context.mounted) {
            await runAction(
              context,
              action: () => call(reason),
              success: done,
              after: reload,
            );
          }
        }

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${s['name']}',
              subtitle:
                  '${s['clinicName'] ?? context.ltr(s['tenantId'])} · ${context.ltr(s['subscriptionId'])}',
              actions: [
                statusChip(effective),
                if (manage && live) ...[
                  if (status == 'trial')
                    EcSecondaryButton(
                      label: t.subscriptionExtendTrial,
                      compact: true,
                      onPressed: () async {
                        final days = await showDialog<int>(
                          context: context,
                          builder: (_) => const _DaysDialog(),
                        );
                        if (days == null || !context.mounted) return;
                        await withReason(
                          t.subscriptionExtendTrialBy(days),
                          t.subscriptionExtend,
                          (r) => repo.extendTrial(subscriptionId, days, r),
                          t.subscriptionTrialExtended,
                        );
                      },
                    ),
                  EcSecondaryButton(
                    label: t.subscriptionRenew,
                    compact: true,
                    onPressed: () => runAction(
                      context,
                      action: () => repo.renew(subscriptionId),
                      success: t.subscriptionRenewed,
                      after: reload,
                    ),
                  ),
                  if (status == 'active')
                    EcSecondaryButton(
                      label: t.subscriptionMarkPastDue,
                      compact: true,
                      onPressed: () => runAction(
                        context,
                        action: () => repo.markPastDue(subscriptionId),
                        success: t.subscriptionMarkedPastDue,
                        after: reload,
                      ),
                    ),
                  EcSecondaryButton(
                    label: t.subscriptionChangePlan,
                    compact: true,
                    onPressed: () async {
                      final planId = await showDialog<String>(
                        context: context,
                        builder: (_) => const _PlanPickerDialog(),
                      );
                      if (planId == null || !context.mounted) return;
                      await withReason(
                        t.subscriptionChangePlan,
                        t.subscriptionChangePlan,
                        (r) => repo.changePlan(subscriptionId, planId, r),
                        t.subscriptionPlanChanged,
                      );
                    },
                  ),
                  if (status != 'suspended')
                    EcSecondaryButton(
                      label: t.tenantSuspend,
                      compact: true,
                      onPressed: () => withReason(
                        t.subscriptionSuspendTitle,
                        t.tenantSuspend,
                        (r) => repo.suspendSubscription(subscriptionId, r),
                        t.subscriptionSuspended,
                        destructive: true,
                      ),
                    ),
                  EcSecondaryButton(
                    label: t.cancel,
                    compact: true,
                    onPressed: () => withReason(
                      t.subscriptionCancelTitle,
                      t.subscriptionCancelTitle,
                      (r) => repo.cancelSubscription(subscriptionId, r),
                      t.subscriptionCancelled,
                      destructive: true,
                    ),
                  ),
                ],
              ],
            ),
            if (effective != status)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: t.subscriptionTreatedExpired(statusLabel(t, status)),
                ),
              ),
            Section(
              title: t.subscriptionTermsSection,
              child: KeyValues([
                (t.fieldTenant, s['tenantId']),
                (
                  t.fieldPlan,
                  t.planNameVersion('${s['name']}', '${s['planVersion']}'),
                ),
                (
                  t.fieldPrice,
                  t.pricePerInterval(
                    Fmt.money(s['priceMinor'], s['currency']),
                    '${s['billingInterval']}',
                  ),
                ),
                (t.fieldStarted, Fmt.date(s['startDate'])),
                (t.fieldTrialEnds, Fmt.date(s['trialEndDate'])),
                (t.fieldEnds, Fmt.date(s['endDate'])),
                (t.fieldCancellationReason, s['cancellationReason']),
                (t.fieldPreviousSubscription, s['previousSubscriptionId']),
              ]),
            ),
            Section(
              title: t.subscriptionOverridesTitle,
              trailing: can.contains(Permission.overrideEntitlements) && live
                  ? TextButton(
                      onPressed: () async {
                        final result = await showDialog<Map<String, bool>>(
                          context: context,
                          builder: (_) => _OverridesDialog(
                            current:
                                ((overrides['features']
                                            as Map<String, Object?>?) ??
                                        const {})
                                    .map((k, v) => MapEntry(k, v == true)),
                          ),
                        );
                        if (result == null || !context.mounted) return;
                        await withReason(
                          t.subscriptionSaveOverrides,
                          t.save,
                          (r) => ref
                              .read(apiClientProvider)
                              .patch(
                                '/platform/subscriptions/$subscriptionId',
                                body: {
                                  'overrides': result.isEmpty
                                      ? <String, Object?>{}
                                      : {'features': result},
                                  'reason': r,
                                },
                              ),
                          t.subscriptionOverridesSaved,
                        );
                      },
                      child: Text(t.actionEdit),
                    )
                  : null,
              child: overrides.isEmpty
                  ? Text(t.subscriptionNoOverrides)
                  : KeyValues([
                      for (final e
                          in ((overrides['features']
                                      as Map<String, Object?>?) ??
                                  const {})
                              .entries)
                        (
                          planFeatureName(t, e.key),
                          e.value == true ? t.valueEnabled : t.valueDisabled,
                        ),
                    ]),
            ),
            Section(
              title: t.subscriptionHistory,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(Fmt.humanize(h['type'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${h['actorRole']}${h['reason'] != null ? ' · ${h['reason']}' : ''}',
                      ),
                      trailing: h['toStatus'] == null
                          ? null
                          : statusChip(h['toStatus']),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DaysDialog extends StatefulWidget {
  const _DaysDialog();

  @override
  State<_DaysDialog> createState() => _DaysDialogState();
}

class _DaysDialogState extends State<_DaysDialog> {
  final _form = GlobalKey<FormState>();
  final _days = TextEditingController(text: '7');

  @override
  void dispose() {
    _days.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.subscriptionExtendTrial),
      content: Form(
        key: _form,
        child: EcTextField(
          label: t.subscriptionDaysField,
          controller: _days,
          keyboardType: TextInputType.number,
          validator: (v) {
            final n = int.tryParse((v ?? '').trim());
            return n == null || n < 1 || n > 90
                ? t.subscriptionDaysInvalid
                : null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (_form.currentState!.validate()) {
              Navigator.of(context).pop(int.parse(_days.text.trim()));
            }
          },
          child: Text(context.l10n.actionContinue),
        ),
      ],
    );
  }
}

class _PlanPickerDialog extends ConsumerStatefulWidget {
  const _PlanPickerDialog();

  @override
  ConsumerState<_PlanPickerDialog> createState() => _PlanPickerDialogState();
}

class _PlanPickerDialogState extends ConsumerState<_PlanPickerDialog> {
  String? _plan;

  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(activePlansProvider);
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.subscriptionChooseNewPlan),
      content: SizedBox(
        width: 420,
        child: plans.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(failureText(e, context.l10n)),
          data: (list) => EcDropdown<String>(
            label: t.fieldPlan,
            items: [for (final p in list) p['planId'] as String],
            value: _plan,
            itemLabel: (id) =>
                '${list.firstWhere((p) => p['planId'] == id)['name']}',
            onChanged: (v) => setState(() => _plan = v),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: _plan == null
              ? null
              : () => Navigator.of(context).pop(_plan),
          child: Text(context.l10n.actionContinue),
        ),
      ],
    );
  }
}

/// Per-feature override: plan default / enabled / disabled.
class _OverridesDialog extends StatefulWidget {
  const _OverridesDialog({required this.current});
  final Map<String, bool> current;

  @override
  State<_OverridesDialog> createState() => _OverridesDialogState();
}

class _OverridesDialogState extends State<_OverridesDialog> {
  late final Map<String, bool?> _state = {
    for (final k in FeatureKey.all) k: widget.current[k],
  };

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.subscriptionOverridesTitle),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (final k in FeatureKey.all)
                // one node: "Billing, Plan default"
                MergeSemantics(
                  child: Row(
                    children: [
                      Expanded(child: Text(planFeatureName(t, k))),
                      DropdownButton<bool?>(
                        value: _state[k],
                        items: [
                          DropdownMenuItem(
                            value: null,
                            child: Text(t.subscriptionPlanDefault),
                          ),
                          DropdownMenuItem(
                            value: true,
                            child: Text(t.valueEnabled),
                          ),
                          DropdownMenuItem(
                            value: false,
                            child: Text(t.valueDisabled),
                          ),
                        ],
                        onChanged: (v) => setState(() => _state[k] = v),
                      ),
                    ],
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
          onPressed: () => Navigator.of(context).pop({
            for (final e in _state.entries)
              if (e.value != null) e.key: e.value!,
          }),
          child: Text(context.l10n.actionContinue),
        ),
      ],
    );
  }
}
