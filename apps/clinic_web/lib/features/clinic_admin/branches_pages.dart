import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/idempotency.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'form_kit.dart';
import 'providers.dart';

const branchTypeChoices = [
  'main',
  'satellite',
  'clinic',
  'diagnostic',
  'other',
];

/// Branch type in the user's language.
String branchTypeLabel(AppLocalizations t, Object? type) => switch (type) {
  'main' => t.branchTypeMain,
  'satellite' => t.branchTypeSatellite,
  'clinic' => t.branchTypeClinic,
  'diagnostic' => t.branchTypeDiagnostic,
  'other' => t.branchTypeOther,
  _ => Fmt.humanize(type),
};

class BranchesPage extends ConsumerWidget {
  const BranchesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    return ListScreen(
      title: t.navBranches,
      subtitle: t.branchesSubtitle,
      path: '/branches',
      searchHint: t.branchesSearchHint,
      statusOptions: const ['active', 'inactive'],
      emptyTitle: t.branchesEmptyTitle,
      emptyMessage: t.branchesEmptyMessage,
      actions: [
        if (can(ref, ClinicPermission.branchesCreate))
          EcPrimaryButton(
            label: t.branchNew,
            icon: Icons.add,
            compact: true,
            onPressed: () => context.go('/clinic/branches/new'),
          ),
      ],
      rowBuilder: (context, b) => RowCard(
        title: '${b['name']} (${context.ltr(b['code'])})',
        subtitle:
            '${branchTypeLabel(t, b['type'])} · ${(b['address'] as Map<String, Object?>?)?['city'] ?? ''}',
        status: b['status'],
        onTap: () => context.go('/clinic/branches/${b['branchId']}'),
      ),
    );
  }
}

class BranchDetailPage extends ConsumerWidget {
  const BranchDetailPage({required this.branchId, super.key});

