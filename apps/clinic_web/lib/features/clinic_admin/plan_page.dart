import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../dashboard/overview_logic.dart' show usageRows;
import '../dashboard/overview_page.dart' show UsageBar;
import '../platform/plans_pages.dart' show planFeatureName, planLimitName;
import '../shared/async_body.dart';
import '../shared/reason_dialog.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

/// The clinic's plan, what it uses, and the request flow to the platform team
/// (ADR 119). Everything here is decided by the backend: the page only shows
/// `GET /clinics/current/plan` and sends requests; a platform administrator
/// makes the change.
final clinicPlanProvider = FutureProvider.autoDispose<Json>(
  retry: noRetry,
  (ref) =>
      ref.watch(controlPlaneRepositoryProvider).getMap('/clinics/current/plan'),
);

/// Localized name of an upgrade / downgrade / change.
String planDirectionLabel(AppLocalizations t, Object? d) => switch ('$d') {
  'upgrade' => t.planDirectionUpgrade,
  'downgrade' => t.planDirectionDowngrade,
  _ => t.planDirectionChange,
};

EcStatusTone _directionTone(Object? d) => switch ('$d') {
  'upgrade' => EcStatusTone.success,
  'downgrade' => EcStatusTone.warning,
  _ => EcStatusTone.info,
};

String _price(AppLocalizations t, Map<String, Object?> p) =>
    t.planPriceEveryInterval(
      Fmt.money(p['priceMinor'], p['currency']),
      '${p['billingInterval']}',
    );

class PlanPage extends ConsumerWidget {
  const PlanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(clinicPlanProvider);
    void reload() => ref
      ..invalidate(clinicPlanProvider)
      ..invalidate(entitlementsProvider);
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (p) => _PlanBody(data: p, reload: reload),
    );
  }
}

class _PlanBody extends ConsumerWidget {
  const _PlanBody({required this.data, required this.reload});

