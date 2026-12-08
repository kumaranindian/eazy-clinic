import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/table_list_screen.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

/// Target types recorded in the platform audit log, for the category
/// filter. Only a filter aid: an entry of a type missing here is still
/// listed, and still found by its action or tenant.
const auditCategories = [
  'appointment_type',
  'branch',
  'clinic',
  'clinic_application',
  'compliance_credential',
  'compliance_evidence',
  'compliance_item',
  'compliance_profile',
  'country',
  'doctor',
  'doctor_availability',
  'invitation',
  'member',
  'payment_eligibility',
  'platform_user',
  'role',
  'schedule_exception',
  'staff',
  'subscription',
  'subscription_plan',
  'tax_policy',
  'tenant',
];

/// Localized name of an audit target type (`subscription_plan` →
/// "Subscription plan"); unknown types are made readable.
String auditCategoryLabel(AppLocalizations t, Object? type) => switch (type) {
  'appointment_type' => t.auditCatAppointmentType,
  'branch' => t.auditCatBranch,
  'clinic' => t.auditCatClinic,
  'clinic_application' => t.auditCatClinicApplication,
  'compliance_credential' => t.auditCatComplianceCredential,
  'compliance_evidence' => t.auditCatComplianceEvidence,
  'compliance_item' => t.auditCatComplianceItem,
  'compliance_profile' => t.auditCatComplianceProfile,
  'country' => t.auditCatCountry,
  'doctor' => t.auditCatDoctor,
  'doctor_availability' => t.auditCatDoctorAvailability,
  'invitation' => t.auditCatInvitation,
  'member' => t.auditCatMember,
  'payment_eligibility' => t.auditCatPaymentEligibility,
  'platform_user' => t.auditCatPlatformUser,
  'role' => t.auditCatRole,
  'schedule_exception' => t.auditCatScheduleException,
  'staff' => t.auditCatStaff,
  'subscription' => t.auditCatSubscription,
  'subscription_plan' => t.auditCatSubscriptionPlan,
  'tax_policy' => t.auditCatTaxPolicy,
  'tenant' => t.auditCatTenant,
  _ => Fmt.humanize(type),
};

/// Who acted: a role name, or "System" for automatic actions.
String auditActorLabel(AppLocalizations t, Object? role) => switch (role) {
  null => t.auditActorSystem,
  'system' => t.auditActorSystem,
  'platform_support_admin' => t.platformSupportAdminLong,
  _ => memberRoleLabel(t, role),
};

/// Append-only record of platform and clinic-setup actions.
class AuditPage extends StatelessWidget {
  const AuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return TableListScreen(
      title: t.auditTitle,
      subtitle: t.auditSubtitle,
      path: '/platform/audit-logs',
      noun: t.auditNounMany,
      nounOne: t.auditNounOne,
      dateFilter: const DateFilter(),
      filters: [
        ChoiceFilter(
          t.fieldCategory,
          'targetType',
          allLabel: t.auditAllCategories,
          width: 210,
          // An action already names its category; the API takes one or the other.
          yieldsTo: 'action',
          options: [
            for (final c in auditCategories) (c, auditCategoryLabel(t, c)),
          ],
        ),
        TextFilter(t.fieldAction, 'action', hint: t.auditActionHint),
        TextFilter(t.fieldTenantId, 'tenantId', hint: 'ten_…'),
        TextFilter(t.fieldActorUid, 'actorUid'),
      ],
      emptyTitle: t.auditEmptyTitle,
      emptyMessage: t.auditEmptyMessage,
      onRowTap: (a) => showDialog<void>(
        context: context,
        builder: (_) => AuditEntryDialog(entry: a),
      ),
      rowSemanticLabel: (a) =>
          '${Fmt.humanize(a['action'])}, ${Fmt.dateTime(a['timestamp'])}',
      minTableWidth: 1180,
      columns: [
        EcTableColumn(
          label: t.fieldWhen,
          flex: 2,
          cell: (a) => EcTableText(
            Fmt.date(a['timestamp']),
            secondary: RegionalDisplay.time(a['timestamp']),
          ),
        ),
        EcTableColumn(
          label: t.fieldAction,
          flex: 3,
          cell: (a) => EcTableText(
            Fmt.humanize(a['action']),
            strong: true,
            secondary: [
              orDash(a['action']),
              if (a['outcome'] != null) '${a['outcome']}',
            ].join(' · '),
          ),
        ),
        EcTableColumn(
          label: t.fieldCategory,
          flex: 2,
          cell: (a) => EcTableText(
            a['targetType'] == null
                ? '—'
                : auditCategoryLabel(t, a['targetType']),
          ),
        ),
        EcTableColumn(
          label: t.fieldTarget,
          flex: 2,
          cell: (a) => EcTableText(orDash(a['targetId'])),
        ),
        EcTableColumn(
          label: t.fieldClinic,
          flex: 2,
          cell: (a) => EcTableText(
            a['tenantId'] == null
                ? t.auditPlatform
                : context.ltr(a['tenantId']),
          ),
        ),
        EcTableColumn(
          label: t.fieldActor,
          flex: 2,
          cell: (a) => EcTableText(
            auditActorLabel(t, a['actorRole']),
            secondary: orDash(a['actorUid']),
          ),
        ),
        EcTableColumn(
          label: t.fieldReason,
          flex: 3,
          cell: (a) => EcTableText(orDash(a['reason'])),
        ),
      ],
    );
  }
}

/// Everything recorded for one entry, including the before/after values.
class AuditEntryDialog extends StatelessWidget {
  const AuditEntryDialog({required this.entry, super.key});

  final Json entry;

  static String _value(Object? v) => switch (v) {
    null => '—',
    Map() || List() => jsonEncode(v),
    _ => '$v',
  };

  Widget _changes(BuildContext context, String title, Object? values) {
    final map = values is Map ? values.cast<String, Object?>() : null;
    return Section(
      title: title,
      child: map == null || map.isEmpty
          ? Text(
              context.l10n.auditNothingRecorded,
              style: EcTypography.bodySecondary,
            )
          : KeyValues([
              for (final e in map.entries)
                (Fmt.humanize(e.key), _value(e.value)),
            ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = entry;
    final t = context.l10n;
    return AlertDialog(
      title: Text(Fmt.humanize(a['action'])),
      content: SizedBox(
        width: 620,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Section(
                title: t.auditEntry,
                child: KeyValues([
                  (t.fieldWhen, Fmt.dateTime(a['timestamp'])),
                  (t.fieldAction, a['action']),
                  if (a['outcome'] != null) (t.fieldOutcome, a['outcome']),
                  (
                    t.fieldCategory,
                    a['targetType'] == null
                        ? null
                        : auditCategoryLabel(t, a['targetType']),
                  ),
                  (t.fieldTargetId, a['targetId']),
                  (t.fieldTenantId, a['tenantId'] ?? t.auditPlatformLevel),
                  (t.fieldActorRole, auditActorLabel(t, a['actorRole'])),
                  (t.fieldActorUid, a['actorUid']),
                  (t.fieldReason, a['reason']),
                  (t.fieldRequestId, a['requestId']),
                  (t.fieldEntryId, a['id']),
                ]),
              ),
              _changes(context, t.auditBefore, a['before']),
              _changes(context, t.auditAfter, a['after']),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.actionClose),
        ),
      ],
    );
  }
}
