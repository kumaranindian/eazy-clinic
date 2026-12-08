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

const _baseMethods = ['cash', 'upi', 'card', 'bank_transfer', 'cheque'];

void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider);
}

/// Methods the clinic accepts (built-in plus any it configured).
Future<List<String>> paymentMethodsOf(WidgetRef ref) async {
  try {
    final s = await ref
        .read(controlPlaneRepositoryProvider)
        .getMap('/billing/gateway');
    final m = ((s['methods'] as List?) ?? const []).cast<String>();
    return m.isEmpty ? _baseMethods : m;
  } on ApiFailure {
    return _baseMethods;
  }
}

/// Records a payment that staff received for [inv]. The server calculates the
/// balance; the Idempotency-Key makes a repeated tap safe.
Future<void> collectPayment(
  BuildContext context,
  WidgetRef ref,
  Map<String, Object?> inv,
) async {
  final methods = await paymentMethodsOf(ref);
  if (!context.mounted) return;
  final due = inv['outstanding'] as int? ?? 0;
  final t = context.l10n;
  final choices = LabeledChoices(methods, (m) => paymentMethodLabel(t, m));
  final v = await showRecordDialog(
    context,
    title: t.paymentCollect,
    note: t.paymentCollectNote(Fmt.money(due, inv['currency'])),
    confirmLabel: t.paymentRecord,
    initial: {'amount': minorToInput(due), 'method': choices.labelFor('cash')},
    fields: [
      FieldSpec(
        'amount',
        t.paymentAmountReceived,
        kind: FieldKind.money,
        required: true,
        maxLength: 12,
      ),
      FieldSpec(
        'method',
        t.paymentMethod,
        kind: FieldKind.choice,
        options: choices.options,
        required: true,
      ),
      FieldSpec('reference', t.paymentReferenceHint, maxLength: 100),
      FieldSpec(
        'notes',
        t.fieldNotes,
        kind: FieldKind.multiline,
        maxLength: 500,
      ),
    ],
  );
  if (v == null || !context.mounted) return;
  final amount = parseMinor('${v['amount']}');
  if (amount == null) return;
  Map<String, Object?>? payment;
  final ok = await runAction(
    context,
    action: () async {
      payment = await ref
          .read(controlPlaneRepositoryProvider)
          .sendMap(
            'POST',
            '/billing/payments',
            {
              'patientId': inv['patientId'],
              'branchId': inv['branchId'],
              'amountMinor': amount,
              'method': choices.valueOf(v['method']),
              'reference': ?v['reference'],
              'notes': ?v['notes'],
              'allocations': [
                {'invoiceId': inv['invoiceId'], 'amountMinor': amount},
              ],
            },
            {'Idempotency-Key': newIdempotencyKey()},
          );
    },
    success: t.paymentRecorded,
    after: () => _refresh(ref),
  );
  final receipt = payment?['receipt'];
  if (ok && receipt is Map<String, Object?> && context.mounted) {
    context.go('/clinic/billing/receipts/${receipt['receiptId']}');
  }
}

/// Records an advance payment that becomes patient credit.
Future<void> recordAdvance(
  BuildContext context,
  WidgetRef ref, {
  required String patientId,
  required String branchId,
}) async {
  final methods = await paymentMethodsOf(ref);
  if (!context.mounted) return;
  final t = context.l10n;
  final choices = LabeledChoices(methods, (m) => paymentMethodLabel(t, m));
  final v = await showRecordDialog(
    context,
    title: t.paymentRecordAdvance,
    note: t.paymentAdvanceNote,
    confirmLabel: t.paymentRecordAdvance,
    initial: {'method': choices.labelFor('cash')},
    fields: [
      FieldSpec(
        'amount',
        t.paymentAmountReceived,
        kind: FieldKind.money,
        required: true,
        maxLength: 12,
      ),
      FieldSpec(
        'method',
        t.paymentMethod,
        kind: FieldKind.choice,
        options: choices.options,
        required: true,
      ),
      FieldSpec('reference', t.paymentReference, maxLength: 100),
    ],
  );
  if (v == null || !context.mounted) return;
  final amount = parseMinor('${v['amount']}');
  if (amount == null) return;
  await runAction(
    context,
    action: () async {
      await ref
          .read(controlPlaneRepositoryProvider)
          .sendMap(
            'POST',
            '/billing/patient-credits',
            {
              'kind': 'advance',
              'patientId': patientId,
              'branchId': branchId,
              'amountMinor': amount,
              'method': choices.valueOf(v['method']),
              'reference': ?v['reference'],
            },
            {'Idempotency-Key': newIdempotencyKey()},
          );
    },
    success: t.paymentAdvanceRecorded,
    after: () => _refresh(ref),
  );
}

