import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../control_plane/data/control_plane_repository.dart';
import '../../control_plane/providers.dart';
import '../../shared/async_body.dart';
import '../../shared/reason_dialog.dart';
import '../../shared/ui_helpers.dart';
import '../../shared/ui_kit.dart';

class MyApplicationsPage extends ConsumerWidget {
  const MyApplicationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    return ListScreen(
      title: t.myApplicationsTitle,
      path: '/clinic-applications/my',
      // A clinic that added this (existing) login to its team waits for an
      // answer here (ADR 117). Accepting refreshes the session and opens
      // the clinic workspace.
      header: Padding(
        padding: const EdgeInsets.only(bottom: EcSpacing.lg),
        child: PendingAccessPanel(
          forPatient: false,
          onChanged: () async {
            await ref.read(authControllerProvider.notifier).refreshAccess();
            if (context.mounted) context.go('/');
          },
        ),
      ),
      emptyTitle: t.myApplicationsEmptyTitle,
      emptyMessage: t.myApplicationsEmptyMessage,
      actions: [
        EcPrimaryButton(
          label: t.myApplicationsRegister,
          icon: Icons.add,
          compact: true,
          onPressed: () => context.go('/apply'),
        ),
      ],
      rowBuilder: (context, a) => RowCard(
        title: '${(a['clinic'] as Map<String, Object?>?)?['name']}',
        subtitle: t.myApplicationsRowSubtitle(
          Fmt.date(a['submittedAt']),
          context.ltr(a['applicationId']),
        ),
        status: a['status'],
        onTap: () => context.go('/applications/${a['applicationId']}'),
      ),
    );
  }
}

class MyApplicationDetailPage extends ConsumerWidget {
  const MyApplicationDetailPage({required this.applicationId, super.key});

  final String applicationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(myApplicationProvider(applicationId));
    void reload() => ref.invalidate(myApplicationProvider(applicationId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (a) {
        final clinic = (a['clinic']! as Map<String, Object?>);
        final status = a['status'] as String;
        final history = (a['history']! as List).cast<Map<String, Object?>>();
        final repo = ref.read(controlPlaneRepositoryProvider);
        final info = a['infoRequest'] as Map<String, Object?>?;
        final t = context.l10n;
        final open = const [
          'submitted',
          'under_review',
          'additional_information_required',
        ].contains(status);
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${clinic['name']}',
              subtitle: t.myApplicationIdSubtitle(
                context.ltr(a['applicationId']),
              ),
              actions: [
                statusChip(status),
                if (open)
                  EcSecondaryButton(
                    label: t.myApplicationWithdraw,
                    compact: true,
                    onPressed: () async {
                      final ok = await showEcConfirmDialog(
                        context,
                        title: t.myApplicationWithdrawTitle,
                        message: t.myApplicationWithdrawMessage,
                        confirmLabel: t.myApplicationWithdraw,
                      );
                      if (ok && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.withdraw(applicationId),
                          success: t.myApplicationWithdrawn,
                          after: reload,
                        );
                      }
                    },
                  ),
              ],
            ),
            switch (status) {
              'approved' => EcInlineMessage(
                tone: EcStatusTone.success,
                message: t.myApplicationApproved,
              ),
              'rejected' => EcInlineMessage(
                message: t.myApplicationNotApproved(
                  '${a['decisionReason'] ?? t.myApplicationNoReason}',
                ),
              ),
              'additional_information_required' => EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.myApplicationNeedInfo('${info?['message']}'),
              ),
              _ => EcInlineMessage(
                tone: EcStatusTone.info,
                message: t.myApplicationWithTeam(context.ltr('EazyClinic')),
              ),
            },
            const SizedBox(height: EcSpacing.lg),
            if (status == 'additional_information_required')
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcPrimaryButton(
                  label: t.myApplicationRespond,
                  onPressed: () async {
                    final msg = await showReasonDialog(
                      context,
                      title: t.myApplicationRespondTitle,
                      message: t.myApplicationRespondMessage,
                      confirmLabel: t.myApplicationSendResponse,
                      fieldLabel: t.myApplicationYourResponse,
                      minLength: 3,
                    );
                    if (msg != null && context.mounted) {
                      await runAction(
                        context,
                        action: () =>
                            repo.respond(applicationId, {'message': msg}),
                        success: t.myApplicationResponseSent,
                        after: reload,
                      );
                    }
                  },
                ),
              ),
            Section(
              title: t.applicationClinicSection,
              child: KeyValues([
                (t.fieldType, Fmt.humanize(clinic['type'])),
                (t.fieldEmail, clinic['email']),
                (t.fieldPhone, clinic['phone']),
                (t.fieldCity, (a['address']! as Map<String, Object?>)['city']),
                (t.fieldSubmitted, Fmt.dateTime(a['submittedAt'])),
              ]),
            ),
            Section(
              title: t.myApplicationProgress,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(statusLabel(t, h['status'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${h['by']}${h['reason'] != null ? ' · ${h['reason']}' : ''}',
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
}
