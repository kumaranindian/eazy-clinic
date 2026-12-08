import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../imports/import_flow.dart';
import '../imports/import_page.dart';
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'finance_kit.dart';

/// After a finance change. List screens (`ListScreen`) read
/// [pagedListProvider]; without it a saved service was never refetched.
void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider)
    ..invalidate(pagedListProvider);
}

// ---------------------------------------------------------------- dashboard

/// Today, the last 7 days and the month so far. Every figure is aggregated by
/// the backend; the definitions are shown so nobody mistakes collections for
/// profit.
class FinanceDashboardPage extends ConsumerWidget {
  const FinanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branch = ref.watch(activeBranchProvider);
    final q = Query('/finance/dashboard', {'branchId': branch ?? ''});
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (d) {
        final cur = d['currency'];
        Map<String, Object?> sub(String k) =>
            ((d[k] as Map?) ?? const {}).cast<String, Object?>();
        final today = sub('today');
        final week = sub('last7Days');
        final month = sub('monthToDate');
        final out = sub('outstanding');
        final methods = sub('paymentMethods');
        final branches = ((d['branchWise'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        final doctors = ((d['doctorWise'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        Widget tiles(List<MoneyTile> t) =>
            Wrap(spacing: EcSpacing.md, runSpacing: EcSpacing.md, children: t);
        final t = context.l10n;
        int count(Object? v) => v is int ? v : 0;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.navFinance,
              subtitle: t.financeAsOf(
                d['asOf'] == null
                    ? t.noValue
                    : RegionalDisplay.shortDate(d['asOf']),
              ),
              actions: [
                if (d['truncated'] == true)
                  EcStatusChip(
                    label: t.financePartialData,
                    tone: EcStatusTone.warning,
                  ),
              ],
            ),
            Section(
              title: t.actionToday,
              child: tiles([
                MoneyTile(
                  t.financeCollected,
                  today['collected'],
                  currency: cur,
                  tileKey: 'today-collected',
                ),
                MoneyTile(
                  t.statusRefunded,
                  today['refunded'],
                  currency: cur,
                  tileKey: 'today-refunded',
                ),
                MoneyTile(
                  t.financeNetCollected,
                  today['netCollected'],
                  currency: cur,
                  tileKey: 'today-net',
                ),
              ]),
            ),
            Section(
              title: t.financeLast7Days,
              child: tiles([
                MoneyTile(t.financeCollected, week['collected'], currency: cur),
                MoneyTile(t.statusRefunded, week['refunded'], currency: cur),
                MoneyTile(
                  t.financeNetCollected,
                  week['netCollected'],
                  currency: cur,
                ),
              ]),
            ),
            Section(
              title: t.financeThisMonth,
              child: tiles([
                MoneyTile(
                  t.financeInvoiced,
                  month['invoiced'],
                  currency: cur,
                  tileKey: 'month-invoiced',
                ),
                MoneyTile(
                  t.financeCollected,
                  month['collected'],
                  currency: cur,
                ),
                MoneyTile(t.statusRefunded, month['refunded'], currency: cur),
                MoneyTile(
                  t.financeNetCollected,
                  month['netCollected'],
                  currency: cur,
                ),
                MoneyTile(
                  t.financeExpensesApproved,
                  month['expensesApproved'],
                  currency: cur,
                ),
                MoneyTile(
                  t.financeExpensesPaid,
                  month['expensesPaid'],
                  currency: cur,
                ),
              ]),
            ),
            Section(
              title: t.statusOutstanding,
              child: tiles([
                MoneyTile(
                  t.financeOutstandingInvoices(count(out['invoices'])),
                  out['total'],
                  currency: cur,
                  tileKey: 'outstanding-total',
                ),
                MoneyTile(
                  t.financeOverdueInvoices(count(out['overdueInvoices'])),
                  out['overdueTotal'],
                  currency: cur,
                  tileKey: 'overdue-total',
                ),
              ]),
            ),
            Section(
              title: t.financePaymentMethodsMonth,
              child: methods.isEmpty
                  ? Text(t.financeNoPaymentsMonth)
                  : KeyValues([
                      for (final e in methods.entries)
                        (paymentMethodLabel(t, e.key), Fmt.money(e.value, cur)),
                    ]),
            ),
            Section(
              title: t.financeBranchWiseMonth,
              child: branches.isEmpty
                  ? Text(t.financeNoActivityMonth)
                  : Column(
                      children: [
                        for (final b in branches)
                          ListTile(
                            dense: true,
                            title: Text(
                              '${b['branchName'] == null || '${b['branchName']}'.isEmpty ? b['branchId'] : b['branchName']}',
                            ),
                            subtitle: Text(
                              t.financeBranchLine(
                                Fmt.money(b['invoiced'], cur),
                                Fmt.money(b['refunded'], cur),
                              ),
                            ),
                            trailing: Text(Fmt.money(b['collected'], cur)),
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.financeDoctorRevenue,
              child: doctors.isEmpty
                  ? Text(t.financeNoConsultationLines)
                  : Column(
                      children: [
                        for (final r in doctors)
                          ListTile(
                            dense: true,
                            title: Text('${r['doctorId']}'),
                            subtitle: Text(
                              t.financeConsultationCount(
                                count(r['consultations']),
                              ),
                            ),
                            trailing: Text(Fmt.money(r['revenue'], cur)),
                          ),
                      ],
                    ),
            ),
            if (can(ref, ClinicPermission.financeReportsView))
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: sized(
                  EcSecondaryButton(
                    label: t.financeOpenReports,
                    icon: Icons.assessment_outlined,
                    onPressed: () => context.go('/clinic/finance/reports'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ------------------------------------------------------------------ services

class ServicesPage extends ConsumerWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manage = can(ref, ClinicPermission.serviceCatalogueManage);
    final t = context.l10n;
    return ListScreen(
      title: t.financeServicesTitle,
      subtitle: t.financeServicesSubtitle,
      path: '/billing/services',
      searchHint: t.financeSearchServices,
      statusOptions: const ['active', 'inactive'],
      emptyTitle: t.financeNoServices,
      emptyMessage: t.financeNoServicesMessage,
      actions: [
        if (manage)
          sized(
            EcPrimaryButton(
              label: t.financeNewService,
              icon: Icons.add,
              onPressed: () => _editService(context, ref),
            ),
          ),
        const ImportButton(ImportTarget.services),
        if (manage)
          sized(
            EcSecondaryButton(
              label: t.financeTaxRules,
              onPressed: () => context.go('/clinic/billing/tax-rules'),
            ),
          ),
      ],
      rowBuilder: (context, r) => RowCard(
        title: '${r['name']}',
        subtitle:
            '${serviceCategoryLabel(t, r['category'])} · ${t.financeServiceVersion('${r['version']}')}',
        trailing: Fmt.money(r['amountMinor'], r['currency']),
        status: r['status'],
        onTap: () => _serviceDialog(context, ref, r, manage),
      ),
    );
  }
}

Future<void> _serviceDialog(
  BuildContext context,
  WidgetRef ref,
  Map<String, Object?> s,
  bool manage,
) async {
  final hist = await ref
      .read(controlPlaneRepositoryProvider)
      .getMap('/billing/services/${s['serviceId']}/price-history');
  if (!context.mounted) return;
  final rows = ((hist['history'] as List?) ?? const [])
      .cast<Map<String, Object?>>();
  final t = context.l10n;
  final edit = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('${s['name']}'),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.financePriceHistory, style: EcTypography.bodyStrong),
            for (final h in rows.reversed)
              ListTile(
                dense: true,
                title: Text(
                  t.financePriceVersion(
                    '${h['version']}',
                    Fmt.money(h['amountMinor'], h['currency']),
                  ),
                ),
                subtitle: Text(
                  '${Fmt.dateTime(h['changedAt'])}${h['reason'] == null ? '' : ' · ${h['reason']}'}',
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(t.actionClose),
        ),
        if (manage)
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t.actionEdit),
          ),
      ],
    ),
  );
  if (edit == true && context.mounted) {
    await _editService(context, ref, existing: s);
  }
}

/// Opens the service editor at once. Tax rules load inside the dialog, so
/// nothing is awaited before it shows: no stale `context` can cancel it, and
/// text typed straight away lands in the dialog, not the page behind it.
Future<void> _editService(
  BuildContext context,
  WidgetRef ref, {
  Map<String, Object?>? existing,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final t = context.l10n;
  final saved = await showDialog<bool>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    builder: (_) => ServiceDialog(existing: existing),
  );
  if (saved == true) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          existing == null ? t.financeServiceAdded : t.financeServiceUpdated,
        ),
      ),
    );
  }
}

const _categories = [
  'consultation',
  'follow_up_consultation',
  'registration',
  'procedure',
  'diagnostic',
  'laboratory',
  'custom',
];

/// Localized name of a service category wire value.
String serviceCategoryLabel(AppLocalizations t, Object? category) =>
    switch ('$category') {
      'consultation' => t.serviceCategoryConsultation,
      'follow_up_consultation' => t.serviceCategoryFollowUp,
      'registration' => t.serviceCategoryRegistration,
      'procedure' => t.serviceCategoryProcedure,
      'diagnostic' => t.serviceCategoryDiagnostic,
      'laboratory' => t.serviceCategoryLaboratory,
      'custom' => t.serviceCategoryCustom,
      _ => Fmt.humanize(category),
    };

/// Active tax rules for the service editor.
final _activeTaxRulesProvider = FutureProvider.autoDispose<List<Json>>(
  (ref) async =>
      (await ref
              .watch(controlPlaneRepositoryProvider)
              .getList('/billing/tax-rules'))
          .where((r) => r['status'] == 'active')
          .toList(),
);

/// Sentinel for the explicit "No tax (exempt)" choice.
const _noTax = '';

/// New or edit service. Saves itself (Save is disabled while saving) and
/// refreshes the services list before closing with `true`.
class ServiceDialog extends ConsumerStatefulWidget {
  const ServiceDialog({this.existing, super.key});

  final Map<String, Object?>? existing;

  @override
  ConsumerState<ServiceDialog> createState() => _ServiceDialogState();
}

class _ServiceDialogState extends ConsumerState<ServiceDialog> {
  final _form = GlobalKey<FormState>();
  // Created once: loading the tax rules never recreates them.
  late final TextEditingController _name;
  late final TextEditingController _amount;
  late final TextEditingController _description;
  String? _category;
  String _taxRule = _noTax;
  String? _status;
  bool _saving = false;
  String? _error;

  Map<String, Object?>? get _existing => widget.existing;

  @override
  void initState() {
    super.initState();
    final e = _existing;
    _name = TextEditingController(text: e == null ? '' : '${e['name'] ?? ''}');
    _amount = TextEditingController(
      text: e == null ? '' : minorToInput(e['amountMinor']),
    );
    _description = TextEditingController(
      text: e == null ? '' : '${e['description'] ?? ''}',
    );
    _category = e?['category'] as String?;
    _taxRule = (e?['taxRuleId'] as String?) ?? _noTax;
    _status = e?['status'] as String?;
  }

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    final amount = parseMinor(_amount.text)!;
    final e = _existing;
    final body = <String, Object?>{
      'name': _name.text.trim(),
      'category': _category,
      'amountMinor': amount,
      if (_description.text.trim().isNotEmpty)
        'description': _description.text.trim(),
      if (_taxRule != _noTax) 'taxRuleId': _taxRule,
      if (e != null && _status != null) 'status': _status,
    };
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(controlPlaneRepositoryProvider)
          .sendMap(
            e == null ? 'POST' : 'PATCH',
            e == null
                ? '/billing/services'
                : '/billing/services/${e['serviceId']}',
            body,
          );
      // Refetches the list from the first page with the same search and
      // status filters (server order A–Z), so "Load more" starts afresh.
      _refresh(ref);
      if (mounted) Navigator.of(context).pop(true);
    } on ApiFailure catch (err) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = failureText(err, context.l10n);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final rules = ref.watch(_activeTaxRulesProvider);
    final ruleItems = [
      _noTax,
      for (final r in rules.asData?.value ?? const <Json>[])
        '${r['taxRuleId']}',
      // keep a rule that is no longer active visible on an existing service
      if (_taxRule != _noTax &&
          !(rules.asData?.value ?? const <Json>[]).any(
            (r) => r['taxRuleId'] == _taxRule,
          ))
        _taxRule,
    ];
    final t = context.l10n;
    String ruleLabel(String id) {
      if (id == _noTax) return t.financeNoTaxExempt;
      for (final r in rules.asData?.value ?? const <Json>[]) {
        if (r['taxRuleId'] == id) return '${r['name']}';
      }
      return t.financeCurrentRule;
    }

    return AlertDialog(
      title: Text(
        _existing == null ? t.financeNewService : t.financeEditService,
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.financeTaxConfigNote, style: EcTypography.helper),
                const SizedBox(height: EcSpacing.md),
                if (_error != null) ...[
                  EcInlineMessage(message: _error!),
                  const SizedBox(height: EcSpacing.md),
                ],
                EcTextField(
                  label: t.fieldName,
                  controller: _name,
                  autofocus: true,
                  maxLength: 120,
                  enabled: !_saving,
                  validator: (v) => (v ?? '').trim().isEmpty
                      ? t.validationRequiredField(t.fieldName)
                      : null,
                ),
                const SizedBox(height: EcSpacing.sm),
                EcDropdown<String>(
                  label: t.finCategory,
                  items: _categories,
                  value: _category,
                  itemLabel: (c) => serviceCategoryLabel(t, c),
                  validator: (v) => v == null
                      ? t.validationRequiredField(t.finCategory)
                      : null,
                  onChanged: _saving
                      ? null
                      : (v) => setState(() => _category = v),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.financeDefaultPrice,
                  controller: _amount,
                  maxLength: 12,
                  enabled: !_saving,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (v) =>
                      parseMinor(v) == null ? t.financeAmountInvalid : null,
                ),
                const SizedBox(height: EcSpacing.sm),
                EcDropdown<String>(
                  label: t.financeTaxRule,
                  items: ruleItems,
                  value: _taxRule,
                  itemLabel: ruleLabel,
                  isLoading: rules.isLoading && !rules.hasValue,
                  loadingText: t.financeLoadingTaxRules,
                  helperText: rules.hasError ? t.financeTaxRulesFailed : null,
                  onChanged: _saving
                      ? null
                      : (v) => setState(() => _taxRule = v ?? _noTax),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.fieldDescription,
                  controller: _description,
                  maxLines: 3,
                  maxLength: 500,
                  enabled: !_saving,
                ),
                if (_existing != null) ...[
                  const SizedBox(height: EcSpacing.sm),
                  EcDropdown<String>(
                    label: t.fieldStatus,
                    items: const ['active', 'inactive'],
                    value: _status,
                    itemLabel: (s) => statusLabel(t, s),
                    onChanged: _saving
                        ? null
                        : (v) => setState(() => _status = v),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: Text(t.cancel),
        ),
        SizedBox(
          width: 140,
          child: EcPrimaryButton(
            label: t.save,
            isLoading: _saving,
            onPressed: _save,
          ),
        ),
      ],
    );
  }
}

