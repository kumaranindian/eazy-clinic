import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/providers.dart';
import '../platform/plans_pages.dart' show planFeatureName, planLimitName;
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

/// Clinic owner landing page. Operational modules arrive in later phases;
/// today it shows what the clinic's subscription allows, as decided by the
/// backend from the caller's own membership.
class ClinicHomePage extends ConsumerWidget {
  const ClinicHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(entitlementsProvider);
    return AsyncBody(
      value: value,
      onRetry: () => ref.invalidate(entitlementsProvider),
      builder: (e) {
        final level = e['accessLevel'] as String;
        final features = (e['features']! as Map<String, Object?>);
        final limits = (e['limits']! as Map<String, Object?>);
        final sub = e['subscription'] as Map<String, Object?>?;
        final reason = e['reason'] as String?;
        final t = context.l10n;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.clinicHomeTitle,
              subtitle: t.clinicHomeSubtitle,
              actions: [statusChip(level), statusChip(e['tenantStatus'])],
            ),
            if (level == 'blocked')
              EcInlineMessage(message: _blockedMessage(context, reason)),
            if (level == 'read_only')
              EcInlineMessage(
                tone: EcStatusTone.warning,
                message: t.clinicHomeReadOnly,
              ),
            const SizedBox(height: EcSpacing.lg),
            Section(
              title: t.fieldSubscription,
              // the plan page works while the subscription has lapsed
              trailing: _planReasons.contains(reason) || level == 'read_only'
                  ? TextButton(
                      key: const Key('home-view-plans'),
                      onPressed: () => context.go('/clinic/plan'),
                      child: Text(t.clinicPlanViewPlans),
                    )
                  : null,
              child: sub == null
                  ? Text(t.tenantNoSubscription)
                  : KeyValues([
                      (t.fieldPlan, sub['planName']),
                      (t.fieldStatus, statusChip(sub['status'])),
                      (t.fieldEnds, Fmt.date(sub['endsAt'])),
                    ]),
            ),
            Section(
              title: t.clinicHomeIncludedFeatures,
              child: Wrap(
                spacing: EcSpacing.sm,
                runSpacing: EcSpacing.sm,
                children: [
                  for (final entry in features.entries)
                    EcStatusChip(
                      label: planFeatureName(t, entry.key),
                      tone: entry.value == true
                          ? EcStatusTone.success
                          : EcStatusTone.neutral,
                    ),
                ],
              ),
            ),
            Section(
              title: t.fieldLimits,
              child: KeyValues([
                for (final entry in limits.entries)
                  (
                    planLimitName(t, entry.key),
                    entry.value is int
                        ? RegionalDisplay.number(entry.value! as int)
                        : t.planUnlimited,
                  ),
              ]),
            ),
          ],
        );
      },
    );
  }

  /// Restrictions a plan change can help with (not a suspended clinic).
  static const _planReasons = {
    'subscription_expired',
    'subscription_cancelled',
    'no_subscription',
  };

  String _blockedMessage(BuildContext context, String? reason) {
    final t = context.l10n;
    final brand = context.ltr('EazyClinic');
    return switch (reason) {
      'tenant_suspended' => t.clinicHomeSuspended(brand),
      'tenant_closed' => t.clinicHomeClosed,
      'tenant_provisioning' => t.clinicHomeProvisioning,
      'subscription_expired' => t.clinicHomeExpired(brand),
      'subscription_cancelled' => t.clinicHomeCancelled,
      'subscription_suspended' => t.clinicHomeSubSuspended(brand),
      'no_subscription' => t.clinicHomeNoSubscription,
      _ => t.clinicHomeRestricted(brand),
    };
  }
}
