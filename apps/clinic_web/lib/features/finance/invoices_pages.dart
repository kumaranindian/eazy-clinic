import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../laboratory/lab_pages.dart' show reportSaverProvider;
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'finance_kit.dart';
import 'payments_pages.dart';

const invoiceFilterStatuses = [
  'draft',
  'finalized',
  'partially_paid',
  'paid',
  'overdue',
  'cancelled',
  'partially_refunded',
  'refunded',
];

/// Invoice list with search by number and status filter.
class InvoicesPage extends ConsumerWidget {
  const InvoicesPage({this.initialStatus, super.key});

  /// Status filter to open with, e.g. `draft` from the clinic overview.
  final String? initialStatus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navInvoices,
      subtitle: t.invoicesSubtitle,
      path: '/billing/invoices',
      searchHint: t.invoicesSearchHint,
      statusOptions: invoiceFilterStatuses,
      initialStatus: invoiceFilterStatuses.contains(initialStatus)
          ? initialStatus
          : null,
      emptyTitle: t.invoicesEmptyTitle,
      emptyMessage: t.invoicesEmptyMessage,
      extraParams: {'branchId': ?branch},
      actions: [
        if (can(ref, ClinicPermission.billingCreate))
          sized(
            EcPrimaryButton(
              label: t.invoiceNew,
              icon: Icons.add,
              onPressed: () => context.go('/clinic/billing/invoices/new'),
            ),
          ),
      ],
      rowBuilder: (context, r) => RowCard(
        title:
            '${r['invoiceNumber'] == null ? t.statusDraft : context.ltr(r['invoiceNumber'])} · ${r['patientName']}',
        subtitle:
            '${context.ltr(r['patientMrn'] ?? '')} · ${Fmt.date(r['invoiceDate'])}'
            ' · ${t.invoiceDueOn(r['dueDate'] == null ? t.noValue : RegionalDisplay.shortDate(r['dueDate']))}',
        trailing: r['status'] == 'draft'
            ? Fmt.money(r['grandTotal'], r['currency'])
            : t.invoiceDueAmount(Fmt.money(r['outstanding'], r['currency'])),
        status: r['displayStatus'] ?? r['status'],
        onTap: () => context.go('/clinic/billing/invoices/${r['invoiceId']}'),
      ),
    );
  }
}

/// Starts a draft invoice for a patient (optionally from an appointment).
class NewInvoicePage extends ConsumerStatefulWidget {
  const NewInvoicePage({this.initial = const {}, super.key});

  final Map<String, String> initial;

  @override
  ConsumerState<NewInvoicePage> createState() => _NewInvoiceState();
}

class _NewInvoiceState extends ConsumerState<NewInvoicePage> {
  Map<String, Object?>? _patient;
  String? _branch;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final pid = widget.initial['patientId'];
    if (pid != null) {
      _patient = {
        'patientId': pid,
        'fullName': widget.initial['patientName'],
        'mrn': widget.initial['patientMrn'],
        'branchId': widget.initial['branchId'],
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final branches =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const <Json>[];
    final active = ref.watch(activeBranchProvider);
    final branch =
        _branch ??
        widget.initial['branchId'] ??
        (_patient?['branchId'] as String?) ??
        active ??
        (branches.length == 1 ? '${branches.single['branchId']}' : null);
    final appointmentId = widget.initial['appointmentId'];
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(title: t.invoiceNew, subtitle: t.invoiceNewSubtitle),
        Section(
          title: t.fieldPatient,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_patient != null)
                Text(
                  '${_patient!['fullName'] ?? t.fieldPatient} · ${context.ltr(_patient!['mrn'] ?? '')}',
                  style: EcTypography.bodyStrong,
                ),
              const SizedBox(height: EcSpacing.sm),
              sized(
                EcSecondaryButton(
                  label: _patient == null
                      ? t.finFindPatient
                      : t.finChangePatient,
                  icon: Icons.person_search_outlined,
                  onPressed: () async {
                    final p = await pickPatient(context);
                    if (p != null) setState(() => _patient = p);
                  },
                ),
              ),
            ],
          ),
        ),
        if (branches.length > 1)
          Section(
            title: t.fieldBranch,
            child: SizedBox(
              width: 320,
              child: EcDropdown<String>(
                label: t.fieldBranch,
                items: [for (final b in branches) '${b['branchId']}'],
                value: branch,
                itemLabel: (id) =>
                    '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                onChanged: (v) => setState(() => _branch = v),
              ),
            ),
          ),
        if (appointmentId != null)
          EcInlineMessage(
            tone: EcStatusTone.info,
            message: t.invoiceLinkedToAppointment,
          ),
        if (_error != null)
          EcInlineMessage(tone: EcStatusTone.error, message: _error!),
        const SizedBox(height: EcSpacing.md),
        sized(
          EcPrimaryButton(
            label: t.invoiceCreateDraft,
            onPressed: _patient == null || branch == null || _busy
                ? null
                : () async {
                    setState(() {
                      _busy = true;
                      _error = null;
                    });
                    try {
                      final inv = await ref
                          .read(controlPlaneRepositoryProvider)
                          .sendMap('POST', '/billing/invoices', {
                            'patientId': _patient!['patientId'],
                            'branchId': branch,
                            'appointmentId': ?appointmentId,
                          });
                      if (context.mounted) {
                        context.go(
                          '/clinic/billing/invoices/${inv['invoiceId']}',
                        );
                      }
                    } on ApiFailure catch (e) {
                      if (mounted) {
                        setState(() => _error = failureText(e, context.l10n));
                      }
                    } finally {
                      if (mounted) setState(() => _busy = false);
                    }
                  },
          ),
          220,
        ),
      ],
    );
  }
}

