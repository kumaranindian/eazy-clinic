import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'finance_kit.dart';
import 'payments_pages.dart' show paymentMethodsOf;

void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider);
}

// ------------------------------------------------------------------ refunds

class RefundsPage extends ConsumerWidget {
  const RefundsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navRefunds,
      subtitle: t.refundsSubtitle,
      path: '/billing/refunds',
      statusOptions: const [
        'requested',
        'approved',
        'rejected',
        'processing',
        'completed',
        'failed',
      ],
      searchHint: t.finFilterByStatus,
      extraParams: {'branchId': ?branch},
      emptyTitle: t.refundsEmptyTitle,
      emptyMessage: t.refundsEmptyMessage,
      rowBuilder: (context, r) => RowCard(
        title: '${r['patientName']} · ${Fmt.money(r['amount'], r['currency'])}',
        subtitle:
            '${r['invoiceNumber'] == null ? t.refundAdvance : context.ltr(r['invoiceNumber'])} · ${Fmt.dateTime(r['requestedAt'])} · ${r['reason']}',
        status: r['status'],
        onTap: () => context.go('/clinic/billing/refunds/${r['refundId']}'),
      ),
    );
  }
}

class RefundDetailPage extends ConsumerWidget {
  const RefundDetailPage({required this.refundId, super.key});

