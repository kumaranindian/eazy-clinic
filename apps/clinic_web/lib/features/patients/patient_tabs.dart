import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart' show failureText;
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'app_access_section.dart';
import 'dialogs.dart';
import 'patient_providers.dart';
import 'patients_pages.dart' show consentMethodLabel, identityCheckLabel;

const _sources = [
  'patient_reported',
  'caregiver_reported',
  'clinic_recorded',
  'imported',
];

/// Label of a record option (category, severity, source ...) in the user's
/// language; unknown values fall back to [statusLabel].
String recordOptionLabel(AppLocalizations t, Object? v) => switch (v) {
  'condition' => t.patientOptCondition,
  'chronic_condition' => t.patientOptChronicCondition,
  'previous_illness' => t.patientOptPreviousIllness,
  'surgery' => t.patientOptSurgery,
  'hospitalization' => t.patientOptHospitalization,
  'family_history' => t.patientOptFamilyHistory,
  'immunization' => t.patientOptImmunization,
  'lifestyle' => t.patientOptLifestyle,
  'entered_in_error' => t.patientOptEnteredInError,
  'drug' => t.patientOptDrug,
  'food' => t.patientOptFood,
  'environmental' => t.patientOptEnvironmental,
  'insect' => t.patientOptInsect,
  'latex' => t.patientOptLatex,
  'other' => t.patientOptOther,
  'mild' => t.patientOptMild,
  'moderate' => t.patientOptModerate,
  'severe' => t.patientOptSevere,
  'unknown' => t.patientOptUnknown,
  'current' => t.patientOptCurrent,
  'discontinued' => t.patientOptDiscontinued,
  'medical' => t.patientOptMedical,
  'allergy' => t.patientOptAllergy,
  'special_assistance' => t.patientOptSpecialAssistance,
  'communication' => t.patientOptCommunication,
  'administrative' => t.patientOptAdministrative,
  'info' => t.patientOptInfo,
  'warning' => t.patientOptWarning,
  'critical' => t.patientOptCritical,
  'patient_reported' => t.patientOptPatientReported,
  'caregiver_reported' => t.patientOptCaregiverReported,
  'clinic_recorded' => t.patientOptClinicRecorded,
  'imported' => t.patientOptImported,
  'previous_report' => t.patientOptPreviousReport,
  'lab_report' => t.patientOptLabReport,
  'scanned_record' => t.patientOptScannedRecord,
  'referral' => t.patientOptReferral,
  'patient_prescription' => t.patientOptPatientPrescription,
  'patient_provided' => t.patientOptPatientProvided,
  'external_clinic' => t.patientOptExternalClinic,
  'clinic_scanned' => t.patientOptClinicScanned,
  'normal' => t.patientOptNormal,
  'restricted' => t.patientRestricted,
  _ => statusLabel(t, v),
};

String _optLabel(AppLocalizations t, String v) => recordOptionLabel(t, v);

/// Consent purpose (`data_processing` ...) in the user's language.
String consentTypeLabel(AppLocalizations t, Object? type) => switch (type) {
  'data_processing' => t.patientConsentDataProcessing,
  'communication_sms' => t.patientConsentCommSms,
  'communication_email' => t.patientConsentCommEmail,
  'communication_whatsapp' => t.patientConsentCommWhatsapp,
  'family_access' => t.patientConsentFamilyAccess,
  'record_sharing' => t.patientConsentRecordSharing,
  'document_processing' => t.patientConsentDocumentProcessing,
  'account_linking' => t.patientConsentAccountLinking,
  'other' => t.patientOptOther,
  _ => statusLabel(t, type),
};

String _grantorLabel(AppLocalizations t, Object? type) => switch (type) {
  'patient' => t.patientGrantorPatient,
  'guardian' => t.patientGrantorGuardian,
  _ => statusLabel(t, type),
};

/// Source and verification, always visible so patient-reported information is
/// never mistaken for clinician-verified information.
Widget provenance(BuildContext context, Map<String, Object?> r) {
  final t = context.l10n;
  return Wrap(
    spacing: EcSpacing.xs,
    children: [
      EcStatusChip(
        label: t.patientSourceLabel(recordOptionLabel(t, r['source'])),
        tone: EcStatusTone.info,
      ),
      EcStatusChip(
        label: r['verificationStatus'] == 'verified'
            ? t.patientVerifiedByClinician
            : t.statusUnverified,
        tone: r['verificationStatus'] == 'verified'
            ? EcStatusTone.success
            : EcStatusTone.warning,
      ),
    ],
  );
}

