import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:validation/validation.dart';

import '../../control_plane/data/control_plane_repository.dart';
import '../../control_plane/providers.dart';
import '../../shared/ui_helpers.dart';
import '../../shared/ui_kit.dart';

const _clinicTypes = [
  'general_medicine',
  'paediatrics',
  'dentistry',
  'dermatology',
  'gynaecology',
  'physiotherapy',
  'multi_specialty',
  'other',
];

String _clinicTypeLabel(AppLocalizations t, String type) => switch (type) {
  'general_medicine' => t.applyClinicTypeGeneralMedicine,
  'paediatrics' => t.applyClinicTypePaediatrics,
  'dentistry' => t.applyClinicTypeDentistry,
  'dermatology' => t.applyClinicTypeDermatology,
  'gynaecology' => t.applyClinicTypeGynaecology,
  'physiotherapy' => t.applyClinicTypePhysiotherapy,
  'multi_specialty' => t.applyClinicTypeMultiSpecialty,
  'other' => t.applyClinicTypeOther,
  _ => Fmt.humanize(type),
};

/// Clinic registration application. Submitting creates an application for
/// review; it grants no access and no clinic until a platform admin approves.
class ApplyPage extends ConsumerStatefulWidget {
  const ApplyPage({super.key});

  @override
  ConsumerState<ApplyPage> createState() => _ApplyPageState();
}

class _ApplyPageState extends ConsumerState<ApplyPage> {
  final _form = GlobalKey<FormState>();
  final _c = <String, TextEditingController>{
    for (final k in [
      'name',
      'registrationNumber',
      'clinicEmail',
      'clinicPhone',
      'website',
      'description',
      'line1',
      'line2',
      'city',
      'state',
      'postalCode',
      'ownerName',
      'ownerEmail',
      'ownerPhone',
      'designation',
      'doctors',
      'staff',
      'patients',
    ])
      k: TextEditingController(),
  };
  String _type = 'general_medicine';

  /// The applicant's chosen country (a client-safe DTO from `GET /countries`).
  /// Its code is sent as the clinic's legal country; the backend validates it
  /// against the country master and derives everything else.
  Json? _country;
  bool _submitting = false;
  String? _error;
  List<String> _issues = const [];

