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
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return ListScreen(
      title: t.applicationsTitle,
      subtitle: t.applicationsSubtitle(context.ltr('EazyClinic')),
      path: '/platform/clinic-applications',
      searchHint: t.applicationsSearchHint,
      statusOptions: [
        for (final s in ApplicationStatus.values)
          if (s != ApplicationStatus.draft) s.wireName,
      ],
      emptyTitle: t.applicationsEmptyTitle,
      emptyMessage: t.applicationsEmptyMessage,
      rowBuilder: (context, a) {
        final clinic = (a['clinic'] as Map<String, Object?>?) ?? const {};
        final address = (a['address'] as Map<String, Object?>?) ?? const {};
        return RowCard(
          title: '${clinic['name']}',
          subtitle:
              '${address['city'] ?? ''} · ${(a['owner'] as Map<String, Object?>?)?['fullName'] ?? ''} · ${context.ltr(a['applicationId'])}',
          trailing: Fmt.date(a['submittedAt']),
          status: a['status'],
          onTap: () =>
              context.go('/platform/applications/${a['applicationId']}'),
        );
      },
    );
  }
}

class ApplicationDetailPage extends ConsumerWidget {
  const ApplicationDetailPage({required this.applicationId, super.key});

  final String applicationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(applicationDetailProvider(applicationId));
    final canReview = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.reviewApplications);
    void reload() => ref.invalidate(applicationDetailProvider(applicationId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (app) {
        final clinic = (app['clinic']! as Map).cast<String, Object?>();
        final address = (app['address']! as Map).cast<String, Object?>();
        final owner = (app['owner']! as Map).cast<String, Object?>();
        final exp = (app['expectations']! as Map).cast<String, Object?>();
        final status = app['status'] as String;
        final history = (app['history']! as List).cast<Map<String, Object?>>();
        final notes = (app['internalNotes']! as List)
            .cast<Map<String, Object?>>();
        final repo = ref.read(controlPlaneRepositoryProvider);
        final t = context.l10n;
        final reviewable = status == 'submitted' || status == 'under_review';
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${clinic['name']}',
              subtitle: t.applicationHeaderSubtitle(
                context.ltr(app['applicationId']),
                Fmt.date(app['submittedAt']),
              ),
              actions: [
                statusChip(status),
                if (canReview && status == 'submitted')
                  EcSecondaryButton(
                    label: t.applicationStartReview,
                    compact: true,
                    onPressed: () => runAction(
                      context,
                      action: () => repo.startReview(applicationId),
                      success: t.applicationReviewStarted,
                      after: reload,
                    ),
                  ),
                if (canReview &&
                    (reviewable || status == 'additional_information_required'))
                  EcSecondaryButton(
                    label: t.applicationRequestInfo,
                    compact: true,
                    onPressed: reviewable
                        ? () async {
                            final msg = await showReasonDialog(
                              context,
                              title: t.applicationRequestInfoTitle,
                              message: t.applicationRequestInfoMessage,
                              confirmLabel: t.applicationSendRequest,
                              fieldLabel: t.fieldMessage,
                              minLength: 5,
                            );
                            if (msg != null && context.mounted) {
                              await runAction(
                                context,
                                action: () =>
                                    repo.requestInformation(applicationId, msg),
                                success: t.applicationInfoRequested,
                                after: reload,
                              );
                            }
                          }
                        : null,
                  ),
                if (canReview &&
                    (reviewable || status == 'additional_information_required'))
                  EcSecondaryButton(
                    label: t.applicationReject,
                    compact: true,
                    onPressed: () async {
                      final reason = await showReasonDialog(
                        context,
                        title: t.applicationRejectTitle,
                        message: t.applicationRejectMessage,
                        confirmLabel: t.applicationRejectTitle,
                        destructive: true,
                      );
                      if (reason != null && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.reject(applicationId, reason),
                          success: t.applicationRejected,
                          after: reload,
                        );
                      }
                    },
                  ),
                if (canReview && reviewable)
                  EcPrimaryButton(
                    label: t.applicationApproveEllipsis,
                    compact: true,
                    onPressed: () => _approve(context, ref, app, reload),
                  ),
              ],
            ),
            if (app['infoRequest'] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: t.applicationInfoRequestedBanner(
                    '${(app['infoRequest']! as Map<String, Object?>)['message']}',
                  ),
                ),
              ),
            if (app['decisionReason'] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: EcStatusTone.info,
                  message: t.applicationDecisionNote(
                    '${app['decisionReason']}',
                  ),
                ),
              ),
            if (app['tenantId'] != null)
              Section(
                title: t.applicationTenantSection,
                child: TextButton(
                  onPressed: () =>
                      context.go('/platform/tenants/${app['tenantId']}'),
                  child: Text(
                    t.applicationOpenTenant(context.ltr(app['tenantId'])),
                  ),
                ),
              ),
            Section(
              title: t.applicationClinicSection,
              child: KeyValues([
                (t.fieldType, Fmt.humanize(clinic['type'])),
                (t.fieldRegistrationNumber, clinic['registrationNumber']),
                (t.fieldEmail, clinic['email']),
                (t.fieldPhone, clinic['phone']),
                (t.fieldWebsite, clinic['website']),
                (t.fieldDescription, clinic['description']),
              ]),
            ),
            Section(
              title: t.fieldAddress,
              child: KeyValues([
                (t.fieldAddressLine1, address['line1']),
                (t.fieldAddressLine2, address['line2']),
                (t.fieldCity, address['city']),
                (t.fieldState, address['state']),
                (t.fieldCountry, address['country']),
                (t.fieldPostalCode, address['postalCode']),
              ]),
            ),
            Section(
              title: t.applicationApplicantSection,
              child: KeyValues([
                (t.fieldFullName, owner['fullName']),
                (t.fieldEmail, owner['email']),
                (t.fieldPhone, owner['phone']),
                (t.fieldDesignation, owner['designation']),
                (t.applicationSignedInApplicant, app['applicantEmail']),
              ]),
            ),
            Section(
              title: t.applicationExpectedUsage,
              child: KeyValues([
                (t.navDoctors, exp['doctors']),
                (t.navStaff, exp['staff']),
                (t.applicationPatientsPerMonth, exp['monthlyPatients']),
                (t.applicationPreferredPlan, app['preferredPlanId']),
              ]),
            ),
            Section(
              title: t.applicationStatusHistory,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(statusLabel(t, h['toStatus'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${h['actorRole']}${h['reason'] != null ? ' · ${h['reason']}' : ''}',
                      ),
                    ),
                ],
              ),
            ),
            Section(
              title: t.applicationInternalNotes,
              trailing: canReview
                  ? TextButton(
                      onPressed: () async {
                        final note = await showReasonDialog(
                          context,
                          title: t.applicationAddNoteTitle,
                          message: t.applicationAddNoteMessage,
                          confirmLabel: t.applicationAddNote,
                          fieldLabel: t.fieldNote,
                          minLength: 2,
                        );
                        if (note != null && context.mounted) {
                          await runAction(
                            context,
                            action: () => repo.addNote(applicationId, note),
                            success: t.applicationNoteAdded,
                            after: reload,
                          );
                        }
                      },
                      child: Text(t.applicationAddNote),
                    )
                  : null,
              child: notes.isEmpty
                  ? Text(t.applicationNoNotes)
                  : Column(
                      children: [
                        for (final n in notes)
                          ListTile(
                            dense: true,
                            title: Text('${n['note']}'),
                            subtitle: Text(Fmt.dateTime(n['at'])),
                          ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _approve(
    BuildContext context,
    WidgetRef ref,
    Json app,
    VoidCallback reload,
  ) async {
    final result = await showDialog<_ApprovalChoice>(
      context: context,
      builder: (_) => _ApproveDialog(app: app),
    );
    if (result == null || !context.mounted) return;
    final repo = ref.read(controlPlaneRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final t = context.l10n;
    try {
      final r = await repo.approve(
        applicationId,
        planId: result.planId,
        trial: result.trial,
        note: result.note,
      );
      reload();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            r['provisioningComplete'] == true
                ? t.applicationApprovedActive
                : t.applicationApprovedProvisioningFailed,
          ),
        ),
      );
    } on ApiFailure catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(failureText(e, t)),
          backgroundColor: EcColors.error,
        ),
      );
    }
  }
}