/// The texts of a [RecordTab] for one kind of record, in the user's language.
class RecordTexts {
  const RecordTexts({
    required this.add,
    required this.update,
    required this.added,
    required this.none,
  });

  /// "Add allergy" (button and dialog title).
  final String add;

  /// "Update allergy" (dialog title).
  final String update;

  /// "Allergy added."
  final String added;

  /// "No allergy has been recorded. ..."
  final String none;
}

/// List + add + edit for one kind of clinic-recorded information.
class RecordTab extends ConsumerWidget {
  const RecordTab({
    required this.patientId,
    required this.segment,
    required this.texts,
    required this.fields,
    required this.manage,
    required this.title,
    required this.subtitle,
    this.extraNote,
    this.filterParam,
    this.filterOptions = const [],
    super.key,
  });

  final String patientId;

  /// `medical-history`, `allergies`, `medications` or `alerts`.
  final String segment;
  final RecordTexts texts;
  final List<FieldSpec> fields;
  final String manage;
  final String Function(Map<String, Object?>) title;
  final String Function(Map<String, Object?>) subtitle;
  final String? extraNote;
  final String? filterParam;
  final List<String> filterOptions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final path = '/patients/$patientId/$segment';
    final query = ListQuery(path);
    final state = ref.watch(pagedListProvider(query));
    final canManage = can(ref, manage);
    final isDoctor =
        ref.watch(clinicAccessProvider).asData?.value['role'] == 'doctor';
    final repo = ref.read(controlPlaneRepositoryProvider);
    void reload() {
      ref.invalidate(pagedListProvider(query));
      ref.invalidate(patientDetailProvider(patientId));
    }

    Future<void> add() async {
      final r = await showRecordDialog(
        context,
        title: texts.add,
        fields: [
          ...fields,
          FieldSpec(
            'source',
            t.patientRecordWhereFrom,
            kind: FieldKind.choice,
            options: _sources,
            optionLabel: _optLabel,
          ),
        ],
        note: extraNote,
      );
      if (r == null || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.sendMap('POST', path, r),
        success: texts.added,
        after: reload,
      );
    }

    Future<void> edit(Map<String, Object?> item, String id) async {
      final r = await showRecordDialog(
        context,
        title: texts.update,
        fields: fields,
        initial: item,
        note: t.patientRecordUpdateNote,
      );
      if (r == null || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.sendMap('PATCH', '$path/$id', {
          for (final e in r.entries)
            if (fields.firstWhere((f) => f.key == e.key).editable)
              e.key: e.value,
        }),
        success: t.patientUpdated,
        after: reload,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        _Toolbar(
          text: subtitle({}),
          action: canManage
              ? EcPrimaryButton(
                  label: texts.add,
                  icon: Icons.add,
                  compact: true,
                  onPressed: add,
                )
              : null,
        ),
        const SizedBox(height: EcSpacing.md),
        if (state.loading)
          const EcLoadingIndicator()
        else if (state.error != null)
          EcErrorState(
            title: t.patientRecordLoadError,
            message: state.error!.displayMessage,
            onRetry: () => ref.invalidate(pagedListProvider(query)),
          )
        else if (state.items.isEmpty)
          EcEmptyState(title: t.patientNothingRecorded, message: texts.none)
        else
          for (final item in state.items)
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.sm),
              child: EcCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title(item),
                            style: EcTypography.bodyStrong,
                          ),
                        ),
                        if (item['status'] != null) statusChip(item['status']),
                      ],
                    ),
                    Text(subtitle(item), style: EcTypography.bodySecondary),
                    const SizedBox(height: EcSpacing.xs),
                    provenance(context, item),
                    if (canManage)
                      Row(
                        children: [
                          TextButton(
                            onPressed: () =>
                                edit(item, '${item[_idKey(segment)]}'),
                            child: Text(t.actionEdit),
                          ),
                          if (isDoctor &&
                              item['verificationStatus'] != 'verified')
                            TextButton(
                              onPressed: () => runAction(
                                context,
                                action: () => repo.sendMap(
                                  'PATCH',
                                  '$path/${item[_idKey(segment)]}',
                                  {'verify': true},
                                ),
                                success: t.patientMarkedVerified,
                                after: reload,
                              ),
                              child: Text(t.patientMarkVerified),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
        if (state.hasMore)
          Center(
            child: EcSecondaryButton(
              label: context.l10n.actionLoadMore,
              compact: true,
              onPressed: () =>
                  ref.read(pagedListProvider(query).notifier).loadMore(),
            ),
          ),
      ],
    );
  }

  static String _idKey(String segment) => switch (segment) {
    'medical-history' => 'entryId',
    'allergies' => 'allergyId',
    'medications' => 'medicationId',
    _ => 'alertId',
  };
}

