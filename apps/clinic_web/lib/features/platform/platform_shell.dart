import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/providers.dart';
import '../shared/shell_kit.dart';

class _Dest {
  const _Dest(this.label, this.icon, this.path, this.permission);
  final String label;
  final IconData icon;
  final String path;
  final String permission;
}

class _Group {
  const _Group(this.title, this.items);
  final String? title;
  final List<_Dest> items;
}

/// The side panel, grouped the way the platform team works: clinics coming
/// in, what they pay for, then the platform itself.
const _groups = [
  _Group(null, [
    _Dest(
      'Dashboard',
      Icons.dashboard_outlined,
      '/platform',
      Permission.readDashboard,
    ),
  ]),
  _Group('Clinics', [
    _Dest(
      'Applications',
      Icons.assignment_outlined,
      '/platform/applications',
      Permission.readApplications,
    ),
    _Dest(
      'Tenants',
      Icons.apartment_outlined,
      '/platform/tenants',
      Permission.readTenants,
    ),
    _Dest(
      'Compliance',
      Icons.verified_user_outlined,
      '/platform/compliance',
      Permission.readCompliance,
    ),
  ]),
  _Group('Plans & billing', [
    _Dest(
      'Plans',
      Icons.sell_outlined,
      '/platform/plans',
      Permission.readPlans,
    ),
    _Dest(
      'Subscriptions',
      Icons.card_membership_outlined,
      '/platform/subscriptions',
      Permission.readSubscriptions,
    ),
    _Dest(
      'Plan requests',
      Icons.swap_vert_circle_outlined,
      '/platform/plan-requests',
      Permission.readSubscriptions,
    ),
  ]),
  _Group('Platform', [
    _Dest(
      'Countries',
      Icons.public,
      '/platform/countries',
      Permission.readCountries,
    ),
    _Dest(
      'Administrators',
      Icons.manage_accounts_outlined,
      '/platform/admins',
      Permission.readPlatformUsers,
    ),
    _Dest(
      'Audit log',
      Icons.history,
      '/platform/audit',
      Permission.readAuditLogs,
    ),
  ]),
];

/// Platform administration layout, the same as the clinic's: a grouped side
/// panel (a drawer on phones) and a header with the page's place
/// ("Plans & billing › Plans › Edit") and the account menu, while only the
/// page in the middle changes. The entries follow the server-resolved
/// platform role; this is presentation only, the backend authorizes every
/// call.
class PlatformShell extends ConsumerWidget {
  const PlatformShell({required this.child, required this.location, super.key});

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final permissions = ref.watch(platformPermissionsProvider);
    final role = ref.watch(platformRoleProvider);
    final auth = ref.watch(authControllerProvider);
    final user = auth is Authenticated ? auth.user : null;
    final groups = [
      for (final g in _groups)
        _Group(g.title, [
          for (final d in g.items)
            if (permissions.contains(d.permission)) d,
        ]),
    ].where((g) => g.items.isNotEmpty).toList();
    final items = [for (final g in groups) ...g.items];
    final roleLabel = role == null
        ? t.platformNoRole
        : role == PlatformRole.superAdmin
        ? t.roleSuperAdmin
        : t.rolePlatformSupportAdmin;

    if (items.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: EcColors.surface,
          title: const EcBrandLogo.icon(height: 32),
          actions: [
            const LanguageSelector(),
            IconButton(
              tooltip: t.signOut,
              icon: const Icon(Icons.logout),
              onPressed: () =>
                  ref.read(authControllerProvider.notifier).signOut(),
            ),
          ],
        ),
        body: EcEmptyState(
          title: t.shellNoAccessTitle,
          message: t.platformNoAccessMessage,
        ),
      );
    }

    final entry = _entryFor(location, items);
    final group = groups
        .where((g) => entry != null && g.items.contains(entry))
        .firstOrNull;
    final sub = _subPage(location, entry);

    return EcAppLayout(
      sections: [
        for (final g in groups)
          EcNavSection(
            title: _groupTitle(context, g.title),
            items: [
              for (final d in g.items)
                EcNavItem(
                  id: d.path,
                  label: _navLabel(context, d),
                  icon: d.icon,
                ),
            ],
          ),
      ],
      selectedId: entry?.path,
      onSelected: context.go,
      brand: ShellBrand(subtitle: t.platformAdminTitle),
      brandCollapsed: const ShellBrandMark(),
      title: EcBreadcrumb([
        if (group?.title != null) (_groupTitle(context, group!.title)!, null),
        if (entry != null)
          (
            _navLabel(context, entry),
            sub == null ? null : () => context.go(entry.path),
          ),
        if (sub != null) (_subPageLabel(context, sub), null),
      ]),
      actions: [
        const LanguageSelector(),
        const SizedBox(width: EcSpacing.xs),
        ShellAccountMenu(
          name: user?.displayName,
          email: user?.email,
          role: roleLabel,
          context: t.platformAdminTitle,
        ),
      ],
      footer: const ShellFooter(),
      body: Theme(
        data: Theme.of(
          context,
        ).copyWith(pageTransitionsTheme: shellInstantTransitions),
        child: child,
      ),
    );
  }
}

/// The side-panel entry a location belongs to: the longest matching path, so
/// `/platform/plans/p1/edit` is "Plans" and `/platform` only the dashboard.
_Dest? _entryFor(String location, List<_Dest> items) {
  _Dest? best;
  for (final d in items) {
    final match =
        location == d.path ||
        (d.path != '/platform' && location.startsWith('${d.path}/'));
    if (match && (best == null || d.path.length > best.path.length)) best = d;
  }
  return best;
}

enum _SubPage { newItem, edit, details }

/// The page below a side-panel entry ("New", "Edit", "Details").
_SubPage? _subPage(String location, _Dest? entry) {
  if (entry == null || location == entry.path) return null;
  final rest = location.substring(entry.path.length);
  if (rest.isEmpty || rest == '/') return null;
  if (rest == '/new') return _SubPage.newItem;
  if (rest.endsWith('/edit')) return _SubPage.edit;
  return _SubPage.details;
}

String _subPageLabel(BuildContext context, _SubPage sub) {
  final t = context.l10n;
  return switch (sub) {
    _SubPage.newItem => t.crumbNew,
    _SubPage.edit => t.crumbEdit,
    _SubPage.details => t.crumbDetails,
  };
}

/// Side-panel section header in the user's language.
String? _groupTitle(BuildContext context, String? title) {
  final t = context.l10n;
  return switch (title) {
    null => null,
    'Clinics' => t.platformNavSectionClinics,
    'Plans & billing' => t.platformNavSectionPlans,
    'Platform' => t.platformNavSectionPlatform,
    _ => title,
  };
}

/// Navigation label in the user's language (also used by the breadcrumb).
String _navLabel(BuildContext context, _Dest d) {
  final t = context.l10n;
  return switch (d.path) {
    '/platform' => t.navDashboard,
    '/platform/applications' => t.navApplications,
    '/platform/tenants' => t.navTenants,
    '/platform/plans' => t.navPlans,
    '/platform/subscriptions' => t.navSubscriptions,
    '/platform/plan-requests' => t.navPlanRequests,
    '/platform/compliance' => t.navCompliance,
    '/platform/countries' => t.navCountries,
    '/platform/admins' => t.navAdministrators,
    '/platform/audit' => t.navAuditLog,
    _ => d.label,
  };
}
