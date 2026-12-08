import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/idempotency.dart';
import '../shared/reason_dialog.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

class TenantsPage extends StatelessWidget {
  const TenantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListScreen(
      title: l10n.tenantsTitle,
      subtitle: l10n.tenantsSubtitle(context.ltr('EazyClinic')),
      path: '/platform/tenants',
      searchHint: l10n.tenantsSearchHint,
      statusOptions: [for (final s in TenantStatus.values) s.wireName],
      emptyTitle: l10n.tenantsEmptyTitle,
      emptyMessage: l10n.tenantsEmptyMessage,
      rowBuilder: (context, t) => RowCard(
        title: '${t['clinicName']}',
        subtitle: '${t['city'] ?? ''} · ${context.ltr(t['tenantId'])}',
        trailing: Fmt.date(t['approvedAt']),
        status: t['status'],
        onTap: () => context.go('/platform/tenants/${t['tenantId']}'),
      ),
    );
  }
}

class TenantDetailPage extends ConsumerWidget {
  const TenantDetailPage({required this.tenantId, super.key});

  final String tenantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(tenantDetailProvider(tenantId));
    final can = ref.watch(platformPermissionsProvider);
    void reload() => ref.invalidate(tenantDetailProvider(tenantId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (t) {
        final status = t['status'] as String;
        final owner = (t['owner'] as Map?)?.cast<String, Object?>() ?? const {};
        final application = (t['application'] as Map?)?.cast<String, Object?>();
        final sub = (t['subscription'] as Map?)?.cast<String, Object?>();
        final job = (t['provisioning'] as Map?)?.cast<String, Object?>();
        final audit = (t['auditHistory'] as List? ?? const [])
            .cast<Map<String, Object?>>();
        final repo = ref.read(controlPlaneRepositoryProvider);
        final manage = can.contains(Permission.manageTenants);
        final manageSubs = can.contains(Permission.manageSubscriptions);
        final l10n = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${t['clinicName']}',
              subtitle: l10n.tenantHeaderSubtitle(
                context.ltr(t['tenantId']),
                context.ltr(t['slug']),
              ),
              actions: [
                statusChip(status),
                if (manage && status == 'provisioning')
                  EcPrimaryButton(
                    label: l10n.tenantRetryProvisioning,
                    compact: true,
                    onPressed: () => runAction(
                      context,
                      action: () => repo.retryProvisioning(tenantId),
                      success: l10n.tenantProvisioningRetried,
                      after: reload,
                    ),
                  ),
                if (manage && status == 'active')
                  EcSecondaryButton(
                    label: l10n.tenantSuspend,
                    compact: true,
                    onPressed: () async {
                      final reason = await showReasonDialog(
                        context,
                        title: l10n.tenantSuspendTitle,
                        message: l10n.tenantSuspendMessage,
                        confirmLabel: l10n.tenantSuspendTitle,
                        destructive: true,
                      );
                      if (reason != null && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.suspendTenant(tenantId, reason),
                          success: l10n.tenantSuspended,
                          after: reload,
                        );
                      }
                    },
                  ),
                if (manage && status == 'suspended')
                  EcPrimaryButton(
                    label: l10n.tenantReactivate,
                    compact: true,
                    onPressed: () async {
                      final reason = await showReasonDialog(
                        context,
                        title: l10n.tenantReactivateTitle,
                        message: l10n.tenantReactivateMessage,
                        confirmLabel: l10n.tenantReactivate,
                      );
                      if (reason != null && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.reactivateTenant(tenantId, reason),
                          success: l10n.tenantReactivated,
                          after: reload,
                        );
                      }
                    },
                  ),
                if (manage && status != 'closed')
                  EcSecondaryButton(
                    label: l10n.tenantClose,
                    compact: true,
                    onPressed: () async {
                      final reason = await showReasonDialog(
                        context,
                        title: l10n.tenantClose,
                        message: l10n.tenantCloseMessage,
                        confirmLabel: l10n.tenantClosePermanently,
                        destructive: true,
                      );
                      if (reason != null && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.closeTenant(tenantId, reason),
                          success: l10n.tenantClosed,
                          after: reload,
                        );
                      }
                    },
                  ),
              ],
            ),
            if (status == 'provisioning' && job?['status'] == 'failed')
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  message: l10n.tenantProvisioningFailed(
                    '${job!['lastError']}',
                  ),
                ),
              ),
            if (t['statusReason'] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: EcStatusTone.info,
                  message: l10n.tenantLastStatusReason('${t['statusReason']}'),
                ),
              ),
            Section(
              title: l10n.tenantOverview,
              child: KeyValues([
                (l10n.fieldTenantId, t['tenantId']),
                (l10n.fieldSlug, t['slug']),
                (l10n.fieldType, Fmt.humanize(t['clinicType'])),
                (l10n.fieldCreated, Fmt.dateTime(t['createdAt'])),
                (l10n.fieldApproved, Fmt.dateTime(t['approvedAt'])),
                (l10n.fieldApprovedBy, t['approvedBy']),
              ]),
            ),
            Section(
              title: l10n.fieldOwner,
              child: KeyValues([
                (l10n.fieldName, owner['fullName']),
                (l10n.fieldEmail, owner['email']),
                (l10n.fieldPhone, owner['phone']),
                (l10n.fieldOwnerAccountId, t['ownerUid']),
              ]),
            ),
            Section(
              title: l10n.tenantApplicationSection,
              child: application == null
                  ? const Text('—')
                  : TextButton(
                      onPressed: () => context.go(
                        '/platform/applications/${application['applicationId']}',
                      ),
                      child: Text(
                        l10n.tenantApplicationLink(
                          context.ltr(application['applicationId']),
                          statusLabel(l10n, application['status']),
                        ),
                      ),
                    ),
            ),
            Section(
              title: l10n.tenantSubscriptionSection,
              trailing:
                  manageSubs &&
                      (sub == null ||
                          ['expired', 'cancelled'].contains(sub['status']))
                  ? TextButton(
                      onPressed: () => _assign(context, ref, reload),
                      child: Text(l10n.tenantAssignSubscription),
                    )
                  : null,
              child: sub == null
                  ? Text(l10n.tenantNoSubscription)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        KeyValues([
                          (
                            l10n.fieldPlan,
                            l10n.planNameVersion(
                              '${sub['name']}',
                              '${sub['planVersion']}',
                            ),
                          ),
                          (
                            l10n.fieldStatus,
                            statusChip(sub['effectiveStatus']),
                          ),
                          (
                            l10n.fieldPrice,
                            l10n.pricePerInterval(
                              Fmt.money(sub['priceMinor'], sub['currency']),
                              '${sub['billingInterval']}',
                            ),
                          ),
                          (l10n.fieldEnds, Fmt.date(sub['endDate'])),
                        ]),
                        TextButton(
                          onPressed: () => context.go(
                            '/platform/subscriptions/${sub['subscriptionId']}',
                          ),
                          child: Text(l10n.tenantOpenSubscription),
                        ),
                      ],
                    ),
            ),
            if (job != null)
              Section(
                title: l10n.tenantProvisioningSection,
                child: KeyValues([
                  (l10n.fieldJobStatus, statusChip(job['status'])),
                  (l10n.fieldAttempts, job['attempts']),
                  (l10n.fieldLastError, job['lastError']),
                ]),
              ),
            Section(
              title: l10n.tenantAuditHistory,
              child: audit.isEmpty
                  ? Text(l10n.tenantNoEntries)
                  : Column(
                      children: [
                        for (final a in audit)
                          ListTile(
                            dense: true,
                            title: Text(Fmt.humanize(a['action'])),
                            subtitle: Text(
                              '${Fmt.dateTime(a['timestamp'])} · ${a['actorRole'] ?? l10n.platformActorSystem}${a['reason'] != null ? ' · ${a['reason']}' : ''}',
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

  Future<void> _assign(
    BuildContext context,
    WidgetRef ref,
    VoidCallback reload,
  ) async {
    final choice = await showDialog<(String, bool)>(
      context: context,
      builder: (_) => const _AssignDialog(),
    );
    if (choice == null || !context.mounted) return;
    // Retrying the same assignment (after a timeout) re-sends the same key,
    // so it returns the subscription already created instead of failing
    // with "already has a live subscription".
    final attempt = '$tenantId|${choice.$1}|${choice.$2}';
    final key = _assignKeys.putIfAbsent(attempt, newIdempotencyKey);
    final done = await runAction(
      context,
      action: () => ref
          .read(controlPlaneRepositoryProvider)
          .assignSubscription(
            tenantId: tenantId,
            planId: choice.$1,
            trial: choice.$2,
            reason: 'Assigned by platform admin',
            idempotencyKey: key,
          ),
      success: context.l10n.tenantSubscriptionAssigned,
      after: reload,
    );
    if (done) _assignKeys.remove(attempt);
  }

  /// Keys of assignments not yet confirmed, by tenant, plan and trial.
  static final Map<String, String> _assignKeys = {};
}

class _AssignDialog extends ConsumerStatefulWidget {
  const _AssignDialog();

  @override
  ConsumerState<_AssignDialog> createState() => _AssignDialogState();
}

class _AssignDialogState extends ConsumerState<_AssignDialog> {
  String? _plan;
  bool _trial = false;

  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(activePlansProvider);
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.tenantAssignSubscription),
      content: SizedBox(
        width: 420,
        child: plans.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(failureText(e, context.l10n)),
          data: (list) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EcDropdown<String>(
                label: l10n.fieldPlan,
                items: [for (final p in list) p['planId'] as String],
                value: _plan,
                itemLabel: (id) =>
                    '${list.firstWhere((p) => p['planId'] == id)['name']}',
                onChanged: (v) => setState(() => _plan = v),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _trial,
                onChanged: (v) => setState(() => _trial = v ?? false),
                title: Text(l10n.tenantStartAsTrial),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _plan == null
              ? null
              : () => Navigator.of(context).pop((_plan!, _trial)),
          child: Text(l10n.actionAssign),
        ),
      ],
    );
  }
}
