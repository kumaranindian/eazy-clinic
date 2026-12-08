import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'form_kit.dart';
import 'providers.dart';

const clinicTypeChoices = [
  'general_medicine',
  'paediatrics',
  'dentistry',
  'dermatology',
  'gynaecology',
  'physiotherapy',
  'multi_specialty',
  'other',
];

/// Clinic type in the user's language.
String clinicTypeLabel(AppLocalizations t, Object? type) => switch (type) {
  'general_medicine' => t.clinicTypeGeneralMedicine,
  'paediatrics' => t.clinicTypePaediatrics,
  'dentistry' => t.clinicTypeDentistry,
  'dermatology' => t.clinicTypeDermatology,
  'gynaecology' => t.clinicTypeGynaecology,
  'physiotherapy' => t.clinicTypePhysiotherapy,
  'multi_specialty' => t.clinicTypeMultiSpecialty,
  'other' => t.clinicTypeOther,
  _ => Fmt.humanize(type),
};

/// Profile editor and logo upload.
class ClinicProfileEditPage extends ConsumerStatefulWidget {
  const ClinicProfileEditPage({super.key});

  @override
  ConsumerState<ClinicProfileEditPage> createState() => _ProfileEditState();
}

class _ProfileEditState extends ConsumerState<ClinicProfileEditPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields([
    'name',
    'specialities',
    'registrationNumber',
    'description',
    'email',
    'alternateEmail',
    'phone',
    'alternatePhone',
    'website',
    'line1',
    'line2',
    'city',
    'state',
    'country',
    'postalCode',
  ]);
  String _type = 'general_medicine';
  bool _loaded = false;
  bool _saving = false;
  bool _uploading = false;
  String? _error;
  String? _notice;

  @override
  void dispose() {
    _f.dispose();
    super.dispose();
  }

  void _fill(Json p) {
    final pr = (p['profile']! as Map<String, Object?>);
    final a = (pr['address'] as Map<String, Object?>?) ?? const {};
    _f
      ..set('name', pr['name'])
      ..set(
        'specialities',
        ((pr['specialities'] as List?) ?? const []).join(', '),
      )
      ..set('registrationNumber', pr['registrationNumber'])
      ..set('description', pr['description'])
      ..set('email', pr['email'])
      ..set('alternateEmail', pr['alternateEmail'])
      ..set('phone', pr['phone'])
      ..set('alternatePhone', pr['alternatePhone'])
      ..set('website', pr['website'])
      ..set('line1', a['line1'])
      ..set('line2', a['line2'])
      ..set('city', a['city'])
      ..set('state', a['state'])
      ..set('country', a['country'])
      ..set('postalCode', a['postalCode']);
    _type = clinicTypeChoices.contains(pr['type'])
        ? pr['type']! as String
        : _type;
    _loaded = true;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
      _notice = null;
    });
    final body = <String, Object?>{
      'name': _f.text('name'),
      'type': _type,
      'specialities': _f.text('specialities').isEmpty
          ? <String>[]
          : _f
                .text('specialities')
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
      'registrationNumber': ?_f.opt('registrationNumber'),
      'description': ?_f.opt('description'),
      'email': _f.text('email'),
      'alternateEmail': ?_f.opt('alternateEmail'),
      'phone': _f.text('phone'),
      'alternatePhone': ?_f.opt('alternatePhone'),
      'website': ?_f.opt('website'),
      'address': {
        'line1': _f.text('line1'),
        'line2': ?_f.opt('line2'),
        'city': _f.text('city'),
        'state': _f.text('state'),
        'country': _f.text('country'),
        'postalCode': _f.text('postalCode'),
      },
    };
    try {
      await ref
          .read(controlPlaneRepositoryProvider)
          .sendMap('PATCH', '/clinics/current', body);
      ref.invalidate(clinicProfileProvider);
      if (mounted) context.go('/clinic');
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = failureText(e, context.l10n);
        });
      }
    }
  }

  Future<void> _uploadLogo() async {
    final picked = await ref.read(logoPickerProvider)();
    if (picked == null || !mounted) return;
    setState(() {
      _uploading = true;
      _error = null;
      _notice = null;
    });
    try {
      await ref.read(controlPlaneRepositoryProvider).sendMap(
        'PUT',
        '/clinics/current/logo',
        {
          'contentType': picked.contentType,
          'dataBase64': base64Encode(picked.bytes),
        },
      );
      ref.invalidate(clinicLogoProvider);
      ref.invalidate(clinicProfileProvider);
      if (mounted) {
        setState(() {
          _uploading = false;
          _notice = context.l10n.clinicProfileLogoUpdated;
        });
      }
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _uploading = false;
          _error = failureText(e, context.l10n);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return AsyncBody(
        value: ref.watch(clinicProfileProvider),
        onRetry: () => ref.invalidate(clinicProfileProvider),
        builder: (p) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(p));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final logo = ref.watch(clinicLogoProvider).asData?.value;
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.clinicProfileEditTitle,
          subtitle: t.clinicProfileEditSubtitle,
        ),
        if (_error != null) ...[
          EcInlineMessage(message: _error!),
          const SizedBox(height: EcSpacing.lg),
        ],
        if (_notice != null) ...[
          EcInlineMessage(message: _notice!, tone: EcStatusTone.success),
          const SizedBox(height: EcSpacing.lg),
        ],
        Section(
          title: t.clinicProfileLogo,
          child: Row(
            children: [
              if (logo != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: EcSpacing.lg),
                  child: Image.memory(
                    logo,
                    height: 64,
                    key: const Key('clinic-logo'),
                  ),
                ),
              EcSecondaryButton(
                label: logo == null
                    ? t.clinicProfileUploadLogo
                    : t.clinicProfileChangeLogo,
                icon: Icons.upload_outlined,
                compact: true,
                isLoading: _uploading,
                onPressed: _uploadLogo,
              ),
              const SizedBox(width: EcSpacing.md),
              Flexible(
                child: Text(
                  t.clinicProfileLogoHelp,
                  style: EcTypography.helper,
                ),
              ),
            ],
          ),
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Section(
                title: t.clinicProfileClinic,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.clinicProfileName,
                      controller: _f['name'],
                      validator: (v) => requiredText(
                        v,
                        min: 2,
                        label: t.clinicProfileName,
                        t: t,
                      ),
                      maxLength: 120,
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.fieldType,
                        items: clinicTypeChoices,
                        value: _type,
                        itemLabel: (v) => clinicTypeLabel(t, v),
                        onChanged: (v) => setState(() => _type = v ?? _type),
                      ),
                    ),
                    TextRow(
                      label: t.clinicProfileSpecialities,
                      controller: _f['specialities'],
                      width: 620,
                      maxLength: 400,
                    ),
                    TextRow(
                      label: t.doctorRegistrationNumber,
                      controller: _f['registrationNumber'],
                      maxLength: 50,
                    ),
                    TextRow(
                      label: t.clinicProfileWebsite,
                      controller: _f['website'],
                    ),
                    TextRow(
                      label: t.fieldDescription,
                      controller: _f['description'],
                      width: 620,
                      lines: 3,
                      maxLength: 1000,
                    ),
                  ],
                ),
              ),
              Section(
                title: t.clinicProfileContact,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.email,
                      controller: _f['email'],
                      validator: (v) => emailFieldError(v, t: context.l10n),
                    ),
                    TextRow(
                      label: t.clinicProfileAltEmail,
                      controller: _f['alternateEmail'],
                      validator: (v) => (v ?? '').trim().isEmpty
                          ? null
                          : emailFieldError(v, t: context.l10n),
                    ),
                    TextRow(
                      label: t.fieldPhone,
                      controller: _f['phone'],
                      validator: (v) => phoneFieldError(v, t: context.l10n),
                    ),
                    TextRow(
                      label: t.clinicProfileAltPhone,
                      controller: _f['alternatePhone'],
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
              Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: EcPrimaryButton(
                      label: t.actionSaveChanges,
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  TextButton(
                    onPressed: _saving ? null : () => context.go('/clinic'),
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
