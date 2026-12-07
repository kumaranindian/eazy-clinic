import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' show ApiErrorCode;
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:validation/validation.dart';

import '../clinic_admin/form_kit.dart';
import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/idempotency.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'patient_providers.dart';

const List<String> _genders = ['male', 'female', 'other', 'undisclosed'];
const List<String> _bloods = [
  'A+',
  'A-',
  'B+',
  'B-',
  'AB+',
  'AB-',
  'O+',
  'O-',
  'unknown',
];
const List<String> _contactMethods = ['phone', 'sms', 'email', 'whatsapp'];
const List<String> _consentMethods = [
  'in_person_signed',
  'in_person_verbal',
  'digital_form',
  'phone_recorded',
];
const List<String> _guardianChecks = [
  'government_id_sighted',
  'birth_certificate_sighted',
  'court_order_sighted',
  'other_document_sighted',
];

/// Patient directory: search by name, MRN, phone, e-mail or id. Rows show
/// masked contact details and no clinical information.
class PatientsPage extends ConsumerWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    return ListScreen(
      title: 'Patients',
      subtitle:
          'Search by name, MRN, phone, e-mail or patient ID. Contact details are masked.',
      path: '/patients',
      searchHint: 'Search patients',
      statusOptions: const ['active', 'inactive', 'archived'],
      extraDropdown: ('Gender', 'gender', _genders),
      extraParams: {'branchId': ?branch},
      emptyTitle: 'No patients found',
      emptyMessage: 'Register a patient, or change the search and filters.',
      actions: [
        if (can(ref, ClinicPermission.patientsCreate))
          EcPrimaryButton(
            label: 'Register patient',
            icon: Icons.person_add_alt,
            compact: true,
            onPressed: () => context.go('/clinic/patients/new'),
          ),
      ],
      rowBuilder: (context, p) => RowCard(
        title: '${p['fullName']}',
        subtitle:
            '${p['mrn']} · ${birthLabel(p)} · ${p['maskedPhone']}${p['linked'] == true ? ' · App linked' : ''}',
        status: p['status'],
        onTap: () => context.go('/clinic/patients/${p['patientId']}'),
      ),
    );
  }
}

/// Registers a new patient or edits demographics. Registration needs the
/// patient's own consent (or a verified guardian's for a minor), and shows
/// possible duplicates for review before saving.
class PatientFormPage extends ConsumerStatefulWidget {
  const PatientFormPage({this.patientId, super.key});

  final String? patientId;

  @override
  ConsumerState<PatientFormPage> createState() => _PatientFormState();
}

