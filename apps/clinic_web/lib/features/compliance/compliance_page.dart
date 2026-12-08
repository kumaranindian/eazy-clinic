import 'dart:convert';

import 'package:app_core/app_core.dart' show AppL10nContext, BidiTextContext;
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../clinic_admin/providers.dart' show can;
import '../control_plane/data/control_plane_repository.dart';
import '../laboratory/lab_pages.dart' show reportSaverProvider;
import '../patients/patient_providers.dart'
    show PickedDocument, documentPickerProvider;
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'compliance_labels.dart';
import 'compliance_providers.dart';

/// A clinic's compliance checklist, evidence and credentials.
///
/// It organises evidence. It never says the clinic "is compliant": a
/// platform reviewer approves evidence, and the registers are working drafts
/// until counsel has validated them.
class CompliancePage extends ConsumerWidget {
  const CompliancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = can(ref, ClinicPermission.complianceManage);
    void reload() {
      ref.invalidate(complianceDashboardProvider);
      ref.invalidate(complianceCredentialsProvider);
    }

    return AsyncBody<Json>(
      value: ref.watch(complianceDashboardProvider),
      onRetry: reload,
      builder: (d) {
        final profiles = (d['profiles']! as List).cast<Json>();
        final credentials = (d['credentials']! as Map).cast<String, Object?>();
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: context.l10n.navCompliance,
              subtitle: context.l10n.complianceSubtitle,
            ),
            EcInlineMessage(
              message: '${d['disclaimer']}',
              tone: EcStatusTone.info,
            ),
            const SizedBox(height: EcSpacing.md),
            Row(
              children: [
                EcStatusChip(
                  label: context.l10n.fieldStatus,
                  tone: readinessTone(d['readiness']),
                ),
                const SizedBox(width: EcSpacing.sm),
                Expanded(
                  child: Text(
                    readinessLabel(context.l10n, d['readiness']),
                    key: const Key('readiness-text'),
                    style: EcTypography.body,
                  ),
                ),
              ],
            ),
            const SizedBox(height: EcSpacing.lg),
            if (profiles.isEmpty)
              EcEmptyState(
                title: context.l10n.complianceNoRegistersForCountry,
                message: context.l10n.complianceRegistersAppearHere,
                icon: Icons.fact_check_outlined,
              ),
            for (final p in profiles)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: _ProfileCard(
                  profile: p,
                  canManage: canManage,
                  onChanged: reload,
                ),
              ),
            _CredentialsSection(
              summary: credentials,
              canManage: canManage,
              onChanged: reload,
            ),
          ],
        );
      },
    );
  }
}

class _ProfileCard extends ConsumerWidget {
  const _ProfileCard({
    required this.profile,
    required this.canManage,
    required this.onChanged,
  });

  final Json profile;
  final bool canManage;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = profile;
    final applicability = (p['applicability']! as Map)['status'];
    final reviewed = (p['legalReview']! as Map)['status'] == 'reviewed';
    final reqs = (p['requirements']! as List).cast<Json>();
    final t = context.l10n;
    return EcCard(
      key: Key('profile-${p['key']}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('${p['title']}', style: EcTypography.subsectionTitle),
              EcStatusChip(label: t.complianceVersion('${p['version']}')),
              EcStatusChip(
                label: reviewed
                    ? t.complianceValidatedByCounsel
                    : t.complianceNotValidatedByCounsel,
                tone: reviewed ? EcStatusTone.success : EcStatusTone.warning,
              ),
              EcStatusChip(
                label: applicability == 'applies'
                    ? t.complianceAppliesToClinic
                    : applicability == 'not_applicable'
                    ? t.complianceDoesNotApply
                    : t.complianceApplicabilityNotConfirmed,
                tone: applicability == 'applies'
                    ? EcStatusTone.info
                    : EcStatusTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.xs),
          Text(
            '${(p['authority']! as Map)['name']}',
            style: EcTypography.bodySecondary,
          ),
          const SizedBox(height: EcSpacing.xs),
          Text('${p['appliesWhenNote']}', style: EcTypography.helper),
          if (applicability != 'applies') ...[
            const SizedBox(height: EcSpacing.md),
            Text(
              applicability == 'not_applicable'
                  ? t.complianceRecordedNotApply
                  : t.complianceMustConfirmApplies,
              style: EcTypography.body,
            ),
          ] else ...[
            const SizedBox(height: EcSpacing.md),
            for (final r in reqs)
              _RequirementRow(
                profileKey: '${p['key']}',
                requirement: r,
                canManage: canManage,
                onChanged: onChanged,
              ),
          ],
        ],
      ),
    );
  }
}

class _RequirementRow extends ConsumerWidget {
  const _RequirementRow({
    required this.profileKey,
    required this.requirement,
    required this.canManage,
    required this.onChanged,
  });