class HistoryTab extends StatelessWidget {
  const HistoryTab({required this.patientId, super.key});
  final String patientId;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Consumer(
      builder: (context, ref, _) => RecordTab(
        patientId: patientId,
        segment: 'medical-history',
        texts: RecordTexts(
          add: t.patientHistoryAdd,
          update: t.patientHistoryUpdate,
          added: t.patientHistoryAdded,
          none: t.patientHistoryNone,
        ),
        manage: ClinicPermission.historyManage,
        fields: [
          FieldSpec(
            'category',
            t.patientFieldCategory,
            kind: FieldKind.choice,
            required: true,
            editable: false,
            optionLabel: _optLabel,
            options: const [
              'condition',
              'chronic_condition',
              'previous_illness',
              'surgery',
              'hospitalization',
              'family_history',
              'immunization',
              'lifestyle',
            ],
          ),
          FieldSpec('title', t.patientFieldConditionProcedure, required: true),
          FieldSpec(
            'status',
            t.fieldStatus,
            kind: FieldKind.choice,
            optionLabel: _optLabel,
            options: const [
              'active',
              'resolved',
              'inactive',
              'entered_in_error',
            ],
          ),
          FieldSpec('relative', t.patientFieldRelative),
          FieldSpec('onsetDate', t.patientFieldOnsetDate, kind: FieldKind.date),
          FieldSpec(
            'resolvedDate',
            t.patientFieldResolvedDate,
            kind: FieldKind.date,
          ),
          FieldSpec('eventDate', t.patientFieldEventDate, kind: FieldKind.date),
          FieldSpec('provider', t.patientFieldProvider),
          FieldSpec(
            'notes',
            t.fieldNotes,
            kind: FieldKind.multiline,
            maxLength: 1000,
          ),
        ],
        title: (r) => '${r['title']}',
        subtitle: (r) {
          if (r.isEmpty) return t.patientHistoryIntro;
          final category = recordOptionLabel(t, r['category']);
          final text = r['relative'] == null
              ? category
              : t.patientHistoryRelative(category, '${r['relative']}');
          return r['onsetDate'] == null
              ? text
              : t.patientHistorySince(
                  text,
                  RegionalDisplay.shortDate(r['onsetDate']),
                );
        },
      ),
    );
  }
}

class AllergiesTab extends StatelessWidget {
  const AllergiesTab({required this.patientId, super.key});
  final String patientId;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return RecordTab(
      patientId: patientId,
      segment: 'allergies',
      texts: RecordTexts(
        add: t.patientAllergyAdd,
        update: t.patientAllergyUpdate,
        added: t.patientAllergyAdded,
        none: t.patientAllergyNone,
      ),
      manage: ClinicPermission.allergiesManage,
      extraNote: t.patientAllergyNote,
      fields: [
        FieldSpec('allergen', t.patientFieldAllergen, required: true),
        FieldSpec(
          'category',
          t.patientFieldCategory,
          kind: FieldKind.choice,
          required: true,
          optionLabel: _optLabel,
          options: const [
            'drug',
            'food',
            'environmental',
            'insect',
            'latex',
            'other',
          ],
        ),
        FieldSpec('reaction', t.patientFieldReaction),
        FieldSpec(
          'severity',
          t.patientFieldSeverity,
          kind: FieldKind.choice,
          optionLabel: _optLabel,
          options: const ['mild', 'moderate', 'severe', 'unknown'],
        ),
        FieldSpec('onsetDate', t.patientFieldOnsetDate, kind: FieldKind.date),
        FieldSpec(
          'status',
          t.fieldStatus,
          kind: FieldKind.choice,
          optionLabel: _optLabel,
          options: const ['active', 'inactive', 'unverified'],
        ),
        FieldSpec(
          'notes',
          t.fieldNotes,
          kind: FieldKind.multiline,
          maxLength: 1000,
        ),
      ],
      title: (r) => '${r['allergen']}',
      subtitle: (r) {
        if (r.isEmpty) return t.patientAllergyIntro;
        final text = t.patientAllergySubtitle(
          recordOptionLabel(t, r['category']),
          recordOptionLabel(t, r['severity']),
        );
        return r['reaction'] == null
            ? text
            : t.patientTwoParts(text, '${r['reaction']}');
      },
    );
  }
}

