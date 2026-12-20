import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' show ApiErrorCode;
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/form_kit.dart';
import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../imports/import_flow.dart';
import '../imports/import_page.dart';
import '../shared/async_body.dart';
import '../shared/idempotency.dart';
import '../shared/paged_list.dart';
import '../shared/table_list_screen.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'app_access_section.dart';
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

/// Gender option label in the user's language.
String genderLabel(AppLocalizations t, Object? g) =>
    g == 'undisclosed' ? t.patientGenderUndisclosed : sexLabel(t, g);

String _bloodLabel(AppLocalizations t, String b) =>
    b == 'unknown' ? t.patientBloodUnknown : b;

/// Preferred contact method (`sms` ...) in the user's language.
String contactMethodLabel(AppLocalizations t, String m) => switch (m) {
  'phone' => t.fieldPhone,
  'sms' => t.patientContactSms,
  'email' => t.email,
  'whatsapp' => t.patientContactWhatsapp,
  _ => statusLabel(t, m),
};

/// How a consent was collected (in_person_signed ...).
String consentMethodLabel(AppLocalizations t, String m) => switch (m) {
  'in_person_signed' => t.patientMethodInPersonSigned,
  'in_person_verbal' => t.patientMethodInPersonVerbal,
  'digital_form' => t.patientMethodDigitalForm,
  'phone_recorded' => t.patientMethodPhoneRecorded,
  _ => statusLabel(t, m),
};

/// What a staff member saw to verify a guardian or identity.
String identityCheckLabel(AppLocalizations t, String c) => switch (c) {
  'government_id_sighted' => t.patientCheckGovernmentId,
  'birth_certificate_sighted' => t.patientCheckBirthCertificate,
  'court_order_sighted' => t.patientCheckCourtOrder,
  'other_document_sighted' => t.patientCheckOtherDocument,
  'known_patient_in_person' => t.patientCheckKnownInPerson,
  _ => statusLabel(t, c),
};

String _matchReasonLabel(AppLocalizations t, Object? r) => switch (r) {
  'name_and_birth_date' => t.patientMatchNameBirth,
  'phone_and_address' => t.patientMatchPhoneAddress,
  'phone' => t.fieldPhone,
  'email' => t.email,
  _ => statusLabel(t, r),
};

/// Rows per page of the patient directory.
const int patientsPageSize = 20;

