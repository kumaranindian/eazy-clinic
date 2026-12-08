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

String _trial(AppLocalizations t, Object? days) =>
    days is int && days > 0 ? t.planTrialDays(days) : t.planNoTrial;

/// "3 doctors" / "1 branch" / "Unlimited doctors".
String _limitText(AppLocalizations t, Map<String, Object?> limits, String key) {
  final v = limits[key];
  final n = v is int ? v : null;
  return switch (key) {
    LimitKey.maxDoctors =>
      n == null ? t.planUnlimitedDoctors : t.planDoctorsLimit(n),
    LimitKey.maxBranches =>
      n == null ? t.planUnlimitedBranches : t.planBranchesLimit(n),
    LimitKey.maxStaff => n == null ? t.planUnlimitedStaff : t.planStaffLimit(n),
    LimitKey.maxPatients =>
      n == null ? t.planUnlimitedPatients : t.planPatientsLimit(n),
    _ => n == null ? t.planUnlimited : RegionalDisplay.number(n),
  };
}

/// Name of a usage limit (`max_doctors` → "Max doctors").
String planLimitName(AppLocalizations t, String key) => switch (key) {
  LimitKey.maxBranches => t.planLimitMaxBranches,
  LimitKey.maxDoctors => t.planLimitMaxDoctors,
  LimitKey.maxStaff => t.planLimitMaxStaff,
  LimitKey.maxPatients => t.planLimitMaxPatients,
  _ => Fmt.humanize(key),
};

/// Name of a plan feature (`patient_mobile_app` → "Patient mobile app").
String planFeatureName(AppLocalizations t, String key) => switch (key) {
  FeatureKey.appointments => t.planFeatureAppointments,
  FeatureKey.patientManagement => t.planFeaturePatientManagement,
  FeatureKey.doctorWorkspace => t.planFeatureDoctorWorkspace,
  FeatureKey.prescriptions => t.planFeaturePrescriptions,
  FeatureKey.billing => t.planFeatureBilling,
  FeatureKey.reports => t.planFeatureReports,
  FeatureKey.laboratory => t.planFeatureLaboratory,
  FeatureKey.patientMobileApp => t.planFeaturePatientMobileApp,
  FeatureKey.multipleBranches => t.planFeatureMultipleBranches,
  FeatureKey.advancedAnalytics => t.planFeatureAdvancedAnalytics,
  _ => Fmt.humanize(key),
};

