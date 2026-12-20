import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(dashboardProvider);
    final t = context.l10n;
    return AsyncBody(
      value: value,
      onRetry: () => ref.invalidate(dashboardProvider),
      builder: (d) {
        final apps = (d['applications']! as Map).cast<String, Object?>();
        final tenants = (d['tenants']! as Map).cast<String, Object?>();
        final subs = (d['subscriptions']! as Map).cast<String, Object?>();
        final dist = (d['planDistribution']! as List)
            .cast<Map<String, Object?>>();
        final recentApps = (d['recentApplications']! as List)
            .cast<Map<String, Object?>>();
        final recentTenants = (d['recentlyApprovedClinics']! as List)
            .cast<Map<String, Object?>>();
        final activity = (d['recentActivity']! as List)
            .cast<Map<String, Object?>>();
        final mrr =
            (d['monthlyRecurringRevenue']!
                as Map<String, Object?>)['available'] ==
            true;
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.platformOverviewTitle,
              subtitle: t.platformOverviewSubtitle(
                Fmt.dateTime(d['generatedAt']),
              ),
              actions: [
                IconButton(
                  tooltip: t.actionRefresh,
                  icon: const Icon(Icons.refresh),
                  onPressed: () => ref.invalidate(dashboardProvider),
                ),
              ],
            ),
            _Stats(
              title: t.platformStatsClinics,
              tiles: [
                (t.platformStatRegisteredClinics, tenants['total']),
                (t.platformStatActiveClinics, tenants['active']),
                (t.statusSuspended, tenants['suspended']),
                (t.statusProvisioning, tenants['provisioning']),
              ],
            ),
            _Stats(
              title: t.platformStatsApplications,
              tiles: [
                (t.platformStatPendingReview, apps['pending']),
                (
                  t.platformStatInfoRequested,
                  apps['additionalInformationRequired'],
                ),
                (t.statusApproved, apps['approved']),
                (t.statusRejected, apps['rejected']),
              ],
            ),
            _Stats(
              title: t.platformStatsSubscriptions,
              tiles: [
                (t.statusActive, subs['active']),
                (t.platformStatTrials, subs['trial']),
                (t.statusPastDue, subs['pastDue']),
                (t.statusExpired, subs['expired']),
              ],
            ),
            if (d['planChangeRequests'] is Map)
              Section(
                title: t.platformStatPlanRequests,
                trailing: TextButton(
                  onPressed: () => context.go('/platform/plan-requests'),
                  child: Text(t.platformViewAll),
                ),
                child: Text(
                  t.platformPlanRequestsWaiting(
                    _count((d['planChangeRequests'] as Map)['pending']),
                  ),
                  key: const Key('dash-plan-requests'),
                ),
              ),
            Section(
              title: t.platformPlanDistribution,
              child: dist.isEmpty
                  ? Text(t.platformNoPlansYet)
                  : Column(
                      children: [
                        for (final p in dist)
                          ListTile(
                            dense: true,
                            title: Text('${p['name']}'),
                            trailing: Text(
                              t.platformSubscriptionsCount(
                                _count(p['subscriptions']),
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
            if (!mrr)
              Section(
                title: t.platformMrrTitle,
                child: Text(t.platformMrrUnavailable),
              ),
            Section(
              title: t.platformRecentApplications,
              trailing: TextButton(
                onPressed: () => context.go('/platform/applications'),
                child: Text(t.platformViewAll),
              ),
              child: recentApps.isEmpty
                  ? Text(t.platformNoApplicationsYet)
                  : Column(
                      children: [
                        for (final a in recentApps)
                          ListTile(
                            dense: true,
                            title: Text('${a['clinicName']}'),
                            subtitle: Text(Fmt.date(a['submittedAt'])),
                            trailing: statusChip(a['status']),
                            onTap: () => context.go(
                              '/platform/applications/${a['applicationId']}',
                            ),
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.platformRecentlyApproved,
              child: recentTenants.isEmpty
                  ? Text(t.platformNoApprovedYet)
                  : Column(
                      children: [
                        for (final t in recentTenants)
                          ListTile(
                            dense: true,
                            title: Text('${t['clinicName']}'),
                            subtitle: Text(Fmt.date(t['approvedAt'])),
                            trailing: statusChip(t['status']),
                            onTap: () => context.go(
                              '/platform/tenants/${t['tenantId']}',
                            ),
                          ),
                      ],
                    ),
            ),
            Section(
              title: t.platformRecentActivity,
              child: activity.isEmpty
                  ? Text(t.platformNoActivityYet)
                  : Column(
                      children: [
                        for (final a in activity)
                          ListTile(
                            dense: true,
                            title: Text(Fmt.humanize(a['action'])),
                            subtitle: Text(
                              '${Fmt.dateTime(a['timestamp'])} · ${a['actorRole'] ?? t.platformActorSystem}',
                            ),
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

/// A count from the API in the user's number format (`0` when missing).
String _count(Object? v) => v is num ? RegionalDisplay.number(v) : '${v ?? 0}';

class _Stats extends StatelessWidget {
  const _Stats({required this.title, required this.tiles});

  final String title;
  final List<(String, Object?)> tiles;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: EcSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: EcTypography.subsectionTitle),
          const SizedBox(height: EcSpacing.sm),
          Wrap(
            spacing: EcSpacing.md,
            runSpacing: EcSpacing.md,
            children: [
              for (final (label, value) in tiles)
                SizedBox(
                  width: 200,
                  child: EcStatTile(value: _count(value), label: label),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
