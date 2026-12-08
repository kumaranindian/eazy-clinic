import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../control_plane/data/control_plane_repository.dart';

/// Shows the one-time invitation link. Delivery by e-mail/SMS is not
/// configured, so the administrator shares the link themselves; the dialog
/// says so plainly and never claims anything was sent.
Future<void> showInviteLinkDialog(BuildContext context, Json invitation) {
  String link;
  try {
    link = '${Uri.base.origin}${invitation['acceptPath']}';
  } on Object {
    link = '${invitation['acceptPath']}';
  }
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.inviteCreatedTitle),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EcInlineMessage(
              tone: EcStatusTone.warning,
              message: context.l10n.inviteNotSentWarning,
            ),
            const SizedBox(height: EcSpacing.lg),
            Text(
              context.l10n.inviteInvitee(context.ltr(invitation['email'])),
              style: EcTypography.bodyStrong,
            ),
            const SizedBox(height: EcSpacing.sm),
            SelectableText(
              context.ltr(link),
              key: const Key('invite-link'),
              style: EcTypography.body,
            ),
            const SizedBox(height: EcSpacing.sm),
            Text(
              context.l10n.inviteExpires(
                RegionalDisplay.dateTime(invitation['expiresAt']),
              ),
              style: EcTypography.helper,
            ),
            Text(context.l10n.inviteSameEmail, style: EcTypography.helper),
          ],
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: link));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.l10n.inviteLinkCopied)),
              );
            }
          },
          icon: const Icon(Icons.copy, size: 18),
          label: Text(context.l10n.inviteCopyLink),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.actionDone),
        ),
      ],
    ),
  );
}