class TaxRulesPage extends ConsumerWidget {
  const TaxRulesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/billing/tax-rules');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    final modes = LabeledChoices(const [
      'exclusive',
      'inclusive',
    ], (m) => m == 'inclusive' ? t.taxModeInclusive : t.taxModeExclusive);
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.financeTaxRules,
          subtitle: t.financeTaxRulesSubtitle,
          actions: [
            if (can(ref, ClinicPermission.serviceCatalogueManage))
              sized(
                EcPrimaryButton(
                  label: t.financeNewTaxRule,
                  icon: Icons.add,
                  onPressed: () async {
                    final v = await showRecordDialog(
                      context,
                      title: t.financeNewTaxRule,
                      initial: {'mode': modes.labelFor('exclusive')},
                      fields: [
                        FieldSpec(
                          'name',
                          t.financeTaxRuleName,
                          required: true,
                          maxLength: 60,
                        ),
                        FieldSpec(
                          'c1',
                          t.financeFirstComponentName,
                          required: true,
                          maxLength: 30,
                        ),
                        FieldSpec(
                          'r1',
                          t.financeFirstComponentRate,
                          required: true,
                          maxLength: 6,
                        ),
                        FieldSpec(
                          'c2',
                          t.financeSecondComponentName,
                          maxLength: 30,
                        ),
                        FieldSpec(
                          'r2',
                          t.financeSecondComponentRate,
                          maxLength: 6,
                        ),
                        FieldSpec(
                          'mode',
                          t.financePricesAre,
                          kind: FieldKind.choice,
                          options: modes.options,
                          required: true,
                        ),
                      ],
                    );
                    if (v == null || !context.mounted) return;
                    final r1 = parseBps('${v['r1']}');
                    final r2 = v['r2'] == null ? null : parseBps('${v['r2']}');
                    if (r1 == null || (v['r2'] != null && r2 == null)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(t.financeRatesInvalid)),
                      );
                      return;
                    }
                    await runAction(
                      context,
                      action: () async => repo.sendMap(
                        'POST',
                        '/billing/tax-rules',
                        {
                          'name': v['name'],
                          'inclusive': modes.valueOf(v['mode']) == 'inclusive',
                          'components': [
                            {'name': v['c1'], 'rateBps': r1},
                            if (r2 != null && v['c2'] != null)
                              {'name': v['c2'], 'rateBps': r2},
                          ],
                        },
                      ),
                      success: t.financeTaxRuleAdded,
                      after: () => _refresh(ref),
                    );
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
                  title: t.financeNoTaxRules,
                  message: t.financeNoTaxRulesMessage,
                )
              : Column(
                  children: [
                    for (final r in rows)
                      ListTile(
                        title: Text('${r['name']}'),
                        subtitle: Text(
                          '${((r['components'] as List?) ?? const []).map((c) => '${(c as Map)['name']} ${bpsText(c['rateBps'])}').join(' + ')}'
                          ' · ${r['inclusive'] == true ? t.financePriceIncludesTax : t.financeTaxAddedToPrice}',
                        ),
                        trailing: statusChip(r['status']),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------ reports

const _reports = <(String, String)>[
  ('collections', '/finance/reports/collections'),
  ('outstanding', '/finance/reports/outstanding'),
  ('refunds', '/finance/reports/refunds'),
  ('expenses', '/finance/reports/expenses'),
  ('branch', '/finance/reports/branch-wise'),
  ('doctor', '/finance/reports/doctor-wise'),
];

String _reportLabel(AppLocalizations t, String id) => switch (id) {
  'collections' => t.financeReportCollections,
  'outstanding' => t.statusOutstanding,
  'refunds' => t.navRefunds,
  'expenses' => t.navExpenses,
  'branch' => t.financeReportBranchWise,
  _ => t.financeReportDoctorWise,
};

const _moneyKeys = {
  'collected',
  'refunded',
  'netCollected',
  'amount',
  'invoiced',
  'revenue',
  'outstanding',
  'overdue',
  'grandTotal',
  'amountPaid',
  'approvedAndPaid',
  'paid',
  'current',
  'days1to30',
  'days31to60',
  'days61to90',
  'over90',
};

/// Column or summary heading for a report key (or a method / status key in
/// the "By method" and "By status" summaries).
String _header(AppLocalizations t, String k) => switch (k) {
  'period' => t.reportColPeriod,
  'payments' => t.navPayments,
  'collected' => t.financeCollected,
  'refunded' => t.statusRefunded,
  'netCollected' => t.financeNetCollected,
  'invoiceNumber' => t.reportColInvoiceNumber,
  'patientName' => t.reportColPatientName,
  'patientMrn' => t.reportColPatientMrn,
  'dueDate' => t.invoiceDueDateLabel,
  'invoiceDate' => t.invoiceDateLabel,
  'expenseDate' || 'date' => t.fieldDate,
  'requestedAt' => t.refundRequestedAt,
  'daysOverdue' => t.reportColDaysOverdue,
  'outstanding' => t.statusOutstanding,
  'overdue' => t.statusOverdue,
  'invoices' => t.reportColInvoices,
  'invoiced' => t.financeInvoiced,
  'current' => t.reportColCurrent,
  'days1to30' => t.reportColDays1to30,
  'days31to60' => t.reportColDays31to60,
  'days61to90' => t.reportColDays61to90,
  'over90' => t.reportColOver90,
  'amount' => t.fieldAmount,
  'amountPaid' => t.reportColAmountPaid,
  'grandTotal' => t.invoiceGrandTotal,
  'approvedAndPaid' => t.reportColApprovedAndPaid,
  'paid' => t.statusPaid,
  'revenue' => t.reportColRevenue,
  'consultations' => t.reportColConsultations,
  'reason' => t.fieldReason,
  'status' => t.fieldStatus,
  'method' => t.paymentMethod,
  'description' => t.fieldDescription,
  'categoryName' => t.finCategory,
  'vendor' => t.expenseVendor,
  'branchName' => t.reportColBranchName,
  'doctorName' => t.reportColDoctor,
  'expenses' => t.navExpenses,
  'refunds' => t.navRefunds,
  'total' => t.reportColTotal,
  _ => Fmt.humanize(
    k.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}'),
  ),
};

/// The six finance reports with a date range and filters.
class FinanceReportsPage extends ConsumerStatefulWidget {
  const FinanceReportsPage({super.key});

  @override
  ConsumerState<FinanceReportsPage> createState() => _ReportsState();
}

class _ReportsState extends ConsumerState<FinanceReportsPage> {
  String _which = 'collections';
  late String _from;
  late String _to;
  final _fromC = TextEditingController();
  final _toC = TextEditingController();

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _from = isoDate(DateTime(now.year, now.month, 1));
    _to = isoDate(now);
    _fromC.text = _from;
    _toC.text = _to;
  }

  @override
  void dispose() {
    _fromC.dispose();
    _toC.dispose();
    super.dispose();
  }

  bool _validDate(String s) => RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s);

  @override
  Widget build(BuildContext context) {
    final branch = ref.watch(activeBranchProvider);
    final path = _reports.firstWhere((r) => r.$1 == _which).$2;
    final q = Query(path, {'from': _from, 'to': _to, 'branchId': branch ?? ''});
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.navFinanceReports,
          subtitle: t.financeReportsSubtitle,
        ),
        Wrap(
          spacing: EcSpacing.sm,
          runSpacing: EcSpacing.sm,
          children: [
            for (final r in _reports)
              ChoiceChip(
                key: Key('report-${r.$1}'),
                label: Text(_reportLabel(t, r.$1)),
                selected: _which == r.$1,
                onSelected: (_) => setState(() => _which = r.$1),
              ),
          ],
        ),
        const SizedBox(height: EcSpacing.md),
        Row(
          children: [
            SizedBox(
              width: 200,
              child: EcTextField(label: t.financeFromDate, controller: _fromC),
            ),
            const SizedBox(width: EcSpacing.md),
            SizedBox(
              width: 200,
              child: EcTextField(label: t.financeToDate, controller: _toC),
            ),
            const SizedBox(width: EcSpacing.md),
            sized(
              EcSecondaryButton(
                label: t.actionApply,
                onPressed: () {
                  if (!_validDate(_fromC.text.trim()) ||
                      !_validDate(_toC.text.trim())) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(t.financeDatesInvalid)),
                    );
                    return;
                  }
                  setState(() {
                    _from = _fromC.text.trim();
                    _to = _toC.text.trim();
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: EcSpacing.lg),
        AsyncBody(
          value: ref.watch(mapProvider(q)),
          onRetry: () => ref.invalidate(mapProvider(q)),
          builder: (d) => _ReportView(data: d),
        ),
      ],
    );
  }
}

class _ReportView extends StatelessWidget {
  const _ReportView({required this.data});

  final Map<String, Object?> data;

  static final _isoDay = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final _isoMonth = RegExp(r'^\d{4}-\d{2}$');

  /// A cell in the reader's language: money and counts formatted, calendar
  /// dates and months localized, statuses and methods labelled, codes kept
  /// left to right. The data itself is never changed.
  String _cell(BuildContext context, String key, Object? v, Object? cur) {
    final t = context.l10n;
    if (v == null) return t.noValue;
    if (v is int && _moneyKeys.contains(key)) return Fmt.money(v, cur);
    if (v is num) return RegionalDisplay.number(v);
    final s = '$v';
    if (key == 'status') return statusLabel(t, s);
    if (key == 'method') return paymentMethodLabel(t, s);
    if (key == 'invoiceNumber' || key == 'patientMrn') return context.ltr(s);
    if (_isoDay.hasMatch(s)) return RegionalDisplay.shortDate(s);
    if (_isoMonth.hasMatch(s)) return RegionalDisplay.monthYear('$s-01');
    if (key.endsWith('At')) return Fmt.dateTime(s);
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final cur = data['currency'];
    final t = context.l10n;
    final rows = ((data['rows'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final cols = <String>[];
    for (final r in rows) {
      for (final k in r.keys) {
        if (!cols.contains(k) && !k.endsWith('Id')) cols.add(k);
      }
    }
    Widget summary(
      String title,
      Object? m, [
      String Function(String key)? label,
    ]) {
      if (m is! Map || m.isEmpty) return const SizedBox.shrink();
      return Section(
        title: title,
        child: KeyValues([
          for (final e in m.entries)
            (
              (label ?? (k) => _header(t, k))('${e.key}'),
              // amounts per method, status or category are money
              _cell(
                context,
                label == null ? '${e.key}' : 'amount',
                e.value,
                cur,
              ),
            ),
        ]),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (data['truncated'] == true)
          EcInlineMessage(
            tone: EcStatusTone.warning,
            message: t.financeTooManyRecords,
          ),
        summary(t.invoiceTotals, data['totals']),
        summary(
          t.financeByMethod,
          data['byMethod'],
          (k) => paymentMethodLabel(t, k),
        ),
        summary(t.financeByStatus, data['byStatus'], (k) => statusLabel(t, k)),
        summary(t.financeByCategory, data['byCategory'], (k) => k),
        summary(t.financeAgeing, data['ageing']),
        Section(
          title: t.crumbDetails,
          child: rows.isEmpty
              ? Text(t.financeNoRecords)
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      for (final c in cols)
                        DataColumn(label: Text(_header(t, c))),
                    ],
                    rows: [
                      for (final r in rows)
                        DataRow(
                          cells: [
                            for (final c in cols)
                              DataCell(Text(_cell(context, c, r[c], cur))),
                          ],
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