class MedicationsTab extends StatelessWidget {
  const MedicationsTab({required this.patientId, super.key});
  final String patientId;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return RecordTab(
      patientId: patientId,
      segment: 'medications',
      texts: RecordTexts(
        add: t.patientMedicationAdd,
        update: t.patientMedicationUpdate,
        added: t.patientMedicationAdded,
        none: t.patientMedicationNone,
      ),
      manage: ClinicPermission.medicationsManage,
      extraNote: t.patientMedicationNote,
      fields: [
        FieldSpec('name', t.patientFieldMedicine, required: true),
        FieldSpec('genericName', t.patientFieldGenericName),
        FieldSpec('strength', t.patientFieldStrength, maxLength: 40),
        FieldSpec('dosage', t.patientFieldDosage, maxLength: 60),
        FieldSpec('route', t.patientFieldRoute, maxLength: 30),
        FieldSpec('frequency', t.patientFieldFrequency, maxLength: 60),
        FieldSpec('startDate', t.patientFieldStartDate, kind: FieldKind.date),
        FieldSpec('endDate', t.patientFieldEndDate, kind: FieldKind.date),
        FieldSpec(
          'status',
          t.fieldStatus,
          kind: FieldKind.choice,
          optionLabel: _optLabel,
          options: const ['current', 'completed', 'discontinued', 'unknown'],
        ),
        FieldSpec('prescriber', t.patientFieldPrescriber),
        FieldSpec(
          'notes',
          t.fieldNotes,
          kind: FieldKind.multiline,
          maxLength: 1000,
        ),
      ],
      title: (r) => '${r['name']}',
      subtitle: (r) => r.isEmpty
          ? t.patientMedicationIntro
          : [
              r['strength'],
              r['dosage'],
              r['frequency'],
            ].where((e) => e != null).join(' · '),
    );
  }
}

class AlertsTab extends StatelessWidget {
  const AlertsTab({required this.patientId, super.key});
  final String patientId;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return RecordTab(
      patientId: patientId,
      segment: 'alerts',
      texts: RecordTexts(
        add: t.patientAlertAdd,
        update: t.patientAlertUpdate,
        added: t.patientAlertAdded,
        none: t.patientAlertNone,
      ),
      manage: ClinicPermission.alertsManage,
      extraNote: t.patientAlertNote,
      fields: [
        FieldSpec(
          'category',
          t.patientFieldCategory,
          kind: FieldKind.choice,
          required: true,
          editable: false,
          optionLabel: _optLabel,
          options: const [
            'medical',
            'allergy',
            'special_assistance',
            'communication',
            'administrative',
            'other',
          ],
        ),
        FieldSpec('title', t.patientFieldTitle, required: true, maxLength: 100),
        FieldSpec(
          'message',
          t.patientFieldMessage,
          required: true,
          kind: FieldKind.multiline,
          maxLength: 500,
        ),
        FieldSpec(
          'priority',
          t.patientFieldPriority,
          kind: FieldKind.choice,
          optionLabel: _optLabel,
          options: const ['info', 'warning', 'critical'],
        ),
        FieldSpec(
          'status',
          t.fieldStatus,
          kind: FieldKind.choice,
          optionLabel: _optLabel,
          options: const ['active', 'resolved'],
        ),
      ],
      title: (r) => '${r['title']}',
      subtitle: (r) => r.isEmpty
          ? t.patientAlertIntro
          : t.patientThreeParts(
              recordOptionLabel(t, r['category']),
              recordOptionLabel(t, r['priority']),
              '${r['message']}',
            ),
    );
  }
}

// ---------------------------------------------------------------- consent

class ConsentTab extends ConsumerWidget {
  const ConsentTab({required this.patient, super.key});