class _ApprovalChoice {
  const _ApprovalChoice(this.planId, this.trial, this.note);
  final String? planId;
  final bool trial;
  final String? note;
}

/// Confirmation step required before approval (tenant creation).
class _ApproveDialog extends ConsumerStatefulWidget {
  const _ApproveDialog({required this.app});
  final Json app;

  @override
  ConsumerState<_ApproveDialog> createState() => _ApproveDialogState();
}

class _ApproveDialogState extends ConsumerState<_ApproveDialog> {
  String? _planId;
  bool _trial = false;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clinic = (widget.app['clinic']! as Map).cast<String, Object?>();
    final owner = (widget.app['owner']! as Map).cast<String, Object?>();
    final plans = ref.watch(activePlansProvider);
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.applicationApproveTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KeyValues([
                (t.applicationClinicSection, clinic['name']),
                (t.fieldOwner, owner['fullName']),
                (t.fieldOwnerEmail, owner['email']),
                (t.fieldOwnerPhone, owner['phone']),
                (
                  t.applicationRequestedPlan,
                  widget.app['preferredPlanId'] ?? t.valueNone,
                ),
              ]),
              const SizedBox(height: EcSpacing.md),
              EcInlineMessage(
                tone: EcStatusTone.info,
                message: t.applicationApproveInfo,
              ),
              const SizedBox(height: EcSpacing.lg),
              plans.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => Text(t.applicationPlansLoadFailed),
                data: (list) => EcDropdown<String?>(
                  label: t.applicationInitialPlan,
                  items: [null, for (final p in list) p['planId'] as String],
                  value: _planId,
                  itemLabel: (id) => id == null
                      ? t.applicationNoSubscriptionYet
                      : '${list.firstWhere((p) => p['planId'] == id)['name']}',
                  onChanged: (v) => setState(() {
                    _planId = v;
                    if (v == null) _trial = false;
                  }),
                ),
              ),
              if (_planId != null)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _trial,
                  onChanged: (v) => setState(() => _trial = v ?? false),
                  title: Text(t.applicationStartTrial),
                ),
              const SizedBox(height: EcSpacing.md),
              EcTextField(
                label: t.fieldNoteOptional,
                controller: _note,
                maxLength: 500,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(
            context,
          ).pop(_ApprovalChoice(_planId, _trial, _note.text.trim())),
          child: Text(t.applicationApproveCreate),
        ),
      ],
    );
  }
}