/// Payments received, newest first.
class PaymentsPage extends ConsumerWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navPayments,
      subtitle: t.paymentsSubtitle,
      path: '/billing/payments',
      searchHint: t.paymentsSearchHint,
      extraDropdown: (t.paymentMethod, 'method', _baseMethods),
      extraOptionLabel: (context, v) => paymentMethodLabel(context.l10n, v),
      extraParams: {'branchId': ?branch},
      emptyTitle: t.paymentsEmptyTitle,
      emptyMessage: t.paymentsEmptyMessage,
      rowBuilder: (context, r) => RowCard(
        title: '${context.ltr(r['receiptNumber'])} · ${r['patientName']}',
        subtitle:
            '${paymentMethodLabel(t, r['method'])} · ${Fmt.dateTime(r['receivedAt'])}',
        trailing: Fmt.money(r['amount'], r['currency']),
        status: r['status'],
        onTap: () => context.go('/clinic/billing/payments/${r['paymentId']}'),
      ),
    );
  }
}

/// A payment with its allocations and refunds; the place to ask for a refund.
class PaymentDetailPage extends ConsumerWidget {
  const PaymentDetailPage({required this.paymentId, super.key});

  final String paymentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/billing/payments/$paymentId');
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (p) {
        final cur = p['currency'];
        String m(Object? v) => Fmt.money(v, cur);
        final allocations = ((p['allocations'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final refunds = ((p['refunds'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.paymentTitle(context.ltr(p['receiptNumber'])),
              subtitle:
                  '${p['patientName']} · ${context.ltr(p['patientMrn'] ?? '')}',
              actions: [
                statusChip(p['status']),
                sized(
                  EcSecondaryButton(
                    label: t.paymentViewReceipt,
                    icon: Icons.receipt_long_outlined,
                    onPressed: () => context.go(
                      '/clinic/billing/receipts/${p['receiptId']}',
                    ),
                  ),
                ),
              ],
            ),
            Section(
              title: t.crumbDetails,
              child: KeyValues([
                (t.fieldAmount, m(p['amount'])),
                (t.paymentMethod, paymentMethodLabel(t, p['method'])),
                (
                  t.finReference,
                  p['reference'] == null ? null : context.ltr(p['reference']),
                ),
                (t.paymentReceived, Fmt.dateTime(p['receivedAt'])),
                (
                  t.paymentReceivedBy,
                  p['receivedByRole'] == null
                      ? ''
                      : memberRoleLabel(t, p['receivedByRole']),
                ),
                (t.paymentAppliedToInvoices, m(p['allocatedTotal'])),
                if ((p['advanceAmount'] ?? 0) != 0)
                  (t.paymentAdvanceCredit, m(p['advanceAmount'])),
                (t.statusRefunded, m(p['refundedTotal'])),
                (t.fieldNotes, p['notes']),
              ]),
            ),
            Section(
              title: t.paymentAppliedTo,
              child: allocations.isEmpty
                  ? Text(t.paymentKeptAsAdvance)
                  : Column(
                      children: [
                        for (final a in allocations)
                          ListTile(
                            dense: true,
                            title: Text(
                              '${context.ltr(a['invoiceNumber'] ?? a['invoiceId'])} · ${m(a['amount'])}',
                            ),
                            trailing: TextButton(
                              onPressed: () => context.go(
                                '/clinic/billing/invoices/${a['invoiceId']}',
                              ),
                              child: Text(t.actionOpen),
                            ),
                          ),
                      ],
                    ),
            ),
            if (refunds.isNotEmpty)
              Section(
                title: t.navRefunds,
                child: Column(
                  children: [
                    for (final r in refunds)
                      ListTile(
                        dense: true,
                        title: Text(m(r['amount'])),
                        trailing: statusChip(r['status']),
                        onTap: () => context.go(
                          '/clinic/billing/refunds/${r['refundId']}',
                        ),
                      ),
                  ],
                ),
              ),
            if (can(ref, ClinicPermission.refundRequest))
              sized(
                EcSecondaryButton(
                  label: t.refundRequest,
                  icon: Icons.undo,
                  onPressed: () => _requestRefund(context, ref, p, allocations),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _requestRefund(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> p,
    List<Map<String, Object?>> allocations,
  ) async {
    String label(Map<String, Object?> a) =>
        '${a['invoiceNumber'] ?? a['invoiceId']} — ${Fmt.money(a['amount'], p['currency'])}';
    final t = context.l10n;
    final v = await showRecordDialog(
      context,
      title: t.refundRequest,
      note: t.refundRequestNote,
      confirmLabel: t.refundRequest,
      fields: [
        if (allocations.isNotEmpty)
          FieldSpec(
            'invoice',
            t.refundInvoiceAgainst,
            kind: FieldKind.choice,
            options: [for (final a in allocations) label(a)],
          ),
        FieldSpec(
          'amount',
          t.refundAmount,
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
    final alloc = allocations.where((a) => label(a) == v['invoice']);
    await runAction(
      context,
      action: () async {
        await ref
            .read(controlPlaneRepositoryProvider)
            .sendMap(
              'POST',
              '/billing/refunds',
              {
                'paymentId': paymentId,
                if (alloc.isNotEmpty) 'invoiceId': alloc.first['invoiceId'],
                'amountMinor': amount,
                'reason': v['reason'],
              },
              {'Idempotency-Key': newIdempotencyKey()},
            );
      },
      success: t.refundRequested,
      after: () => _refresh(ref),
    );
  }
}

/// A receipt as it would be printed. Opening it again never creates a payment.
class ReceiptPage extends ConsumerWidget {
  const ReceiptPage({required this.receiptId, super.key});

  final String receiptId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/billing/receipts/$receiptId');
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (r) {
        final cur = r['currency'];
        String m(Object? v) => Fmt.money(v, cur);
        final clinic = (r['clinic'] as Map?) ?? const {};
        final address = clinic['address'];
        final invoices = ((r['invoices'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.receiptTitle(context.ltr(r['receiptNumber'])),
              subtitle: t.receiptSubtitle,
              actions: [
                TextButton(
                  key: const Key('receipt-pdf'),
                  onPressed: () => runAction(
                    context,
                    action: () async {
                      final bytes = await ref
                          .read(controlPlaneRepositoryProvider)
                          .downloadBytes(
                            '/billing/receipts/${r['receiptId']}/pdf',
                          );
                      await ref.read(reportSaverProvider)(
                        '${r['receiptNumber']}.pdf',
                        bytes,
                      );
                    },
                    success: t.finPdfDownloaded,
                  ),
                  child: Text(t.finDownloadPdf),
                ),
                TextButton(
                  onPressed: () =>
                      context.go('/clinic/billing/payments/${r['paymentId']}'),
                  child: Text(t.finPayment),
                ),
              ],
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: EcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${clinic['name'] ?? t.finClinic}',
                        style: EcTypography.sectionTitle,
                      ),
                      if (clinic['branchName'] != null)
                        Text(
                          '${clinic['branchName']}',
                          style: EcTypography.bodySecondary,
                        ),
                      if (address is Map)
                        Text(
                          [
                                address['line1'],
                                address['city'],
                                address['state'],
                                address['postalCode'],
                              ]
                              .where((e) => e != null && '$e'.isNotEmpty)
                              .join(', '),
                          style: EcTypography.bodySecondary,
                        ),
                      if (clinic['phone'] != null)
                        EcLtrText(
                          '${clinic['phone']}',
                          style: EcTypography.bodySecondary,
                        ),
                      const Divider(height: EcSpacing.xl),
                      KeyValues([
                        (t.receiptNumber, context.ltr(r['receiptNumber'])),
                        (t.fieldDate, Fmt.dateTime(r['receivedAt'])),
                        (
                          t.fieldPatient,
                          '${r['patientName']} (${context.ltr(r['patientMrn'] ?? '')})',
                        ),
                        (t.paymentMethod, paymentMethodLabel(t, r['method'])),
                        (
                          t.finReference,
                          r['reference'] == null
                              ? null
                              : context.ltr(r['reference']),
                        ),
                        (
                          t.paymentReceivedBy,
                          r['receivedByRole'] == null
                              ? null
                              : memberRoleLabel(t, r['receivedByRole']),
                        ),
                      ]),
                      const SizedBox(height: EcSpacing.md),
                      for (final i in invoices)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            t.invoiceTitleNumber(
                              context.ltr(i['invoiceNumber']),
                            ),
                          ),
                          subtitle: Text(
                            t.receiptBalanceAfter(m(i['outstandingAfter'])),
                          ),
                          trailing: Text(m(i['amount'])),
                        ),
                      if ((r['advanceAmount'] ?? 0) != 0)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(t.receiptAdvanceKept),
                          trailing: Text(m(r['advanceAmount'])),
                        ),
                      const Divider(height: EcSpacing.xl),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              t.paymentAmountReceived,
                              style: EcTypography.bodyStrong,
                            ),
                          ),
                          Text(
                            m(r['amount']),
                            key: const Key('receipt-amount'),
                            style: EcTypography.sectionTitle,
                          ),
                        ],
                      ),
                      const SizedBox(height: EcSpacing.sm),
                      Text(
                        t.receiptPatientOutstanding(
                          m(r['patientOutstandingNow']),
                        ),
                        style: EcTypography.bodySecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// A patient's money: what is owed, advance credit, and the actions on both.
class PatientBillingPage extends ConsumerWidget {
  const PatientBillingPage({required this.patientId, super.key});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cq = Query('/billing/patients/$patientId/credits');
    final iq = Query('/billing/invoices', {
      'patientId': patientId,
      'limit': '50',
    });
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.invoicePatientAccount,
          subtitle: t.patientAccountSubtitle,
        ),
        AsyncBody(
          value: ref.watch(listProvider(iq)),
          onRetry: () => ref.invalidate(listProvider(iq)),
          builder: (invoices) {
            final open = [
              for (final i in invoices)
                if (((i['outstanding'] as int?) ?? 0) > 0 &&
                    i['status'] != 'cancelled' &&
                    i['status'] != 'draft')
                  i,
            ];
            final total = open.fold<int>(
              0,
              (a, i) => a + (i['outstanding'] as int),
            );
            final branchId = invoices.isEmpty
                ? null
                : '${invoices.first['branchId']}';
            return Section(
              title: t.statusOutstanding,
              trailing: can(ref, ClinicPermission.billingCreate)
                  ? sized(
                      EcSecondaryButton(
                        label: t.invoiceNew,
                        icon: Icons.add,
                        onPressed: () =>
                            context.go('/clinic/billing/invoices/new'),
                      ),
                    )
                  : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Fmt.money(
                      total,
                      invoices.isEmpty ? null : invoices.first['currency'],
                    ),
                    key: const Key('patient-outstanding'),
                    style: EcTypography.sectionTitle,
                  ),
                  if (open.isEmpty) Text(t.patientNothingOwed),
                  for (final i in open)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${context.ltr(i['invoiceNumber'])} · ${t.invoiceDueOn(RegionalDisplay.shortDate(i['dueDate']))}',
                      ),
                      trailing: Text(
                        Fmt.money(i['outstanding'], i['currency']),
                      ),
                      onTap: () => context.go(
                        '/clinic/billing/invoices/${i['invoiceId']}',
                      ),
                    ),
                  if (branchId == null) const SizedBox.shrink(),
                ],
              ),
            );
          },
        ),
        AsyncBody(
          value: ref.watch(mapProvider(cq)),
          onRetry: () => ref.invalidate(mapProvider(cq)),
          builder: (c) {
            final cur = c['currency'];
            final sources = ((c['sources'] as List?) ?? const [])
                .cast<Map<String, Object?>>();
            final ledger = ((c['ledger'] as List?) ?? const [])
                .cast<Map<String, Object?>>();
            return Section(
              title: t.patientAdvanceCredit,
              trailing: can(ref, ClinicPermission.paymentRecordAdvance)
                  ? sized(
                      EcSecondaryButton(
                        label: t.paymentRecordAdvance,
                        icon: Icons.add_card,
                        onPressed: () async {
                          final b =
                              ref.read(activeBranchProvider) ??
                              await _firstBranch(ref);
                          if (b != null && context.mounted) {
                            await recordAdvance(
                              context,
                              ref,
                              patientId: patientId,
                              branchId: b,
                            );
                          }
                        },
                      ),
                    )
                  : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Fmt.money(c['balance'], cur),
                    key: const Key('credit-balance'),
                    style: EcTypography.sectionTitle,
                  ),
                  Text(
                    t.patientAvailableCredit,
                    style: EcTypography.bodySecondary,
                  ),
                  if (sources.isNotEmpty &&
                      can(ref, ClinicPermission.paymentAllocate))
                    Padding(
                      padding: const EdgeInsets.only(top: EcSpacing.sm),
                      child: sized(
                        EcSecondaryButton(
                          label: t.patientApplyCreditToInvoice,
                          onPressed: () =>
                              _applyCredit(context, ref, sources, cur),
                        ),
                      ),
                    ),
                  const SizedBox(height: EcSpacing.md),
                  if (ledger.isEmpty) Text(t.patientNoCreditHistory),
                  for (final e in ledger.take(20))
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${_ledgerType(t, e['type'])} · ${Fmt.money(e['amount'], cur)}',
                      ),
                      subtitle: Text(
                        '${Fmt.dateTime(e['createdAt'])} · ${t.patientLedgerBalance(Fmt.money(e['balanceAfter'], cur))}',
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  static String _ledgerType(AppLocalizations t, Object? type) =>
      switch ('$type') {
        'advance_in' => t.creditAdvanceIn,
        'applied' => t.creditApplied,
        'refund_out' => t.creditRefundOut,
        _ => Fmt.humanize(type),
      };

  Future<String?> _firstBranch(WidgetRef ref) async {
    final b = await ref.read(controlPlaneRepositoryProvider).getList(
      '/branches',
      {'limit': '5'},
    );
    return b.isEmpty ? null : '${b.first['branchId']}';
  }

  Future<void> _applyCredit(
    BuildContext context,
    WidgetRef ref,
    List<Map<String, Object?>> sources,
    Object? cur,
  ) async {
    final invoices = await ref.read(controlPlaneRepositoryProvider).getList(
      '/billing/invoices',
      {'patientId': patientId, 'limit': '50'},
    );
    final open = [
      for (final i in invoices)
        if (((i['outstanding'] as int?) ?? 0) > 0 &&
            i['status'] != 'cancelled' &&
            i['status'] != 'draft')
          i,
    ];
    if (!context.mounted) return;
    final t = context.l10n;
    if (open.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.patientNoOutstandingInvoice)));
      return;
    }
    String il(Map<String, Object?> i) => t.patientInvoiceDueChoice(
      context.ltr(i['invoiceNumber']),
      Fmt.money(i['outstanding'], cur),
    );
    final v = await showRecordDialog(
      context,
      title: t.patientApplyCredit,
      note: t.patientApplyCreditNote,
      confirmLabel: t.patientApplyCredit,
      fields: [
        FieldSpec(
          'invoice',
          t.invoiceField,
          kind: FieldKind.choice,
          options: [for (final i in open) il(i)],
          required: true,
        ),
        FieldSpec(
          'amount',
          t.fieldAmount,
          kind: FieldKind.money,
          required: true,
          maxLength: 12,
        ),
      ],
    );
    if (v == null || !context.mounted) return;
    final amount = parseMinor('${v['amount']}');
    if (amount == null) return;
    final inv = open.firstWhere((i) => il(i) == v['invoice']);
    await runAction(
      context,
      action: () async {
        await ref
            .read(controlPlaneRepositoryProvider)
            .sendMap(
              'POST',
              '/billing/patient-credits/${sources.first['entryId']}/allocations',
              {
                'allocations': [
                  {'invoiceId': inv['invoiceId'], 'amountMinor': amount},
                ],
              },
              {'Idempotency-Key': newIdempotencyKey()},
            );
      },
      success: t.patientCreditApplied,
      after: () => _refresh(ref),
    );
  }
}
