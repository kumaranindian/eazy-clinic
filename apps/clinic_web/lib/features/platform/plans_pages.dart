import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/idempotency.dart';
import '../shared/table_list_screen.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

String _interval(Object? i) => switch ('$i') {
  'monthly' => 'month',
  'yearly' => 'year',
  _ => '$i',
};

String _trial(Object? days) =>
    days == null || days == 0 ? 'No trial' : '$days days';

/// "3 doctors" / "1 branch" / "Unlimited doctors".
String _limitText(
  Map<String, Object?> limits,
  String key,
  String one, [
  String? many,
]) {
  final v = limits[key];
  final plural = many ?? '${one}s';
  if (v == null) return 'Unlimited $plural';
  return v == 1 ? '1 $one' : '$v $plural';
}

/// Plan catalogue: totals, filters and one row per plan.
class PlansPage extends ConsumerWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.managePlans);
    final summary = ref.watch(planSummaryProvider).value;
    return TableListScreen(
      title: 'Subscription plans',
      subtitle:
          'The plan catalogue: price, usage limits and included features. Limits are enforced by the backend.',
      path: '/platform/subscription-plans',
      noun: 'plans',
      nounOne: 'plan',
      summary: summary == null
          ? null
          : SummaryStrip([
              ('Plans in catalogue', summary['totalPlans']),
              ('Active plans', summary['activePlans']),
              ('Inactive plans', summary['inactivePlans']),
              ('Live subscriptions', summary['liveSubscriptions']),
            ]),
      dateFilter: const DateFilter(label: 'Created'),
      filters: [
        ChoiceFilter(
          'Status',
          'status',
          allLabel: 'All statuses',
          options: [
            for (final s in PlanStatus.values)
              (s.wireName, Fmt.humanize(s.wireName)),
          ],
        ),
        ChoiceFilter(
          'Billing',
          'billingInterval',
          allLabel: 'All intervals',
          options: [
            for (final i in BillingInterval.values)
              (i.wireName, Fmt.humanize(i.wireName)),
          ],
        ),
      ],
      emptyTitle: 'No plans yet',
      emptyMessage:
          'Create a plan, then activate it so tenants can be assigned to it.',
      actions: [
        if (canManage)
          EcPrimaryButton(
            label: 'New plan',
            icon: Icons.add,
            compact: true,
            onPressed: () => context.go('/platform/plans/new'),
          ),
      ],
      onRowTap: (p) => context.go('/platform/plans/${p['planId']}'),
      rowSemanticLabel: (p) => 'Plan ${p['name']}, ${p['status']}',
      minTableWidth: 1080,
      columns: [
        EcTableColumn(
          label: 'Plan',
          flex: 3,
          cell: (p) => EcTableText(
            '${p['name']}',
            strong: true,
            secondary: ((p['description'] as String?)?.isNotEmpty ?? false)
                ? '${p['description']}'
                : '${p['planId']}',
          ),
        ),
        EcTableColumn(
          label: 'Price',
          flex: 2,
          numeric: true,
          cell: (p) => EcTableText(
            Fmt.money(p['priceMinor'], p['currency']),
            secondary: 'per ${_interval(p['billingInterval'])}',
          ),
        ),
        EcTableColumn(
          label: 'Trial',
          cell: (p) => EcTableText(_trial(p['trialDays'])),
        ),
        EcTableColumn(
          label: 'Limits',
          flex: 2,
          cell: (p) {
            final l = (p['limits'] as Map?)?.cast<String, Object?>() ?? {};
            return EcTableText(
              '${_limitText(l, LimitKey.maxDoctors, 'doctor')} · ${_limitText(l, LimitKey.maxBranches, 'branch', 'branches')}',
              secondary:
                  '${_limitText(l, LimitKey.maxStaff, 'staff', 'staff')} · ${_limitText(l, LimitKey.maxPatients, 'patient')}',
            );
          },
        ),
        EcTableColumn(
          label: 'Features',
          numeric: true,
          cell: (p) {
            final f = (p['features'] as Map?) ?? const {};
            final on = FeatureKey.all.where((k) => f[k] == true).length;
            return EcTableText('$on of ${FeatureKey.all.length}');
          },
        ),
        EcTableColumn(
          label: 'Clinics',
          numeric: true,
          cell: (p) => EcTableText(orDash(p['liveSubscriptions'])),
        ),
        EcTableColumn(
          label: 'Status',
          width: 120,
          cell: (p) => statusChip(p['status']),
        ),
        EcTableColumn(
          label: 'Updated',
          flex: 2,
          cell: (p) => EcTableText(
            Fmt.date(p['updatedAt'] ?? p['createdAt']),
            secondary: 'Version ${p['version']}',
          ),
        ),
      ],
    );
  }
}

