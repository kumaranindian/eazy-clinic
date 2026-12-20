import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../control_plane/data/control_plane_repository.dart';

/// Shows the result of giving someone app access (ADR 117): what was really
/// delivered, as the backend reported it, and the one-time activation link
/// as a manual fallback. It never claims an e-mail was sent unless the
/// backend says Firebase accepted it.
///
/// [result] is a staff/doctor invitation or a patient app-access grant; both
/// carry `email`, `expiresAt`, `delivery.status` and the secret link
/// (`activationPath`, or the older `acceptPath`).
Future<void> showInviteLinkDialog(BuildContext context, Json result) {
  final path = result['activationPath'] ?? result['acceptPath'];
  String link;
  try {
    link = '${Uri.base.origin}$path';
  } on Object {
    link = '$path';
  }
  final delivery = result['delivery'];
  final status = delivery is Map ? '${delivery['status']}' : 'not_sent';
  return showDialog<void>(
    context: context,
    builder: (context) {
      final t = context.l10n;
      final email = context.ltr(result['email']);
      final (tone, message) = switch (status) {
        'email_sent' => (
          EcStatusTone.success,
          t.inviteDeliveryEmailSent(email),
        ),
        'existing_login' => (
          EcStatusTone.info,
          t.inviteDeliveryExistingLogin(email),
        ),
        'email_failed' => (EcStatusTone.warning, t.inviteDeliveryFailed(email)),
        _ => (EcStatusTone.warning, t.inviteDeliveryNotSent(email)),
      };
      return AlertDialog(
        title: Text(t.inviteCreatedTitle),
        content: SizedBox(
          width: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EcInlineMessage(
                key: Key('invite-delivery-$status'),
                tone: tone,
                message: message,
              ),
              if (path != null) ...[
                const SizedBox(height: EcSpacing.lg),
                Text(t.inviteLinkHelp, style: EcTypography.bodyStrong),
                const SizedBox(height: EcSpacing.sm),
                SelectableText(
                  context.ltr(link),
                  key: const Key('invite-link'),
                  style: EcTypography.body,
                ),
                const SizedBox(height: EcSpacing.sm),
                Text(
                  t.inviteExpires(
                    RegionalDisplay.dateTime(result['expiresAt']),
                  ),
                  style: EcTypography.helper,
                ),
              ],
            ],
          ),
        ),
        actions: [
          if (path != null)
            TextButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: link));
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(t.inviteLinkCopied)));
                }
              },
              icon: const Icon(Icons.copy, size: 18),
              label: Text(t.inviteCopyLink),
            ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(t.actionDone),
          ),
        ],
      );
    },
  );
}
