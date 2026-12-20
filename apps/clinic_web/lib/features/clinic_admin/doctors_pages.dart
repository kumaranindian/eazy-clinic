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
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'form_kit.dart';
import 'invite_dialog.dart';
import 'providers.dart';
import 'team_profile_kit.dart';

class DoctorsPage extends ConsumerWidget {
  const DoctorsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navDoctors,
      subtitle: branch == null ? t.doctorsSubtitleAll : t.doctorsSubtitleBranch,
      path: '/doctors',
      searchHint: t.teamSearchByName,
      statusOptions: const ['active', 'inactive'],
      extraText: (t.teamSpeciality, 'specialty'),
      extraParams: {'branchId': ?branch},
      emptyTitle: t.doctorsEmptyTitle,
      emptyMessage: t.doctorsEmptyMessage,
      actions: [
        if (can(ref, ClinicPermission.doctorsCreate))
          EcPrimaryButton(
            label: t.doctorAdd,
            icon: Icons.add,
            compact: true,
            onPressed: () => context.go('/clinic/doctors/new'),
          ),
        const ImportButton(ImportTarget.doctors),
      ],
      rowBuilder: (context, d) => RowCard(
        leading: EcRoleAvatar.fromWire(
          role: ClinicRole.doctor.wireName,
          gender: d['gender'] as String?,
          size: 44,
          semanticLabel: context.l10n.roleDoctor,
        ),
        title: '${d['fullName']}',
        subtitle: [
          d['specialty'],
          if (d['registrationNumber'] != null)
            context.ltr(d['registrationNumber']),
        ].where((e) => e != null && '$e'.isNotEmpty).join(' · '),
        trailing: d['accountStatus'] == 'linked' ? t.doctorHasLogin : null,
        status: d['status'],
        onTap: () => context.go('/clinic/doctors/${d['doctorId']}'),
      ),
    );
  }
}

class DoctorDetailPage extends ConsumerWidget {
  const DoctorDetailPage({required this.doctorId, super.key});

