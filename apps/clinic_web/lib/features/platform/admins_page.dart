import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../finance/finance_kit.dart';
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

/// Platform administrators. Only a super admin can change roles; the backend
/// refuses changing your own role or removing the last super admin.
class PlatformAdminsPage extends ConsumerWidget {
  const PlatformAdminsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/platform/admins');
    final manage = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.manageAdmins);
    final repo = ref.read(controlPlaneRepositoryProvider);
    void refresh() => ref.invalidate(listProvider(q));
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.adminsTitle,
          subtitle: t.adminsSubtitle(context.ltr('EazyClinic')),
          actions: [
            if (manage)
              sized(
                EcPrimaryButton(
                  key: const Key('add-admin'),
                  label: t.adminsAdd,
                  onPressed: () async {
                    final v = await showRecordDialog(
                      context,
                      title: t.adminsAddTitle,
                      confirmLabel: t.adminsGrantRole,
                      note: t.adminsAddNote,
                      fields: [
                        FieldSpec(
                          'email',
                          t.fieldEmailAddress,
                          required: true,
                          maxLength: 254,
                        ),
                        FieldSpec(
                          'role',
                          t.fieldRole,
                          kind: FieldKind.choice,
                          required: true,
                          options: ['platform_support_admin', 'super_admin'],
                          optionLabel: memberRoleLabel,
                        ),
                        FieldSpec(
                          'reason',
                          t.fieldReason,
                          kind: FieldKind.multiline,
                          required: true,
                          maxLength: 500,
                        ),
                      ],
                    );
                    if (v == null || !context.mounted) return;
                    await runAction(
                      context,
                      action: () async =>
                          repo.sendMap('POST', '/platform/admins', v),
                      success: t.adminsRoleGranted,
                      after: refresh,
                    );
                  },
                ),
              ),
          ],
        ),
        AsyncBody(
          value: ref.watch(listProvider(q)),
          onRetry: refresh,
          builder: (admins) => Column(
            children: [
              for (final a in admins)
                EcCard(
                  key: Key('admin-${a['uid']}'),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${a['displayName']}',
                              style: EcTypography.bodyStrong,
                            ),
                            Text(
                              '${context.ltr(a['email'])} · ${_platformRole(context, a['platformRole'])}',
                              style: EcTypography.bodySecondary,
                            ),
                          ],
                        ),
                      ),
                      statusChip(a['accountStatus']),
                      if (manage)
                        TextButton(
                          key: Key('revoke-${a['uid']}'),
                          onPressed: () async {
                            final v = await showRecordDialog(
                              context,
                              title: t.adminsRemoveTitle('${a['displayName']}'),
                              confirmLabel: t.adminsRemoveRole,
                              note: t.adminsRemoveNote,
                              fields: [
                                FieldSpec(
                                  'reason',
                                  t.fieldReason,
                                  kind: FieldKind.multiline,
                                  required: true,
                                  maxLength: 500,
                                ),
                              ],
                            );
                            if (v == null || !context.mounted) return;
                            await runAction(
                              context,
                              action: () async => repo.sendMap(
                                'POST',
                                '/platform/admins/${a['uid']}/revoke',
                                v,
                              ),
                              success: t.adminsRoleRemoved,
                              after: refresh,
                            );
                          },
                          child: Text(t.actionRemove),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Platform role name as the list shows it (`Platform support admin`).
String _platformRole(BuildContext context, Object? wire) => switch (wire) {
  'super_admin' => context.l10n.roleSuperAdmin,
  'platform_support_admin' => context.l10n.platformSupportAdminLong,
  _ => Fmt.humanize(wire),
};
