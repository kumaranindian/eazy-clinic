import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../scheduling/queue_page.dart' show PatientAppointmentsTab;
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'dialogs.dart';
import 'patient_providers.dart';
import 'patient_tabs.dart';
import 'patients_pages.dart'
    show contactMethodLabel, genderLabel, identityCheckLabel;

/// One clinic patient record. Tabs appear only for roles that may see their
/// content; the backend authorizes every request again.
class PatientDetailPage extends ConsumerWidget {
  const PatientDetailPage({required this.patientId, super.key});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(patientDetailProvider(patientId));
    void reload() => ref.invalidate(patientDetailProvider(patientId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (p) {
        final t = context.l10n;
        final tabs = <(String, Widget)>[
          (t.patientTabOverview, _Overview(patient: p, reload: reload)),
          if (can(ref, ClinicPermission.historyView))
            (t.patientTabHistory, HistoryTab(patientId: patientId)),
          if (can(ref, ClinicPermission.allergiesView))
            (t.patientTabAllergies, AllergiesTab(patientId: patientId)),
          if (can(ref, ClinicPermission.medicationsView))
            (t.patientTabMedications, MedicationsTab(patientId: patientId)),
          if (can(ref, ClinicPermission.alertsView))
            (t.patientTabAlerts, AlertsTab(patientId: patientId)),
          if (can(ref, ClinicPermission.appointmentsView))
            (t.navAppointments, PatientAppointmentsTab(patientId: patientId)),
          if (can(ref, ClinicPermission.consentsView))
            (t.patientTabConsent, ConsentTab(patient: p)),
          if (can(ref, ClinicPermission.patientDocumentsView))
            (t.patientTabDocuments, DocumentsTab(patientId: patientId)),
          if (can(ref, ClinicPermission.patientsLinkAccount))
            (t.patientTabIdentity, IdentityTab(patient: p, onChanged: reload)),
          if (can(ref, ClinicPermission.patientAuditView))
            (t.patientTabAudit, AuditTab(patientId: patientId)),
        ];
        return DefaultTabController(
          key: ValueKey(tabs.length),
          length: tabs.length,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  EcSpacing.lg,
                  EcSpacing.lg,
                  EcSpacing.lg,
                  0,
                ),
                child: _Header(patient: p, reload: reload),
              ),
              _SafetyBanner(patient: p),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [for (final tab in tabs) Tab(text: tab.$1)],
              ),
              Expanded(
                child: TabBarView(children: [for (final tab in tabs) tab.$2]),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.patient, required this.reload});

  final Json patient;
  final VoidCallback reload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final id = '${patient['patientId']}';
    final status = '${patient['status']}';
    final repo = ref.read(controlPlaneRepositoryProvider);
    Future<void> change(
      String path,
      String done,
      String title,
      String msg,
    ) async {
      final reason = await askReason(context, title: title, message: msg);
      if (reason == null || !context.mounted) return;
      await runAction(
        context,
        action: () =>
            repo.sendMap('POST', '/patients/$id/$path', {'reason': reason}),
        success: done,
        after: reload,
      );
    }

    final editable = status == 'active' || status == 'inactive';
    return PageHeader(
      title: '${patient['fullName']}',
      subtitle: t.patientHeaderSubtitle(
        context.ltr(patient['mrn']),
        birthLabel(t, patient),
        genderLabel(t, patient['gender']),
      ),
      actions: [
        statusChip(status),
        if (can(ref, ClinicPermission.billingView))
          EcSecondaryButton(
            label: t.patientBilling,
            compact: true,
            onPressed: () => context.go('/clinic/billing/patients/$id'),
          ),
        if (editable && can(ref, ClinicPermission.patientsUpdate))
          EcSecondaryButton(
            label: t.actionEdit,
            compact: true,
            onPressed: () => context.go('/clinic/patients/$id/edit'),
          ),
        if (can(ref, ClinicPermission.patientsStatus)) ...[
          if (status == 'inactive')
            EcPrimaryButton(
              label: t.actionActivate,
              compact: true,
              onPressed: () async {
                await runAction(
                  context,
                  action: () => repo.sendMap('POST', '/patients/$id/activate'),
                  success: t.patientActivated,
                  after: reload,
                );
              },
            ),
          if (status == 'active')
            EcSecondaryButton(
              label: t.actionDeactivate,
              compact: true,
              onPressed: () => change(
                'deactivate',
                t.patientDeactivated,
                t.patientDeactivateTitle,
                t.patientDeactivateMessage,
              ),
            ),
          if (editable)
            EcSecondaryButton(
              label: t.patientArchive,
              compact: true,
              onPressed: () => change(
                'archive',
                t.patientArchived,
                t.patientArchiveTitle,
                t.patientArchiveMessage,
              ),
            ),
        ],
      ],
    );
  }
}

