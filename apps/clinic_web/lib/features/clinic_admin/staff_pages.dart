import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../imports/import_flow.dart';
import '../imports/import_page.dart';
import '../shared/async_body.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'form_kit.dart';
import 'invite_dialog.dart';
import 'providers.dart';
import 'team_profile_kit.dart';

class StaffPage extends ConsumerWidget {
  const StaffPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navStaff,
      subtitle: branch == null ? t.staffSubtitleAll : t.staffSubtitleBranch,
      path: '/staff',
      searchHint: t.teamSearchByName,
      statusOptions: const ['inactive', 'invited', 'active', 'suspended'],
      extraDropdown: (
        t.teamRole,
        'role',
        [for (final r in assignableRoles) r.wireName],
      ),
      extraOptionLabel: (context, v) => memberRoleLabel(context.l10n, v),
      extraParams: {'branchId': ?branch},
      emptyTitle: t.staffEmptyTitle,
      emptyMessage: t.staffEmptyMessage,
      actions: [
        if (can(ref, ClinicPermission.staffCreate))
          EcPrimaryButton(
            label: t.staffAdd,
            icon: Icons.add,
            compact: true,
            onPressed: () => context.go('/clinic/staff/new'),
          ),
        const ImportButton(ImportTarget.staff),
      ],
      rowBuilder: (context, s) => RowCard(
        leading: EcRoleAvatar.fromWire(
          role: s['role'] as String?,
          gender: s['gender'] as String?,
          size: 44,
          semanticLabel: memberRoleLabel(context.l10n, s['role']),
        ),
        title: '${s['fullName']}',
        subtitle:
            '${memberRoleLabel(t, s['role'])} · ${context.ltr(s['email'])}',
        status: s['status'],
        onTap: () => context.go('/clinic/staff/${s['staffId']}'),
      ),
    );
  }
}

class StaffDetailPage extends ConsumerWidget {
  const StaffDetailPage({required this.staffId, super.key});