  final String refundId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/billing/refunds/$refundId');
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (r) {
        final status = '${r['status']}';
        final history = ((r['history'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final t = context.l10n;
        Future<void> act(String action, Map<String, Object?> body, String ok) =>
            runAction(
              context,
              action: () async => repo.sendMap(
                'POST',
                '/billing/refunds/$refundId/$action',
                body,
              ),
              success: ok,
              after: () => _refresh(ref),
            );
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.refundTitle(Fmt.money(r['amount'], r['currency'])),
              subtitle:
                  '${r['patientName']} · ${r['invoiceNumber'] == null ? t.refundAdvanceCredit : context.ltr(r['invoiceNumber'])}',
              actions: [
                statusChip(status),
                TextButton(
                  onPressed: () =>
                      context.go('/clinic/billing/payments/${r['paymentId']}'),
                  child: Text(t.refundOriginalPayment),
                ),
              ],
            ),
            Section(
              title: t.crumbDetails,
              child: KeyValues([
                (t.fieldReason, r['reason']),
                (t.refundRequestedAt, Fmt.dateTime(r['requestedAt'])),
                (
                  t.statusApproved,
                  r['approvedAt'] == null
                      ? null
                      : Fmt.dateTime(r['approvedAt']),
                ),
                (
                  t.refundPaidBackBy,
                  r['method'] == null
                      ? null
                      : paymentMethodLabel(t, r['method']),
                ),
                (
                  t.finReference,
                  r['reference'] == null ? null : context.ltr(r['reference']),
                ),
                (t.refundAttempts, r['attempts']),
                (t.refundFailure, r['failureReason']),
                (t.statusRejected, r['rejectReason']),
              ]),
            ),
            Section(
              title: t.finHistory,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(statusLabel(t, h['status'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${memberRoleLabel(t, h['role'])}${h['note'] == null ? '' : ' · ${h['note']}'}',
                      ),
                    ),
                ],
              ),
            ),
            Wrap(
              spacing: EcSpacing.md,
              runSpacing: EcSpacing.md,
              children: [
                if (status == 'requested' &&
                    can(ref, ClinicPermission.refundApprove))
                  sized(
                    EcPrimaryButton(
                      label: t.finApprove,
                      onPressed: () => act('approve', {}, t.refundApproved),
                    ),
                  ),
                if (const {
                      'requested',
                      'approved',
                      'failed',
                    }.contains(status) &&
                    can(ref, ClinicPermission.refundApprove))
                  sized(
                    EcSecondaryButton(
                      label: status == 'failed' ? t.refundAbandon : t.finReject,
                      onPressed: () async {
                        final reason = await askReason(
                          context,
                          title: t.refundRejectTitle,
                          message: t.refundRejectMessage,
                          confirmLabel: t.finReject,
                        );
                        if (reason != null && context.mounted) {
                          await act('reject', {
                            'reason': reason,
                          }, t.refundRejected);
                        }
                      },
                    ),
                  ),
                if (const {
                      'approved',
                      'processing',
                      'failed',
                    }.contains(status) &&
                    can(ref, ClinicPermission.refundProcess))
                  sized(
                    EcPrimaryButton(
                      label: status == 'failed'
                          ? t.refundRetryPayout
                          : t.refundRecordPayout,
                      onPressed: () async {
                        final methods = await paymentMethodsOf(ref);
                        if (!context.mounted) return;
                        final outcomes = LabeledChoices(const [
                          'completed',
                          'processing',
                          'failed',
                        ], (o) => statusLabel(t, o));
                        final payMethods = LabeledChoices(
                          methods,
                          (m) => paymentMethodLabel(t, m),
                        );
                        final v = await showRecordDialog(
                          context,
                          title: t.refundRecordPayout,
                          note: t.refundRecordPayoutNote,
                          confirmLabel: t.save,
                          initial: {
                            'outcome': outcomes.labelFor('completed'),
                            'method': payMethods.labelFor('cash'),
                          },
                          fields: [
                            FieldSpec(
                              'outcome',
                              t.refundOutcome,
                              kind: FieldKind.choice,
                              options: outcomes.options,
                              required: true,
                            ),
                            FieldSpec(
                              'method',
                              t.paymentMethod,
                              kind: FieldKind.choice,
                              options: payMethods.options,
                            ),
                            FieldSpec(
                              'reference',
                              t.paymentReference,
                              maxLength: 100,
                            ),
                            FieldSpec(
                              'failureReason',
                              t.refundFailureReason,
                              maxLength: 300,
                            ),
                          ],
                        );
                        if (v == null || !context.mounted) return;
                        await act('complete', {
                          ...v,
                          'outcome': ?outcomes.valueOf(v['outcome']),
                          if (v['method'] != null)
                            'method': payMethods.valueOf(v['method']),
                        }, t.refundUpdated);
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
}

// ----------------------------------------------------------------- expenses

class ExpensesPage extends ConsumerWidget {
  const ExpensesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final t = context.l10n;
    return ListScreen(
      title: t.navExpenses,
      subtitle: t.expensesSubtitle,
      path: '/expenses',
      statusOptions: const [
        'draft',
        'submitted',
        'approved',
        'rejected',
        'paid',
      ],
      searchHint: t.finFilterByStatus,
      extraParams: {'branchId': ?branch},
      emptyTitle: t.expensesEmptyTitle,
      emptyMessage: t.expensesEmptyMessage,
      actions: [
        if (can(ref, ClinicPermission.expenseCreate))
          sized(
            EcPrimaryButton(
              label: t.expenseNew,
              icon: Icons.add,
              onPressed: () => _editExpense(context, ref),
            ),
          ),
        if (can(ref, ClinicPermission.billingSettingsManage))
          sized(
            EcSecondaryButton(
              label: t.expenseCategories,
              onPressed: () => context.go('/clinic/expenses/categories'),
            ),
          ),
      ],
      rowBuilder: (context, r) => RowCard(
        title: '${r['description']}',
        subtitle:
            '${r['categoryName']} · ${RegionalDisplay.shortDate(r['expenseDate'])} · ${r['vendor'] ?? t.expenseNoVendor}',
        trailing: Fmt.money(r['amount'], r['currency']),
        status: r['status'],
        onTap: () => context.go('/clinic/expenses/${r['expenseId']}'),
      ),
    );
  }
}

Future<void> _editExpense(
  BuildContext context,
  WidgetRef ref, {
  Map<String, Object?>? existing,
}) async {
  final repo = ref.read(controlPlaneRepositoryProvider);
  final cats = await repo.getList('/expenses/categories');
  final active = cats.where((c) => c['status'] == 'active').toList();
  if (!context.mounted) return;
  if (active.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.expenseAddCategoryFirst)),
    );
    return;
  }
  final methods = await paymentMethodsOf(ref);
  if (!context.mounted) return;
  final t = context.l10n;
  final payMethods = LabeledChoices(methods, (m) => paymentMethodLabel(t, m));
  String? catName(Object? id) {
    for (final c in active) {
      if (c['categoryId'] == id) return '${c['name']}';
    }
    return null;
  }

  final v = await showRecordDialog(
    context,
    title: existing == null ? t.expenseNew : t.expenseEdit,
    confirmLabel: t.save,
    initial: {
      if (existing != null) ...{
        'category': catName(existing['categoryId']),
        'description': existing['description'],
        'amount': minorToInput(existing['amount']),
        'expenseDate': existing['expenseDate'],
        'vendor': existing['vendor'],
        'method': payMethods.labelFor(existing['method']),
        'receiptReference': existing['receiptReference'],
      },
    },
    fields: [
      FieldSpec(
        'category',
        t.finCategory,
        kind: FieldKind.choice,
        options: [for (final c in active) '${c['name']}'],
        required: true,
      ),
      FieldSpec(
        'description',
        t.fieldDescription,
        required: true,
        maxLength: 300,
      ),
      FieldSpec(
        'amount',
        t.fieldAmount,
        kind: FieldKind.money,
        required: true,
        maxLength: 12,
      ),
      FieldSpec(
        'expenseDate',
        t.fieldDate,
        kind: FieldKind.date,
        required: true,
      ),
      FieldSpec('vendor', t.expenseVendor, maxLength: 120),
      FieldSpec(
        'method',
        t.expensePaymentMethod,
        kind: FieldKind.choice,
        options: payMethods.options,
      ),
      FieldSpec('receiptReference', t.expenseReceiptRef, maxLength: 100),
    ],
  );
  if (v == null || !context.mounted) return;
  final amount = parseMinor('${v['amount']}');
  if (amount == null) return;
  final cat = active.firstWhere((c) => c['name'] == v['category']);
  final branch = ref.read(activeBranchProvider);
  final body = <String, Object?>{
    'categoryId': cat['categoryId'],
    'description': v['description'],
    'amountMinor': amount,
    'expenseDate': v['expenseDate'],
    'vendor': ?v['vendor'],
    'method': ?payMethods.valueOf(v['method']),
    'receiptReference': ?v['receiptReference'],
    if (existing == null) 'branchId': ?branch,
    if (existing != null) 'expectedRev': existing['rev'],
  };
  await runAction(
    context,
    action: () async => repo.sendMap(
      existing == null ? 'POST' : 'PATCH',
      existing == null ? '/expenses' : '/expenses/${existing['expenseId']}',
      body,
    ),
    success: existing == null ? t.expenseSavedDraft : t.expenseUpdated,
    after: () => _refresh(ref),
  );
}

class ExpenseDetailPage extends ConsumerWidget {
  const ExpenseDetailPage({required this.expenseId, super.key});

  final String expenseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/expenses/$expenseId');
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (e) {
        final status = '${e['status']}';
        final history = ((e['history'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final t = context.l10n;
        Future<void> act(
          String action,
          String ok, [
          Map<String, Object?> body = const {},
        ]) => runAction(
          context,
          action: () async =>
              repo.sendMap('POST', '/expenses/$expenseId/$action', body),
          success: ok,
          after: () => _refresh(ref),
        );
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${e['description']}',
              subtitle:
                  '${e['categoryName']} · ${Fmt.money(e['amount'], e['currency'])}',
              actions: [statusChip(status)],
            ),
            Section(
              title: t.crumbDetails,
              child: KeyValues([
                (
                  t.fieldDate,
                  e['expenseDate'] == null
                      ? null
                      : RegionalDisplay.shortDate(e['expenseDate']),
                ),
                (t.expenseVendor, e['vendor']),
                (t.fieldBranch, e['branchId'] ?? t.expenseClinicWide),
                (
                  t.paymentMethod,
                  e['method'] == null
                      ? null
                      : paymentMethodLabel(t, e['method']),
                ),
                (
                  t.expenseReceiptReference,
                  e['receiptReference'] == null
                      ? null
                      : context.ltr(e['receiptReference']),
                ),
                (t.statusRejected, e['rejectReason']),
                (
                  t.statusPaid,
                  e['paidAt'] == null
                      ? null
                      : t.expensePaidBy(
                          Fmt.dateTime(e['paidAt']),
                          paymentMethodLabel(t, e['paidMethod']),
                        ),
                ),
              ]),
            ),
            Section(
              title: t.finHistory,
              child: Column(
                children: [
                  for (final h in history)
                    ListTile(
                      dense: true,
                      title: Text(statusLabel(t, h['status'])),
                      subtitle: Text(
                        '${Fmt.dateTime(h['at'])} · ${memberRoleLabel(t, h['role'])}${h['note'] == null ? '' : ' · ${h['note']}'}',
                      ),
                    ),
                ],
              ),
            ),
            Wrap(
              spacing: EcSpacing.md,
              runSpacing: EcSpacing.md,
              children: [
                if ((status == 'draft' || status == 'rejected') &&
                    can(ref, ClinicPermission.expenseEdit))
                  sized(
                    EcSecondaryButton(
                      label: t.actionEdit,
                      icon: Icons.edit_outlined,
                      onPressed: () => _editExpense(context, ref, existing: e),
                    ),
                  ),
                if (status == 'draft' &&
                    can(ref, ClinicPermission.expenseCreate))
                  sized(
                    EcPrimaryButton(
                      label: t.expenseSubmitForApproval,
                      onPressed: () => act('submit', t.expenseSubmitted),
                    ),
                  ),
                if (status == 'submitted' &&
                    can(ref, ClinicPermission.expenseApprove))
                  sized(
                    EcPrimaryButton(
                      label: t.finApprove,
                      onPressed: () => act('approve', t.expenseApproved),
                    ),
                  ),
                if (status == 'submitted' &&
                    can(ref, ClinicPermission.expenseReject))
                  sized(
                    EcSecondaryButton(
                      label: t.finReject,
                      onPressed: () async {
                        final reason = await askReason(
                          context,
                          title: t.expenseRejectTitle,
                          message: t.expenseRejectMessage,
                          confirmLabel: t.finReject,
                        );
                        if (reason != null && context.mounted) {
                          await act('reject', t.expenseRejected, {
                            'reason': reason,
                          });
                        }
                      },
                    ),
                  ),
                if (status == 'approved' &&
                    can(ref, ClinicPermission.expensePay))
                  sized(
                    EcPrimaryButton(
                      label: t.paymentRecord,
                      onPressed: () async {
                        final methods = await paymentMethodsOf(ref);
                        if (!context.mounted) return;
                        final payMethods = LabeledChoices(
                          methods,
                          (m) => paymentMethodLabel(t, m),
                        );
                        final v = await showRecordDialog(
                          context,
                          title: t.paymentRecord,
                          confirmLabel: t.expenseRecord,
                          initial: {'method': payMethods.labelFor('cash')},
                          fields: [
                            FieldSpec(
                              'method',
                              t.paymentMethod,
                              kind: FieldKind.choice,
                              options: payMethods.options,
                              required: true,
                            ),
                            FieldSpec(
                              'reference',
                              t.paymentReference,
                              maxLength: 100,
                            ),
                          ],
                        );
                        if (v != null && context.mounted) {
                          await act('pay', t.paymentRecorded, {
                            ...v,
                            'method': payMethods.valueOf(v['method']),
                          });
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
}

class ExpenseCategoriesPage extends ConsumerWidget {
  const ExpenseCategoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/expenses/categories');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.expenseCategoriesTitle,
          subtitle: t.expenseCategoriesSubtitle,
          actions: [
            if (can(ref, ClinicPermission.billingSettingsManage))
              sized(
                EcPrimaryButton(
                  label: t.expenseAddCategory,
                  icon: Icons.add,
                  onPressed: () async {
                    final v = await showRecordDialog(
                      context,
                      title: t.expenseAddCategory,
                      fields: [
                        FieldSpec(
                          'name',
                          t.fieldName,
                          required: true,
                          maxLength: 60,
                        ),
                      ],
                    );
                    if (v != null && context.mounted) {
                      await runAction(
                        context,
                        action: () async =>
                            repo.sendMap('POST', '/expenses/categories', v),
                        success: t.expenseCategoryAdded,
                        after: () => _refresh(ref),
                      );
                    }
                  },
                ),
              ),
          ],
        ),
        AsyncBody(
          value: ref.watch(listProvider(q)),
          onRetry: () => ref.invalidate(listProvider(q)),
          builder: (rows) => rows.isEmpty
              ? EcEmptyState(
                  title: t.expenseNoCategories,
                  message: t.expenseNoCategoriesMessage,
                )
              : Column(
                  children: [
                    for (final c in rows)
                      ListTile(
                        title: Text('${c['name']}'),
                        trailing: statusChip(c['status']),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