  final String doctorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(doctorDetailProvider(doctorId));
    void reload() => ref.invalidate(doctorDetailProvider(doctorId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (d) {
        final repo = ref.read(controlPlaneRepositoryProvider);
        final active = d['status'] == 'active';
        final branches = (d['branches']! as List).cast<Map<String, Object?>>();
        final canAssign = can(ref, ClinicPermission.doctorsAssignBranch);
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.doctorProfileTitle,
              subtitle: context.ltr(d['doctorId']),
              actions: [
                if (can(ref, ClinicPermission.doctorsUpdate))
                  EcSecondaryButton(
                    label: t.actionEdit,
                    compact: true,
                    onPressed: () =>
                        context.go('/clinic/doctors/$doctorId/edit'),
                  ),
                if (can(ref, ClinicPermission.doctorsActivate))
                  EcSecondaryButton(
                    label: active ? t.actionDeactivate : t.actionActivate,
                    compact: true,
                    onPressed: () async {
                      if (active) {
                        final ok = await showEcConfirmDialog(
                          context,
                          title: t.doctorDeactivateTitle,
                          message: t.doctorDeactivateMessage,
                          confirmLabel: t.actionDeactivate,
                        );
                        if (!ok || !context.mounted) return;
                      }
                      await runAction(
                        context,
                        action: () => repo.sendMap(
                          'POST',
                          '/doctors/$doctorId/${active ? 'deactivate' : 'activate'}',
                        ),
                        success: active
                            ? t.doctorDeactivated
                            : t.doctorActivated,
                        after: reload,
                      );
                    },
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.lg),
              child: EcProfileCard(
                name: '${d['fullName']}',
                role: EcAvatarRole.doctor,
                roleLabel: t.roleDoctor,
                gender: EcAvatarGender.fromWire(d['gender'] as String?),
                subtitle: joinParts([
                  d['designation'],
                  d['specialty'],
                  if (d['registrationNumber'] != null)
                    t.doctorRegShort(context.ltr(d['registrationNumber'])),
                ]),
                details: [
                  ...contactDetails(context, d),
                  EcProfileDetail(
                    Icons.store_mall_directory_outlined,
                    branches.isEmpty
                        ? t.teamNoBranchYet
                        : branches.map((b) => b['branchName']).join(', '),
                  ),
                ],
                trailing: statusChip(d['status']),
              ),
            ),
            Section(
              title: t.doctorProfessionalProfile,
              child: KeyValues([
                (
                  t.teamSpeciality,
                  [
                    d['specialty'],
                    d['subSpecialty'],
                  ].where((e) => e != null).join(' / '),
                ),
                (
                  t.doctorQualifications,
                  ((d['qualifications'] as List?) ?? const []).join(', '),
                ),
                (
                  t.doctorRegistrationNumber,
                  d['registrationNumber'] == null
                      ? null
                      : context.ltr(d['registrationNumber']),
                ),
                (t.doctorRegistrationCouncil, d['registrationCouncil']),
                (
                  t.doctorExperience,
                  d['yearsOfExperience'] is int
                      ? t.doctorYears(d['yearsOfExperience']! as int)
                      : d['yearsOfExperience'],
                ),
                (
                  t.doctorLanguages,
                  ((d['languages'] as List?) ?? const []).join(', '),
                ),
                (
                  t.doctorConsultationFee,
                  Fmt.money(d['consultationFeeMinor'], 'INR'),
                ),
                (t.email, d['email'] == null ? null : context.ltr(d['email'])),
                (
                  t.fieldPhone,
                  d['phone'] == null ? null : context.ltr(d['phone']),
                ),
                if (d['gender'] != null)
                  (t.teamGender, genderLabel(t, '${d['gender']}')),
                if (d.containsKey('dateOfBirth'))
                  (
                    t.teamDateOfBirth,
                    d['dateOfBirth'] == null
                        ? null
                        : RegionalDisplay.shortDate(d['dateOfBirth']),
                  ),
              ]),
            ),
            Section(
              title: t.navBranches,
              trailing: canAssign && active
                  ? TextButton.icon(
                      onPressed: () => _assign(context, ref, reload),
                      icon: const Icon(Icons.add),
                      label: Text(t.doctorAssignToBranch),
                    )
                  : null,
              child: branches.isEmpty
                  ? Text(t.doctorNotAssigned)
                  : Column(
                      children: [
                        for (final b in branches)
                          ListTile(
                            dense: true,
                            title: Text('${b['branchName']}'),
                            subtitle: Text(
                              b['consultationFeeMinor'] == null
                                  ? t.doctorBranchSince(
                                      RegionalDisplay.shortDate(
                                        b['effectiveFrom'],
                                      ),
                                    )
                                  : t.doctorBranchSinceFee(
                                      RegionalDisplay.shortDate(
                                        b['effectiveFrom'],
                                      ),
                                      Fmt.money(
                                        b['consultationFeeMinor'],
                                        'INR',
                                      ),
                                    ),
                            ),
                            trailing: canAssign
                                ? IconButton(
                                    tooltip: t.doctorRemoveFromBranch,
                                    icon: const Icon(Icons.link_off),
                                    onPressed: () async {
                                      final ok = await showEcConfirmDialog(
                                        context,
                                        title: t.doctorRemoveFromBranchTitle,
                                        message:
                                            t.doctorRemoveFromBranchMessage,
                                        confirmLabel: t.actionRemove,
                                      );
                                      if (ok && context.mounted) {
                                        await runAction(
                                          context,
                                          action: () => repo.deleteAt(
                                            '/doctors/$doctorId/branches/${b['branchId']}',
                                          ),
                                          success: t.doctorAssignmentEnded,
                                          after: reload,
                                        );
                                      }
                                    },
                                  )
                                : null,
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.teamLogin,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  KeyValues([
                    (
                      t.shellAccount,
                      statusChip(
                        d['accountStatus'] == 'linked'
                            ? 'active'
                            : d['accountStatus'] == 'invited'
                            ? 'pending'
                            : 'inactive',
                      ),
                    ),
                    (
                      t.fieldStatus,
                      switch (d['accountStatus']) {
                        'none' => t.teamAccountNone,
                        final s => statusLabel(t, s),
                      },
                    ),
                  ]),
                  if (d['accountStatus'] == 'none' &&
                      active &&
                      can(ref, ClinicPermission.staffInvite))
                    EcSecondaryButton(
                      label: t.teamInviteToSignIn,
                      icon: Icons.mail_outline,
                      compact: true,
                      onPressed: () async {
                        try {
                          final inv = await repo.sendMap(
                            'POST',
                            '/invitations',
                            {'doctorId': doctorId},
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
                  if (d['accountStatus'] == 'invited')
                    Text(t.teamInvitationPendingNote),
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
    final choice = await showDialog<(String, int?)>(
      context: context,
      builder: (_) => const _AssignDialog(),
    );
    if (choice == null || !context.mounted) return;
    await runAction(
      context,
      action: () => ref
          .read(controlPlaneRepositoryProvider)
          .sendMap('POST', '/doctors/$doctorId/branches', {
            'branchId': choice.$1,
            if (choice.$2 != null) 'consultationFeeMinor': choice.$2,
          }),
      success: context.l10n.doctorAssigned,
      after: reload,
    );
  }
}

class _AssignDialog extends ConsumerStatefulWidget {
  const _AssignDialog();

  @override
  ConsumerState<_AssignDialog> createState() => _AssignDialogState();
}

class _AssignDialogState extends ConsumerState<_AssignDialog> {
  String? _branch;
  final _fee = TextEditingController();

  @override
  void dispose() {
    _fee.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final branches = ref.watch(branchChoicesProvider);
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.doctorAssignToBranch),
      content: SizedBox(
        width: 420,
        child: branches.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(failureText(e, context.l10n)),
          data: (list) {
            final active = list.where((b) => b['status'] == 'active').toList();
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EcDropdown<String>(
                  label: t.fieldBranch,
                  items: [for (final b in active) b['branchId'] as String],
                  value: _branch,
                  itemLabel: (id) =>
                      '${active.firstWhere((b) => b['branchId'] == id)['name']}',
                  onChanged: (v) => setState(() => _branch = v),
                ),
                const SizedBox(height: EcSpacing.lg),
                EcTextField(
                  label: t.doctorBranchFeeOptional(
                    RegionalDisplay.currencyLabel(),
                  ),
                  controller: _fee,
                  keyboardType: TextInputType.number,
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        FilledButton(
          onPressed: _branch == null
              ? null
              : () {
                  final fee = double.tryParse(_fee.text.trim());
                  Navigator.of(
                    context,
                  ).pop((_branch!, fee == null ? null : (fee * 100).round()));
                },
          child: Text(t.doctorAssign),
        ),
      ],
    );
  }
}

class DoctorFormPage extends ConsumerStatefulWidget {
  const DoctorFormPage({this.doctorId, super.key});

  final String? doctorId;

  @override
  ConsumerState<DoctorFormPage> createState() => _DoctorFormState();
}

class _DoctorFormState extends ConsumerState<DoctorFormPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields([
    'fullName',
    'email',
    'phone',
    'designation',
    'qualifications',
    'registrationNumber',
    'registrationCouncil',
    'specialty',
    'subSpecialty',
    'years',
    'languages',
    'fee',
    'dob',
    'bio',
  ]);
  final Set<String> _branches = {};
  bool _appAccess = true;
  String? _gender;
  bool _loaded = false;
  bool _saving = false;
  String? _error;

  bool get _editing => widget.doctorId != null;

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

  List<String> _list(String key) => _f
      .text(key)
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  void _fill(Json d) {
    _f
      ..set('fullName', d['fullName'])
      ..set('email', d['email'])
      ..set('phone', d['phone'])
      ..set('designation', d['designation'])
      ..set(
        'qualifications',
        ((d['qualifications'] as List?) ?? const []).join(', '),
      )
      ..set('registrationNumber', d['registrationNumber'])
      ..set('registrationCouncil', d['registrationCouncil'])
      ..set('specialty', d['specialty'])
      ..set('subSpecialty', d['subSpecialty'])
      ..set('years', d['yearsOfExperience'])
      ..set('languages', ((d['languages'] as List?) ?? const []).join(', '))
      ..set(
        'fee',
        d['consultationFeeMinor'] == null
            ? null
            : ((d['consultationFeeMinor']! as int) / 100).toStringAsFixed(2),
      )
      ..set('dob', d['dateOfBirth'])
      ..set('bio', d['biography']);
    _gender = d['gender'] as String?;
    _loaded = true;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final fee = double.tryParse(_f.text('fee'));
    final body = <String, Object?>{
      'fullName': _f.text('fullName'),
      'gender': ?_gender,
      'email': _f.text('email'),
      'phone': _f.text('phone'),
      'designation': ?_f.opt('designation'),
      if (_list('qualifications').isNotEmpty)
        'qualifications': _list('qualifications'),
      'registrationNumber': ?_f.opt('registrationNumber'),
      'registrationCouncil': ?_f.opt('registrationCouncil'),
      'specialty': ?_f.opt('specialty'),
      'subSpecialty': ?_f.opt('subSpecialty'),
      if (int.tryParse(_f.text('years')) != null)
        'yearsOfExperience': int.parse(_f.text('years')),
      if (_list('languages').isNotEmpty) 'languages': _list('languages'),
      if (fee != null) 'consultationFeeMinor': (fee * 100).round(),
      'dateOfBirth': ?_f.opt('dob'),
      'biography': ?_f.opt('bio'),
      if (!_editing && _branches.isNotEmpty) 'branchIds': _branches.toList(),
    };
    final repo = ref.read(controlPlaneRepositoryProvider);
    try {
      final saved = _editing
          ? await repo.sendMap('PATCH', '/doctors/${widget.doctorId}', body)
          : await repo.sendMap('POST', '/doctors', body);
      ref.invalidate(doctorDetailProvider('${saved['doctorId']}'));
      if (!mounted) return;
      context.go('/clinic/doctors/${saved['doctorId']}');
      // ADR 117: give app access straight away (needs a branch)
      if (!_editing && _appAccess && _branches.isNotEmpty) {
        try {
          final inv = await repo.sendMap('POST', '/invitations', {
            'doctorId': saved['doctorId'],
          });
          ref.invalidate(doctorDetailProvider('${saved['doctorId']}'));
          if (mounted) await showInviteLinkDialog(context, inv);
        } on ApiFailure catch (e) {
          if (mounted) {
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
        value: ref.watch(doctorDetailProvider(widget.doctorId!)),
        onRetry: () => ref.invalidate(doctorDetailProvider(widget.doctorId!)),
        builder: (d) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(d));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final branchList =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const [];
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: _editing ? t.doctorEditTitle : t.doctorAdd,
          subtitle: t.doctorFormSubtitle,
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
                'specialty',
                'registrationNumber',
                'email',
                'phone',
              ])
                _f[k],
            ]),
            builder: (context, _) => EcProfileCard(
              key: const Key('profile-preview'),
              name: _f.text('fullName'),
              placeholderName: t.doctorNewPlaceholder,
              role: EcAvatarRole.doctor,
              roleLabel: t.roleDoctor,
              gender: EcAvatarGender.fromWire(_gender),
              subtitle: joinParts([
                _f.text('designation'),
                _f.text('specialty'),
                if (_f.text('registrationNumber').isNotEmpty)
                  t.doctorRegShort(context.ltr(_f.text('registrationNumber'))),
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
                          validator: (v) => phoneFieldError(v, t: context.l10n),
                        ),
                        TextRow(
                          label: t.teamDesignation,
                          controller: _f['designation'],
                          maxLength: 80,
                        ),
                        TextRow(
                          label: t.teamDateOfBirthIso,
                          controller: _f['dob'],
                          maxLength: 10,
                        ),
                        TextRow(
                          label: t.doctorQualificationsInput,
                          controller: _f['qualifications'],
                          width: 620,
                          maxLength: 400,
                        ),
                        TextRow(
                          label: t.teamSpeciality,
                          controller: _f['specialty'],
                          maxLength: 60,
                        ),
                        TextRow(
                          label: t.doctorSubSpeciality,
                          controller: _f['subSpecialty'],
                          maxLength: 60,
                        ),
                        TextRow(
                          label: t.doctorYearsOfExperience,
                          controller: _f['years'],
                          validator: (v) =>
                              wholeNumber(v, optional: true, max: 70, t: t),
                          width: 200,
                          maxLength: 2,
                        ),
                        TextRow(
                          label: t.doctorLanguagesInput,
                          controller: _f['languages'],
                          maxLength: 200,
                        ),
                        TextRow(
                          label: t.doctorDefaultFee(
                            RegionalDisplay.currencyLabel(),
                          ),
                          controller: _f['fee'],
                          width: 220,
                          maxLength: 9,
                          validator: (v) =>
                              (v ?? '').trim().isEmpty ||
                                  double.tryParse(v!.trim()) != null
                              ? null
                              : t.validationEnterAmount,
                        ),
                        TextRow(
                          label: t.doctorBiography,
                          controller: _f['bio'],
                          width: 620,
                          lines: 3,
                          maxLength: 1000,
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
              Section(
                title: t.doctorMedicalRegistration,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.doctorRegistrationNumber,
                      controller: _f['registrationNumber'],
                      maxLength: 30,
                    ),
                    TextRow(
                      label: t.doctorRegistrationCouncilState,
                      controller: _f['registrationCouncil'],
                      maxLength: 80,
                    ),
                  ],
                ),
              ),
              if (!_editing)
                Section(
                  title: t.navBranches,
                  child: branchList.isEmpty
                      ? Text(t.teamNoActiveBranches)
                      : Wrap(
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
                ),
              if (!_editing && can(ref, ClinicPermission.staffInvite))
                CheckboxListTile(
                  key: const Key('doctor-app-access-check'),
                  contentPadding: EdgeInsets.zero,
                  value: _appAccess && _branches.isNotEmpty,
                  onChanged: _branches.isEmpty
                      ? null
                      : (v) => setState(() => _appAccess = v ?? false),
                  title: Text(t.giveAppAccess),
                  subtitle: Text(
                    _branches.isEmpty
                        ? t.teamNoActiveBranches
                        : t.giveAppAccessHelp,
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: EcPrimaryButton(
                      label: _editing ? t.actionSaveChanges : t.doctorAdd,
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () => context.go('/clinic/doctors'),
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
