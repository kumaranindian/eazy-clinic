import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../clinic_admin/invite_dialog.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart' show failureText;
import '../shared/ui_kit.dart';

/// Gives a patient access to the patient app with the e-mail on their record
/// (ADR 117): the backend creates or finds the login, Firebase e-mails a link
/// to set the password, and a one-time activation link is the manual
/// fallback. Shown to staff who may link patient accounts.
Future<void> giveAppAccess(
  BuildContext context,
  ControlPlaneRepository repo,
  String patientId,
) async {
  try {
    final grant = await repo.sendMap(
      'POST',
      '/patients/$patientId/app-access',
      const {},
    );
    if (context.mounted) await showInviteLinkDialog(context, grant);
  } on ApiFailure catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.appAccessNotGiven(failureText(e, context.l10n)),
          ),
          backgroundColor: EcColors.error,
        ),
      );
    }
  }
}

class AppAccessSection extends ConsumerStatefulWidget {
  const AppAccessSection({
    required this.patient,
    required this.onChanged,
    super.key,
  });

  final Json patient;
  final VoidCallback onChanged;

  @override
  ConsumerState<AppAccessSection> createState() => _AppAccessSectionState();
}

class _AppAccessSectionState extends ConsumerState<AppAccessSection> {
  Json? _grant;
  ApiFailure? _failure;
  bool _busy = false;

  String get _id => '${widget.patient['patientId']}';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final g = await ref
          .read(controlPlaneRepositoryProvider)
          .getMap('/patients/$_id/app-access');
      if (mounted) {
        setState(() {
          _grant = g;
          _failure = null;
        });
      }
    } on ApiFailure catch (e) {
      if (mounted) setState(() => _failure = e);
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      await _load();
      widget.onChanged();
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final repo = ref.read(controlPlaneRepositoryProvider);
    final failure = _failure;
    if (failure != null) {
      return Section(
        title: t.appAccessSectionTitle,
        child: EcInlineMessage(message: failureText(failure, t)),
      );
    }
    final g = _grant;
    if (g == null) {
      return Section(
        title: t.appAccessSectionTitle,
        child: const LinearProgressIndicator(),
      );
    }
    final linked = widget.patient['patientAccountId'] != null;
    final hasEmail = '${widget.patient['email'] ?? ''}'.isNotEmpty;
    final active = widget.patient['status'] == 'active';
    final status = linked
        ? 'linked'
        : '${g['effectiveStatus'] ?? g['status'] ?? 'none'}';
    final (label, tone) = switch (status) {
      'linked' || 'accepted' => (t.appAccessLinked, EcStatusTone.success),
      'pending' => (t.appAccessPending, EcStatusTone.info),
      'expired' => (t.appAccessExpired, EcStatusTone.warning),
      'declined' => (t.appAccessDeclined, EcStatusTone.neutral),
      'revoked' => (t.appAccessRevoked, EcStatusTone.neutral),
      _ => (t.appAccessNone, EcStatusTone.neutral),
    };
    final canGive =
        !linked &&
        active &&
        hasEmail &&
        const {'none', 'declined', 'revoked'}.contains(status);
    final open = status == 'pending' || status == 'expired';
    return Section(
      title: t.appAccessSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EcInlineMessage(
            key: Key('app-access-$status'),
            tone: tone,
            message: label,
          ),
          if (!linked && !hasEmail) ...[
            const SizedBox(height: EcSpacing.sm),
            Text(t.appAccessNeedsEmail, style: EcTypography.helper),
          ],
          const SizedBox(height: EcSpacing.md),
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.sm,
            children: [
              if (canGive)
                EcPrimaryButton(
                  label: t.giveAppAccess,
                  icon: Icons.phone_iphone,
                  compact: true,
                  onPressed: _busy
                      ? null
                      : () => _run(() => giveAppAccess(context, repo, _id)),
                ),
              if (open && !linked)
                EcSecondaryButton(
                  label: t.appAccessResend,
                  icon: Icons.mail_outline,
                  compact: true,
                  onPressed: _busy
                      ? null
                      : () => _run(() async {
                          try {
                            final r = await repo.sendMap(
                              'POST',
                              '/patients/$_id/app-access/resend',
                              const {},
                            );
                            if (context.mounted) {
                              await showInviteLinkDialog(context, r);
                            }
                          } on ApiFailure catch (e) {
                            if (context.mounted) _snack(failureText(e, t));
                          }
                        }),
                ),
              if (status == 'pending' && !linked)
                EcSecondaryButton(
                  label: t.appAccessRevoke,
                  icon: Icons.block,
                  compact: true,
                  onPressed: _busy
                      ? null
                      : () async {
                          final sure = await showEcConfirmDialog(
                            context,
                            title: t.appAccessRevokeTitle,
                            message: t.appAccessRevokeMessage,
                            confirmLabel: t.appAccessRevoke,
                            destructive: true,
                          );
                          if (!sure || !context.mounted) return;
                          await _run(() async {
                            try {
                              await repo.sendMap(
                                'POST',
                                '/patients/$_id/app-access/revoke',
                                const {},
                              );
                              if (context.mounted) {
                                _snack(t.appAccessRevokedToast);
                              }
                            } on ApiFailure catch (e) {
                              if (context.mounted) _snack(failureText(e, t));
                            }
                          });
                        },
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}