  @override
  void initState() {
    super.initState();
    final auth = ref.read(authControllerProvider);
    if (auth is Authenticated) {
      _c['ownerName']!.text = auth.user.displayName ?? '';
      _c['ownerEmail']!.text = auth.user.email ?? '';
    }
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  String? _req(String? v, {int min = 1, String? label}) =>
      (v ?? '').trim().length < min
      ? context.l10n.validationRequiredField(
          label ?? context.l10n.applyThisField,
        )
      : null;

  String? _opt(String? v) => null;

  String? _count(String? v) {
    final n = int.tryParse((v ?? '').trim());
    return n == null || n < 0 ? context.l10n.planWholeNumber : null;
  }

  String? _email(String? v) {
    final failure = Validators.email(v);
    if (failure == null) return null;
    final t = context.l10n;
    return switch (failure.code) {
      'required' => t.validationRequired(t.fieldEmail),
      'invalid_email' => t.validationEmail,
      _ => failure.message,
    };
  }

  String get _code => '${_country?['code'] ?? ''}';

  /// Same rule as the backend: any country's number; a local number is read
  /// in the chosen country. The backend is authoritative.
  String? _phone(String? v) => phoneFieldError(
    v,
    country: _code.isEmpty ? null : _code,
    t: context.l10n,
  );

  /// Uses the selected country's postal rule from the country master.
  String? _pin(String? v) {
    final rule = (_country?['postalCode'] as Map?)?.cast<String, Object?>();
    final l10n = context.l10n;
    final label = '${rule?['label'] ?? l10n.applyPostalCodeLower}';
    final s = (v ?? '').trim();
    if (s.isEmpty) {
      return rule?['required'] == false
          ? null
          : l10n.validationRequiredField(label);
    }
    final pattern = rule?['pattern'] as String?;
    if (pattern != null && !RegExp(pattern).hasMatch(s)) {
      return l10n.applyEnterValidLabel(label);
    }
    return null;
  }

  String? _url(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return null;
    final u = Uri.tryParse(s);
    return u != null &&
            (u.scheme == 'http' || u.scheme == 'https') &&
            u.host.isNotEmpty
        ? null
        : context.l10n.applyUrlInvalid;
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final valid = _form.currentState!.validate();
    if (!valid || _country == null) return;
    String t(String k) => _c[k]!.text.trim();
    String? opt(String k) => t(k).isEmpty ? null : t(k);
    setState(() {
      _submitting = true;
      _error = null;
      _issues = const [];
    });
    final body = <String, Object?>{
      'clinic': {
        'name': t('name'),
        'type': _type,
        'registrationNumber': ?opt('registrationNumber'),
        'email': t('clinicEmail'),
        'phone': t('clinicPhone'),
        'website': ?opt('website'),
        'description': ?opt('description'),
      },
      'address': {
        'line1': t('line1'),
        'line2': ?opt('line2'),
        'city': t('city'),
        'state': t('state'),
        'countryCode': _code,
        'postalCode': ?opt('postalCode'),
      },
      'owner': {
        'fullName': t('ownerName'),
        'email': t('ownerEmail'),
        'phone': t('ownerPhone'),
        'designation': ?opt('designation'),
      },
      'expectations': {
        'doctors': int.parse(t('doctors')),
        'staff': int.parse(t('staff')),
        'monthlyPatients': int.parse(t('patients')),
      },
    };
    try {
      final app = await ref
          .read(controlPlaneRepositoryProvider)
          .submitApplication(body);
      if (!mounted) return;
      context.go('/applications/${app['applicationId']}');
    } on ApiFailure catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = e.displayMessage;
        _issues = [for (final i in e.issues) '${i.field}: ${i.message}'];
      });
    }
  }

  Widget _field(
    String key,
    String label, {
    String? Function(String?)? validator,
    TextInputType? type,
    int max = 200,
    int lines = 1,
    double width = 300,
  }) {
    return SizedBox(
      width: width,
      child: EcTextField(
        label: label,
        controller: _c[key],
        enabled: !_submitting,
        validator: validator,
        keyboardType: type,
        maxLength: max,
        maxLines: lines,
      ),
    );
  }

  Widget _countryField(BuildContext context) {
    final countries = ref.watch(onboardableCountriesProvider);
    final strings = context.l10n;
    return SizedBox(
      width: 300,
      child: countries.when(
        loading: () => InputDecorator(
          decoration: InputDecoration(labelText: strings.country),
          child: Text(strings.applyLoadingCountries),
        ),
        error: (e, _) => InputDecorator(
          decoration: InputDecoration(
            labelText: strings.country,
            errorText: strings.applyCountriesLoadFailed,
            suffixIcon: IconButton(
              tooltip: strings.actionRetry,
              icon: const Icon(Icons.refresh),
              onPressed: () => ref.invalidate(onboardableCountriesProvider),
            ),
          ),
          child: const Text(''),
        ),
        data: (list) {
          // An empty country master (e.g. a new environment before a platform
          // admin seeds it) must not render a dropdown with nothing in it.
          if (list.isEmpty) {
            return InputDecorator(
              decoration: InputDecoration(
                labelText: strings.country,
                errorText: strings.applyNoCountries(context.ltr('EazyClinic')),
                errorMaxLines: 3,
                suffixIcon: IconButton(
                  tooltip: strings.actionRetry,
                  icon: const Icon(Icons.refresh),
                  onPressed: () => ref.invalidate(onboardableCountriesProvider),
                ),
              ),
              child: const Text(''),
            );
          }
          _country ??= list.cast<Json?>().firstWhere(
            (c) => c!['code'] == 'IN',
            orElse: () => list.isEmpty ? null : list.first,
          );
          return EcDropdown<String>(
            label: strings.country,
            items: [for (final c in list) '${c['code']}'],
            value: _country == null ? null : '${_country!['code']}',
            itemLabel: (code) =>
                '${list.firstWhere((c) => c['code'] == code)['name']}',
            validator: (v) => v == null ? strings.selectCountry : null,
            onChanged: _submitting
                ? null
                : (code) => setState(
                    () => _country = list.firstWhere((c) => c['code'] == code),
                  ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget group(String title, List<Widget> children) => Section(
      title: title,
      child: Wrap(
        spacing: EcSpacing.lg,
        runSpacing: EcSpacing.lg,
        children: children,
      ),
    );
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.applyTitle,
          subtitle: t.applySubtitle,
          actions: [
            TextButton(
              onPressed: () => context.go('/applications'),
              child: Text(t.applyMyApplications),
            ),
          ],
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_error != null) ...[
                EcInlineMessage(
                  message: _issues.isEmpty
                      ? _error!
                      : '$_error ${_issues.join(' · ')}',
                ),
                const SizedBox(height: EcSpacing.lg),
              ],
              group(t.applicationClinicSection, [
                _field(
                  'name',
                  t.applyClinicName,
                  validator: (v) => _req(v, min: 2, label: t.applyClinicName),
                  max: 120,
                ),
                SizedBox(
                  width: 300,
                  child: EcDropdown<String>(
                    label: t.applyClinicType,
                    items: _clinicTypes,
                    value: _type,
                    itemLabel: (v) => _clinicTypeLabel(t, v),
                    onChanged: _submitting
                        ? null
                        : (v) => setState(() => _type = v ?? _type),
                  ),
                ),
                _field(
                  'registrationNumber',
                  t.applyRegistrationNumber,
                  validator: _opt,
                  max: 50,
                ),
                _field(
                  'clinicEmail',
                  t.applyClinicEmail,
                  validator: _email,
                  type: TextInputType.emailAddress,
                ),
                _field(
                  'clinicPhone',
                  t.applyClinicPhone,
                  validator: _phone,
                  type: TextInputType.phone,
                ),
                _field(
                  'website',
                  t.applyWebsiteOptional,
                  validator: _url,
                  type: TextInputType.url,
                ),
                _field(
                  'description',
                  t.applyDescriptionOptional,
                  validator: _opt,
                  max: 1000,
                  lines: 3,
                  width: 620,
                ),
              ]),
              group(t.fieldAddress, [
                _field(
                  'line1',
                  t.applyAddressLine1,
                  validator: (v) => _req(v, min: 3, label: t.fieldAddress),
                  max: 120,
                ),
                _field(
                  'line2',
                  t.applyAddressLine2Optional,
                  validator: _opt,
                  max: 120,
                ),
                _field(
                  'city',
                  t.fieldCity,
                  validator: (v) => _req(v, min: 2, label: t.fieldCity),
                  max: 60,
                ),
                _countryField(context),
                _field(
                  'state',
                  '${_country?['adminAreaLabel'] ?? t.fieldState}',
                  validator: (v) => _req(
                    v,
                    min: 2,
                    label: '${_country?['adminAreaLabel'] ?? t.fieldState}',
                  ),
                  max: 60,
                ),
                _field(
                  'postalCode',
                  '${(_country?['postalCode'] as Map?)?['label'] ?? t.fieldPostalCodeShort}',
                  validator: _pin,
                  max: 10,
                ),
              ]),
              group(t.fieldOwner, [
                _field(
                  'ownerName',
                  t.fieldFullName,
                  validator: (v) => _req(v, min: 2, label: t.fieldName),
                  max: 80,
                ),
                _field(
                  'ownerEmail',
                  t.fieldEmail,
                  validator: _email,
                  type: TextInputType.emailAddress,
                ),
                _field(
                  'ownerPhone',
                  t.applyMobileNumber,
                  validator: _phone,
                  type: TextInputType.phone,
                ),
                _field(
                  'designation',
                  t.applyDesignationOptional,
                  validator: _opt,
                  max: 80,
                ),
              ]),
              group(t.applicationExpectedUsage, [
                _field(
                  'doctors',
                  t.applyNumberOfDoctors,
                  validator: _count,
                  type: TextInputType.number,
                  max: 5,
                  width: 200,
                ),
                _field(
                  'staff',
                  t.applyNumberOfStaff,
                  validator: _count,
                  type: TextInputType.number,
                  max: 5,
                  width: 200,
                ),
                _field(
                  'patients',
                  t.applicationPatientsPerMonth,
                  validator: _count,
                  type: TextInputType.number,
                  max: 7,
                  width: 200,
                ),
              ]),
              const SizedBox(height: EcSpacing.md),
              SizedBox(
                width: 260,
                child: EcPrimaryButton(
                  label: t.applySubmit,
                  isLoading: _submitting,
                  onPressed: _submit,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