void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider);
}

/// One invoice: lines, totals, payments, adjustments and the actions its
/// status allows.
class InvoiceDetailPage extends ConsumerWidget {
  const InvoiceDetailPage({required this.invoiceId, super.key});

  final String invoiceId;

  Map<String, Object?> _input(Map<String, Object?> l) => {
    if (l['serviceId'] != null) ...{
      'serviceId': l['serviceId'],
      'description': l['description'],
    } else ...{
      'description': l['description'],
      'unitMinor': l['unitMinor'],
      'category': l['category'],
      if (l['taxRuleId'] != null) 'taxRuleId': l['taxRuleId'],
    },
    'quantity': l['quantity'],
    if (l['discountType'] != null)
      'discount': {'type': l['discountType'], 'value': l['discountValue']},
    if (l['taxExempt'] == true) ...{
      'taxExempt': true,
      'taxExemptReason': l['taxExemptReason'],
    },
  };

  Future<void> _setLines(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> inv,
    List<Map<String, Object?>> lines,
  ) => runAction(
    context,
    action: () => ref.read(controlPlaneRepositoryProvider).sendMap(
      'PATCH',
      '/billing/invoices/$invoiceId',
      {'lines': lines, 'expectedRev': inv['rev']},
    ),
    success: context.l10n.invoiceUpdated,
    after: () => _refresh(ref),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/billing/invoices/$invoiceId');
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (inv) {
        final status = '${inv['status']}';
        final cur = inv['currency'];
        String m(Object? v) => Fmt.money(v, cur);
        final draft = status == 'draft';
        final lines = ((inv['lines'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final allocations = ((inv['allocations'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final adjustments = ((inv['adjustments'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final outstanding = (inv['outstanding'] as int?) ?? 0;
        final canPay =
            const {
              'finalized',
              'partially_paid',
              'partially_refunded',
              'paid',
              'refunded',
            }.contains(status) &&
            outstanding > 0;
        final canAdjust = !draft && status != 'cancelled';
        final unpaid = ((inv['amountPaid'] as int?) ?? 0) == 0;
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: inv['invoiceNumber'] != null
                  ? t.invoiceTitleNumber(context.ltr(inv['invoiceNumber']))
                  : t.invoiceDraftTitle,
              subtitle:
                  '${inv['patientName']} · ${context.ltr(inv['patientMrn'] ?? '')} · '
                  '${inv['branchName'] ?? ''}',
              actions: [
                statusChip(inv['displayStatus'] ?? status),
                if (!draft)
                  TextButton(
                    key: const Key('invoice-pdf'),
                    onPressed: () => runAction(
                      context,
                      action: () async {
                        final bytes = await ref
                            .read(controlPlaneRepositoryProvider)
                            .downloadBytes('/billing/invoices/$invoiceId/pdf');
                        await ref.read(reportSaverProvider)(
                          '${inv['invoiceNumber']}.pdf',
                          bytes,
                        );
                      },
                      success: t.finPdfDownloaded,
                    ),
                    child: Text(t.finDownloadPdf),
                  ),
                TextButton(
                  onPressed: () => context.go(
                    '/clinic/billing/patients/${inv['patientId']}',
                  ),
                  child: Text(t.invoicePatientAccount),
                ),
              ],
            ),
            if (inv['overdue'] == true)
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.invoiceOverdueSince(
                  RegionalDisplay.shortDate(inv['dueDate']),
                  m(outstanding),
                ),
              ),
            Section(
              title: t.crumbDetails,
              child: KeyValues([
                (
                  t.invoiceDateLabel,
                  inv['invoiceDate'] == null
                      ? null
                      : RegionalDisplay.shortDate(inv['invoiceDate']),
                ),
                (
                  t.invoiceDueDateLabel,
                  inv['dueDate'] == null
                      ? null
                      : RegionalDisplay.shortDate(inv['dueDate']),
                ),
                (t.finCurrency, cur),
                (
                  t.statusFinalized,
                  inv['finalizedAt'] == null
                      ? null
                      : Fmt.dateTime(inv['finalizedAt']),
                ),
                (t.statusCancelled, inv['cancelReason']),
                (t.fieldNotes, inv['notes']),
              ]),
            ),
            Section(
              title: t.invoiceLines,
              trailing: draft && can(ref, ClinicPermission.billingEditDraft)
                  ? Wrap(
                      spacing: EcSpacing.sm,
                      children: [
                        sized(
                          EcSecondaryButton(
                            label: t.invoiceAddService,
                            icon: Icons.add,
                            onPressed: () =>
                                _addService(context, ref, inv, lines),
                          ),
                        ),
                        sized(
                          EcSecondaryButton(
                            label: t.invoiceCustomItem,
                            icon: Icons.edit_note,
                            onPressed: () =>
                                _addCustom(context, ref, inv, lines),
                          ),
                        ),
                      ],
                    )
                  : null,
              child: lines.isEmpty
                  ? Text(t.invoiceNoLines)
                  : Column(
                      children: [
                        for (var i = 0; i < lines.length; i++)
                          ListTile(
                            key: Key('line-$i'),
                            dense: true,
                            title: Text('${lines[i]['description']}'),
                            subtitle: Text(
                              [
                                t.invoiceLineQuantity(
                                  '${lines[i]['quantity']}',
                                  m(lines[i]['unitMinor']),
                                ),
                                if (lines[i]['lineDiscount'] != 0)
                                  t.invoiceLineDiscount(
                                    m(lines[i]['lineDiscount']),
                                  ),
                                if ((lines[i]['tax'] as int? ?? 0) > 0)
                                  t.invoiceLineTax(
                                    m(lines[i]['tax']),
                                    '${lines[i]['taxRuleName']}',
                                  ),
                              ].join(' · '),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  m(lines[i]['total']),
                                  style: EcTypography.bodyStrong,
                                ),
                                if (draft &&
                                    can(ref, ClinicPermission.billingEditDraft))
                                  IconButton(
                                    tooltip: t.invoiceRemoveLine,
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () =>
                                        _setLines(context, ref, inv, [
                                          for (var j = 0; j < lines.length; j++)
                                            if (j != i) _input(lines[j]),
                                        ]),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.invoiceTotals,
              trailing: draft && can(ref, ClinicPermission.billingApplyDiscount)
                  ? sized(
                      EcSecondaryButton(
                        label: t.invoiceDiscount,
                        icon: Icons.percent,
                        onPressed: () => _discount(context, ref, inv),
                      ),
                    )
                  : null,
              child: KeyValues([
                (t.invoiceSubtotal, m(inv['subtotal'])),
                (
                  t.invoiceDiscounts,
                  m(
                    inv['discountTotal'] ??
                        ((inv['lineDiscountTotal'] as int? ?? 0) +
                            (inv['invoiceDiscount'] as int? ?? 0)),
                  ),
                ),
                (t.invoiceTax, m(inv['taxTotal'])),
                (t.invoiceGrandTotal, m(inv['grandTotal'])),
                if ((inv['adjustmentDebits'] ?? 0) != 0)
                  (t.invoiceDebitNotes, m(inv['adjustmentDebits'])),
                if ((inv['adjustmentCredits'] ?? 0) != 0)
                  (t.invoiceCreditNotes, m(inv['adjustmentCredits'])),
                if (!draft) (t.statusPaid, m(inv['amountPaid'])),
                if ((inv['amountRefunded'] ?? 0) != 0)
                  (t.statusRefunded, m(inv['amountRefunded'])),
                if (!draft) (t.statusOutstanding, m(inv['outstanding'])),
              ]),
            ),
            if (allocations.isNotEmpty)
              Section(
                title: t.navPayments,
                child: Column(
                  children: [
                    for (final a in allocations)
                      ListTile(
                        dense: true,
                        title: Text(m(a['amount'])),
                        subtitle: Text(
                          '${a['source'] == 'credit' ? t.invoiceFromAdvanceCredit : t.finPayment} · ${Fmt.dateTime(a['createdAt'])}',
                        ),
                        trailing: a['paymentId'] == null
                            ? null
                            : TextButton(
                                onPressed: () => context.go(
                                  '/clinic/billing/payments/${a['paymentId']}',
                                ),
                                child: Text(t.actionOpen),
                              ),
                      ),
                  ],
                ),
              ),
            if (adjustments.isNotEmpty)
              Section(
                title: t.invoiceAdjustments,
                child: Column(
                  children: [
                    for (final a in adjustments)
                      ListTile(
                        dense: true,
                        title: Text(
                          '${context.ltr(a['number'])} · ${a['type'] == 'credit' ? t.invoiceCreditNote : t.invoiceDebitNote} · ${m(a['amount'])}',
                        ),
                        subtitle: Text('${a['reason']}'),
                      ),
                  ],
                ),
              ),
            Wrap(
              spacing: EcSpacing.md,
              runSpacing: EcSpacing.md,
              children: [
                if (draft && can(ref, ClinicPermission.billingFinalize))
                  sized(
                    EcPrimaryButton(
                      label: t.invoiceFinalize,
                      icon: Icons.lock_outline,
                      onPressed: lines.isEmpty
                          ? null
                          : () async {
                              final sure = await _confirm(
                                context,
                                t.invoiceFinalizeConfirmTitle,
                                t.invoiceFinalizeConfirmBody,
                                t.invoiceFinalizeAction,
                              );
                              if (sure && context.mounted) {
                                await runAction(
                                  context,
                                  action: () => repo.sendMap(
                                    'POST',
                                    '/billing/invoices/$invoiceId/finalize',
                                  ),
                                  success: t.invoiceFinalized,
                                  after: () => _refresh(ref),
                                );
                              }
                            },
                    ),
                  ),
                if (canPay && can(ref, ClinicPermission.paymentCollect))
                  sized(
                    EcPrimaryButton(
                      label: t.paymentCollect,
                      icon: Icons.payments_outlined,
                      onPressed: () => collectPayment(context, ref, inv),
                    ),
                  ),
                if (canAdjust && can(ref, ClinicPermission.billingAdjust))
                  sized(
                    EcSecondaryButton(
                      label: t.invoiceCreditDebitNote,
                      icon: Icons.tune,
                      onPressed: () => _adjust(context, ref),
                    ),
                  ),
                if (status != 'cancelled' &&
                    unpaid &&
                    can(ref, ClinicPermission.billingCancel))
                  sized(
                    EcSecondaryButton(
                      label: t.invoiceCancel,
                      icon: Icons.cancel_outlined,
                      onPressed: () async {
                        final reason = await askReason(
                          context,
                          title: t.invoiceCancel,
                          message: t.invoiceCancelMessage,
                          confirmLabel: t.invoiceCancel,
                        );
                        if (reason != null && context.mounted) {
                          await runAction(
                            context,
                            action: () => repo.sendMap(
                              'POST',
                              '/billing/invoices/$invoiceId/cancel',
                              {'reason': reason},
                            ),
                            success: t.invoiceCancelled,
                            after: () => _refresh(ref),
                          );
                        }
                      },
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<bool> _confirm(
    BuildContext context,
    String title,
    String message,
    String label,
  ) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(label),
            ),
          ],
        ),
      ) ??
      false;

  Future<void> _addService(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> inv,
    List<Map<String, Object?>> lines,
  ) async {
    final services = await ref.read(controlPlaneRepositoryProvider).getList(
      '/billing/services',
      {'status': 'active', 'limit': '100'},
    );
    if (!context.mounted) return;
    if (services.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.invoiceCatalogueEmpty)),
      );
      return;
    }
    final t = context.l10n;
    String label(Map<String, Object?> s) =>
        '${s['name']} — ${Fmt.money(s['amountMinor'], s['currency'])}';
    final v = await showRecordDialog(
      context,
      title: t.invoiceAddService,
      note: t.invoiceAddServiceNote,
      fields: [
        FieldSpec(
          'service',
          t.finService,
          kind: FieldKind.choice,
          options: [for (final s in services) label(s)],
          required: true,
        ),
        FieldSpec('quantity', t.finQuantity, required: true, maxLength: 4),
      ],
      initial: const {'quantity': '1'},
    );
    if (v == null || !context.mounted) return;
    final s = services.firstWhere((s) => label(s) == v['service']);
    final qty = int.tryParse('${v['quantity']}');
    if (qty == null || qty < 1) return;
    await _setLines(context, ref, inv, [
      for (final l in lines) _input(l),
      {'serviceId': s['serviceId'], 'quantity': qty},
    ]);
  }

  Future<void> _addCustom(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> inv,
    List<Map<String, Object?>> lines,
  ) async {
    final t = context.l10n;
    final v = await showRecordDialog(
      context,
      title: t.invoiceCustomItem,
      note: t.invoiceCustomItemNote,
      fields: [
        FieldSpec('description', t.fieldDescription, required: true),
        FieldSpec(
          'amount',
          t.finUnitPrice,
          kind: FieldKind.money,
          required: true,
          maxLength: 12,
        ),
        FieldSpec('quantity', t.finQuantity, required: true, maxLength: 4),
      ],
      initial: const {'quantity': '1'},
    );
    if (v == null || !context.mounted) return;
    final unit = parseMinor('${v['amount']}');
    final qty = int.tryParse('${v['quantity']}');
    if (unit == null || qty == null || qty < 1) return;
    await _setLines(context, ref, inv, [
      for (final l in lines) _input(l),
      {
        'description': v['description'],
        'unitMinor': unit,
        'quantity': qty,
        'category': 'custom',
      },
    ]);
  }

  Future<void> _discount(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> inv,
  ) async {
    final t = context.l10n;
    final types = LabeledChoices(const [
      'percent',
      'fixed',
    ], (v) => v == 'percent' ? t.discountTypePercent : t.discountTypeFixed);
    final v = await showRecordDialog(
      context,
      title: t.invoiceDiscountTitle,
      note: t.invoiceDiscountNote,
      fields: [
        FieldSpec(
          'type',
          t.fieldType,
          kind: FieldKind.choice,
          options: types.options,
        ),
        FieldSpec('value', t.invoiceDiscountValue, maxLength: 12),
      ],
    );
    if (v == null || !context.mounted) return;
    Object? discount;
    final type = types.valueOf(v['type']);
    if (type != null && v['value'] != null) {
      final value = type == 'percent'
          ? parseBps('${v['value']}')
          : parseMinor('${v['value']}');
      if (value == null) return;
      discount = {'type': type, 'value': value};
    }
    await runAction(
      context,
      action: () => ref.read(controlPlaneRepositoryProvider).sendMap(
        'PATCH',
        '/billing/invoices/$invoiceId',
        {'discount': discount, 'expectedRev': inv['rev']},
      ),
      success: t.invoiceDiscountApplied,
      after: () => _refresh(ref),
    );
  }

  Future<void> _adjust(BuildContext context, WidgetRef ref) async {
    final t = context.l10n;
    final types = LabeledChoices(const [
      'credit',
      'debit',
    ], (v) => v == 'credit' ? t.noteTypeCredit : t.noteTypeDebit);
    final v = await showRecordDialog(
      context,
      title: t.invoiceAdjustTitle,
      note: t.invoiceAdjustNote,
      fields: [
        FieldSpec(
          'type',
          t.fieldType,
          kind: FieldKind.choice,
          options: types.options,
          required: true,
        ),
        FieldSpec(
          'amount',
          t.fieldAmount,
          kind: FieldKind.money,
          required: true,
          maxLength: 12,
        ),
        FieldSpec('reason', t.fieldReason, required: true, maxLength: 300),
      ],
    );
    if (v == null || !context.mounted) return;
    final amount = parseMinor('${v['amount']}');
    if (amount == null) return;
    await runAction(
      context,
      action: () => ref.read(controlPlaneRepositoryProvider).sendMap(
        'POST',
        '/billing/invoices/$invoiceId/adjustments',
        {
          'type': types.valueOf(v['type']),
          'amountMinor': amount,
          'reason': v['reason'],
        },
      ),
      success: t.invoiceNoteRecorded,
      after: () => _refresh(ref),
    );
  }
}
