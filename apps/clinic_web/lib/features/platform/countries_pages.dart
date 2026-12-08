import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/reason_dialog.dart';
import '../shared/ui_kit.dart';

String _warningText(AppLocalizations t, Object? w) => switch (w) {
  'never_reviewed' => t.countryWarnNeverReviewed,
  'no_review_sources' => t.countryWarnNoReviewSources,
  'no_suggested_timezone' => t.countryWarnNoTimezone,
  'no_supported_currencies' => t.countryWarnNoCurrencies,
  'postal_required_without_pattern' => t.countryWarnPostalPattern,
  'no_native_name' => t.countryWarnNoNativeName,
  'invalid_profile' => t.countryWarnInvalidProfile,
  _ => '$w',
};

/// Platform-managed country master: availability for new clinics, version,
/// completeness warnings. Every change needs a reason and is audited by the
/// backend; a country with active clinics cannot be disabled.
class CountriesPage extends ConsumerWidget {
  const CountriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perms = ref.watch(platformPermissionsProvider);
    final canManage = perms.contains(Permission.manageCountries);
    final value = ref.watch(countriesProvider);
    void reload() => ref.invalidate(countriesProvider);
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;

    return AsyncBody<List<Json>>(
      value: value,
      onRetry: reload,
      builder: (countries) => ListView(
        padding: const EdgeInsets.all(EcSpacing.lg),
        children: [
          PageHeader(
            title: t.countriesTitle,
            subtitle: t.countriesSubtitle,
            actions: [
              EcSecondaryButton(
                label: t.countriesBackfillReport,
                compact: true,
                onPressed: () =>
                    context.go('/platform/countries/backfill-report'),
              ),
              if (canManage)
                EcSecondaryButton(
                  label: t.countriesSeed,
                  compact: true,
                  onPressed: () => runAction(
                    context,
                    action: repo.seedCountries,
                    success: t.countriesSeeded,
                    after: reload,
                  ),
                ),
            ],
          ),
          if (countries.isEmpty)
            EcEmptyState(
              title: t.countriesEmptyTitle,
              message: t.countriesEmptyMessage,
              icon: Icons.public,
            ),
          for (final c in countries)
            Padding(
              padding: const EdgeInsets.only(bottom: EcSpacing.md),
              child: _CountryCard(
                country: c,
                canManage: canManage,
                onChanged: reload,
              ),
            ),
        ],
      ),
    );
  }
}

class _CountryCard extends ConsumerWidget {
  const _CountryCard({
    required this.country,
    required this.canManage,
    required this.onChanged,
  });

  final Json country;
  final bool canManage;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = country;
    final code = '${c['code']}';
    final invalid = c['invalid'] == true;
    final version = c['configurationVersion'] as int?;
    final active = (c['activeTenants'] as int?) ?? 0;
    final onboarding = c['onboardingEnabled'] == true;
    final t = context.l10n;
    final warnings = ((c['completenessWarnings'] as List?) ?? const [])
        .map((w) => _warningText(t, w))
        .toList();
    final repo = ref.read(controlPlaneRepositoryProvider);

    Future<void> change(
      String title,
      String message,
      Json patch, {
      bool destructive = false,
    }) async {
      final reason = await showReasonDialog(
        context,
        title: title,
        message: message,
        confirmLabel: t.confirm,
        destructive: destructive,
      );
      if (reason == null || !context.mounted) return;
      await runAction(
        context,
        action: () => repo.updateCountry(code, {
          'expectedVersion': version,
          'reason': reason,
          ...patch,
        }),
        success: t.countryUpdated,
        after: onChanged,
      );
    }