/// Active alerts and allergies, shown before anything else. Missing allergy
/// information is never presented as "no allergies".
class _SafetyBanner extends ConsumerWidget {
  const _SafetyBanner({required this.patient});

  final Json patient;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ((patient['alerts'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final allergies = patient['activeAllergies'] as List?;
    if (alerts.isEmpty && allergies == null) return const SizedBox.shrink();
    final t = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: EcSpacing.lg,
        vertical: EcSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final a in alerts)
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.xs),
              child: EcInlineMessage(
                key: Key('alert-${a['alertId']}'),
                tone: a['priority'] == 'critical'
                    ? EcStatusTone.error
                    : EcStatusTone.warning,
                message: t.patientAlertLine('${a['title']}', '${a['message']}'),
              ),
            ),
          if (allergies != null)
            allergies.isEmpty
                ? EcInlineMessage(
                    key: const Key('no-allergy-info'),
                    tone: EcStatusTone.info,
                    message: t.patientNoAllergyInfo,
                  )
                : EcInlineMessage(
                    key: const Key('allergy-banner'),
                    tone: EcStatusTone.error,
                    message: t.patientAllergyBanner(
                      allergies
                          .cast<Map<String, Object?>>()
                          .map((a) => _allergyText(t, a))
                          .join(t.listSeparator),
                    ),
                  ),
        ],
      ),
    );
  }
}

/// "Penicillin (severe) (unverified)" in the user's language.
String _allergyText(AppLocalizations t, Map<String, Object?> a) {
  final name = '${a['allergen']}';
  final severe = a['severity'] == 'severe';
  final unverified = a['verificationStatus'] != 'verified';
  if (severe && unverified) return t.patientAllergySevereUnverified(name);
  if (severe) return t.patientAllergySevere(name);
  if (unverified) return t.patientAllergyUnverified(name);
  return name;
}

class _Overview extends ConsumerWidget {
  const _Overview({required this.patient, required this.reload});