class _PatientFormState extends ConsumerState<PatientFormPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields([
    'fullName',
    'preferredName',
    'dob',
    'age',
    'phone',
    'alternatePhone',
    'email',
    'language',
    'occupation',
    'notes',
    'line1',
    'line2',
    'city',
    'state',
    'country',
    'postalCode',
    'gName',
    'gRelationship',
    'gPhone',
    'evidence',
  ]);
  String? _branch;
  String? _gender;
  String? _blood;
  String? _method;
  String? _guardianCheck;
  String _consentMethod = _consentMethods.first;
  bool _consent = false;
  bool _loaded = false;
  bool _saving = false;
  String? _error;

  /// True when only an age is known (walk-ins); the backend stores an
  /// estimated date of birth flagged as estimated.
  bool _ageOnly = false;

  /// Age shown when an estimated record was opened for editing; unchanged,
  /// it is not sent (re-estimating would shift the stored date).
  String? _initialAge;

  /// One key per registration attempt, re-sent on retry: a retry after a
  /// timeout returns the patient already created instead of a second one.
  String _submitKey = newIdempotencyKey();

  bool get _editing => widget.patientId != null;

  @override
  void initState() {
    super.initState();
    _loaded = !_editing;
    if (!_editing) _f.set('country', RegionalDisplay.countryName);
    _f['dob'].addListener(() => setState(() {}));
    _f['age'].addListener(() => setState(() {}));
    // phone becomes optional once an e-mail is given
    _f['email'].addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _f.dispose();
    super.dispose();
  }

  void _fill(Json p) {
    final a = (p['address'] as Map<String, Object?>?) ?? const {};
    final g = (p['guardian'] as Map<String, Object?>?) ?? const {};
    _f
      ..set('fullName', p['fullName'])
      ..set('preferredName', p['preferredName'])
      ..set('dob', p['dateOfBirth'])
      ..set('phone', p['phone'])
      ..set('alternatePhone', p['alternatePhone'])
      ..set('email', p['email'])
      ..set('language', p['preferredLanguage'])
      ..set('occupation', p['occupation'])
      ..set('notes', p['restrictedNotes'])
      ..set('line1', a['line1'])
      ..set('line2', a['line2'])
      ..set('city', a['city'])
      ..set('state', a['state'])
      ..set('country', a['country'])
      ..set('postalCode', a['postalCode'])
      ..set('gName', g['name'])
      ..set('gRelationship', g['relationship'])
      ..set('gPhone', g['phone']);
    if (p['dateOfBirthEstimated'] == true) {
      final dob = DateTime.tryParse('${p['dateOfBirth']}');
      _ageOnly = true;
      _initialAge = dob == null ? null : '${_ageOn(dob)}';
      _f.set('age', _initialAge);
    }
    _gender = p['gender'] as String?;
    _blood = p['bloodGroup'] as String?;
    _method = p['preferredContactMethod'] as String?;
    _loaded = true;
  }

  /// A hint to show the guardian section; the backend decides with the
  /// clinic's own minor-age setting.
  bool get _likelyMinor {
    if (_ageOnly) {
      final age = int.tryParse(_f.text('age'));
      return age != null && age < 18;
    }
    final d = DateTime.tryParse(_f.text('dob'));
    return d != null && _ageOn(d) < 18;
  }

  /// Empty is fine (the address is optional); a value must be long enough.
  static String? _optionalText(String? v, int min, String label) {
    final t = (v ?? '').trim();
    return t.isEmpty || t.length >= min
        ? null
        : '$label must be at least $min characters.';
  }

  static int _ageOn(DateTime d) {
    final now = DateTime.now();
    var age = now.year - d.year;
    if (now.month < d.month || (now.month == d.month && now.day < d.day)) age--;
    return age;
  }

  /// Date of birth, or the age when only that is known. When editing an
  /// estimated record whose age was not changed, nothing is sent.
  Map<String, Object?> _birth() {
    if (!_ageOnly) return {'dateOfBirth': _f.text('dob')};
    if (_editing && _f.text('age') == _initialAge) return const {};
    return {'ageYears': int.parse(_f.text('age'))};
  }

  /// The address parts that were filled in, or null for "not provided".
  Map<String, Object?>? _address() {
    final parts = {
      'line1': ?_f.opt('line1'),
      'line2': ?_f.opt('line2'),
      'city': ?_f.opt('city'),
      'state': ?_f.opt('state'),
      'postalCode': ?_f.opt('postalCode'),
    };
    if (parts.isEmpty) return null;
    return {...parts, 'country': ?_f.opt('country')};
  }

  Map<String, Object?> _demographics() => {
    'fullName': _f.text('fullName'),
    'preferredName': ?_f.opt('preferredName'),
    ..._birth(),
    'gender': _gender,
    'bloodGroup': ?_blood,
    'phone': ?_f.opt('phone'),
    'alternatePhone': ?_f.opt('alternatePhone'),
    'email': ?_f.opt('email'),
    'preferredLanguage': ?_f.opt('language'),
    'preferredContactMethod': ?_method,
    'occupation': ?_f.opt('occupation'),
    'restrictedNotes': ?_f.opt('notes'),
    'address': ?_address(),
    if (_f.opt('gName') != null)
      'guardian': {
        'name': _f.text('gName'),
        'relationship': _f.text('gRelationship'),
        'phone': _f.text('gPhone'),
        'verificationMethod': ?_guardianCheck,
      },
  };

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    if (!_editing && !_consent) {
      setState(
        () => _error =
            'Registration needs the patient\'s consent. Ask them and tick the box only if they agree.',
      );
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final repo = ref.read(controlPlaneRepositoryProvider);
    try {
      if (_editing) {
        await repo.sendMap(
          'PATCH',
          '/patients/${widget.patientId}',
          _demographics(),
        );
        ref.invalidate(patientDetailProvider(widget.patientId!));
        if (mounted) context.go('/clinic/patients/${widget.patientId}');
        return;
      }
      // The backend applies the same duplicate rules again on registration;
      // if it still finds unreviewed matches (e.g. one registered meanwhile)
      // the review dialog is shown once more.
      // The last attempt got no answer (timeout / connection lost); it may
      // have been saved. Resend exactly the same request with the same key:
      // the backend answers with the patient it created, if it did.
      final unconfirmed = _unconfirmed;
      if (unconfirmed != null) {
        if (_sameForm(unconfirmed)) {
          final saved = await _send(repo, unconfirmed);
          ref.invalidate(pagedListProvider);
          if (mounted) context.go('/clinic/patients/${saved['patientId']}');
          return;
        }
        // edited since: a new registration attempt
        _unconfirmed = null;
        _submitKey = newIdempotencyKey();
      }
      Map<String, Object?>? review;
      for (var attempt = 0; attempt < 2; attempt++) {
        if (review == null) {
          final outcome = await _duplicateReview(repo);
          if (outcome == _Review.cancelled) {
            if (mounted) setState(() => _saving = false);
            return;
          }
          review = outcome is Map<String, Object?> ? outcome : null;
        }
        try {
          final saved = await _register(repo, review);
          ref.invalidate(pagedListProvider);
          if (mounted) context.go('/clinic/patients/${saved['patientId']}');
          return;
        } on ApiFailure catch (e) {
          final dupes = e.issues.any(
            (i) => i.code == 'duplicate_review_required',
          );
          if (!dupes || attempt == 1) rethrow;
          review = null;
        }
      }
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error =
              e.code == ApiErrorCode.conflict &&
                  e.message.contains('Idempotency-Key')
              // the form changed after a registration that did go through
              ? 'This registration may already have been saved. Check the '
                    'patient list before registering again.'
              : failureText(e);
        });
      }
    }
  }

  /// Runs the duplicate check. Returns the review to send, null when there
  /// is nothing to review, or [_Review.cancelled].
  Future<Object?> _duplicateReview(ControlPlaneRepository repo) async {
    final birth = _birth();
    final check = await repo.sendMap('POST', '/patients/duplicate-check', {
      'fullName': _f.text('fullName'),
      ...birth,
      'phone': ?_f.opt('phone'),
      'email': ?_f.opt('email'),
      'address': ?_address(),
    });
    final matches = ((check['matches'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    if (check['requiresReview'] != true) return null;
    if (!mounted) return _Review.cancelled;
    final reason = await _reviewDuplicates(matches);
    if (reason == null) return _Review.cancelled;
    return <String, Object?>{
      'decision': 'confirmed_distinct',
      'reason': reason,
      'reviewedPatientIds': [
        for (final m in matches)
          if (m['level'] != 'low') m['patientId'],
      ],
    };
  }

  /// Body of a registration whose answer never arrived, or null.
  Map<String, Object?>? _unconfirmed;

  Map<String, Object?> _registrationBody(Map<String, Object?>? review) {
    final minor = _f.opt('gName') != null;
    return {
      'branchId': _branch,
      ..._demographics(),
      'consent': {
        'granted': true,
        'textVersion': '1.0',
        'collectionMethod': _consentMethod,
        'evidenceRef': ?_f.opt('evidence'),
        if (minor) 'grantedBy': {'type': 'guardian'},
      },
      'duplicateReview': ?review,
    };
  }

  /// Whether the form still says what [body] said (review aside).
  bool _sameForm(Map<String, Object?> body) {
    String canon(Map<String, Object?> b) =>
        jsonEncode({...b}..remove('duplicateReview'));
    return canon(_registrationBody(null)) == canon(body);
  }

  Future<Json> _register(
    ControlPlaneRepository repo,
    Map<String, Object?>? review,
  ) => _send(repo, _registrationBody(review));

  Future<Json> _send(
    ControlPlaneRepository repo,
    Map<String, Object?> body,
  ) async {
    try {
      final saved = await repo.sendMap('POST', '/patients', body, {
        'Idempotency-Key': _submitKey,
      });
      _unconfirmed = null;
      return saved;
    } on ApiFailure catch (e) {
      _unconfirmed = e.isNetwork ? body : null;
      rethrow;
    }
  }

  /// Shows possible duplicates; returns the staff member's reason for
  /// continuing, or null to stop. Nothing is merged either way.
  Future<String?> _reviewDuplicates(List<Map<String, Object?>> matches) =>
      showDialog<String>(
        context: context,
        builder: (context) => _DuplicateDialog(matches),
      );

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return AsyncBody(
        value: ref.watch(patientDetailProvider(widget.patientId!)),
        onRetry: () => ref.invalidate(patientDetailProvider(widget.patientId!)),
        builder: (p) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(p));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final branches =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const [];
    final canVerifyGuardian = can(ref, ClinicPermission.patientsLinkAccount);
    final showGuardian = _likelyMinor || _f.opt('gName') != null;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: _editing ? 'Edit patient' : 'Register patient',
          subtitle: _editing
              ? 'Identity, MRN and branch cannot be changed here.'
              : 'The clinic ID and MRN are assigned automatically.',
        ),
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
                title: 'Personal details',
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    if (!_editing)
                      SizedBox(
                        width: 300,
                        child: EcDropdown<String>(
                          label: 'Branch',
                          items: [for (final b in branches) '${b['branchId']}'],
                          value: _branch,
                          itemLabel: (id) =>
                              '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                          validator: (v) =>
                              v == null ? 'Choose a branch.' : null,
                          onChanged: (v) => setState(() => _branch = v),
                        ),
                      ),
                    TextRow(
                      label: 'Full name',
                      controller: _f['fullName'],
                      validator: (v) => requiredText(v, min: 2, label: 'Name'),
                      maxLength: 100,
                    ),
                    TextRow(
                      label: 'Preferred name',
                      controller: _f['preferredName'],
                      maxLength: 60,
                    ),
                    SizedBox(
                      width: 300,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: EcSpacing.sm,
                            children: [
                              ChoiceChip(
                                key: const Key('dob-exact'),
                                label: const Text('Date of birth'),
                                selected: !_ageOnly,
                                onSelected: (_) =>
                                    setState(() => _ageOnly = false),
                              ),
                              ChoiceChip(
                                key: const Key('dob-age'),
                                label: const Text('Age only'),
                                selected: _ageOnly,
                                onSelected: (_) =>
                                    setState(() => _ageOnly = true),
                              ),
                            ],
                          ),
                          const SizedBox(height: EcSpacing.sm),
                          if (_ageOnly)
                            EcTextField(
                              key: const Key('age-field'),
                              label: 'Age in years',
                              controller: _f['age'],
                              keyboardType: TextInputType.number,
                              helperText:
                                  'Saved as an estimated date of birth.',
                              validator: (v) {
                                final n = int.tryParse((v ?? '').trim());
                                return n == null || n < 0 || n > 125
                                    ? 'Enter the age in whole years (0-125).'
                                    : null;
                              },
                            )
                          else
                            EcTextField(
                              key: const Key('dob-field'),
                              label: 'Date of birth (YYYY-MM-DD)',
                              controller: _f['dob'],
                              maxLength: 10,
                              validator: (v) =>
                                  DateTime.tryParse((v ?? '').trim()) == null ||
                                      (v ?? '').trim().length != 10
                                  ? 'Use the format YYYY-MM-DD, or choose '
                                        '"Age only".'
                                  : null,
                            ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: 'Gender',
                        items: _genders,
                        value: _gender,
                        itemLabel: Fmt.humanize,
                        validator: (v) => v == null ? 'Choose one.' : null,
                        onChanged: (v) => setState(() => _gender = v),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: 'Blood group',
                        items: _bloods,
                        value: _blood,
                        onChanged: (v) => setState(() => _blood = v),
                      ),
                    ),
                    TextRow(
                      label: 'Occupation',
                      controller: _f['occupation'],
                      maxLength: 80,
                    ),
                  ],
                ),
              ),
              Section(
                title: 'Contact',
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: 'Phone',
                      controller: _f['phone'],
                      // at least one way to reach the patient
                      validator: (v) =>
                          (v ?? '').trim().isEmpty && _f.opt('email') == null
                          ? 'Enter a phone number or an email address.'
                          : phoneFieldError(v, required: false),
                    ),
                    TextRow(
                      label: 'Alternate phone',
                      controller: _f['alternatePhone'],
                      validator: (v) => phoneFieldError(v, required: false),
                    ),
                    TextRow(
                      label: 'Email',
                      controller: _f['email'],
                      validator: (v) => (v ?? '').trim().isEmpty
                          ? null
                          : Validators.email(v)?.message,
                    ),
                    TextRow(
                      label: 'Preferred language (e.g. en, hi)',
                      controller: _f['language'],
                      maxLength: 5,
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: 'Preferred contact method',
                        items: _contactMethods,
                        value: _method,
                        itemLabel: Fmt.humanize,
                        onChanged: (v) => setState(() => _method = v),
                      ),
                    ),
                  ],
                ),
              ),
              Section(
                title: 'Address (optional)',
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: 'Address line 1',
                      controller: _f['line1'],
                      validator: (v) => _optionalText(v, 3, 'Address'),
                      maxLength: 120,
                    ),
                    TextRow(
                      label: 'Address line 2',
                      controller: _f['line2'],
                      maxLength: 120,
                    ),
                    TextRow(
                      label: 'City',
                      controller: _f['city'],
                      validator: (v) => _optionalText(v, 2, 'City'),
                    ),
                    TextRow(
                      label: 'State',
                      controller: _f['state'],
                      validator: (v) => _optionalText(v, 2, 'State'),
                    ),
                    TextRow(
                      label: 'Country',
                      controller: _f['country'],
                      validator: (v) => _optionalText(v, 2, 'Country'),
                    ),
                    TextRow(
                      label: 'PIN / postal code',
                      controller: _f['postalCode'],
                      maxLength: 10,
                      validator: (v) => _optionalText(v, 3, 'PIN'),
                    ),
                  ],
                ),
              ),
              if (showGuardian)
                Section(
                  title: 'Guardian (for a minor)',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EcInlineMessage(
                        tone: EcStatusTone.info,
                        message:
                            'A minor needs a guardian. Verification is your attestation after seeing a document; a relationship label alone proves nothing.',
                      ),
                      const SizedBox(height: EcSpacing.md),
                      Wrap(
                        spacing: EcSpacing.lg,
                        runSpacing: EcSpacing.lg,
                        children: [
                          TextRow(
                            label: 'Guardian name',
                            controller: _f['gName'],
                            maxLength: 100,
                          ),
                          TextRow(
                            label: 'Relationship',
                            controller: _f['gRelationship'],
                            maxLength: 40,
                          ),
                          TextRow(
                            label: 'Guardian phone',
                            controller: _f['gPhone'],
                            validator: (v) =>
                                phoneFieldError(v, required: false),
                          ),
                          if (canVerifyGuardian)
                            SizedBox(
                              width: 300,
                              child: EcDropdown<String>(
                                label: 'Document seen',
                                items: _guardianChecks,
                                value: _guardianCheck,
                                itemLabel: Fmt.humanize,
                                onChanged: (v) =>
                                    setState(() => _guardianCheck = v),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              if (can(ref, ClinicPermission.historyView))
                Section(
                  title: 'Restricted notes',
                  child: TextRow(
                    label: 'Notes visible to clinical staff only',
                    controller: _f['notes'],
                    width: 620,
                    maxLength: 1000,
                    lines: 3,
                  ),
                ),
              if (!_editing)
                Section(
                  title: 'Consent',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _consentText(),
                        key: const Key('consent-text'),
                        style: EcTypography.body,
                      ),
                      const SizedBox(height: EcSpacing.md),
                      SizedBox(
                        width: 300,
                        child: EcDropdown<String>(
                          label: 'How was it given?',
                          items: _consentMethods,
                          value: _consentMethod,
                          itemLabel: Fmt.humanize,
                          onChanged: (v) => setState(
                            () => _consentMethod = v ?? _consentMethod,
                          ),
                        ),
                      ),
                      const SizedBox(height: EcSpacing.md),
                      TextRow(
                        label: 'Form / reference number (optional)',
                        controller: _f['evidence'],
                        maxLength: 120,
                      ),
                      CheckboxListTile(
                        key: const Key('consent-check'),
                        contentPadding: EdgeInsets.zero,
                        value: _consent,
                        onChanged: (v) => setState(() => _consent = v ?? false),
                        title: Text(
                          showGuardian && _f.opt('gName') != null
                              ? 'The verified guardian has given this consent'
                              : 'The patient has given this consent',
                        ),
                        subtitle: const Text(
                          'Leave unticked unless they clearly agreed.',
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: EcSpacing.md),
              Row(
                children: [
                  SizedBox(
                    width: 220,
                    child: EcPrimaryButton(
                      label: _editing ? 'Save changes' : 'Register patient',
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(width: EcSpacing.md),
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () => context.go(
                            _editing
                                ? '/clinic/patients/${widget.patientId}'
                                : '/clinic/patients',
                          ),
                    child: const Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _consentText() {
    final catalog = ref.watch(consentCatalogProvider).asData?.value;
    final purposes = ((catalog?['purposes'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    for (final p in purposes) {
      if (p['type'] == 'data_processing') return '${p['text']}';
    }
    return 'I agree that this clinic may collect, store and use my personal and medical information to provide my care.';
  }
}

/// The staff member closed the duplicate review without continuing.
enum _Review { cancelled }

class _DuplicateDialog extends StatefulWidget {
  const _DuplicateDialog(this.matches);

  final List<Map<String, Object?>> matches;

  @override
  State<_DuplicateDialog> createState() => _DuplicateDialogState();
}

class _DuplicateDialogState extends State<_DuplicateDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Possible duplicate patients'),
    content: SizedBox(
      width: 480,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EcInlineMessage(
              tone: EcStatusTone.warning,
              message:
                  'Records are never merged automatically. Check these people; if this is a different person, say why and continue.',
            ),
            const SizedBox(height: EcSpacing.md),
            for (final m in widget.matches)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${m['fullName']} · ${m['mrn']}'),
                subtitle: Text(
                  '${birthLabel(m)} · ${m['maskedPhone']} · ${Fmt.humanize(m['level'])} match (${((m['reasons'] as List?) ?? const []).map(Fmt.humanize).join(', ')})',
                ),
              ),
            const SizedBox(height: EcSpacing.md),
            EcTextField(
              label: 'Why is this a different person?',
              controller: _reason,
              maxLength: 300,
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Go back'),
      ),
      EcPrimaryButton(
        label: 'Different person, continue',
        compact: true,
        onPressed: () {
          final text = _reason.text.trim();
          if (text.length >= 5) Navigator.of(context).pop(text);
        },
      ),
    ],
  );
}