  final Json data;
  final VoidCallback reload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final current = (data['current'] as Map?)?.cast<String, Object?>();
    final open = (data['openRequest'] as Map?)?.cast<String, Object?>();
    final plans = ((data['plans'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final others = [
      for (final p in plans)
        if (p['isCurrent'] != true) p,
    ];
    final requests = ((data['requests'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final repo = ref.read(controlPlaneRepositoryProvider);

    Future<void> request(Map<String, Object?> plan) async {
      final exceeds = ((plan['exceedsLimits'] as List?) ?? const [])
          .map((k) => planLimitName(t, '$k'))
          .join(t.listSeparator);
      final loses = ((plan['losesFeatures'] as List?) ?? const [])
          .map((k) => planFeatureName(t, '$k'))
          .join(t.listSeparator);
      final note = await showReasonDialog(
        context,
        title: t.clinicPlanDialogTitle('${plan['direction']}'),
        message: [
          t.clinicPlanDialogBody(
            '${current?['name'] ?? t.clinicPlanNoPlanName}',
            '${plan['name']}',
          ),
          if (exceeds.isNotEmpty) t.clinicPlanExceeds(exceeds),
          if (loses.isNotEmpty) t.clinicPlanLoses(loses),
          t.clinicPlanPaymentNote,
        ].join('\n\n'),
        confirmLabel: t.clinicPlanSend,
        fieldLabel: t.clinicPlanNoteLabel,
        minLength: 0,
      );
      if (note == null || !context.mounted) return;
      await runAction(
        context,
        action: () =>
            repo.sendMap('POST', '/clinics/current/plan-change-requests', {
              'planId': plan['planId'],
              if (note.trim().isNotEmpty) 'note': note.trim(),
            }),
        success: t.clinicPlanSent,
        after: reload,
      );
    }

    Future<void> withdraw(Map<String, Object?> r) async {
      final to = '${(r['to'] as Map?)?['name'] ?? ''}';
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(t.clinicPlanWithdraw),
          content: Text(t.clinicPlanWithdrawConfirm(to)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(t.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(t.clinicPlanWithdraw),
            ),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.sendMap(
          'POST',
          '/clinics/current/plan-change-requests/${r['requestId']}/cancel',
        ),
        success: t.clinicPlanWithdrawn,
        after: reload,
      );
    }

    final restricted =
        data['accessLevel'] != null && data['accessLevel'] != 'full';
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.clinicPlanTitle,
          subtitle: t.clinicPlanSubtitle,
          actions: [
            IconButton(
              tooltip: t.actionRefresh,
              icon: const Icon(Icons.refresh),
              onPressed: reload,
            ),
          ],
        ),
        if (restricted)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.md),
            child: EcInlineMessage(
              tone: EcStatusTone.warning,
              message: t.clinicPlanRestricted,
            ),
          ),
        if (open != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.md),
            child: EcCard(
              key: const Key('plan-open-request'),
              child: Wrap(
                spacing: EcSpacing.md,
                runSpacing: EcSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Icon(Icons.hourglass_top, color: EcColors.blue),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Text(
                      t.clinicPlanPending(
                        '${(open['to'] as Map?)?['name'] ?? ''}',
                        Fmt.date(open['createdAt']),
                      ),
                      style: EcTypography.body,
                    ),
                  ),
                  EcSecondaryButton(
                    label: t.clinicPlanWithdraw,
                    compact: true,
                    onPressed: () => withdraw(open),
                  ),
                ],
              ),
            ),
          ),
        Section(
          title: t.clinicPlanCurrent,
          trailing: current == null ? null : statusChip(current['status']),
          child: current == null
              ? Text(t.clinicPlanNone)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    KeyValues([
                      (t.fieldPlan, current['name']),
                      (t.fieldPrice, _price(t, current)),
                      if (current['status'] == 'trial')
                        (t.fieldEnds, Fmt.date(current['trialEndDate']))
                      else
                        (t.fieldEnds, Fmt.date(current['endDate'])),
                    ]),
                    const SizedBox(height: EcSpacing.lg),
                    Text(t.clinicPlanUsage, style: EcTypography.bodyStrong),
                    const SizedBox(height: EcSpacing.sm),
                    for (final u in usageRows(data, t: t)) UsageBar(u),
                  ],
                ),
        ),
        Section(
          title: t.clinicPlanOthers,
          child: others.isEmpty
              ? Text(t.clinicPlanNoOthers)
              : Wrap(
                  spacing: EcSpacing.md,
                  runSpacing: EcSpacing.md,
                  children: [
                    for (final p in others)
                      _PlanCard(
                        plan: p,
                        canRequest: open == null,
                        onRequest: () => request(p),
                      ),
                  ],
                ),
        ),
        Section(
          title: t.clinicPlanHistory,
          child: requests.isEmpty
              ? Text(t.clinicPlanHistoryEmpty)
              : Column(children: [for (final r in requests) _RequestRow(r)]),
        ),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.canRequest,
    required this.onRequest,
  });

  final Map<String, Object?> plan;
  final bool canRequest;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final limits = (plan['limits'] as Map?) ?? const {};
    final features = (plan['features'] as Map?) ?? const {};
    final exceeds = ((plan['exceedsLimits'] as List?) ?? const [])
        .map((k) => planLimitName(t, '$k'))
        .toList();
    final loses = ((plan['losesFeatures'] as List?) ?? const [])
        .map((k) => planFeatureName(t, '$k'))
        .toList();
    final direction = plan['direction'];
    final label = switch ('$direction') {
      'upgrade' => t.clinicPlanRequestUpgrade,
      'downgrade' => t.clinicPlanRequestDowngrade,
      _ => t.clinicPlanRequestChange,
    };
    return SizedBox(
      width: 320,
      child: EcCard(
        key: Key('plan-card-${plan['planId']}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${plan['name']}',
                    style: EcTypography.subsectionTitle,
                  ),
                ),
                EcStatusChip(
                  label: planDirectionLabel(t, direction),
                  tone: _directionTone(direction),
                ),
              ],
            ),
            const SizedBox(height: EcSpacing.xs),
            Text(_price(t, plan), style: EcTypography.bodyStrong),
            if ('${plan['description'] ?? ''}'.isNotEmpty) ...[
              const SizedBox(height: EcSpacing.xs),
              Text('${plan['description']}', style: EcTypography.bodySecondary),
            ],
            const SizedBox(height: EcSpacing.md),
            for (final e in limits.entries)
              Text(
                '${planLimitName(t, '${e.key}')}: '
                '${e.value is int ? RegionalDisplay.number(e.value! as int) : t.planUnlimited}',
                style: EcTypography.body,
              ),
            const SizedBox(height: EcSpacing.sm),
            Wrap(
              spacing: EcSpacing.xs,
              runSpacing: EcSpacing.xs,
              children: [
                for (final e in features.entries)
                  if (e.value == true)
                    EcStatusChip(
                      label: planFeatureName(t, '${e.key}'),
                      tone: EcStatusTone.neutral,
                    ),
              ],
            ),
            if (exceeds.isNotEmpty) ...[
              const SizedBox(height: EcSpacing.md),
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.clinicPlanExceeds(exceeds.join(t.listSeparator)),
              ),
            ],
            if (loses.isNotEmpty) ...[
              const SizedBox(height: EcSpacing.sm),
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.clinicPlanLoses(loses.join(t.listSeparator)),
              ),
            ],
            const SizedBox(height: EcSpacing.md),
            EcPrimaryButton(
              label: label,
              compact: true,
              onPressed: canRequest ? onRequest : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestRow extends StatelessWidget {
  const _RequestRow(this.r);

  final Map<String, Object?> r;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final from = '${(r['from'] as Map?)?['name'] ?? t.clinicPlanNoPlanName}';
    final to = '${(r['to'] as Map?)?['name'] ?? ''}';
    final note = r['decisionNote'] as String?;
    return ListTile(
      key: Key('plan-request-${r['requestId']}'),
      contentPadding: EdgeInsets.zero,
      title: Text(t.clinicPlanFromTo(from, to)),
      subtitle: Text(
        [
          '${planDirectionLabel(t, r['direction'])} · ${Fmt.date(r['createdAt'])}',
          if (note != null && note.isNotEmpty) t.clinicPlanDecisionNote(note),
        ].join('\n'),
      ),
      trailing: statusChip(r['status']),
    );
  }
}