  final String staffId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(staffDetailProvider(staffId));
    void reload() => ref.invalidate(staffDetailProvider(staffId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (s) {
        final repo = ref.read(controlPlaneRepositoryProvider);
        final status = '${s['status']}';
        final branches = ((s['branchIds'] as List?) ?? const []).cast<String>();
        final names = {
          for (final b
              in ref.watch(branchChoicesProvider).asData?.value ??
                  const <Json>[])
            '${b['branchId']}': '${b['name']}',
        };
        final t = context.l10n;
        Future<void> act(String path, String done, {String? confirm}) async {
          if (confirm != null) {
            final ok = await showEcConfirmDialog(
              context,
              title: confirm,
              message: t.staffAccessConfirmMessage,
              confirmLabel: t.actionContinue,
            );
            if (!ok || !context.mounted) return;
          }
          await runAction(
            context,
            action: () => repo.sendMap('POST', '/staff/$staffId/$path'),
            success: done,
            after: reload,
          );
        }

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.staffProfileTitle,
              subtitle: context.ltr(s['staffId']),
              actions: [
                if (can(ref, ClinicPermission.staffUpdate))
                  EcSecondaryButton(
                    label: t.actionEdit,
                    compact: true,
                    onPressed: () => context.go('/clinic/staff/$staffId/edit'),
                  ),
                if (status == 'inactive' &&
                    s['uid'] == null &&
                    can(ref, ClinicPermission.staffInvite))
                  EcPrimaryButton(
                    label: t.staffSendInvitation,
                    compact: true,
                    onPressed: () async {
                      try {
                        final inv = await repo.sendMap(
                          'POST',
                          '/staff/$staffId/invite',
                        );
                        reload();
                        if (context.mounted) {
                          await showInviteLinkDialog(context, inv);
                        }
                      } on ApiFailure catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(failureText(e, context.l10n)),
                              backgroundColor: EcColors.error,
                            ),
                          );
                        }
                      }
                    },
                  ),
                if ((status == 'inactive' || status == 'suspended') &&
                    s['uid'] != null &&
                    can(ref, ClinicPermission.staffActivate))
                  EcPrimaryButton(
                    label: t.actionActivate,
                    compact: true,
                    onPressed: () => act('activate', t.staffActivated),
                  ),
                if (status == 'active' &&
                    can(ref, ClinicPermission.staffDeactivate))
                  EcSecondaryButton(
                    label: t.staffSuspend,
                    compact: true,
                    onPressed: () => act(
                      'suspend',
                      t.staffSuspended,
                      confirm: t.staffSuspendTitle,
                    ),
                  ),
                if ((status == 'active' || status == 'suspended') &&
                    can(ref, ClinicPermission.staffDeactivate))
                  EcSecondaryButton(
                    label: t.actionDeactivate,
                    compact: true,
                    onPressed: () => act(
                      'deactivate',
                      t.staffDeactivated,
                      confirm: t.staffDeactivateTitle,
                    ),
                  ),
              ],
            ),
            if (status == 'invited' || status == 'invitation_expired')
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: status == 'invited'
                      ? EcStatusTone.info
                      : EcStatusTone.warning,
                  message: status == 'invited'
                      ? t.staffInvitationPendingUntil(
                          Fmt.date(s['invitationExpiresAt']),
                        )
                      : t.staffInvitationExpired,
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.lg),
              child: EcProfileCard(
                name: '${s['fullName']}',
                role: EcAvatarRole.tryParse(s['role'] as String?),
                gender: EcAvatarGender.fromWire(s['gender'] as String?),
                roleLabel: memberRoleLabel(t, s['role']),
                subtitle: joinParts([s['designation'], s['department']]),
                details: [
                  ...contactDetails(context, s),
                  EcProfileDetail(
                    Icons.store_mall_directory_outlined,
                    s['allBranches'] == true
                        ? t.filterAllBranches
                        : branches.isEmpty
                        ? t.teamNoBranchYet
                        : branches.map((b) => names[b] ?? b).join(', '),
                  ),
                ],
                trailing: statusChip(status),
              ),
            ),
            Section(
              title: t.navProfile,
              child: KeyValues([
                (t.email, s['email'] == null ? null : context.ltr(s['email'])),
                (
                  t.fieldPhone,
                  s['phone'] == null ? null : context.ltr(s['phone']),
                ),
                (t.teamDesignation, s['designation']),
                (t.teamDepartment, s['department']),
                if (s['gender'] != null)
                  (t.teamGender, genderLabel(t, '${s['gender']}')),
                (
                  t.staffJoined,
                  s['joiningDate'] == null
                      ? null
                      : RegionalDisplay.shortDate(s['joiningDate']),
                ),
                (
                  t.shellAccount,
                  s['uid'] == null ? t.staffNotActivatedYet : t.statusLinked,
                ),
              ]),
            ),
            Section(
              title: t.staffAccessSection,
              child: KeyValues([
                (t.teamRole, memberRoleLabel(t, s['role'])),
                (
                  t.navBranches,
                  s['allBranches'] == true
                      ? t.filterAllBranches
                      : branches.map((b) => names[b] ?? b).join(', '),
                ),
              ]),
            ),
          ],
        );
      },
    );
  }
}

class StaffFormPage extends ConsumerStatefulWidget {
  const StaffFormPage({this.staffId, super.key});

  final String? staffId;

  @override
  ConsumerState<StaffFormPage> createState() => _StaffFormState();
}