  final Json patient;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final id = '${patient['patientId']}';
    final query = ListQuery('/patients/$id/consents');
    final state = ref.watch(pagedListProvider(query));
    final catalog = ref.watch(consentCatalogProvider).asData?.value;
    final repo = ref.read(controlPlaneRepositoryProvider);
    final purposes = ((catalog?['purposes'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final guardian = patient['guardian'] as Map<String, Object?>?;
    final guardianVerified = guardian != null && guardian['verified'] == true;
    final canManage =
        can(ref, ClinicPermission.consentsManage) &&
        patient['status'] != 'archived';
    void reload() => ref.invalidate(pagedListProvider(query));

    Future<void> record() async {
      if (catalog == null) return;
      final r = await showDialog<Map<String, Object?>>(
        context: context,
        builder: (context) => _ConsentDialog(
          purposes: purposes,
          guardianVerified: guardianVerified,
        ),
      );
      if (r == null || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.sendMap('POST', '/patients/$id/consents', {
          'type': r['type'],
          'decision': r['decision'],
          'textVersion': catalog['version'],
          'collectionMethod': r['method'],
          'grantedBy': r['by'],
          'purpose': ?r['purpose'],
        }),
        success: t.patientConsentRecorded,
        after: reload,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        _Toolbar(
          text: t.patientConsentIntro,
          action: canManage
              ? EcPrimaryButton(
                  label: t.patientRecordConsent,
                  icon: Icons.add,
                  compact: true,
                  onPressed: record,
                )
              : null,
        ),
        const SizedBox(height: EcSpacing.md),
        if (state.loading)
          const EcLoadingIndicator()
        else if (state.error != null)
          EcErrorState(
            title: t.patientConsentLoadError,
            message: state.error!.displayMessage,
            onRetry: reload,
          )
        else if (state.items.isEmpty)
          EcEmptyState(
            title: t.patientNoConsent,
            message: t.patientNoConsentMessage,
          )
        else
          for (final c in state.items)
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.sm),
              child: EcCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            consentTypeLabel(t, c['type']),
                            style: EcTypography.bodyStrong,
                          ),
                        ),
                        statusChip(c['status']),
                      ],
                    ),
                    Text('${c['purpose']}', style: EcTypography.bodySecondary),
                    Text(
                      t.patientConsentDecided(
                        Fmt.dateTime(c['decidedAt']),
                        _grantorLabel(t, (c['grantedBy'] as Map?)?['type']),
                        consentMethodLabel(t, '${c['collectionMethod']}'),
                        '${c['textVersion']}',
                      ),
                      style: EcTypography.helper,
                    ),
                    if (c['revokedAt'] != null)
                      Text(
                        t.patientConsentRevokedAt(
                          Fmt.dateTime(c['revokedAt']),
                          '${c['revokeReason']}',
                        ),
                        style: EcTypography.helper,
                      ),
                    if (c['status'] == 'granted' && canManage)
                      TextButton(
                        onPressed: () async {
                          final reason = await askReason(
                            context,
                            title: t.patientRevokeConsentTitle,
                            message: t.patientRevokeConsentMessage,
                            confirmLabel: t.patientRevoke,
                          );
                          if (reason == null || !context.mounted) return;
                          await runAction(
                            context,
                            action: () => repo.sendMap(
                              'POST',
                              '/patients/$id/consents/${c['consentId']}/revoke',
                              {
                                'reason': reason,
                                if (_grantorOf(c) == 'guardian')
                                  'requestedBy': {
                                    'type': 'guardian',
                                    'name': guardian?['name'],
                                    'relationship': guardian?['relationship'],
                                  },
                              },
                            ),
                            success: t.patientConsentRevoked,
                            after: reload,
                          );
                        },
                        child: Text(t.patientRevoke),
                      ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  static String? _grantorOf(Map<String, Object?> c) =>
      (c['grantedBy'] as Map?)?['type'] as String?;
}

class _ConsentDialog extends StatefulWidget {
  const _ConsentDialog({
    required this.purposes,
    required this.guardianVerified,
  });

  final List<Map<String, Object?>> purposes;
  final bool guardianVerified;