  final String profileKey;
  final Json requirement;
  final bool canManage;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = requirement;
    final status = '${r['status']}';
    final ev = (r['evidence']! as Map).cast<String, Object?>();
    final canUpload =
        canManage && ev['required'] == true && status != 'not_applicable';
    final t = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: EcSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('${r['title']}', style: EcTypography.bodyStrong),
              EcStatusChip(
                key: Key('status-${r['key']}'),
                label: complianceStatusLabel(t, status),
                tone: complianceStatusTone(status),
              ),
              EcStatusChip(label: complianceTermLabel(t, r['category'])),
              if (r['goLiveBlocking'] == true)
                EcStatusChip(label: t.complianceNeededBeforeGoLive),
            ],
          ),
          Text('${r['description']}', style: EcTypography.helper),
          if (r['expiresAt'] != null)
            Text(
              status == 'expired'
                  ? t.complianceExpiredOn(Fmt.date(r['expiresAt']))
                  : t.complianceApprovalValidUntil(Fmt.date(r['expiresAt'])),
              style: EcTypography.helper,
            ),
          if (r['requirementChanged'] == true)
            Text(t.complianceRequirementChanged),
          if (r['note'] != null && '${r['note']}'.isNotEmpty)
            Text(
              t.complianceReviewerNote('${r['note']}'),
              style: EcTypography.helper,
            ),
          const SizedBox(height: EcSpacing.xs),
          Wrap(
            spacing: EcSpacing.sm,
            children: [
              if (canUpload)
                EcSecondaryButton(
                  key: Key('upload-${r['key']}'),
                  label: r['evidenceId'] == null
                      ? t.complianceUploadEvidence
                      : t.complianceUploadNewEvidence,
                  compact: true,
                  onPressed: () => _upload(context, ref),
                ),
              if (r['evidenceId'] != null)
                EcSecondaryButton(
                  key: Key('view-${r['key']}'),
                  label: t.complianceDownloadFile,
                  compact: true,
                  onPressed: () => runAction(
                    context,
                    action: () async {
                      final bytes = await ref
                          .read(controlPlaneRepositoryProvider)
                          .complianceEvidenceBytes('${r['evidenceId']}');
                      await ref.read(reportSaverProvider)(
                        'evidence-${r['evidenceId']}',
                        bytes,
                      );
                    },
                    success: t.complianceFileDownloaded,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _upload(BuildContext context, WidgetRef ref) async {
    final ev = (requirement['evidence']! as Map).cast<String, Object?>();
    final result = await showDialog<Json>(
      context: context,
      builder: (_) => _EvidenceDialog(
        requirementTitle: '${requirement['title']}',
        kinds: (ev['kinds']! as List).cast<String>(),
        expiryTracked: ev['expiryTracked'] == true,
      ),
    );
    if (result == null || !context.mounted) return;
    await runAction(
      context,
      action: () =>
          ref.read(controlPlaneRepositoryProvider).uploadComplianceEvidence({
            'profileKey': profileKey,
            'requirementKey': requirement['key'],
            ...result,
          }),
      success: context.l10n.complianceEvidenceSubmitted,
      after: onChanged,
    );
  }
}

/// Collects the details of one evidence file and lets the user pick it.
class _EvidenceDialog extends ConsumerStatefulWidget {
  const _EvidenceDialog({
    required this.requirementTitle,
    required this.kinds,
    required this.expiryTracked,
  });

  final String requirementTitle;
  final List<String> kinds;
  final bool expiryTracked;

  @override
  ConsumerState<_EvidenceDialog> createState() => _EvidenceDialogState();
}

class _EvidenceDialogState extends ConsumerState<_EvidenceDialog> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _number = TextEditingController();
  final _validTo = TextEditingController();
  late String _kind = widget.kinds.isEmpty ? 'other' : widget.kinds.first;
  PickedDocument? _file;
  String? _fileError;

  @override
  void dispose() {
    _title.dispose();
    _number.dispose();
    _validTo.dispose();
    super.dispose();
  }

  String? _date(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) {
      return widget.expiryTracked
          ? context.l10n.complianceEnterExpiryDate
          : null;
    }
    return RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(t) &&
            DateTime.tryParse(t) != null
        ? null
        : context.l10n.complianceDateFormatHint;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.complianceUploadEvidence),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.requirementTitle,
                  style: EcTypography.bodySecondary,
                ),
                const SizedBox(height: EcSpacing.md),
                EcDropdown<String>(
                  label: t.complianceDocumentType,
                  items: widget.kinds.isEmpty ? const ['other'] : widget.kinds,
                  value: _kind,
                  itemLabel: (k) => complianceTermLabel(t, k),
                  onChanged: (v) => setState(() => _kind = v ?? _kind),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceFieldTitle,
                  controller: _title,
                  validator: (v) => (v ?? '').trim().length < 3
                      ? t.complianceEnterTitle
                      : null,
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceDocumentNumberOptional,
                  controller: _number,
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: widget.expiryTracked
                      ? t.complianceValidUntilField
                      : t.complianceValidUntilOptionalField,
                  controller: _validTo,
                  validator: _date,
                ),
                const SizedBox(height: EcSpacing.md),
                Row(
                  children: [
                    // a button's minimum width is unbounded, so give it one
                    SizedBox(
                      width: 150,
                      child: EcSecondaryButton(
                        label: _file == null
                            ? t.complianceChooseFile
                            : t.complianceChangeFile,
                        compact: true,
                        onPressed: () async {
                          final f = await ref.read(documentPickerProvider)();
                          if (f != null) {
                            setState(() {
                              _file = f;
                              _fileError = null;
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: EcSpacing.sm),
                    Expanded(
                      child: Text(_file?.name ?? t.complianceFileTypesHint),
                    ),
                  ],
                ),
                if (_fileError != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(_fileError!, style: EcTypography.error),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () {
            final ok = _form.currentState!.validate();
            if (_file == null) {
              setState(() => _fileError = t.complianceChooseAFile);
            }
            if (!ok || _file == null) return;
            Navigator.of(context).pop({
              'kind': _kind,
              'title': _title.text.trim(),
              if (_number.text.trim().isNotEmpty)
                'documentNumber': _number.text.trim(),
              if (_validTo.text.trim().isNotEmpty)
                'validTo': _validTo.text.trim(),
              'contentType': _file!.contentType,
              'dataBase64': base64Encode(_file!.bytes),
            });
          },
          child: Text(t.actionSubmit),
        ),
      ],
    );
  }
}

class _CredentialsSection extends ConsumerWidget {
  const _CredentialsSection({
    required this.summary,
    required this.canManage,
    required this.onChanged,
  });

  final Map<String, Object?> summary;
  final bool canManage;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(complianceCredentialsProvider);
    final t = context.l10n;
    return Section(
      title: t.complianceCredentialsAndLicences,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            children: [
              EcStatusChip(
                label: t.complianceValidCount('${summary['valid']}'),
                tone: EcStatusTone.success,
              ),
              EcStatusChip(
                label: t.complianceExpiringSoonCount('${summary['expiring']}'),
                tone: EcStatusTone.warning,
              ),
              EcStatusChip(
                label: t.complianceExpiredCount('${summary['expired']}'),
                tone: EcStatusTone.error,
              ),
              EcStatusChip(
                label: t.complianceNotVerifiedCount('${summary['unverified']}'),
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.md),
          if (canManage)
            EcSecondaryButton(
              key: const Key('add-credential'),
              label: t.complianceAddCredential,
              compact: true,
              icon: Icons.add,
              onPressed: () async {
                final body = await showDialog<Json>(
                  context: context,
                  builder: (_) => const _CredentialDialog(),
                );
                if (body == null || !context.mounted) return;
                await runAction(
                  context,
                  action: () => ref
                      .read(controlPlaneRepositoryProvider)
                      .createComplianceCredential(body),
                  success: t.complianceCredentialSaved,
                  after: onChanged,
                );
              },
            ),
          const SizedBox(height: EcSpacing.md),
          list.when(
            loading: () => const EcLoadingIndicator(),
            error: (e, _) => EcErrorState(
              onRetry: () => ref.invalidate(complianceCredentialsProvider),
            ),
            data: (items) => items.isEmpty
                ? Text(t.complianceNoCredentialsYet)
                : Column(
                    children: [
                      for (final c in items)
                        _CredentialRow(
                          credential: c,
                          canManage: canManage,
                          onChanged: onChanged,
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _CredentialRow extends ConsumerWidget {
  const _CredentialRow({
    required this.credential,
    required this.canManage,
    required this.onChanged,
  });

  final Json credential;
  final bool canManage;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = credential;
    final verification = (c['verification'] as Map?)?['status'];
    final t = context.l10n;
    return Padding(
      key: Key('credential-${c['credentialId']}'),
      padding: const EdgeInsets.symmetric(vertical: EcSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('${c['subjectName']}', style: EcTypography.bodyStrong),
              EcStatusChip(label: complianceTermLabel(t, c['kind'])),
              EcStatusChip(
                label: validityLabel(t, c['validity']),
                tone: validityTone(c['validity']),
              ),
              EcStatusChip(
                label: verificationLabel(t, verification),
                tone: verificationTone(verification),
              ),
            ],
          ),
          Text(
            c['validTo'] != null
                ? t.complianceCredentialLineValid(
                    '${c['authorityName']}',
                    context.ltr(c['number']),
                    Fmt.date(c['validTo']),
                  )
                : t.complianceCredentialLine(
                    '${c['authorityName']}',
                    context.ltr(c['number']),
                  ),
            style: EcTypography.helper,
          ),
          if (canManage)
            Wrap(
              spacing: EcSpacing.sm,
              children: [
                EcSecondaryButton(
                  label: t.complianceAttachDocument,
                  compact: true,
                  onPressed: () async {
                    final f = await ref.read(documentPickerProvider)();
                    if (f == null || !context.mounted) return;
                    await runAction(
                      context,
                      action: () => ref
                          .read(controlPlaneRepositoryProvider)
                          .attachCredentialDocument('${c['credentialId']}', {
                            'contentType': f.contentType,
                            'dataBase64': base64Encode(f.bytes),
                          }),
                      success: t.complianceDocumentSubmitted,
                      after: onChanged,
                    );
                  },
                ),
                EcSecondaryButton(
                  label: t.complianceArchive,
                  compact: true,
                  onPressed: () async {
                    final ok = await showEcConfirmDialog(
                      context,
                      title: t.complianceArchiveCredentialTitle,
                      message: t.complianceArchiveCredentialMessage,
                      confirmLabel: t.complianceArchive,
                    );
                    if (!ok || !context.mounted) return;
                    await runAction(
                      context,
                      action: () => ref
                          .read(controlPlaneRepositoryProvider)
                          .archiveComplianceCredential('${c['credentialId']}'),
                      success: t.complianceCredentialArchived,
                      after: onChanged,
                    );
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _CredentialDialog extends StatefulWidget {
  const _CredentialDialog();

  @override
  State<_CredentialDialog> createState() => _CredentialDialogState();
}

class _CredentialDialogState extends State<_CredentialDialog> {
  final _form = GlobalKey<FormState>();
  final _c = {
    for (final k in [
      'subjectName',
      'authorityCode',
      'authorityName',
      'number',
      'validTo',
    ])
      k: TextEditingController(),
  };
  String _type = 'facility';
  String _kind = 'facility_license';

  static const _facilityKinds = [
    'facility_license',
    'facility_registration',
    'other',
  ];
  static const _practitionerKinds = [
    'practitioner_registration',
    'practitioner_license',
    'other',
  ];

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  String? _req(String? v, String label) =>
      (v ?? '').trim().length < 2 ? label : null;

  @override
  Widget build(BuildContext context) {
    final kinds = _type == 'facility' ? _facilityKinds : _practitionerKinds;
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.complianceAddCredential),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EcDropdown<String>(
                  label: t.complianceAppliesTo,
                  items: const ['facility', 'practitioner'],
                  value: _type,
                  itemLabel: (k) => complianceTermLabel(t, k),
                  onChanged: (v) => setState(() {
                    _type = v ?? _type;
                    _kind =
                        (_type == 'facility'
                                ? _facilityKinds
                                : _practitionerKinds)
                            .first;
                  }),
                ),
                const SizedBox(height: EcSpacing.md),
                EcDropdown<String>(
                  label: t.fieldType,
                  items: kinds,
                  value: kinds.contains(_kind) ? _kind : kinds.first,
                  itemLabel: (k) => complianceTermLabel(t, k),
                  onChanged: (v) => setState(() => _kind = v ?? _kind),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: _type == 'facility'
                      ? t.complianceFacilityName
                      : t.compliancePractitionerName,
                  controller: _c['subjectName'],
                  validator: (v) => _req(v, t.complianceEnterName),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceAuthorityCodeField,
                  controller: _c['authorityCode'],
                  validator: (v) => _req(v, t.complianceEnterAuthorityCode),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceIssuingAuthority,
                  controller: _c['authorityName'],
                  validator: (v) => _req(v, t.complianceEnterAuthorityName),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceLicenceNumber,
                  controller: _c['number'],
                  validator: (v) => _req(v, t.complianceEnterNumber),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.complianceValidUntilField,
                  controller: _c['validTo'],
                  validator: (v) {
                    final s = (v ?? '').trim();
                    if (s.isEmpty) return null;
                    return RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s) &&
                            DateTime.tryParse(s) != null
                        ? null
                        : t.complianceDateFormatHint;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () {
            if (!_form.currentState!.validate()) return;
            String value(String k) => _c[k]!.text.trim();
            Navigator.of(context).pop({
              'subjectType': _type,
              'subjectName': value('subjectName'),
              'kind': _kind,
              'authorityCode': value('authorityCode'),
              'authorityName': value('authorityName'),
              'number': value('number'),
              if (value('validTo').isNotEmpty) 'validTo': value('validTo'),
            });
          },
          child: Text(t.save),
        ),
      ],
    );
  }
}