    return EcCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                invalid
                    ? context.ltr(code)
                    : t.countryNameCode('${c['name']}', context.ltr(code)),
                style: EcTypography.subsectionTitle,
              ),
              if (!invalid) statusChip(c['status']),
              if (!invalid)
                EcStatusChip(
                  label: onboarding
                      ? t.countryOnboardingOpen
                      : t.countryOnboardingPaused,
                  tone: onboarding
                      ? EcStatusTone.success
                      : EcStatusTone.warning,
                ),
              if (invalid)
                EcStatusChip(label: t.countryInvalid, tone: EcStatusTone.error),
            ],
          ),
          if (!invalid) ...[
            const SizedBox(height: EcSpacing.sm),
            Text(
              '${context.ltr(c['callingCode'])} · ${context.ltr(c['defaultCurrency'])} · '
              '${context.ltr((c['suggestedTimezones'] as List).join(', '))} · '
              '${t.countryVersion('$version')} · ${t.countryActiveClinics(active)}',
              style: EcTypography.bodySecondary,
            ),
          ],
          if (warnings.isNotEmpty) ...[
            const SizedBox(height: EcSpacing.sm),
            for (final w in warnings) Text('• $w', style: EcTypography.helper),
          ],
          if (canManage && !invalid) ...[
            const SizedBox(height: EcSpacing.md),
            Wrap(
              spacing: EcSpacing.sm,
              runSpacing: EcSpacing.sm,
              children: [
                EcSecondaryButton(
                  label: onboarding
                      ? t.countryPauseOnboarding
                      : t.countryOpenOnboarding,
                  compact: true,
                  onPressed: () => change(
                    onboarding
                        ? t.countryPauseOnboardingTitle
                        : t.countryOpenOnboardingTitle,
                    onboarding
                        ? t.countryPauseOnboardingMessage
                        : t.countryOpenOnboardingMessage,
                    {'onboardingEnabled': !onboarding},
                  ),
                ),
                if (c['status'] == 'supported')
                  Tooltip(
                    message: active > 0
                        ? t.countryDisableBlocked
                        : t.countryDisableHint,
                    child: EcSecondaryButton(
                      label: t.countryDisable,
                      compact: true,
                      onPressed: active > 0
                          ? null
                          : () => change(
                              t.countryDisableTitle(context.ltr(code)),
                              t.countryDisableMessage,
                              {
                                'status': 'disabled',
                                'onboardingEnabled': false,
                              },
                              destructive: true,
                            ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

const _classTone = {
  'verified': EcStatusTone.success,
  'ambiguous': EcStatusTone.warning,
  'unmapped': EcStatusTone.error,
};

/// Dry-run report of existing clinics that have no legal country yet. Nothing
/// is changed by viewing it; each clinic is assigned individually, with a
/// reason, through an audited action.
class BackfillReportPage extends ConsumerWidget {
  const BackfillReportPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canMigrate = ref
        .watch(platformPermissionsProvider)
        .contains(Permission.migrateTenantCountry);
    final value = ref.watch(backfillReportProvider);
    void reload() => ref.invalidate(backfillReportProvider);
    final countries = ref.watch(countriesProvider).value ?? const <Json>[];
    return AsyncBody<Json>(
      value: value,
      onRetry: reload,
      builder: (report) {
        final summary = (report['summary']! as Map).cast<String, Object?>();
        final rows = (report['tenants']! as List).cast<Json>();
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.backfillTitle,
              subtitle: t.backfillSubtitle,
              actions: [
                EcSecondaryButton(
                  label: t.backfillBack,
                  compact: true,
                  onPressed: () => context.go('/platform/countries'),
                ),
              ],
            ),
            Wrap(
              spacing: EcSpacing.sm,
              children: [
                EcStatusChip(
                  label: t.backfillAlreadyAssigned(
                    '${report['alreadyAssigned']}',
                  ),
                  tone: EcStatusTone.info,
                ),
                for (final k in const ['verified', 'ambiguous', 'unmapped'])
                  EcStatusChip(
                    label: t.backfillClassCount(k, '${summary[k]}'),
                    tone: _classTone[k]!,
                  ),
              ],
            ),
            const SizedBox(height: EcSpacing.lg),
            if (rows.isEmpty)
              EcEmptyState(
                title: t.backfillNothingTitle,
                message: t.backfillNothingMessage,
                icon: Icons.check_circle_outline,
              ),
            for (final r in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.md),
                child: EcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: EcSpacing.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '${r['clinicName']}',
                            style: EcTypography.subsectionTitle,
                          ),
                          EcStatusChip(
                            label: t.backfillClass('${r['classification']}'),
                            tone:
                                _classTone['${r['classification']}'] ??
                                EcStatusTone.neutral,
                          ),
                          if (r['candidateCountry'] != null)
                            EcStatusChip(
                              label: t.backfillCandidate(
                                context.ltr(r['candidateCountry']),
                              ),
                              tone: EcStatusTone.info,
                            ),
                        ],
                      ),
                      if ((r['reasons'] as List).isNotEmpty) ...[
                        const SizedBox(height: EcSpacing.xs),
                        Text(
                          (r['reasons'] as List).join(', '),
                          style: EcTypography.helper,
                        ),
                      ],
                      if (canMigrate) ...[
                        const SizedBox(height: EcSpacing.md),
                        EcSecondaryButton(
                          label: t.backfillAssignCountry,
                          compact: true,
                          onPressed: () => _assign(
                            context,
                            ref,
                            tenant: r,
                            countries: countries,
                            onDone: () {
                              reload();
                              ref.invalidate(countriesProvider);
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _assign(
    BuildContext context,
    WidgetRef ref, {
    required Json tenant,
    required List<Json> countries,
    required VoidCallback onDone,
  }) async {
    final options = [
      for (final c in countries)
        if (c['status'] == 'supported') '${c['code']}',
    ];
    final picked = await showDialog<(String, String)>(
      context: context,
      builder: (_) => _AssignDialog(
        clinic: '${tenant['clinicName']}',
        options: options,
        initial: tenant['candidateCountry'] as String?,
      ),
    );
    if (picked == null || !context.mounted) return;
    await runAction(
      context,
      action: () => ref
          .read(controlPlaneRepositoryProvider)
          .assignTenantCountry(
            '${tenant['tenantId']}',
            countryCode: picked.$1,
            reason: picked.$2,
          ),
      success: context.l10n.backfillCountryAssigned,
      after: onDone,
    );
  }
}

class _AssignDialog extends StatefulWidget {
  const _AssignDialog({
    required this.clinic,
    required this.options,
    required this.initial,
  });

  final String clinic;
  final List<String> options;
  final String? initial;

  @override
  State<_AssignDialog> createState() => _AssignDialogState();
}

class _AssignDialogState extends State<_AssignDialog> {
  final _form = GlobalKey<FormState>();
  final _reason = TextEditingController();
  String? _code;

  @override
  void initState() {
    super.initState();
    _code = widget.options.contains(widget.initial) ? widget.initial : null;
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(t.backfillAssignTitle(widget.clinic)),
      content: Form(
        key: _form,
        child: SizedBox(
          width: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(t.backfillAssignInfo),
              const SizedBox(height: EcSpacing.md),
              EcDropdown<String>(
                label: t.fieldCountry,
                items: widget.options,
                value: _code,
                onChanged: (v) => setState(() => _code = v),
                validator: (v) => v == null ? t.backfillChooseCountry : null,
              ),
              const SizedBox(height: EcSpacing.md),
              EcTextField(
                label: t.fieldReason,
                controller: _reason,
                maxLines: 2,
                validator: (v) =>
                    (v ?? '').trim().length < 3 ? t.validationMin3Chars : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        TextButton(
          onPressed: () {
            if (!_form.currentState!.validate()) return;
            Navigator.of(context).pop((_code!, _reason.text.trim()));
          },
          child: Text(t.actionAssign),
        ),
      ],
    );
  }
}