/// Plan catalogue: totals, filters and one row per plan.
class PlansPage extends ConsumerWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canManage = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.managePlans);
    final summary = ref.watch(planSummaryProvider).value;
    final t = context.l10n;
    return TableListScreen(
      title: t.plansTitle,
      subtitle: t.plansSubtitle,
      path: '/platform/subscription-plans',
      noun: t.plansNounMany,
      nounOne: t.plansNounOne,
      summary: summary == null
          ? null
          : SummaryStrip([
              (t.plansInCatalogue, summary['totalPlans']),
              (t.plansActive, summary['activePlans']),
              (t.plansInactive, summary['inactivePlans']),
              (t.plansLiveSubscriptions, summary['liveSubscriptions']),
            ]),
      dateFilter: DateFilter(label: t.fieldCreated),
      filters: [
        ChoiceFilter(
          t.fieldStatus,
          'status',
          allLabel: t.filterAllStatuses,
          options: [
            for (final s in PlanStatus.values)
              (s.wireName, statusLabel(t, s.wireName)),
          ],
        ),
        ChoiceFilter(
          t.fieldBilling,
          'billingInterval',
          allLabel: t.plansAllIntervals,
          options: [
            for (final i in BillingInterval.values)
              (i.wireName, statusLabel(t, i.wireName)),
          ],
        ),
      ],
      emptyTitle: t.plansEmptyTitle,
      emptyMessage: t.plansEmptyMessage,
      actions: [
        if (canManage)
          EcPrimaryButton(
            label: t.planNew,
            icon: Icons.add,
            compact: true,
            onPressed: () => context.go('/platform/plans/new'),
          ),
      ],
      onRowTap: (p) => context.go('/platform/plans/${p['planId']}'),
      rowSemanticLabel: (p) =>
          t.planRowSemantic('${p['name']}', statusLabel(t, p['status'])),
      minTableWidth: 1080,
      columns: [
        EcTableColumn(
          label: t.fieldPlan,
          flex: 3,
          cell: (p) => EcTableText(
            '${p['name']}',
            strong: true,
            secondary: ((p['description'] as String?)?.isNotEmpty ?? false)
                ? '${p['description']}'
                : context.ltr(p['planId']),
          ),
        ),
        EcTableColumn(
          label: t.fieldPrice,
          flex: 2,
          numeric: true,
          cell: (p) => EcTableText(
            Fmt.money(p['priceMinor'], p['currency']),
            secondary: t.planPerInterval('${p['billingInterval']}'),
          ),
        ),
        EcTableColumn(
          label: t.fieldTrial,
          cell: (p) => EcTableText(_trial(t, p['trialDays'])),
        ),
        EcTableColumn(
          label: t.fieldLimits,
          flex: 2,
          cell: (p) {
            final l = (p['limits'] as Map?)?.cast<String, Object?>() ?? {};
            return EcTableText(
              '${_limitText(t, l, LimitKey.maxDoctors)} · ${_limitText(t, l, LimitKey.maxBranches)}',
              secondary:
                  '${_limitText(t, l, LimitKey.maxStaff)} · ${_limitText(t, l, LimitKey.maxPatients)}',
            );
          },
        ),
        EcTableColumn(
          label: t.fieldFeatures,
          numeric: true,
          cell: (p) {
            final f = (p['features'] as Map?) ?? const {};
            final on = FeatureKey.all.where((k) => f[k] == true).length;
            return EcTableText(t.countOfTotal(on, FeatureKey.all.length));
          },
        ),
        EcTableColumn(
          label: t.fieldClinics,
          numeric: true,
          cell: (p) => EcTableText(orDash(p['liveSubscriptions'])),
        ),
        EcTableColumn(
          label: t.fieldStatus,
          width: 120,
          cell: (p) => statusChip(p['status']),
        ),
        EcTableColumn(
          label: t.fieldUpdated,
          flex: 2,
          cell: (p) => EcTableText(
            Fmt.date(p['updatedAt'] ?? p['createdAt']),
            secondary: t.planVersionLabel('${p['version']}'),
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
        final t = context.l10n;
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
          title: t.planPricingSection,
          child: KeyValues([
            (t.fieldBillingInterval, statusLabel(t, p['billingInterval'])),
            (
              t.fieldPrice,
              t.planPriceEveryInterval(
                Fmt.money(p['priceMinor'], p['currency']),
                '${p['billingInterval']}',
              ),
            ),
            (t.fieldCurrency, p['currency']),
            (t.fieldTrialPeriod, _trial(t, p['trialDays'])),
          ]),
        );
        final usage = Section(
          title: t.planUsageLimits,
          child: KeyValues([
            for (final k in LimitKey.all)
              (
                planLimitName(t, k),
                limits[k] is int
                    ? RegionalDisplay.number(limits[k]! as int)
                    : t.planUnlimited,
              ),
          ]),
        );
        final featureSection = Section(
          title: t.fieldFeatures,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.planIncludedCount(included.length),
                style: EcTypography.bodyStrong,
              ),
              const SizedBox(height: EcSpacing.xs),
              if (included.isEmpty)
                Text(t.planNoFeatures, style: EcTypography.bodySecondary),
              for (final k in included)
                _FeatureLine(label: planFeatureName(t, k), included: true),
              const SizedBox(height: EcSpacing.md),
              Text(
                t.planNotIncludedCount(excluded.length),
                style: EcTypography.bodyStrong,
              ),
              const SizedBox(height: EcSpacing.xs),
              for (final k in excluded)
                _FeatureLine(label: planFeatureName(t, k), included: false),
            ],
          ),
        );
        final record = Section(
          title: t.planRecordSection,
          child: KeyValues([
            (t.fieldPlanId, p['planId']),
            (t.fieldVersion, p['version']),
            (t.fieldCreated, Fmt.dateTime(p['createdAt'])),
            (t.fieldLastUpdated, Fmt.dateTime(p['updatedAt'])),
          ]),
        );

        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${p['name']}',
              subtitle: ((p['description'] as String?)?.isNotEmpty ?? false)
                  ? '${p['description']}'
                  : t.planIdSubtitle(context.ltr(p['planId'])),
              actions: [
                statusChip(p['status']),
                if (canManage)
                  EcSecondaryButton(
                    label: t.actionEdit,
                    compact: true,
                    onPressed: () => context.go('/platform/plans/$planId/edit'),
                  ),
                if (canManage)
                  EcSecondaryButton(
                    label: active ? t.actionDeactivate : t.actionActivate,
                    compact: true,
                    onPressed: () async {
                      if (active) {
                        final ok = await showEcConfirmDialog(
                          context,
                          title: t.planDeactivateTitle,
                          message: t.planDeactivateMessage,
                          confirmLabel: t.actionDeactivate,
                        );
                        if (!ok || !context.mounted) return;
                      }
                      await runAction(
                        context,
                        action: () =>
                            repo.setPlanActive(planId, active: !active),
                        success: active ? t.planDeactivated : t.planActivated,
                        after: reload,
                      );
                    },
                  ),
              ],
            ),
            SummaryStrip([
              (
                t.planPricePerLabel('${p['billingInterval']}'),
                Fmt.money(p['priceMinor'], p['currency']),
              ),
              (t.fieldTrial, _trial(t, p['trialDays'])),
              (t.planClinicsOnPlan, p['liveSubscriptions'] ?? tenants.length),
              (
                t.planFeaturesIncluded,
                t.countOfTotal(included.length, FeatureKey.all.length),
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
              title: t.planClinicsOnPlan,
              child: tenants.isEmpty
                  ? Text(t.planNoLiveSubscriptions)
                  : EcDataTable<Map<String, Object?>>(
                      minWidth: 560,
                      rows: tenants,
                      onRowTap: (c) =>
                          context.go('/platform/tenants/${c['tenantId']}'),
                      rowSemanticLabel: (c) =>
                          t.planClinicSemantic('${c['clinicName']}'),
                      columns: [
                        EcTableColumn(
                          label: t.fieldClinic,
                          flex: 3,
                          cell: (c) => EcTableText(
                            orDash(c['clinicName']),
                            strong: true,
                            secondary: context.ltr(c['tenantId']),
                          ),
                        ),
                        EcTableColumn(
                          label: t.fieldSubscription,
                          flex: 2,
                          cell: (c) => EcTableText(orDash(c['subscriptionId'])),
                        ),
                        EcTableColumn(
                          label: t.fieldStatus,
                          width: 130,
                          cell: (c) => statusChip(c['subscriptionStatus']),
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
            semanticLabel: included
                ? context.l10n.planIncluded
                : context.l10n.planNotIncluded,
          ),
          const SizedBox(width: EcSpacing.sm),
          Flexible(
            child: Text(
              label,
              style: included ? EcTypography.body : EcTypography.bodySecondary,
            ),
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
    final s = (v ?? '').trim();
    if (s.isEmpty) {
      return allowEmpty ? null : context.l10n.validationRequiredShort;
    }
    final n = int.tryParse(s);
    return n == null || n < 0 ? context.l10n.planWholeNumber : null;
  }

  /// `24,990`, `24990` and `24,990.00` all mean the same amount.
  static double? _amount(String? v) =>
      double.tryParse((v ?? '').trim().replaceAll(',', ''));

  String? _priceError(String? v) {
    final n = _amount(v);
    return n == null || n < 0 ? context.l10n.planPriceInvalid : null;
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) {
      // The field messages may be scrolled out of view: say so by the button.
      setState(() => _error = context.l10n.formFixFields);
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
          _error = failureText(e, context.l10n);
        });
      }
    } on Object {
      // Never leave the button spinning with no message (BUG-10).
      if (mounted) {
        setState(() {
          _saving = false;
          _error = context.l10n.planSaveFailed;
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
    final t = context.l10n;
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
                  title: _editing ? t.planEdit : t.planNew,
                  subtitle: _editing ? t.planEditSubtitle : t.planNewSubtitle,
                ),
                Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Section(
                        title: t.planDetailsSection,
                        child: Column(
                          children: [
                            EcTextField(
                              label: t.planName,
                              controller: _name,
                              enabled: !_saving,
                              validator: (v) => (v ?? '').trim().length < 2
                                  ? t.planNameInvalid
                                  : null,
                            ),
                            const SizedBox(height: EcSpacing.lg),
                            EcTextField(
                              label: t.fieldDescription,
                              helperText: t.planDescriptionHelper,
                              controller: _description,
                              maxLines: 2,
                              maxLength: 500,
                              enabled: !_saving,
                            ),
                          ],
                        ),
                      ),
                      Section(
                        title: t.planPricingSection,
                        child: Wrap(
                          spacing: EcSpacing.lg,
                          runSpacing: EcSpacing.lg,
                          children: [
                            field(
                              EcDropdown<BillingInterval>(
                                label: t.fieldBillingInterval,
                                items: BillingInterval.values,
                                value: _interval,
                                itemLabel: (i) => statusLabel(t, i.wireName),
                                onChanged: _saving
                                    ? null
                                    : (v) => setState(
                                        () => _interval = v ?? _interval,
                                      ),
                              ),
                            ),
                            field(
                              EcTextField(
                                label: t.planPriceField(
                                  RegionalDisplay.currencyLabel(),
                                ),
                                controller: _price,
                                enabled: !_saving,
                                keyboardType: TextInputType.number,
                                validator: _priceError,
                              ),
                            ),
                            field(
                              EcTextField(
                                label: t.planTrialDaysField,
                                helperText: t.planTrialHelper,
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
                        title: t.planUsageLimits,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.planLimitsHelp,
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
                                      label: planLimitName(t, k),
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
                        title: t.planFeaturesIncluded,
                        trailing: Text(
                          t.countOfTotal(
                            _features.values.where((v) => v).length,
                            FeatureKey.all.length,
                          ),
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
                                  title: Text(planFeatureName(t, k)),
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
                              label: _editing
                                  ? t.actionSaveChanges
                                  : t.planCreate,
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
                            child: Text(t.cancel),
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