  @override
  State<_ConsentDialog> createState() => _ConsentDialogState();
}

class _ConsentDialogState extends State<_ConsentDialog> {
  late Map<String, Object?> _purpose = widget.purposes.first;
  String? _decision;
  String _method = 'in_person_signed';
  final _custom = TextEditingController();

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.patientRecordConsent),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EcDropdown<String>(
                label: t.patientPurpose,
                items: [for (final p in widget.purposes) '${p['type']}'],
                value: '${_purpose['type']}',
                itemLabel: (v) => consentTypeLabel(t, v),
                onChanged: (v) => setState(() {
                  _purpose = widget.purposes.firstWhere((p) => p['type'] == v);
                }),
              ),
              const SizedBox(height: EcSpacing.md),
              Text(
                '${_purpose['text']}',
                key: const Key('consent-dialog-text'),
                style: EcTypography.body,
              ),
              if (_purpose['type'] == 'other') ...[
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.patientDescribePurpose,
                  controller: _custom,
                  maxLength: 200,
                ),
              ],
              const SizedBox(height: EcSpacing.md),
              EcDropdown<String>(
                label: t.patientTheDecision,
                items: const ['granted', 'rejected'],
                value: _decision,
                itemLabel: (v) => v == 'granted'
                    ? t.patientDecisionAgreed
                    : t.patientDecisionDeclined,
                onChanged: (v) => setState(() => _decision = v),
              ),
              const SizedBox(height: EcSpacing.md),
              EcDropdown<String>(
                label: t.patientConsentHow,
                items: const [
                  'in_person_signed',
                  'in_person_verbal',
                  'digital_form',
                  'phone_recorded',
                ],
                value: _method,
                itemLabel: (m) => consentMethodLabel(t, m),
                onChanged: (v) => setState(() => _method = v ?? _method),
              ),
              if (widget.guardianVerified)
                Padding(
                  padding: EdgeInsets.only(top: EcSpacing.md),
                  child: Text(
                    t.patientMinorGuardianDecision,
                    style: EcTypography.helper,
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        EcPrimaryButton(
          label: t.patientRecord,
          compact: true,
          onPressed: _decision == null
              ? null
              : () => Navigator.of(context).pop({
                  'type': _purpose['type'],
                  'decision': _decision,
                  'method': _method,
                  'by': widget.guardianVerified
                      ? {'type': 'guardian'}
                      : {'type': 'patient'},
                  if (_purpose['type'] == 'other')
                    'purpose': _custom.text.trim(),
                }),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------- documents

class DocumentsTab extends ConsumerWidget {
  const DocumentsTab({required this.patientId, super.key});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final query = ListQuery('/patients/$patientId/documents');
    final state = ref.watch(pagedListProvider(query));
    final repo = ref.read(controlPlaneRepositoryProvider);
    final canManage = can(ref, ClinicPermission.patientDocumentsManage);
    void reload() => ref.invalidate(pagedListProvider(query));

    Future<void> upload() async {
      final file = await ref.read(documentPickerProvider)();
      if (file == null || !context.mounted) return;
      final meta = await showRecordDialog(
        context,
        title: t.patientUploadTitle(file.name),
        confirmLabel: t.actionUpload,
        note: t.patientUploadNote,
        fields: [
          FieldSpec(
            'name',
            t.patientDocumentName,
            required: true,
            maxLength: 120,
          ),
          FieldSpec(
            'category',
            t.patientFieldCategory,
            kind: FieldKind.choice,
            required: true,
            optionLabel: _optLabel,
            options: const [
              'previous_report',
              'lab_report',
              'scanned_record',
              'referral',
              'patient_prescription',
              'other',
            ],
          ),
          FieldSpec('description', t.fieldDescription, maxLength: 300),
          FieldSpec(
            'source',
            t.patientFieldSource,
            kind: FieldKind.choice,
            optionLabel: _optLabel,
            options: const [
              'patient_provided',
              'external_clinic',
              'clinic_scanned',
              'other',
            ],
          ),
          if (can(ref, ClinicPermission.historyView))
            FieldSpec(
              'classification',
              t.patientFieldAccess,
              kind: FieldKind.choice,
              optionLabel: _optLabel,
              options: const ['normal', 'restricted'],
            ),
        ],
        initial: {'name': file.name},
      );
      if (meta == null || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.sendMap('POST', '/patients/$patientId/documents', {
          ...meta,
          'contentType': file.contentType,
          'dataBase64': base64Encode(file.bytes),
        }),
        success: t.patientDocumentUploaded,
        after: reload,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        _Toolbar(
          text: t.patientDocumentsIntro,
          action: canManage
              ? EcPrimaryButton(
                  label: t.patientUploadDocument,
                  icon: Icons.upload_file,
                  compact: true,
                  onPressed: upload,
                )
              : null,
        ),
        const SizedBox(height: EcSpacing.md),
        if (state.loading)
          const EcLoadingIndicator()
        else if (state.error != null)
          EcErrorState(
            title: t.patientDocumentsLoadError,
            message: state.error!.displayMessage,
            onRetry: reload,
          )
        else if (state.items.isEmpty)
          EcEmptyState(
            title: t.patientNoDocuments,
            message: t.patientNoDocumentsMessage,
          )
        else
          for (final d in state.items)
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.sm),
              child: EcCard(
                onTap: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('${d['name']}'),
                    content: SizedBox(
                      width: 420,
                      child: KeyValues([
                        (
                          t.patientFieldCategory,
                          recordOptionLabel(t, d['category']),
                        ),
                        (t.fieldType, context.ltr(d['contentType'])),
                        (
                          t.patientFileSize,
                          t.patientFileSizeKb(
                            RegionalDisplay.number(
                              ((d['size'] as int?) ?? 0) ~/ 1024,
                            ),
                          ),
                        ),
                        (
                          t.patientFieldSource,
                          recordOptionLabel(t, d['source']),
                        ),
                        (
                          t.patientVerification,
                          statusLabel(t, d['verificationStatus']),
                        ),
                        (
                          t.patientFieldAccess,
                          recordOptionLabel(t, d['classification']),
                        ),
                        (t.patientUploaded, Fmt.dateTime(d['uploadedAt'])),
                        (t.fieldDescription, d['description']),
                      ]),
                    ),
                    actions: [
                      if (canManage)
                        TextButton(
                          onPressed: () async {
                            Navigator.of(context).pop();
                            final reason = await askReason(
                              context,
                              title: t.patientRemoveDocumentTitle,
                              message: t.patientRemoveDocumentMessage,
                              confirmLabel: t.actionRemove,
                            );
                            if (reason == null || !context.mounted) return;
                            await runAction(
                              context,
                              action: () => repo.deleteAt(
                                '/patients/$patientId/documents/${d['documentId']}?reason=${Uri.encodeQueryComponent(reason)}',
                              ),
                              success: t.patientDocumentRemoved,
                              after: reload,
                            );
                          },
                          child: Text(t.actionRemove),
                        ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(t.actionClose),
                      ),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.description_outlined),
                    const SizedBox(width: EcSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${d['name']}', style: EcTypography.bodyStrong),
                          Text(
                            t.patientTwoParts(
                              recordOptionLabel(t, d['category']),
                              Fmt.date(d['uploadedAt']),
                            ),
                            style: EcTypography.bodySecondary,
                          ),
                        ],
                      ),
                    ),
                    if (d['classification'] == 'restricted')
                      EcStatusChip(
                        label: t.patientRestricted,
                        tone: EcStatusTone.warning,
                      ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

// --------------------------------------------------------------- identity

class IdentityTab extends ConsumerWidget {
  const IdentityTab({
    required this.patient,
    required this.onChanged,
    super.key,
  });

  final Json patient;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final id = '${patient['patientId']}';
    final linked = patient['patientAccountId'] != null;
    final repo = ref.read(controlPlaneRepositoryProvider);
    final open = patient['status'] == 'active';
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        // ADR 117: the usual way in, with the e-mail on the record
        AppAccessSection(patient: patient, onChanged: onChanged),
        Section(
          title: t.patientAccountLink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  EcStatusChip(
                    label: linked
                        ? t.patientLinkedToAccount
                        : t.patientNotLinked,
                    tone: linked ? EcStatusTone.success : EcStatusTone.neutral,
                  ),
                ],
              ),
              const SizedBox(height: EcSpacing.md),
              Text(t.patientLinkingInfo),
              const SizedBox(height: EcSpacing.md),
              if (!linked && open)
                EcPrimaryButton(
                  label: t.patientIssueLinkCode,
                  compact: true,
                  onPressed: () async {
                    final r = await showRecordDialog(
                      context,
                      title: t.patientIssueLinkCode,
                      confirmLabel: t.patientIssueCode,
                      note: t.patientIssueCodeNote,
                      fields: [
                        FieldSpec(
                          'verificationMethod',
                          t.patientHowIdentified,
                          kind: FieldKind.choice,
                          required: true,
                          optionLabel: identityCheckLabel,
                          options: const [
                            'government_id_sighted',
                            'other_document_sighted',
                            'known_patient_in_person',
                          ],
                        ),
                      ],
                    );
                    if (r == null || !context.mounted) return;
                    final ok = await showEcConfirmDialog(
                      context,
                      title: t.patientConfirmIdentity,
                      message: t.patientConfirmIdentityMessage,
                      confirmLabel: t.patientConfirmAndIssue,
                    );
                    if (!ok || !context.mounted) return;
                    try {
                      final res = await repo.sendMap(
                        'POST',
                        '/patients/$id/link-account',
                        {...r, 'identityConfirmed': true},
                      );
                      if (context.mounted) {
                        await _showCode(context, res);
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
              if (linked)
                EcSecondaryButton(
                  label: t.patientUnlinkAccount,
                  compact: true,
                  onPressed: () async {
                    final reason = await askReason(
                      context,
                      title: t.patientUnlinkTitle,
                      message: t.patientUnlinkMessage,
                      confirmLabel: t.patientUnlink,
                    );
                    if (reason == null || !context.mounted) return;
                    await runAction(
                      context,
                      action: () => repo.sendMap(
                        'POST',
                        '/patients/$id/unlink-account',
                        {'reason': reason},
                      ),
                      success: t.patientAccountUnlinked,
                      after: onChanged,
                    );
                  },
                ),
            ],
          ),
        ),
        Section(
          title: t.patientFamilyDependents,
          child: Text(t.patientFamilyInfo),
        ),
      ],
    );
  }

  Future<void> _showCode(BuildContext context, Json res) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.patientLinkCode),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EcInlineMessage(
              tone: EcStatusTone.warning,
              message: context.l10n.patientLinkCodeWarning,
            ),
            const SizedBox(height: EcSpacing.lg),
            SelectableText(
              '${res['code']}',
              key: const Key('link-code'),
              style: EcTypography.subsectionTitle,
            ),
            const SizedBox(height: EcSpacing.sm),
            Text(
              context.l10n.patientExpires(Fmt.dateTime(res['expiresAt'])),
              style: EcTypography.helper,
            ),
          ],
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () =>
              Clipboard.setData(ClipboardData(text: '${res['code']}')),
          icon: const Icon(Icons.copy),
          label: Text(context.l10n.actionCopy),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.actionDone),
        ),
      ],
    ),
  );
}

