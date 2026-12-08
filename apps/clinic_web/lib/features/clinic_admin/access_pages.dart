import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'providers.dart';

/// Roles & access: the role catalogue with its permission matrix, and the
/// members of the clinic with role and branch assignment.
class AccessPage extends ConsumerWidget {
  const AccessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Material(
            color: EcColors.surface,
            child: TabBar(
              tabs: [
                Tab(text: context.l10n.accessTabMembers),
                Tab(text: context.l10n.accessTabRoles),
                Tab(text: context.l10n.accessTabMatrix),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [MembersTab(), RolesTab(), MatrixTab()],
            ),
          ),
        ],
      ),
    );
  }
}

class RolesTab extends ConsumerWidget {
  const RolesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncBody(
      value: ref.watch(rolesProvider),
      onRetry: () => ref.invalidate(rolesProvider),
      builder: (roles) => ListView(
        padding: const EdgeInsets.all(EcSpacing.lg),
        children: [
          PageHeader(
            title: context.l10n.accessTabRoles,
            subtitle: context.l10n.accessRolesSubtitle,
          ),
          for (final r in roles)
            Section(
              title: memberRoleLabel(context.l10n, r['role']),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (r['custom'] == true)
                    EcStatusChip(
                      label: context.l10n.accessCustomised,
                      tone: EcStatusTone.warning,
                    ),
                  if (r['assignableByYou'] == true)
                    EcStatusChip(
                      label: context.l10n.accessYouCanAssign,
                      tone: EcStatusTone.success,
                    ),
                  if (r['editable'] == true &&
                      can(ref, ClinicPermission.rolesManage))
                    TextButton(
                      key: Key('edit-role-${r['role']}'),
                      onPressed: () => _editRole(context, ref, r),
                      child: Text(context.l10n.accessEditPermissions),
                    ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${r['description']}',
                    style: EcTypography.bodySecondary,
                  ),
                  const SizedBox(height: EcSpacing.md),
                  Wrap(
                    spacing: EcSpacing.xs,
                    runSpacing: EcSpacing.xs,
                    children: [
                      for (final p
                          in (r['permissions']! as List).cast<String>())
                        EcStatusChip(label: p, tone: EcStatusTone.info),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> _editRole(
  BuildContext context,
  WidgetRef ref,
  Map<String, Object?> role,
) async {
  final repo = ref.read(controlPlaneRepositoryProvider);
  final catalog = await ref.read(permissionCatalogProvider.future);
  if (!context.mounted) return;
  final body = await showDialog<Map<String, Object?>>(
    context: context,
    builder: (_) => _RolePermissionsDialog(role: role, catalog: catalog),
  );
  if (body == null || !context.mounted) return;
  final reset = body['reset'] == true;
  await runAction(
    context,
    action: () async => reset
        ? repo.sendMap('POST', '/roles/${role['role']}/permissions/reset', {
            'reason': body['reason'],
          })
        : repo.sendMap('PUT', '/roles/${role['role']}/permissions', body),
    success: reset
        ? context.l10n.accessRoleReset
        : context.l10n.accessPermissionsSaved,
    after: () => ref
      ..invalidate(rolesProvider)
      ..invalidate(permissionCatalogProvider)
      ..invalidate(clinicAccessProvider),
  );
}

class _RolePermissionsDialog extends StatefulWidget {
  const _RolePermissionsDialog({required this.role, required this.catalog});

  final Map<String, Object?> role;
  final Map<String, Object?> catalog;

  @override
  State<_RolePermissionsDialog> createState() => _RolePermissionsDialogState();
}

class _RolePermissionsDialogState extends State<_RolePermissionsDialog> {
  late final Set<String> _selected = {
    ...(widget.role['permissions']! as List).cast<String>(),
  };
  late final Set<String> _defaults = {
    ...((widget.role['defaultPermissions'] as List?) ?? const [])
        .cast<String>(),
  };
  final _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _finish({required bool reset}) {
    final reason = _reason.text.trim();
    if (reason.length < 5) {
      setState(() => _error = context.l10n.accessReasonMin);
      return;
    }
    Navigator.of(context).pop(
      reset
          ? {'reset': true, 'reason': reason}
          : {
              'grant': (_selected.difference(_defaults).toList()..sort()),
              'revoke': (_defaults.difference(_selected).toList()..sort()),
              'reason': reason,
            },
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = ((widget.catalog['groups'] as Map?) ?? const {})
        .cast<String, Object?>();
    final ownerOnly = {
      ...((widget.catalog['ownerOnly'] as List?) ?? const []).cast<String>(),
    };
    final t = context.l10n;
    return AlertDialog(
      title: Text(
        t.accessPermissionsOf(memberRoleLabel(t, widget.role['role'])),
      ),
      content: SizedBox(
        width: 560,
        height: 520,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.accessDialogNote, style: EcTypography.bodySecondary),
            if (_error != null)
              EcInlineMessage(tone: EcStatusTone.error, message: _error!),
            Expanded(
              child: ListView(
                children: [
                  for (final g in groups.entries) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: EcSpacing.md),
                      child: Text(
                        Fmt.humanize(g.key),
                        style: EcTypography.bodyStrong,
                      ),
                    ),
                    for (final p in (g.value! as List).cast<String>())
                      CheckboxListTile(
                        key: Key('perm-$p'),
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(p),
                        subtitle: ownerOnly.contains(p)
                            ? Text(t.accessOwnerOnly)
                            : (_defaults.contains(p) != _selected.contains(p)
                                  ? Text(
                                      _selected.contains(p)
                                          ? t.accessAddedForClinic
                                          : t.accessRemovedForClinic,
                                    )
                                  : null),
                        value: _selected.contains(p),
                        onChanged: ownerOnly.contains(p)
                            ? null
                            : (v) => setState(
                                () => v == true
                                    ? _selected.add(p)
                                    : _selected.remove(p),
                              ),
                      ),
                  ],
                ],
              ),
            ),
            TextField(
              key: const Key('role-reason'),
              controller: _reason,
              decoration: InputDecoration(labelText: t.accessReasonLabel),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        TextButton(
          key: const Key('role-reset'),
          onPressed: () => _finish(reset: true),
          child: Text(t.accessUseStandard),
        ),
        FilledButton(
          key: const Key('role-save'),
          onPressed: () => _finish(reset: false),
          child: Text(t.save),
        ),
      ],
    );
  }
}

class MatrixTab extends ConsumerWidget {
  const MatrixTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncBody(
      value: ref.watch(permissionCatalogProvider),
      onRetry: () => ref.invalidate(permissionCatalogProvider),
      builder: (c) {
        final matrix = (c['matrix']! as Map<String, Object?>);
        final roles = matrix.keys.toList();
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: context.l10n.accessTabMatrix,
              subtitle: context.l10n.accessMatrixSubtitle,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text(context.l10n.accessPermission)),
                  for (final r in roles)
                    DataColumn(label: Text(memberRoleLabel(context.l10n, r))),
                ],
                rows: [
                  for (final p in ClinicPermission.all)
                    DataRow(
                      cells: [
                        DataCell(Text(p)),
                        for (final r in roles)
                          DataCell(
                            Icon(
                              ((matrix[r]! as List).contains(p))
                                  ? Icons.check_circle
                                  : Icons.remove,
                              size: 18,
                              color: ((matrix[r]! as List).contains(p))
                                  ? EcColors.success
                                  : EcColors.textSecondary,
                              semanticLabel: ((matrix[r]! as List).contains(p))
                                  ? context.l10n.accessAllowed
                                  : context.l10n.accessNotAllowed,
                            ),
                          ),
                      ],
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

class MembersTab extends ConsumerWidget {
  const MembersTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canRole = can(ref, ClinicPermission.staffAssignRole);
    final canBranch = can(ref, ClinicPermission.staffAssignBranch);
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.accessTabMembers,
      subtitle: t.accessMembersSubtitle,
      path: '/members',
      extraDropdown: (
        t.teamRole,
        'role',
        [for (final r in ClinicRole.values) r.wireName],
      ),
      extraOptionLabel: (context, v) => memberRoleLabel(context.l10n, v),
      statusOptions: const ['active', 'suspended', 'deactivated'],
      emptyTitle: t.accessMembersEmptyTitle,
      emptyMessage: t.accessMembersEmptyMessage,
      rowBuilder: (context, m) {
        final isOwner = m['role'] == 'clinic_owner';
        final you = m['isYou'] == true;
        return EcCard(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: EcSpacing.sm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    you
                        ? t.accessYou(
                            '${m['displayName'] ?? context.ltr(m['email'] ?? m['uid'])}',
                          )
                        : '${m['displayName'] ?? context.ltr(m['email'] ?? m['uid'])}',
                    style: EcTypography.bodyStrong,
                  ),
                  Text(
                    t.accessMemberMeta(
                      memberRoleLabel(t, m['role']),
                      m['allBranches'] == true
                          ? t.filterAllBranches
                          : t.accessBranchCount(
                              (m['branchIds'] as List).length,
                            ),
                    ),
                    style: EcTypography.bodySecondary,
                  ),
                ],
              ),
              Wrap(
                spacing: EcSpacing.sm,
                children: [
                  statusChip(m['status']),
                  if (canRole && !isOwner && !you)
                    EcSecondaryButton(
                      label: t.accessChangeRole,
                      compact: true,
                      onPressed: () async {
                        final role = await showDialog<String>(
                          context: context,
                          builder: (_) => _RoleDialog(current: '${m['role']}'),
                        );
                        if (role != null && context.mounted) {
                          await runAction(
                            context,
                            action: () => repo.sendMap(
                              'PATCH',
                              '/members/${m['memberId']}/role',
                              {'role': role},
                            ),
                            success: t.accessRoleUpdated,
                            after: () => ref.invalidate(pagedListProvider),
                          );
                        }
                      },
                    ),
                  if (canBranch && !isOwner && !you && m['doctorId'] == null)
                    EcSecondaryButton(
                      label: t.accessBranchAccess,
                      compact: true,
                      onPressed: () async {
                        final result = await showDialog<Json>(
                          context: context,
                          builder: (_) => _BranchesDialog(
                            current: ((m['branchIds'] as List?) ?? const [])
                                .cast<String>(),
                            all: m['allBranches'] == true,
                          ),
                        );
                        if (result != null && context.mounted) {
                          await runAction(
                            context,
                            action: () => repo.sendMap(
                              'PATCH',
                              '/members/${m['memberId']}/branches',
                              result,
                            ),
                            success: t.accessBranchAccessUpdated,
                            after: () => ref.invalidate(pagedListProvider),
                          );
                        }
                      },
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RoleDialog extends ConsumerStatefulWidget {
  const _RoleDialog({required this.current});
  final String current;

  @override
  ConsumerState<_RoleDialog> createState() => _RoleDialogState();
}

class _RoleDialogState extends ConsumerState<_RoleDialog> {
  String? _role;

  @override
  Widget build(BuildContext context) {
    final actor = ClinicRole.tryParse(
      '${ref.watch(clinicAccessProvider).asData?.value['role']}',
    );
    final choices = [
      for (final r in assignableRoles)
        if (actor != null && ClinicRolePolicy.canGrant(actor, r)) r.wireName,
    ];
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.accessChangeRole),
      content: SizedBox(
        width: 360,
        child: EcDropdown<String>(
          label: t.accessNewRole,
          items: choices,
          value: _role,
          itemLabel: (r) => memberRoleLabel(t, r),
          onChanged: (v) => setState(() => _role = v),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        FilledButton(
          onPressed: _role == null || _role == widget.current
              ? null
              : () => Navigator.of(context).pop(_role),
          child: Text(t.accessChangeRole),
        ),
      ],
    );
  }
}

class _BranchesDialog extends ConsumerStatefulWidget {
  const _BranchesDialog({required this.current, required this.all});
  final List<String> current;
  final bool all;

  @override
  ConsumerState<_BranchesDialog> createState() => _BranchesDialogState();
}

class _BranchesDialogState extends ConsumerState<_BranchesDialog> {
  late bool _all = widget.all;
  late final Set<String> _ids = {...widget.current};

  @override
  Widget build(BuildContext context) {
    final access = ref.watch(clinicAccessProvider).asData?.value;
    final actorAll = access?['allBranches'] == true;
    final branches =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const [];
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.accessBranchAccess),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (actorAll)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t.filterAllBranches),
                value: _all,
                onChanged: (v) => setState(() => _all = v),
              ),
            if (!_all)
              Wrap(
                spacing: EcSpacing.sm,
                children: [
                  for (final b in branches)
                    FilterChip(
                      label: Text('${b['name']}'),
                      selected: _ids.contains(b['branchId']),
                      onSelected: (v) => setState(
                        () => v
                            ? _ids.add('${b['branchId']}')
                            : _ids.remove('${b['branchId']}'),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        FilledButton(
          onPressed: !_all && _ids.isEmpty
              ? null
              : () => Navigator.of(context).pop(
                  _all
                      ? <String, Object?>{'allBranches': true}
                      : <String, Object?>{'branchIds': _ids.toList()},
                ),
          child: Text(t.save),
        ),
      ],
    );
  }
}