  final String branchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(branchDetailProvider(branchId));
    void reload() {
      ref.invalidate(branchDetailProvider(branchId));
      ref.invalidate(branchChoicesProvider);
    }

    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (b) {
        final address = (b['address'] as Map<String, Object?>?) ?? const {};
        final hours = b['weeklyHours'] as Map<String, Object?>?;
        final doctors = (b['doctors']! as List).cast<Map<String, Object?>>();
        final staff = (b['staff']! as List).cast<Map<String, Object?>>();
        final repo = ref.read(controlPlaneRepositoryProvider);
        final active = b['status'] == 'active';
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${b['name']}',
              subtitle: t.branchCodeLine(
                context.ltr(b['code']),
                context.ltr(b['branchId']),
              ),
              actions: [
                statusChip(b['status']),
                if (can(ref, ClinicPermission.branchesUpdate))
                  EcSecondaryButton(
                    label: t.actionEdit,
                    compact: true,
                    onPressed: () =>
                        context.go('/clinic/branches/$branchId/edit'),
                  ),
                if (active && can(ref, ClinicPermission.branchesDeactivate))
                  EcSecondaryButton(
                    label: t.actionDeactivate,
                    compact: true,
                    onPressed: () async {
                      final ok = await showEcConfirmDialog(
                        context,
                        title: t.branchDeactivateTitle,
                        message: t.branchDeactivateMessage,
                        confirmLabel: t.actionDeactivate,
                      );
                      if (ok && context.mounted) {
                        await runAction(
                          context,
                          action: () => repo.sendMap(
                            'POST',
                            '/branches/$branchId/deactivate',
                          ),
                          success: t.branchDeactivated,
                          after: reload,
                        );
                      }
                    },
                  ),
                if (!active &&
                    b['status'] == 'inactive' &&
                    can(ref, ClinicPermission.branchesActivate))
                  EcPrimaryButton(
                    label: t.actionActivate,
                    compact: true,
                    onPressed: () => runAction(
                      context,
                      action: () =>
                          repo.sendMap('POST', '/branches/$branchId/activate'),
                      success: t.branchActivated,
                      after: reload,
                    ),
                  ),
              ],
            ),
            Section(
              title: t.crumbDetails,
              child: KeyValues([
                (t.fieldType, branchTypeLabel(t, b['type'])),
                (t.email, b['email'] == null ? null : context.ltr(b['email'])),
                (
                  t.fieldPhone,
                  b['phone'] == null ? null : context.ltr(b['phone']),
                ),
                (
                  t.addressSection,
                  [
                    address['line1'],
                    address['line2'],
                    address['city'],
                    address['state'],
                    address['postalCode'],
                  ].where((e) => e != null && '$e'.isNotEmpty).join(', '),
                ),
                (
                  t.branchTimeZone,
                  b['timezone'] == null
                      ? t.branchClinicDefault
                      : context.ltr(b['timezone']),
                ),
              ]),
            ),
            Section(
              title: t.branchOperatingHours,
              child: hours == null
                  ? Text(t.branchUsesClinicHours)
                  : Column(
                      children: [
                        for (var d = 1; d <= 7; d++)
                          KeyValues([
                            (
                              weekdayName(t, d),
                              ((hours['$d']
                                          as Map<String, Object?>?)?['open'] ==
                                      true)
                                  ? '${RegionalDisplay.clock((hours['$d'] as Map)['from'])} – ${RegionalDisplay.clock((hours['$d'] as Map)['to'])}'
                                  : t.hoursClosed,
                            ),
                          ]),
                      ],
                    ),
            ),
            Section(
              title: t.branchDoctorsCount(doctors.length),
              child: doctors.isEmpty
                  ? Text(t.branchNoDoctors)
                  : Column(
                      children: [
                        for (final d in doctors)
                          ListTile(
                            dense: true,
                            title: Text('${d['fullName']}'),
                            subtitle: Text('${d['specialty'] ?? ''}'),
                            onTap: () =>
                                context.go('/clinic/doctors/${d['doctorId']}'),
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.branchStaffCount(staff.length),
              child: staff.isEmpty
                  ? Text(t.branchNoStaff)
                  : Column(
                      children: [
                        for (final s in staff)
                          ListTile(
                            dense: true,
                            title: Text('${s['fullName']}'),
                            subtitle: Text(memberRoleLabel(t, s['role'])),
                            trailing: statusChip(s['status']),
                            onTap: () =>
                                context.go('/clinic/staff/${s['staffId']}'),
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

class BranchFormPage extends ConsumerStatefulWidget {
  const BranchFormPage({this.branchId, super.key});

  final String? branchId;

  @override
  ConsumerState<BranchFormPage> createState() => _BranchFormState();
}

class _BranchFormState extends ConsumerState<BranchFormPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields([
    'name',
    'code',
    'email',
    'phone',
    'line1',
    'line2',
    'city',
    'state',
    'country',
    'postalCode',
  ]);
  String _type = 'clinic';
  bool _ownHours = false;
  Map<String, Object?> _weekly = {};
  Map<String, Object?>? _initialWeekly;
  bool _loaded = false;

  /// Re-sent with every retry of this form, so a retry after a lost answer
  /// returns the branch already created instead of a duplicate.
  final String _createKey = newIdempotencyKey();
  bool _saving = false;
  String? _error;

  bool get _editing => widget.branchId != null;

  @override
  void initState() {
    super.initState();
    if (!_editing) {
      _f.set('country', 'India');
      _loaded = true;
    }
  }

  @override
  void dispose() {
    _f.dispose();
    super.dispose();
  }

  void _fill(Json b) {
    final a = (b['address'] as Map<String, Object?>?) ?? const {};
    _f
      ..set('name', b['name'])
      ..set('code', b['code'])
      ..set('email', b['email'])
      ..set('phone', b['phone'])
      ..set('line1', a['line1'])
      ..set('line2', a['line2'])
      ..set('city', a['city'])
      ..set('state', a['state'])
      ..set('country', a['country'])
      ..set('postalCode', a['postalCode']);
    _type = branchTypeChoices.contains(b['type'])
        ? b['type']! as String
        : _type;
    _initialWeekly = (b['weeklyHours'] as Map?)?.cast<String, Object?>();
    _ownHours = _initialWeekly != null;
    _weekly = {...?_initialWeekly};
    _loaded = true;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final body = <String, Object?>{
      'name': _f.text('name'),
      if (!_editing) 'code': _f.text('code'),
      'type': _type,
      'email': ?_f.opt('email'),
      'phone': ?_f.opt('phone'),
      'address': {
        'line1': _f.text('line1'),
        'line2': ?_f.opt('line2'),
        'city': _f.text('city'),
        'state': _f.text('state'),
        'country': _f.text('country'),
        'postalCode': _f.text('postalCode'),
      },
      if (_ownHours)
        'weeklyHours': _weekly
      else if (_editing)
        'weeklyHours': null,
    };
    final repo = ref.read(controlPlaneRepositoryProvider);
    try {
      final saved = _editing
          ? await repo.sendMap('PATCH', '/branches/${widget.branchId}', body)
          : await repo.sendMap('POST', '/branches', body, {
              'Idempotency-Key': _createKey,
            });
      ref.invalidate(branchChoicesProvider);
      ref.invalidate(clinicAccessProvider);
      ref.invalidate(branchDetailProvider('${saved['branchId']}'));
      if (mounted) context.go('/clinic/branches/${saved['branchId']}');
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
        value: ref.watch(branchDetailProvider(widget.branchId!)),
        onRetry: () => ref.invalidate(branchDetailProvider(widget.branchId!)),
        builder: (b) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(b));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(title: _editing ? t.branchEditTitle : t.branchNew),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(message: _error!),
          ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Section(
                title: t.fieldBranch,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.branchName,
                      controller: _f['name'],
                      validator: (v) =>
                          requiredText(v, min: 2, label: t.fieldName, t: t),
                      maxLength: 80,
                    ),
                    TextRow(
                      label: t.branchCode,
                      controller: _f['code'],
                      enabled: !_editing,
                      validator: (v) =>
                          RegExp(
                            r'^[A-Za-z0-9\-]{2,12}$',
                          ).hasMatch((v ?? '').trim())
                          ? null
                          : t.branchCodeInvalid,
                      width: 200,
                      maxLength: 12,
                    ),
                    SizedBox(
                      width: 220,
                      child: EcDropdown<String>(
                        label: t.fieldType,
                        items: branchTypeChoices,
                        value: _type,
                        itemLabel: (v) => branchTypeLabel(t, v),
                        onChanged: (v) => setState(() => _type = v ?? _type),
                      ),
                    ),
                    TextRow(
                      label: t.email,
                      controller: _f['email'],
                      validator: (v) => (v ?? '').trim().isEmpty
                          ? null
                          : emailFieldError(v, t: context.l10n),
                    ),
                    TextRow(
                      label: t.fieldPhone,
                      controller: _f['phone'],
                      validator: (v) =>
                          phoneFieldError(v, required: false, t: context.l10n),
                    ),
                  ],
                ),
              ),
              Section(
                title: t.addressSection,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.addressLine1,
                      controller: _f['line1'],
                      validator: (v) => requiredText(
                        v,
                        min: 3,
                        label: t.addressSection,
                        t: t,
                      ),
                      maxLength: 120,
                    ),
                    TextRow(
                      label: t.addressLine2,
                      controller: _f['line2'],
                      maxLength: 120,
                    ),
                    TextRow(
                      label: t.addressCity,
                      controller: _f['city'],
                      validator: (v) =>
                          requiredText(v, min: 2, label: t.addressCity, t: t),
                      maxLength: 60,
                    ),
                    TextRow(
                      label: t.addressState,
                      controller: _f['state'],
                      validator: (v) =>
                          requiredText(v, min: 2, label: t.addressState, t: t),
                      maxLength: 60,
                    ),
                    TextRow(
                      label: t.country,
                      controller: _f['country'],
                      validator: (v) =>
                          requiredText(v, min: 2, label: t.country, t: t),
                      maxLength: 60,
                    ),
                    TextRow(
                      label: t.addressPostalCode,
                      controller: _f['postalCode'],
                      validator: (v) => requiredText(
                        v,
                        min: 3,
                        label: t.addressPinCode,
                        t: t,
                      ),
                      maxLength: 10,
                    ),
                  ],
                ),
              ),
              Section(
                title: t.branchOperatingHours,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.branchOwnHours),
                      subtitle: Text(t.branchOwnHoursHelp),
                      value: _ownHours,
                      onChanged: (v) => setState(() => _ownHours = v),
                    ),
                    if (_ownHours)
                      WeeklyHoursEditor(
                        initial: _initialWeekly,
                        onChanged: (w) => _weekly = w,
                      ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: EcPrimaryButton(
                      label: _editing ? t.actionSaveChanges : t.branchCreate,
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () => context.go('/clinic/branches'),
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