class _StaffFormState extends ConsumerState<StaffFormPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields([
    'fullName',
    'email',
    'phone',
    'designation',
    'department',
    'joining',
  ]);
  String _role = ClinicRole.receptionist.wireName;
  bool _allBranches = false;
  bool _inviteNow = true;
  final Set<String> _branches = {};
  String? _gender;
  bool _preInvite = true;
  bool _loaded = false;
  bool _saving = false;
  String? _error;

  bool get _editing => widget.staffId != null;

  @override
  void initState() {
    super.initState();
    _loaded = !_editing;
  }

  @override
  void dispose() {
    _f.dispose();
    super.dispose();
  }

  void _fill(Json s) {
    _f
      ..set('fullName', s['fullName'])
      ..set('email', s['email'])
      ..set('phone', s['phone'])
      ..set('designation', s['designation'])
      ..set('department', s['department'])
      ..set('joining', s['joiningDate']);
    _gender = s['gender'] as String?;
    _role = '${s['role']}';
    _allBranches = s['allBranches'] == true;
    _branches
      ..clear()
      ..addAll(((s['branchIds'] as List?) ?? const []).cast<String>());
    _preInvite = s['status'] == 'inactive' && s['uid'] == null;
    _loaded = true;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    if (_preInvite && !_allBranches && _branches.isEmpty) {
      setState(() => _error = context.l10n.staffChooseBranch);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final body = <String, Object?>{
      'fullName': _f.text('fullName'),
      'gender': ?_gender,
      'email': _f.text('email'),
      'phone': ?_f.opt('phone'),
      'designation': ?_f.opt('designation'),
      'department': ?_f.opt('department'),
      'joiningDate': ?_f.opt('joining'),
      if (_preInvite) ...{
        'role': _role,
        if (_allBranches)
          'allBranches': true
        else
          'branchIds': _branches.toList(),
      },
      if (!_editing && _inviteNow) 'invite': true,
    };
    if (_editing && body['email'] == null) body.remove('email');
    final repo = ref.read(controlPlaneRepositoryProvider);
    try {
      final saved = _editing
          ? await repo.sendMap('PATCH', '/staff/${widget.staffId}', body)
          : await repo.sendMap('POST', '/staff', body);
      ref.invalidate(staffDetailProvider('${saved['staffId']}'));
      if (!mounted) return;
      context.go('/clinic/staff/${saved['staffId']}');
      final inv = saved['invitation'];
      if (inv is Map<String, Object?>) await showInviteLinkDialog(context, inv);
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = failureText(e, context.l10n);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return AsyncBody(
        value: ref.watch(staffDetailProvider(widget.staffId!)),
        onRetry: () => ref.invalidate(staffDetailProvider(widget.staffId!)),
        builder: (s) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(s));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final access = ref.watch(clinicAccessProvider).asData?.value;
    final actorAll = access?['allBranches'] == true;
    final actorRole = ClinicRole.tryParse('${access?['role']}');
    final branchList =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const [];
    final t = context.l10n;
    final roleChoices = [
      for (final r in assignableRoles)
        if (actorRole != null && ClinicRolePolicy.canGrant(actorRole, r))
          r.wireName,
    ];
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: _editing ? t.staffEditTitle : t.staffAddTitle,
          subtitle: t.staffFormSubtitle,
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(message: _error!),
          ),
        Padding(
          padding: const EdgeInsets.only(bottom: EcSpacing.lg),
          child: ListenableBuilder(
            listenable: Listenable.merge([
              for (final k in const [
                'fullName',
                'designation',
                'department',
                'email',
                'phone',
              ])
                _f[k],
            ]),
            builder: (context, _) => EcProfileCard(
              key: const Key('profile-preview'),
              name: _f.text('fullName'),
              placeholderName: t.staffNewPlaceholder,
              role: EcAvatarRole.tryParse(_role),
              gender: EcAvatarGender.fromWire(_gender),
              roleLabel: memberRoleLabel(t, _role),
              subtitle: joinParts([
                _f.text('designation'),
                _f.text('department'),
              ]),
              details: contactDetails(context, {
                'email': _f.text('email'),
                'phone': _f.text('phone'),
              }),
            ),
          ),
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Section(
                title: t.navProfile,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: EcSpacing.lg,
                      runSpacing: EcSpacing.lg,
                      children: [
                        TextRow(
                          label: t.fullName,
                          controller: _f['fullName'],
                          validator: (v) =>
                              requiredText(v, min: 2, label: t.fieldName, t: t),
                          maxLength: 100,
                        ),
                        TextRow(
                          label: t.email,
                          controller: _f['email'],
                          validator: (v) => emailFieldError(v, t: context.l10n),
                        ),
                        TextRow(
                          label: t.fieldPhone,
                          controller: _f['phone'],
                          validator: (v) => phoneFieldError(
                            v,
                            required: false,
                            t: context.l10n,
                          ),
                        ),
                        TextRow(
                          label: t.teamDesignation,
                          controller: _f['designation'],
                          maxLength: 80,
                        ),
                        TextRow(
                          label: t.teamDepartment,
                          controller: _f['department'],
                          maxLength: 80,
                        ),
                        TextRow(
                          label: t.staffJoiningDateIso,
                          controller: _f['joining'],
                          maxLength: 10,
                        ),
                      ],
                    ),
                    const SizedBox(height: EcSpacing.lg),
                    GenderPicker(
                      value: _gender,
                      onChanged: (g) => setState(() => _gender = g),
                    ),
                  ],
                ),
              ),
              if (_preInvite)
                Section(
                  title: t.staffRoleAndBranches,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.teamRole, style: EcTypography.label),
                      const SizedBox(height: EcSpacing.sm),
                      Wrap(
                        spacing: EcSpacing.md,
                        runSpacing: EcSpacing.md,
                        children: [
                          for (final r
                              in roleChoices.contains(_role)
                                  ? roleChoices
                                  : [...roleChoices, _role])
                            EcRoleChoiceTile(
                              key: Key('role-$r'),
                              role: EcAvatarRole.tryParse(r),
                              gender: EcAvatarGender.fromWire(_gender),
                              label: memberRoleLabel(t, r),
                              description: switch (ClinicRole.tryParse(r)) {
                                final role? => roleDescription(t, role),
                                null => null,
                              },
                              selected: _role == r,
                              onTap: roleChoices.contains(r)
                                  ? () => setState(() => _role = r)
                                  : null,
                            ),
                        ],
                      ),
                      const SizedBox(height: EcSpacing.md),
                      if (actorAll)
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(t.staffAllBranchesAccess),
                          value: _allBranches,
                          onChanged: (v) => setState(() => _allBranches = v),
                        ),
                      if (!_allBranches)
                        Wrap(
                          spacing: EcSpacing.sm,
                          children: [
                            for (final b in branchList)
                              FilterChip(
                                label: Text('${b['name']}'),
                                selected: _branches.contains(b['branchId']),
                                onSelected: (v) => setState(
                                  () => v
                                      ? _branches.add('${b['branchId']}')
                                      : _branches.remove('${b['branchId']}'),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                  child: EcInlineMessage(
                    tone: EcStatusTone.info,
                    message: t.staffRoleChangedElsewhere,
                  ),
                ),
              if (!_editing)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _inviteNow,
                  onChanged: (v) => setState(() => _inviteNow = v ?? false),
                  title: Text(t.giveAppAccess),
                  subtitle: Text(
                    '${t.giveAppAccessHelp} ${t.staffInviteNowHelp}',
                  ),
                ),
              const SizedBox(height: EcSpacing.md),
              Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: EcPrimaryButton(
                      label: _editing ? t.actionSaveChanges : t.staffAdd,
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () => context.go('/clinic/staff'),
                    child: Text(t.cancel),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class InvitationsPage extends ConsumerWidget {
  const InvitationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navInvitations,
      subtitle: t.invitationsSubtitle,
      path: '/invitations',
      statusOptions: const ['pending', 'accepted', 'revoked'],
      extraDropdown: (t.fieldType, 'kind', const ['staff', 'doctor']),
      extraOptionLabel: (context, v) =>
          v == 'doctor' ? context.l10n.roleDoctor : context.l10n.navStaff,
      emptyTitle: t.invitationsEmptyTitle,
      emptyMessage: t.invitationsEmptyMessage,
      rowBuilder: (context, i) {
        final effective = '${i['effectiveStatus']}';
        return EcCard(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: EcSpacing.sm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.ltr(i['email']), style: EcTypography.bodyStrong),
                  Text(
                    t.invitationRowMeta(
                      switch (i['kind']) {
                        'staff' => t.invitationKindStaff,
                        'doctor' => t.invitationKindDoctor,
                        final k => Fmt.humanize(k),
                      },
                      memberRoleLabel(t, i['role']),
                      Fmt.date(i['expiresAt']),
                    ),
                    style: EcTypography.bodySecondary,
                  ),
                ],
              ),
              Wrap(
                spacing: EcSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  statusChip(effective),
                  if (i['status'] == 'pending') ...[
                    EcSecondaryButton(
                      label: t.invitationResend,
                      compact: true,
                      onPressed: () async {
                        try {
                          final inv = await repo.sendMap(
                            'POST',
                            '/invitations/${i['invitationId']}/resend',
                          );
                          ref.invalidate(pagedListProvider);
                          if (context.mounted) {
                            await showInviteLinkDialog(context, inv);
                          }
                        } on ApiFailure catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(failureText(e, context.l10n)),
                                backgroundColor: EcColors.error,
                              ),
                            );
                          }
                        }
                      },
                    ),
                    EcSecondaryButton(
                      label: t.invitationRevoke,
                      compact: true,
                      onPressed: () async {
                        final ok = await showEcConfirmDialog(
                          context,
                          title: t.invitationRevokeTitle,
                          message: t.invitationRevokeMessage,
                          confirmLabel: t.invitationRevoke,
                        );
                        if (ok && context.mounted) {
                          await runAction(
                            context,
                            action: () => repo.sendMap(
                              'POST',
                              '/invitations/${i['invitationId']}/revoke',
                            ),
                            success: t.invitationRevoked,
                            after: () => ref.invalidate(pagedListProvider),
                          );
                        }
                      },
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