  final Json patient;
  final VoidCallback reload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final a = (patient['address'] as Map<String, Object?>?) ?? const {};
    final g = patient['guardian'] as Map<String, Object?>?;
    final id = '${patient['patientId']}';
    final contacts = ref.watch(emergencyContactsProvider(id));
    final names = {
      for (final b
          in ref.watch(branchChoicesProvider).asData?.value ?? const <Json>[])
        '${b['branchId']}': '${b['name']}',
    };
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        Section(
          title: t.patientPersonalInformation,
          child: KeyValues([
            (t.patientPreferredName, patient['preferredName']),
            (
              t.patientBloodGroup,
              patient['bloodGroup'] == 'unknown'
                  ? t.patientBloodUnknown
                  : patient['bloodGroup'] == null
                  ? null
                  : context.ltr(patient['bloodGroup']),
            ),
            (t.patientOccupation, patient['occupation']),
            (
              t.fieldBranch,
              patient['branchName'] ??
                  names['${patient['branchId']}'] ??
                  t.patientUnknownBranch,
            ),
            (t.patientClinicId, context.ltr(patient['patientId'])),
            (
              t.patientMobileApp,
              patient['patientAccountId'] == null
                  ? t.patientNotLinked
                  : t.statusLinked,
            ),
            (t.patientRegistered, Fmt.date(patient['createdAt'])),
            (t.patientLastUpdated, Fmt.date(patient['updatedAt'])),
            if (patient.containsKey('restrictedNotes'))
              (t.patientRestrictedNotes, patient['restrictedNotes']),
          ]),
        ),
        Section(
          title: t.patientContactAndAddress,
          child: KeyValues([
            (
              t.fieldPhone,
              patient['phone'] == null ? null : context.ltr(patient['phone']),
            ),
            (
              t.patientAlternatePhone,
              patient['alternatePhone'] == null
                  ? null
                  : context.ltr(patient['alternatePhone']),
            ),
            (
              t.email,
              patient['email'] == null ? null : context.ltr(patient['email']),
            ),
            (t.patientLanguage, patient['preferredLanguage']),
            (
              t.patientPreferredContactShort,
              patient['preferredContactMethod'] == null
                  ? null
                  : contactMethodLabel(
                      t,
                      '${patient['preferredContactMethod']}',
                    ),
            ),
            (
              t.patientAddress,
              [
                    a['line1'],
                    a['line2'],
                    a['city'],
                    a['state'],
                    a['postalCode'],
                    a['country'],
                  ]
                  .where((e) => e != null && '$e'.isNotEmpty)
                  .join(t.listSeparator),
            ),
          ]),
        ),
        if (g != null)
          Section(
            title: t.patientGuardian,
            child: KeyValues([
              (t.fieldName, g['name']),
              (t.patientRelationship, g['relationship']),
              (
                t.fieldPhone,
                g['phone'] == null ? null : context.ltr(g['phone']),
              ),
              (
                t.patientVerification,
                g['verified'] == true
                    ? t.patientVerifiedByStaff(
                        identityCheckLabel(t, '${g['verificationMethod']}'),
                      )
                    : t.patientNotVerified,
              ),
            ]),
          ),
        Section(
          title: t.patientEmergencyContacts,
          child: AsyncBody(
            value: contacts,
            onRetry: () => ref.invalidate(emergencyContactsProvider(id)),
            builder: (c) {
              final list = ((c['contacts'] as List?) ?? const [])
                  .cast<Map<String, Object?>>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (list.isEmpty) Text(t.patientNoEmergencyContact),
                  for (final e in list)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        e['preferred'] == true
                            ? t.patientEmergencyContactPreferred(
                                '${e['name']}',
                                '${e['relationship']}',
                              )
                            : t.patientEmergencyContactName(
                                '${e['name']}',
                                '${e['relationship']}',
                              ),
                      ),
                      subtitle: Text(
                        e['alternatePhone'] == null
                            ? context.ltr(e['phone'])
                            : t.patientTwoParts(
                                context.ltr(e['phone']),
                                context.ltr(e['alternatePhone']),
                              ),
                      ),
                    ),
                  if (can(ref, ClinicPermission.patientsUpdate) &&
                      patient['status'] != 'archived')
                    EcSecondaryButton(
                      label: list.isEmpty
                          ? t.patientAddContact
                          : t.patientReplaceMainContact,
                      compact: true,
                      onPressed: () async {
                        final r = await showRecordDialog(
                          context,
                          title: t.patientEmergencyContact,
                          fields: [
                            FieldSpec('name', t.fieldName, required: true),
                            FieldSpec(
                              'relationship',
                              t.patientRelationship,
                              required: true,
                            ),
                            FieldSpec('phone', t.fieldPhone, required: true),
                            FieldSpec(
                              'alternatePhone',
                              t.patientAlternatePhone,
                            ),
                          ],
                          initial: list.isEmpty ? const {} : list.first,
                        );
                        if (r == null || !context.mounted) return;
                        await runAction(
                          context,
                          action: () =>
                              ref.read(controlPlaneRepositoryProvider).sendMap(
                                'PUT',
                                '/patients/$id/emergency-contacts',
                                {
                                  'contacts': [
                                    {...r, 'preferred': true},
                                    ...list
                                        .skip(1)
                                        .map(
                                          (e) => {
                                            'name': e['name'],
                                            'relationship': e['relationship'],
                                            'phone': e['phone'],
                                            'preferred': false,
                                          },
                                        ),
                                  ],
                                },
                              ),
                          success: t.patientEmergencyContactSaved,
                          after: () =>
                              ref.invalidate(emergencyContactsProvider(id)),
                        );
                      },
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
