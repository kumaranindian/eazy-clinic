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

/// Append-only record of platform and clinic-setup actions.
class AuditPage extends StatelessWidget {
  const AuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TableListScreen(
      title: 'Audit log',
      subtitle:
          'Append-only record of who did what, when and why. Entries cannot be edited or deleted.',
      path: '/platform/audit-logs',
      noun: 'entries',
      nounOne: 'entry',
      dateFilter: const DateFilter(),
      filters: [
        ChoiceFilter(
          'Category',
          'targetType',
          allLabel: 'All categories',
          width: 210,
          // An action already names its category; the API takes one or the other.
          yieldsTo: 'action',
          options: [for (final c in auditCategories) (c, Fmt.humanize(c))],
        ),
        const TextFilter('Action', 'action', hint: 'e.g. tenant.suspended'),
        const TextFilter('Tenant ID', 'tenantId', hint: 'ten_…'),
        const TextFilter('Actor UID', 'actorUid'),
      ],
      emptyTitle: 'No audit entries',
      emptyMessage: 'Platform actions will be listed here as they happen.',
      onRowTap: (a) => showDialog<void>(
        context: context,
        builder: (_) => AuditEntryDialog(entry: a),
      ),
      rowSemanticLabel: (a) =>
          '${Fmt.humanize(a['action'])}, ${Fmt.dateTime(a['timestamp'])}',
      minTableWidth: 1180,
      columns: [
        EcTableColumn(
          label: 'When',
          flex: 2,
          cell: (a) => EcTableText(
            Fmt.date(a['timestamp']),
            secondary: RegionalDisplay.time(a['timestamp']),
          ),
        ),
        EcTableColumn(
          label: 'Action',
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
          label: 'Category',
          flex: 2,
          cell: (a) => EcTableText(
            a['targetType'] == null ? '—' : Fmt.humanize(a['targetType']),
          ),
        ),
        EcTableColumn(
          label: 'Target',
          flex: 2,
          cell: (a) => EcTableText(orDash(a['targetId'])),
        ),
        EcTableColumn(
          label: 'Clinic',
          flex: 2,
          cell: (a) => EcTableText(
            a['tenantId'] == null ? 'Platform' : '${a['tenantId']}',
          ),
        ),
        EcTableColumn(
          label: 'Actor',
          flex: 2,
          cell: (a) => EcTableText(
            Fmt.humanize(a['actorRole'] ?? 'system'),
            secondary: orDash(a['actorUid']),
          ),
        ),
        EcTableColumn(
          label: 'Reason',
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

  Widget _changes(String title, Object? values) {
    final map = values is Map ? values.cast<String, Object?>() : null;
    return Section(
      title: title,
      child: map == null || map.isEmpty
          ? Text('Nothing recorded.', style: EcTypography.bodySecondary)
          : KeyValues([
              for (final e in map.entries)
                (Fmt.humanize(e.key), _value(e.value)),
            ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = entry;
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
                title: 'Entry',
                child: KeyValues([
                  ('When', Fmt.dateTime(a['timestamp'])),
                  ('Action', a['action']),
                  if (a['outcome'] != null) ('Outcome', a['outcome']),
                  (
                    'Category',
                    a['targetType'] == null
                        ? null
                        : Fmt.humanize(a['targetType']),
                  ),
                  ('Target ID', a['targetId']),
                  ('Tenant ID', a['tenantId'] ?? 'Platform-level'),
                  ('Actor role', Fmt.humanize(a['actorRole'] ?? 'system')),
                  ('Actor UID', a['actorUid']),
                  ('Reason', a['reason']),
                  ('Request ID', a['requestId']),
                  ('Entry ID', a['id']),
                ]),
              ),
              _changes('Before', a['before']),
              _changes('After', a['after']),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
