import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/plan_page.dart' show planDirectionLabel;
import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/reason_dialog.dart';
import '../shared/table_list_screen.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'plans_pages.dart' show planFeatureName, planLimitName;

/// One plan change request with the clinic's plan and usage as they are now.
final planRequestDetailProvider = FutureProvider.autoDispose
    .family<Json, String>(
      retry: noRetry,
      (ref, id) => ref
          .watch(controlPlaneRepositoryProvider)
          .getMap('/platform/plan-change-requests/$id'),
    );

String _names(Object? keys, String Function(String) name, String sep) =>
    ((keys as List?) ?? const []).map((k) => name('$k')).join(sep);

/// Clinics asking to move to another plan (ADR 119). Waiting requests first.
class PlanRequestsPage extends ConsumerWidget {
  const PlanRequestsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final can = ref.watch(platformPermissionsProvider);
    final counts = can.contains(Permission.readDashboard)
        ? (ref.watch(dashboardProvider).value?['planChangeRequests'] as Map?)
        : null;
    final pending = counts?['pending'];
    final t = context.l10n;
    return TableListScreen(
      title: t.planRequestsTitle,
      subtitle: t.planRequestsSubtitle,
      path: '/platform/plan-change-requests',
      noun: t.planRequestsNounMany,
      nounOne: t.planRequestsNounOne,
      summary: pending == null
          ? null
          : SummaryStrip([(t.platformStatPlanRequests, pending)]),
      filters: [
        ChoiceFilter(
          t.fieldStatus,
          'status',
          allLabel: t.filterAllStatuses,
          options: [
            for (final s in const [
              'pending',
              'approved',
              'rejected',
              'cancelled',
            ])
              (s, statusLabel(t, s)),
          ],
        ),
        TextFilter(t.fieldTenantId, 'tenantId', hint: 'ten_…'),
      ],
      emptyTitle: t.planRequestsEmptyTitle,
      emptyMessage: t.planRequestsEmptyMessage,
      onRowTap: (r) => context.go('/platform/plan-requests/${r['requestId']}'),
      rowSemanticLabel: (r) => t.planRequestRowSemantic(
        '${r['clinicName'] ?? r['tenantId']}',
        statusLabel(t, r['status']),
      ),
      minTableWidth: 1000,
      columns: [
        EcTableColumn(
          label: t.fieldClinic,
          flex: 3,
          cell: (r) => EcTableText(
            orDash(r['clinicName'] ?? r['tenantId']),
            strong: true,
            secondary: context.ltr(r['tenantId']),
          ),
        ),
        EcTableColumn(
          label: t.planRequestChange,
          flex: 3,
          cell: (r) => EcTableText(
            t.clinicPlanFromTo(
              '${(r['from'] as Map?)?['name'] ?? t.clinicPlanNoPlanName}',
              '${(r['to'] as Map?)?['name'] ?? ''}',
            ),
            secondary: planDirectionLabel(t, r['direction']),
          ),
        ),
        EcTableColumn(
          label: t.planRequestRequestedBy,
          flex: 2,
          cell: (r) => EcTableText(
            orDash(r['requestedByName']),
            secondary: r['requestedByEmail'] == null
                ? null
                : context.ltr(r['requestedByEmail']),
          ),
        ),
        EcTableColumn(
          label: t.planRequestSent,
          flex: 2,
          cell: (r) => EcTableText(
            Fmt.date(r['createdAt']),
            secondary: relativeDays(r['createdAt'], t: t),
          ),
        ),
        EcTableColumn(
          label: t.fieldStatus,
          width: 140,
          cell: (r) => statusChip(r['status']),
        ),
      ],
    );
  }
}