// ------------------------------------------------------------------ audit

class AuditTab extends ConsumerWidget {
  const AuditTab({required this.patientId, super.key});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final query = ListQuery('/patients/$patientId/audit-logs');
    final state = ref.watch(pagedListProvider(query));
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        Text(t.patientAuditIntro, style: EcTypography.bodySecondary),
        const SizedBox(height: EcSpacing.md),
        if (state.loading)
          const EcLoadingIndicator()
        else if (state.error != null)
          EcErrorState(
            title: t.patientAuditLoadError,
            message: state.error!.displayMessage,
            onRetry: () => ref.invalidate(pagedListProvider(query)),
          )
        else if (state.items.isEmpty)
          EcEmptyState(
            title: t.patientNoEntries,
            message: t.patientNothingRecordedYet,
          )
        else
          for (final e in state.items)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(Fmt.humanize('${e['action']}'.replaceAll('.', ' '))),
              subtitle: Text(
                e['reason'] == null
                    ? t.patientTwoParts(
                        Fmt.dateTime(e['timestamp']),
                        memberRoleLabel(t, e['actorRole']),
                      )
                    : t.patientThreeParts(
                        Fmt.dateTime(e['timestamp']),
                        memberRoleLabel(t, e['actorRole']),
                        '${e['reason']}',
                      ),
              ),
            ),
        if (state.hasMore)
          Center(
            child: EcSecondaryButton(
              label: context.l10n.actionLoadMore,
              compact: true,
              onPressed: () =>
                  ref.read(pagedListProvider(query).notifier).loadMore(),
            ),
          ),
      ],
    );
  }
}

/// Explanatory text with an optional primary action. A [Wrap] keeps the
/// full-height button from receiving unbounded width.
class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.text, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: EcSpacing.md,
    runSpacing: EcSpacing.sm,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Text(text, style: EcTypography.bodySecondary),
      ),
      ?action,
    ],
  );
}