/// Patient directory: a table of 20 patients per page, searchable by name,
/// MRN, phone, e-mail or id. Rows show masked contact details and no
/// clinical information.
class PatientsPage extends ConsumerWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final branch = ref.watch(activeBranchProvider);
    final access = ref.watch(clinicAccessProvider).asData?.value;
    final branchNames = {
      for (final b in ((access?['branches'] as List?) ?? const []))
        '${(b as Map)['branchId']}': '${b['name']}',
    };
    // The branch column only helps when patients can come from several.
    final showBranch = branch == null && branchNames.length > 1;
    return TableListScreen(
      key: ValueKey('patients-${branch ?? 'all'}'),
      title: t.navPatients,
      subtitle: t.patientsSubtitle,
      path: '/patients',
      fixedParams: {'branchId': ?branch},
      pageSize: patientsPageSize,
      noun: t.patientsNoun,
      nounOne: t.patientsNounOne,
      minTableWidth: showBranch ? 1080 : 940,
      filters: [
        TextFilter(
          t.actionSearch,
          'q',
          hint: t.patientsSearchHint,
          search: true,
          width: 360,
        ),
        ChoiceFilter(
          t.fieldStatus,
          'status',
          allLabel: t.filterAllStatuses,
          width: 180,
          options: [
            for (final s in const ['active', 'inactive', 'archived'])
              (s, statusLabel(t, s)),
          ],
        ),
        ChoiceFilter(
          t.fieldGender,
          'gender',
          width: 180,
          options: [for (final g in _genders) (g, genderLabel(t, g))],
        ),
      ],
      emptyTitle: t.patientsEmptyTitle,
      emptyMessage: t.patientsEmptyMessage,
      actions: [
        if (can(ref, ClinicPermission.patientsCreate))
          EcPrimaryButton(
            label: t.patientRegister,
            icon: Icons.person_add_alt,
            compact: true,
            onPressed: () => context.go('/clinic/patients/new'),
          ),
        const ImportButton(ImportTarget.patients),
      ],
      onRowTap: (p) => context.go('/clinic/patients/${p['patientId']}'),
      rowSemanticLabel: (p) => t.patientRowSemantics(
        '${p['fullName']}',
        '${p['mrn']}',
        statusLabel(t, p['status']),
      ),
      columns: [
        EcTableColumn(
          label: t.fieldPatient,
          flex: 3,
          cell: (p) => _PatientCell(p),
        ),
        EcTableColumn(
          // MRN is a code, the same in every language.
          label: 'MRN',
          width: 128,
          cell: (p) => EcTableText(context.ltr(orDash(p['mrn']))),
        ),
        EcTableColumn(
          label: t.patientColAgeSex,
          width: 120,
          cell: (p) => EcTableText(ageSex(p, t: t)),
        ),
        EcTableColumn(
          label: t.patientDateOfBirth,
          width: 132,
          cell: (p) => EcTableText(
            p['dateOfBirthEstimated'] == true
                ? t.patientDobEstimated
                : RegionalDisplay.shortDate(p['dateOfBirth']),
          ),
        ),
        EcTableColumn(
          label: t.fieldPhone,
          width: 136,
          cell: (p) => EcTableText(context.ltr(orDash(p['maskedPhone']))),
        ),
        if (showBranch)
          EcTableColumn(
            label: t.fieldBranch,
            flex: 2,
            cell: (p) => EcTableText(branchNames[p['branchId']] ?? '—'),
          ),
        EcTableColumn(
          label: t.patientRegistered,
          width: 124,
          cell: (p) => EcTableText(Fmt.date(p['createdAt'])),
        ),
        EcTableColumn(
          label: t.fieldStatus,
          width: 112,
          cell: (p) => statusChip(p['status']),
        ),
        EcTableColumn(
          label: '',
          width: 40,
          cell: (p) => const Icon(
            Icons.chevron_right,
            size: EcIconSizes.md,
            color: EcColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// "34 y · Female" ("~34 y" when only an age was known), for the table, in
/// the language of [t] (English when not given).
String ageSex(Map<String, Object?> p, {DateTime? now, AppLocalizations? t}) {
  final l = t ?? lookupAppLocalizations(const Locale('en'));
  final dob = DateTime.tryParse('${p['dateOfBirth'] ?? ''}');
  final sex = p['gender'] == null ? null : genderLabel(l, p['gender']);
  String? age;
  if (dob != null) {
    final today = now ?? DateTime.now();
    var years = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      years--;
    }
    age = years < 1
        ? l.patientAgeMonths(_months(dob, today))
        : p['dateOfBirthEstimated'] == true
        ? l.patientAgeYearsApprox(years)
        : l.ageYears(years);
  }
  if (age != null && sex != null) return l.patientAgeAndSex(age, sex);
  return age ?? sex ?? '—';
}

int _months(DateTime dob, DateTime today) {
  var m = (today.year - dob.year) * 12 + today.month - dob.month;
  if (today.day < dob.day) m--;
  return m < 0 ? 0 : m;
}

/// Name with initials, and the preferred name or app link underneath.
class _PatientCell extends StatelessWidget {
  const _PatientCell(this.p);

  final Map<String, Object?> p;

  @override
  Widget build(BuildContext context) {
    final name = '${p['fullName'] ?? ''}'.trim();
    final words = name.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    final initials = words.isEmpty
        ? '?'
        : words.take(2).map((w) => w[0]).join().toUpperCase();
    final preferred = '${p['preferredName'] ?? ''}'.trim();
    final linked = p['linked'] == true;
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: EcColors.infoBackground,
          child: Text(
            initials,
            style: EcTypography.buttonSmall.copyWith(color: EcColors.navy),
          ),
        ),
        const SizedBox(width: EcSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: EcTypography.bodyStrong,
              ),
              if (preferred.isNotEmpty || linked)
                Row(
                  children: [
                    if (linked) ...[
                      const Icon(
                        Icons.smartphone,
                        size: 14,
                        color: EcColors.blue,
                      ),
                      const SizedBox(width: EcSpacing.xxs),
                    ],
                    Flexible(
                      child: Text(
                        [
                          if (preferred.isNotEmpty) '"$preferred"',
                          if (linked) context.l10n.patientAppLinked,
                        ].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: EcTypography.helper,
                      ),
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

  /// ADR 117: give app access right after registering (adults with an
  /// e-mail only; the backend re-checks).
  bool _appAccess = true;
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
  String? _optionalText(String? v, int min, String label) {
    final text = (v ?? '').trim();
    return text.isEmpty || text.length >= min
        ? null
        : context.l10n.patientValidationMinChars(label, min);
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
      setState(() => _error = context.l10n.patientConsentRequired);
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
          await _afterRegistered(repo, saved);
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
          await _afterRegistered(repo, saved);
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
              ? context.l10n.patientMaybeAlreadySaved
              : failureText(e, context.l10n);
        });
      }
    }
  }

  bool get _canOfferAppAccess =>
      _f.opt('email') != null &&
      _f.opt('gName') == null &&
      can(ref, ClinicPermission.patientsLinkAccount);

  Future<void> _afterRegistered(ControlPlaneRepository repo, Json saved) async {
    if (!mounted) return;
    final id = '${saved['patientId']}';
    final give = _appAccess && _canOfferAppAccess;
    context.go('/clinic/patients/$id');
    if (give) await giveAppAccess(context, repo, id);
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
    final t = context.l10n;
    final canVerifyGuardian = can(ref, ClinicPermission.patientsLinkAccount);
    final showGuardian = _likelyMinor || _f.opt('gName') != null;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: _editing ? t.patientEditTitle : t.patientRegister,
          subtitle: _editing
              ? t.patientEditSubtitle
              : t.patientRegisterSubtitle,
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
                title: t.patientPersonalDetails,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    if (!_editing)
                      SizedBox(
                        width: 300,
                        child: EcDropdown<String>(
                          label: t.fieldBranch,
                          items: [for (final b in branches) '${b['branchId']}'],
                          value: _branch,
                          itemLabel: (id) =>
                              '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                          validator: (v) =>
                              v == null ? t.patientChooseBranch : null,
                          onChanged: (v) => setState(() => _branch = v),
                        ),
                      ),
                    TextRow(
                      label: t.fullName,
                      controller: _f['fullName'],
                      validator: (v) => (v ?? '').trim().length < 2
                          ? t.validationRequiredField(t.fieldName)
                          : null,
                      maxLength: 100,
                    ),
                    TextRow(
                      label: t.patientPreferredName,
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
                                label: Text(t.patientDateOfBirth),
                                selected: !_ageOnly,
                                onSelected: (_) =>
                                    setState(() => _ageOnly = false),
                              ),
                              ChoiceChip(
                                key: const Key('dob-age'),
                                label: Text(t.patientAgeOnly),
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
                              label: t.patientAgeInYears,
                              controller: _f['age'],
                              keyboardType: TextInputType.number,
                              helperText: t.patientAgeHelper,
                              validator: (v) {
                                final n = int.tryParse((v ?? '').trim());
                                return n == null || n < 0 || n > 125
                                    ? t.patientAgeInvalid
                                    : null;
                              },
                            )
                          else
                            EcTextField(
                              key: const Key('dob-field'),
                              label: t.patientDobFieldLabel,
                              controller: _f['dob'],
                              maxLength: 10,
                              textDirection: TextDirection.ltr,
                              // The value stays ISO; the date it means is
                              // shown in the user's language.
                              helperText: _dobPreview(),
                              validator: (v) =>
                                  DateTime.tryParse((v ?? '').trim()) == null ||
                                      (v ?? '').trim().length != 10
                                  ? t.patientDobInvalid
                                  : null,
                            ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.fieldGender,
                        items: _genders,
                        value: _gender,
                        itemLabel: (g) => genderLabel(t, g),
                        validator: (v) => v == null ? t.patientChooseOne : null,
                        onChanged: (v) => setState(() => _gender = v),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.patientBloodGroup,
                        items: _bloods,
                        itemLabel: (b) => _bloodLabel(t, b),
                        value: _blood,
                        onChanged: (v) => setState(() => _blood = v),
                      ),
                    ),
                    TextRow(
                      label: t.patientOccupation,
                      controller: _f['occupation'],
                      maxLength: 80,
                    ),
                  ],
                ),
              ),
              Section(
                title: t.patientContact,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.fieldPhone,
                      controller: _f['phone'],
                      // at least one way to reach the patient
                      validator: (v) =>
                          (v ?? '').trim().isEmpty && _f.opt('email') == null
                          ? t.patientPhoneOrEmail
                          : phoneFieldError(
                              v,
                              required: false,
                              t: context.l10n,
                            ),
                    ),
                    TextRow(
                      label: t.patientAlternatePhone,
                      controller: _f['alternatePhone'],
                      validator: (v) =>
                          phoneFieldError(v, required: false, t: context.l10n),
                    ),
                    TextRow(
                      label: t.email,
                      controller: _f['email'],
                      validator: (v) => (v ?? '').trim().isEmpty
                          ? null
                          : emailFieldError(v, t: context.l10n),
                    ),
                    TextRow(
                      label: t.patientPreferredLanguage,
                      controller: _f['language'],
                      maxLength: 5,
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.patientPreferredContact,
                        items: _contactMethods,
                        value: _method,
                        itemLabel: (m) => contactMethodLabel(t, m),
                        onChanged: (v) => setState(() => _method = v),
                      ),
                    ),
                  ],
                ),
              ),
              Section(
                title: t.patientAddressOptional,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    TextRow(
                      label: t.patientAddressLine1,
                      controller: _f['line1'],
                      validator: (v) => _optionalText(v, 3, t.patientAddress),
                      maxLength: 120,
                    ),
                    TextRow(
                      label: t.patientAddressLine2,
                      controller: _f['line2'],
                      maxLength: 120,
                    ),
                    TextRow(
                      label: t.patientCity,
                      controller: _f['city'],
                      validator: (v) => _optionalText(v, 2, t.patientCity),
                    ),
                    TextRow(
                      label: t.patientState,
                      controller: _f['state'],
                      validator: (v) => _optionalText(v, 2, t.patientState),
                    ),
                    TextRow(
                      label: t.country,
                      controller: _f['country'],
                      validator: (v) => _optionalText(v, 2, t.country),
                    ),
                    TextRow(
                      label: t.patientPostalCode,
                      controller: _f['postalCode'],
                      maxLength: 10,
                      validator: (v) => _optionalText(v, 3, t.patientPin),
                    ),
                  ],
                ),
              ),
              if (showGuardian)
                Section(
                  title: t.patientGuardianSection,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EcInlineMessage(
                        tone: EcStatusTone.info,
                        message: t.patientGuardianInfo,
                      ),
                      const SizedBox(height: EcSpacing.md),
                      Wrap(
                        spacing: EcSpacing.lg,
                        runSpacing: EcSpacing.lg,
                        children: [
                          TextRow(
                            label: t.patientGuardianName,
                            controller: _f['gName'],
                            maxLength: 100,
                          ),
                          TextRow(
                            label: t.patientRelationship,
                            controller: _f['gRelationship'],
                            maxLength: 40,
                          ),
                          TextRow(
                            label: t.patientGuardianPhone,
                            controller: _f['gPhone'],
                            validator: (v) => phoneFieldError(
                              v,
                              required: false,
                              t: context.l10n,
                            ),
                          ),
                          if (canVerifyGuardian)
                            SizedBox(
                              width: 300,
                              child: EcDropdown<String>(
                                label: t.patientDocumentSeen,
                                items: _guardianChecks,
                                value: _guardianCheck,
                                itemLabel: (c) => identityCheckLabel(t, c),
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
                  title: t.patientRestrictedNotes,
                  child: TextRow(
                    label: t.patientRestrictedNotesLabel,
                    controller: _f['notes'],
                    width: 620,
                    maxLength: 1000,
                    lines: 3,
                  ),
                ),
              if (!_editing)
                Section(
                  title: t.patientConsentSection,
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
                          label: t.patientConsentHow,
                          items: _consentMethods,
                          value: _consentMethod,
                          itemLabel: (m) => consentMethodLabel(t, m),
                          onChanged: (v) => setState(
                            () => _consentMethod = v ?? _consentMethod,
                          ),
                        ),
                      ),
                      const SizedBox(height: EcSpacing.md),
                      TextRow(
                        label: t.patientConsentReference,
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
                              ? t.patientConsentByGuardian
                              : t.patientConsentByPatient,
                        ),
                        subtitle: Text(t.patientConsentLeaveUnticked),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      if (_canOfferAppAccess)
                        CheckboxListTile(
                          key: const Key('app-access-check'),
                          contentPadding: EdgeInsets.zero,
                          value: _appAccess,
                          onChanged: (v) =>
                              setState(() => _appAccess = v ?? false),
                          title: Text(t.giveAppAccess),
                          subtitle: Text(t.patientGiveAppAccessHelp),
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
                      label: _editing ? t.actionSaveChanges : t.patientRegister,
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

  /// The typed date of birth in the user's language, once it is complete.
  String? _dobPreview() {
    final v = _f.text('dob').trim();
    return v.length == 10 && DateTime.tryParse(v) != null
        ? RegionalDisplay.shortDate(v)
        : null;
  }

  String _consentText() {
    final catalog = ref.watch(consentCatalogProvider).asData?.value;
    final purposes = ((catalog?['purposes'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    for (final p in purposes) {
      if (p['type'] == 'data_processing') return '${p['text']}';
    }
    return context.l10n.patientConsentDefaultText;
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
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.patientDuplicateTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.patientDuplicateInfo,
              ),
              const SizedBox(height: EcSpacing.md),
              for (final m in widget.matches)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${m['fullName']} · ${context.ltr(m['mrn'])}'),
                  subtitle: Text(
                    t.patientDuplicateMatch(
                      birthLabel(t, m),
                      context.ltr(m['maskedPhone']),
                      '${m['level']}',
                      ((m['reasons'] as List?) ?? const [])
                          .map((r) => _matchReasonLabel(t, r))
                          .join(t.listSeparator),
                    ),
                  ),
                ),
              const SizedBox(height: EcSpacing.md),
              EcTextField(
                label: t.patientDuplicateWhy,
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
          child: Text(t.patientGoBack),
        ),
        EcPrimaryButton(
          label: t.patientDifferentPerson,
          compact: true,
          onPressed: () {
            final text = _reason.text.trim();
            if (text.length >= 5) Navigator.of(context).pop(text);
          },
        ),
      ],
    );
  }
}