class PlanRequestDetailPage extends ConsumerWidget {
  const PlanRequestDetailPage({required this.requestId, super.key});

  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(planRequestDetailProvider(requestId));
    final can = ref.watch(platformPermissionsProvider);
    void reload() => ref
      ..invalidate(planRequestDetailProvider(requestId))
      ..invalidate(dashboardProvider);
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (r) {
        final t = context.l10n;
        final repo = ref.read(controlPlaneRepositoryProvider);
        final pending = r['status'] == 'pending';
        final manage = can.contains(Permission.manageSubscriptions);
        final clinic = '${r['clinicName'] ?? r['tenantId']}';
        final from = (r['from'] as Map?)?.cast<String, Object?>();
        final to = (r['to'] as Map?)?.cast<String, Object?>() ?? const {};
        final now = (r['currentNow'] as Map?)?.cast<String, Object?>();
        final target = (r['targetPlan'] as Map?)?.cast<String, Object?>();
        final usage = (r['usageNow'] as Map?) ?? const {};
        final sep = t.listSeparator;
        final exceeds = _names(
          r['exceedsLimitsNow'],
          (k) => planLimitName(t, k),
          sep,
        );
        final loses = _names(
          r['losesFeatures'],
          (k) => planFeatureName(t, k),
          sep,
        );
        final moved = pending && now?['planId'] != from?['planId'];

        Future<void> approve() async {
          final note = await showReasonDialog(
            context,
            title: t.planRequestApproveTitle,
            message: t.planRequestApproveBody(clinic, '${to['name']}'),
            confirmLabel: t.planRequestApprove,
            fieldLabel: t.planRequestNoteForClinic,
            minLength: 0,
          );
          if (note == null || !context.mounted) return;
          await runAction(
            context,
            action: () => repo.sendMap(
              'POST',
              '/platform/plan-change-requests/$requestId/approve',
              {if (note.trim().isNotEmpty) 'note': note.trim()},
            ),
            success: t.planRequestApproved,
            after: reload,
          );
        }

        Future<void> reject() async {
          final reason = await showReasonDialog(
            context,
            title: t.planRequestRejectTitle,
            message: t.planRequestRejectMessage,
            confirmLabel: t.planRequestReject,
            destructive: true,
          );
          if (reason == null || !context.mounted) return;
          await runAction(
            context,
            action: () => repo.sendMap(
              'POST',
              '/platform/plan-change-requests/$requestId/reject',
              {'reason': reason.trim()},
            ),
            success: t.planRequestRejected,
            after: reload,
          );
        }

        String limitText(Object? v) =>
            v is int ? RegionalDisplay.number(v) : t.planUnlimited;

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.planRequestDetailTitle(clinic),
              subtitle:
                  '${planDirectionLabel(t, r['direction'])} · ${Fmt.dateTime(r['createdAt'])}',
              actions: [
                statusChip(r['status']),
                if (pending && manage) ...[
                  EcSecondaryButton(
                    label: t.planRequestReject,
                    compact: true,
                    onPressed: reject,
                  ),
                  EcPrimaryButton(
                    label: t.planRequestApprove,
                    compact: true,
                    onPressed: approve,
                  ),
                ],
              ],
            ),
            if (moved)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: t.planRequestPlanMoved,
                ),
              ),
            if (pending && exceeds.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: t.planRequestExceedsWarn(exceeds),
                ),
              ),
            if (pending && loses.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: t.planRequestLosesWarn(loses),
                ),
              ),
            Section(
              title: t.planRequestDetails,
              child: KeyValues([
                (t.fieldClinic, clinic),
                (t.planRequestCurrentNow, now == null ? '—' : '${now['name']}'),
                (t.planRequestRequested, '${to['name']}'),
                (
                  t.fieldPrice,
                  t.clinicPlanFromTo(
                    now == null
                        ? '—'
                        : t.planPriceEveryInterval(
                            Fmt.money(now['priceMinor'], now['currency']),
                            '${now['billingInterval']}',
                          ),
                    t.planPriceEveryInterval(
                      Fmt.money(to['priceMinor'], to['currency']),
                      '${to['billingInterval']}',
                    ),
                  ),
                ),
                if (now != null)
                  (t.planRequestSubscription, statusChip(now['status'])),
                (
                  t.planRequestRequestedBy,
                  [
                    r['requestedByName'],
                    r['requestedByEmail'],
                  ].whereType<String>().join(' · '),
                ),
                (t.planRequestClinicNote, orDash(r['note'])),
              ]),
            ),
            if (target != null)
              Section(
                title: t.planRequestUsageNow,
                child: KeyValues([
                  for (final k in LimitKey.all)
                    (
                      planLimitName(t, k),
                      t.planRequestUsageOf(
                        RegionalDisplay.number((usage[k] as int?) ?? 0),
                        limitText((target['limits'] as Map?)?[k]),
                      ),
                    ),
                ]),
              ),
            if (!pending)
              Section(
                title: t.planRequestDecision,
                child: KeyValues([
                  (t.fieldStatus, statusChip(r['status'])),
                  (t.fieldDate, Fmt.dateTime(r['decidedAt'])),
                  (t.fieldNote, orDash(r['decisionNote'])),
                  if (r['resultSubscriptionId'] != null)
                    (
                      t.navSubscriptions,
                      TextButton(
                        onPressed: () => context.go(
                          '/platform/subscriptions/${r['resultSubscriptionId']}',
                        ),
                        child: Text(context.ltr(r['resultSubscriptionId'])),
                      ),
                    ),
                ]),
              ),
          ],
        );
      },
    );
  }
}