/// One plan, in sections: headline numbers, pricing, limits, features,
/// record keeping and the clinics using it.
class PlanDetailPage extends ConsumerWidget {
  const PlanDetailPage({required this.planId, super.key});

  final String planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(planDetailProvider(planId));
    final canManage = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.managePlans);
    void reload() => ref.invalidate(planDetailProvider(planId));
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (p) {
        final limits = (p['limits']! as Map<String, Object?>);
        final features = (p['features']! as Map<String, Object?>);
        final tenants = (p['assignedTenants']! as List)
            .cast<Map<String, Object?>>();
        final repo = ref.read(controlPlaneRepositoryProvider);
        final active = p['status'] == 'active';
        final included = [
          for (final k in FeatureKey.all)
            if (features[k] == true) k,
        ];
        final excluded = [
          for (final k in FeatureKey.all)
            if (features[k] != true) k,
        ];

        final pricing = Section(
          title: 'Pricing and billing',
          child: KeyValues([
            ('Billing interval', Fmt.humanize(p['billingInterval'])),
            (
              'Price',
              '${Fmt.money(p['priceMinor'], p['currency'])} per ${_interval(p['billingInterval'])}',
            ),
            ('Currency', p['currency']),
            ('Trial period', _trial(p['trialDays'])),
          ]),
        );
        final usage = Section(
          title: 'Usage limits',
          child: KeyValues([
            for (final k in LimitKey.all)
              (Fmt.humanize(k), Fmt.limit(limits[k])),
          ]),
        );
        final featureSection = Section(
          title: 'Features',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Included (${included.length})',
                style: EcTypography.bodyStrong,
              ),
              const SizedBox(height: EcSpacing.xs),
              if (included.isEmpty)
                Text(
                  'No features included.',
                  style: EcTypography.bodySecondary,
                ),
              for (final k in included)
                _FeatureLine(label: Fmt.humanize(k), included: true),
              const SizedBox(height: EcSpacing.md),
              Text(
                'Not included (${excluded.length})',
                style: EcTypography.bodyStrong,
              ),
              const SizedBox(height: EcSpacing.xs),
              for (final k in excluded)
                _FeatureLine(label: Fmt.humanize(k), included: false),
            ],
          ),
        );
        final record = Section(
          title: 'Record',
          child: KeyValues([
            ('Plan ID', p['planId']),
            ('Version', p['version']),
            ('Created', Fmt.dateTime(p['createdAt'])),
            ('Last updated', Fmt.dateTime(p['updatedAt'])),
          ]),
        );

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${p['name']}',
              subtitle: ((p['description'] as String?)?.isNotEmpty ?? false)
                  ? '${p['description']}'
                  : 'Plan ${p['planId']}',
              actions: [
                statusChip(p['status']),
                if (canManage)
                  EcSecondaryButton(
                    label: 'Edit',
                    compact: true,
                    onPressed: () => context.go('/platform/plans/$planId/edit'),
                  ),
                if (canManage)
                  EcSecondaryButton(
                    label: active ? 'Deactivate' : 'Activate',
                    compact: true,
                    onPressed: () async {
                      if (active) {
                        final ok = await showEcConfirmDialog(
                          context,
                          title: 'Deactivate plan?',
                          message:
                              'New subscriptions can no longer use this plan. Plans with live subscriptions cannot be deactivated.',
                          confirmLabel: 'Deactivate',
                        );
                        if (!ok || !context.mounted) return;
                      }
                      await runAction(
                        context,
                        action: () =>
                            repo.setPlanActive(planId, active: !active),
                        success: active
                            ? 'Plan deactivated.'
                            : 'Plan activated.',
                        after: reload,
                      );
                    },
                  ),
              ],
            ),
            SummaryStrip([
              (
                'Price per ${_interval(p['billingInterval'])}',
                Fmt.money(p['priceMinor'], p['currency']),
              ),
              ('Trial', _trial(p['trialDays'])),
              (
                'Clinics on this plan',
                p['liveSubscriptions'] ?? tenants.length,
              ),
              (
                'Features included',
                '${included.length} of ${FeatureKey.all.length}',
              ),
            ]),
            const SizedBox(height: EcSpacing.lg),
            LayoutBuilder(
              builder: (context, box) => box.maxWidth < 900
                  ? Column(children: [pricing, usage, featureSection, record])
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Column(children: [pricing, usage])),
                        const SizedBox(width: EcSpacing.lg),
                        Expanded(
                          child: Column(children: [featureSection, record]),
                        ),
                      ],
                    ),
            ),
            Section(
              title: 'Clinics on this plan',
              child: tenants.isEmpty
                  ? const Text('No live subscriptions use this plan.')
                  : EcDataTable<Map<String, Object?>>(
                      minWidth: 560,
                      rows: tenants,
                      onRowTap: (t) =>
                          context.go('/platform/tenants/${t['tenantId']}'),
                      rowSemanticLabel: (t) => 'Clinic ${t['clinicName']}',
                      columns: [
                        EcTableColumn(
                          label: 'Clinic',
                          flex: 3,
                          cell: (t) => EcTableText(
                            orDash(t['clinicName']),
                            strong: true,
                            secondary: '${t['tenantId']}',
                          ),
                        ),
                        EcTableColumn(
                          label: 'Subscription',
                          flex: 2,
                          cell: (t) => EcTableText(orDash(t['subscriptionId'])),
                        ),
                        EcTableColumn(
                          label: 'Status',
                          width: 130,
                          cell: (t) => statusChip(t['subscriptionStatus']),
                        ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _FeatureLine extends StatelessWidget {
  const _FeatureLine({required this.label, required this.included});

  final String label;
  final bool included;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: EcSpacing.xxs),
      child: Row(
        children: [
          Icon(
            included ? Icons.check_circle : Icons.remove_circle_outline,
            size: EcIconSizes.sm,
            color: included ? EcColors.success : EcColors.disabledForeground,
            semanticLabel: included ? 'Included' : 'Not included',
          ),
          const SizedBox(width: EcSpacing.sm),
          Text(
            label,
            style: included ? EcTypography.body : EcTypography.bodySecondary,
          ),
        ],
      ),
    );
  }
}

/// Create / edit form. Values are validated here for quick feedback and again
/// by the backend, which is authoritative.
class PlanFormPage extends ConsumerStatefulWidget {
  const PlanFormPage({this.planId, super.key});

  final String? planId;

  @override
  ConsumerState<PlanFormPage> createState() => _PlanFormPageState();
}

class _PlanFormPageState extends ConsumerState<PlanFormPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  final _price = TextEditingController(text: '0');
  final _trial = TextEditingController(text: '0');
  final Map<String, TextEditingController> _limits = {
    for (final k in LimitKey.all) k: TextEditingController(),
  };
  final Map<String, bool> _features = {
    for (final k in FeatureKey.all) k: false,
  };
  BillingInterval _interval = BillingInterval.monthly;
  bool _loaded = false;

  /// Re-sent with every retry of this form, so a retry after a lost answer
  /// returns the plan already created instead of a duplicate.
  final String _createKey = newIdempotencyKey();
  bool _saving = false;
  String? _error;

  bool get _editing => widget.planId != null;

  @override
  void dispose() {
    for (final c in [_name, _description, _price, _trial, ..._limits.values]) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill(Json p) {
    _name.text = '${p['name']}';
    _description.text = '${p['description'] ?? ''}';
    _price.text = ((p['priceMinor']! as int) / 100).toStringAsFixed(2);
    _trial.text = '${p['trialDays']}';
    _interval =
        BillingInterval.tryParse(p['billingInterval'] as String?) ??
        BillingInterval.monthly;
    final limits = p['limits']! as Map<String, Object?>;
    for (final k in LimitKey.all) {
      _limits[k]!.text = limits[k] == null ? '' : '${limits[k]}';
    }
    final features = p['features']! as Map<String, Object?>;
    for (final k in FeatureKey.all) {
      _features[k] = features[k] == true;
    }
    _loaded = true;
  }

  String? _wholeNumber(String? v, {bool allowEmpty = false}) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return allowEmpty ? null : 'Required.';
    final n = int.tryParse(t);
    return n == null || n < 0 ? 'Enter a whole number (0 or more).' : null;
  }

  /// `24,990`, `24990` and `24,990.00` all mean the same amount.
  static double? _amount(String? v) =>
      double.tryParse((v ?? '').trim().replaceAll(',', ''));

  String? _priceError(String? v) {
    final n = _amount(v);
    return n == null || n < 0
        ? 'Enter an amount in rupees, e.g. 999.00.'
        : null;
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) {
      // The field messages may be scrolled out of view: say so by the button.
      setState(
        () => _error = 'Some fields need attention. Check the form above.',
      );
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final body = <String, Object?>{
      'name': _name.text.trim(),
      'description': _description.text.trim(),
      'billingInterval': _interval.wireName,
      'priceMinor': (_amount(_price.text)! * 100).round(),
      'currency': 'INR',
      'trialDays': int.parse(_trial.text.trim()),
      'limits': {
        for (final k in LimitKey.all)
          k: _limits[k]!.text.trim().isEmpty
              ? null
              : int.parse(_limits[k]!.text.trim()),
      },
      'features': Map<String, bool>.from(_features),
    };
    final repo = ref.read(controlPlaneRepositoryProvider);
    try {
      final saved = _editing
          ? await repo.updatePlan(widget.planId!, body)
          : await repo.createPlan(body, idempotencyKey: _createKey);
      if (!mounted) return;
      ref.invalidate(planDetailProvider(saved['planId']! as String));
      context.go('/platform/plans/${saved['planId']}');
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = failureText(e);
        });
      }
    } on Object {
      // Never leave the button spinning with no message (BUG-10).
      if (mounted) {
        setState(() {
          _saving = false;
          _error =
              'The plan could not be saved. Check the plan list before trying again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_editing && !_loaded) {
      final value = ref.watch(planDetailProvider(widget.planId!));
      return AsyncBody(
        value: value,
        onRetry: () => ref.invalidate(planDetailProvider(widget.planId!)),
        builder: (p) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(p));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    Widget field(Widget child) => SizedBox(width: 240, child: child);
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PageHeader(
                  title: _editing ? 'Edit plan' : 'New plan',
                  subtitle: _editing
                      ? 'Saving creates a new plan version. Existing subscriptions keep the terms they were assigned with.'
                      : 'New plans start inactive. Activate the plan when it is ready to be assigned.',
                ),
                Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Section(
                        title: 'Plan details',
                        child: Column(
                          children: [
                            EcTextField(
                              label: 'Plan name',
                              controller: _name,
                              enabled: !_saving,
                              validator: (v) => (v ?? '').trim().length < 2
                                  ? 'Enter a name (2–80 characters).'
                                  : null,
                            ),
                            const SizedBox(height: EcSpacing.lg),
                            EcTextField(
                              label: 'Description',
                              helperText:
                                  'Shown to platform admins when assigning plans.',
                              controller: _description,
                              maxLines: 2,
                              maxLength: 500,
                              enabled: !_saving,
                            ),
                          ],
                        ),
                      ),
                      Section(
                        title: 'Pricing and billing',
                        child: Wrap(
                          spacing: EcSpacing.lg,
                          runSpacing: EcSpacing.lg,
                          children: [
                            field(
                              EcDropdown<BillingInterval>(
                                label: 'Billing interval',
                                items: BillingInterval.values,
                                value: _interval,
                                itemLabel: (i) => Fmt.humanize(i.wireName),
                                onChanged: _saving
                                    ? null
                                    : (v) => setState(
                                        () => _interval = v ?? _interval,
                                      ),
                              ),
                            ),
                            field(
                              EcTextField(
                                label:
                                    'Price (${RegionalDisplay.currencyLabel()})',
                                controller: _price,
                                enabled: !_saving,
                                keyboardType: TextInputType.number,
                                validator: _priceError,
                              ),
                            ),
                            field(
                              EcTextField(
                                label: 'Trial (days)',
                                helperText: '0 for no trial.',
                                controller: _trial,
                                enabled: !_saving,
                                keyboardType: TextInputType.number,
                                validator: _wholeNumber,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Section(
                        title: 'Usage limits',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Leave a limit empty for unlimited.',
                              style: EcTypography.bodySecondary,
                            ),
                            const SizedBox(height: EcSpacing.md),
                            Wrap(
                              spacing: EcSpacing.lg,
                              runSpacing: EcSpacing.lg,
                              children: [
                                for (final k in LimitKey.all)
                                  field(
                                    EcTextField(
                                      label: Fmt.humanize(k),
                                      controller: _limits[k],
                                      enabled: !_saving,
                                      keyboardType: TextInputType.number,
                                      validator: (v) =>
                                          _wholeNumber(v, allowEmpty: true),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Section(
                        title: 'Features included',
                        trailing: Text(
                          '${_features.values.where((v) => v).length} of ${FeatureKey.all.length}',
                          style: EcTypography.bodySecondary,
                        ),
                        child: Wrap(
                          spacing: EcSpacing.lg,
                          children: [
                            for (final k in FeatureKey.all)
                              SizedBox(
                                width: 270,
                                child: CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: _features[k],
                                  title: Text(Fmt.humanize(k)),
                                  onChanged: _saving
                                      ? null
                                      : (v) => setState(
                                          () => _features[k] = v ?? false,
                                        ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      // Next to the button, where the user is looking after a click.
                      if (_error != null) ...[
                        EcInlineMessage(
                          key: const Key('plan-form-error'),
                          message: _error!,
                        ),
                        const SizedBox(height: EcSpacing.md),
                      ],
                      Row(
                        children: [
                          SizedBox(
                            width: 200,
                            child: EcPrimaryButton(
                              label: _editing ? 'Save changes' : 'Create plan',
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
                                        ? '/platform/plans/${widget.planId}'
                                        : '/platform/plans',
                                  ),
                            child: const Text('Cancel'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
