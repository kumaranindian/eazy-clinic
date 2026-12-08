import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_info.dart';
import '../../core/config/client_config_provider.dart';
import '../imports/import_flow.dart';
import '../tenant/clinic_home_page.dart';
import 'providers.dart';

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

/// The side panel, grouped the way a clinic works: the day's work first,
/// then money, then setup and administration.
const _groups = [
  _Group(null, [
    _Dest(
      'Overview',
      Icons.space_dashboard_outlined,
      '/clinic',
      ClinicPermission.clinicView,
    ),
  ]),
  _Group('Front desk', [
    _Dest(
      'Patients',
      Icons.groups_outlined,
      '/clinic/patients',
      ClinicPermission.patientsView,
    ),
    _Dest(
      'Appointments',
      Icons.event_outlined,
      '/clinic/appointments',
      ClinicPermission.appointmentsView,
    ),
    _Dest(
      'Queue',
      Icons.format_list_numbered,
      '/clinic/queue',
      ClinicPermission.queueView,
    ),
  ]),
  _Group('Laboratory', [
    _Dest(
      'Laboratory',
      Icons.biotech_outlined,
      '/clinic/laboratory',
      ClinicPermission.labDashboardView,
    ),
    _Dest(
      'Lab orders',
      Icons.science_outlined,
      '/clinic/laboratory/orders',
      ClinicPermission.labOrdersView,
    ),
    _Dest(
      'Lab tests',
      Icons.fact_check_outlined,
      '/clinic/laboratory/tests',
      ClinicPermission.labTestsView,
    ),
    _Dest(
      'External labs',
      Icons.local_shipping_outlined,
      '/clinic/laboratory/external',
      ClinicPermission.labExternalManage,
    ),
  ]),
  _Group('Billing & finance', [
    _Dest(
      'Invoices',
      Icons.receipt_long_outlined,
      '/clinic/billing/invoices',
      ClinicPermission.billingView,
    ),
    _Dest(
      'Payments',
      Icons.payments_outlined,
      '/clinic/billing/payments',
      ClinicPermission.paymentView,
    ),
    _Dest(
      'Refunds',
      Icons.undo,
      '/clinic/billing/refunds',
      ClinicPermission.paymentView,
    ),
    _Dest(
      'Expenses',
      Icons.request_quote_outlined,
      '/clinic/expenses',
      ClinicPermission.expenseView,
    ),
    _Dest(
      'Finance',
      Icons.account_balance_wallet_outlined,
      '/clinic/finance',
      ClinicPermission.financeReportsView,
    ),
    _Dest(
      'Finance reports',
      Icons.assessment_outlined,
      '/clinic/finance/reports',
      ClinicPermission.financeReportsView,
    ),
  ]),
  _Group('Insights', [
    _Dest(
      'Reports',
      Icons.insights_outlined,
      '/clinic/reports',
      ClinicPermission.reportsView,
    ),
    _Dest(
      'Notifications',
      Icons.notifications_outlined,
      '/clinic/notifications',
      ClinicPermission.clinicView,
    ),
  ]),
  _Group('Practice setup', [
    _Dest(
      'Doctors',
      Icons.medical_services_outlined,
      '/clinic/doctors',
      ClinicPermission.doctorsView,
    ),
    _Dest(
      'Staff',
      Icons.badge_outlined,
      '/clinic/staff',
      ClinicPermission.staffView,
    ),
    _Dest(
      'Invitations',
      Icons.mail_outline,
      '/clinic/invitations',
      ClinicPermission.staffInvite,
    ),
    _Dest(
      'Availability',
      Icons.schedule,
      '/clinic/availability',
      ClinicPermission.availabilityView,
    ),
    _Dest(
      'Appointment types',
      Icons.category_outlined,
      '/clinic/appointment-types',
      ClinicPermission.appointmentTypesView,
    ),
    _Dest(
      'Services & charges',
      Icons.sell_outlined,
      '/clinic/billing/services',
      ClinicPermission.billingView,
    ),
    _Dest(
      'Branches',
      Icons.account_tree_outlined,
      '/clinic/branches',
      ClinicPermission.branchesView,
    ),
  ]),
  _Group('Administration', [
    _Dest(
      'Clinic settings',
      Icons.tune,
      '/clinic/settings',
      ClinicPermission.clinicView,
    ),
    _Dest(
      'Roles & access',
      Icons.admin_panel_settings_outlined,
      '/clinic/access',
      ClinicPermission.rolesView,
    ),
    _Dest(
      'Compliance',
      Icons.verified_user_outlined,
      '/clinic/compliance',
      ClinicPermission.complianceView,
    ),
    _Dest(
      'Notification admin',
      Icons.settings_input_antenna,
      '/clinic/notifications/admin',
      ClinicPermission.notificationsManage,
    ),
  ]),
];

/// Clinic administration layout: side panel, header and footer stay while
/// only the page in the middle changes. Entries follow the permissions the
/// backend reports for the signed-in member; the backend still authorises
/// every call.
class ClinicShell extends ConsumerWidget {
  const ClinicShell({required this.child, required this.location, super.key});

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(clinicAccessProvider);
    return access.when(
      loading: () => Scaffold(
        body: EcLoadingIndicator(message: context.l10n.shellLoadingClinic),
      ),
      // A blocked clinic (suspended / expired) answers 403 here; the
      // entitlement endpoint still explains why, so show that instead.
      error: (e, _) => Scaffold(
        appBar: AppBar(
          backgroundColor: EcColors.surface,
          title: const EcBrandLogo.icon(height: 32),
          actions: [
            const LanguageSelector(),
            IconButton(
              tooltip: context.l10n.signOut,
              icon: const Icon(Icons.logout),
              onPressed: () =>
                  ref.read(authControllerProvider.notifier).signOut(),
            ),
          ],
        ),
        body: const ClinicHomePage(),
      ),
      data: (a) => _Frame(access: a, location: location, child: child),
    );
  }
}

/// The side-panel entry a location belongs to: the longest matching path, so
/// `/clinic/finance/reports` is "Finance reports", not "Finance". Imports
/// belong to the list they add to.
_Dest? _entryFor(String location, List<_Dest> items) {
  var path = location;
  if (location.startsWith('/clinic/import/')) {
    final target = ImportTarget.fromKind(location.split('/').last);
    if (target != null) path = target.listRoute;
  }
  _Dest? best;
  for (final d in items) {
    final match =
        path == d.path ||
        (d.path != '/clinic' && path.startsWith('${d.path}/'));
    if (match && (best == null || d.path.length > best.path.length)) best = d;
  }
  return best ?? (path == '/clinic' ? null : _fallback(items));
}

_Dest? _fallback(List<_Dest> items) {
  for (final d in items) {
    if (d.path == '/clinic') return d;
  }
  return null;
}

/// The page below a side-panel entry ("New", "Edit", "Import", "Details").
_SubPage? _subPage(String location, _Dest? entry) {
  if (location.startsWith('/clinic/import/')) return _SubPage.import;
  if (entry == null || location == entry.path) return null;
  final rest = location.substring(entry.path.length);
  if (rest.isEmpty || rest == '/') return null;
  if (rest == '/new') return _SubPage.newItem;
  if (rest == '/doctor') return _SubPage.doctorQueue;
  if (rest.endsWith('/edit')) return _SubPage.edit;
  if (rest == '/admin') return null;
  return _SubPage.details;
}

class _Frame extends ConsumerWidget {
  const _Frame({
    required this.access,
    required this.location,
    required this.child,
  });

  final Map<String, Object?> access;
  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissions = ((access['permissions'] as List?) ?? const [])
        .cast<String>()
        .toSet();
    final groups = [
      for (final g in _groups)
        _Group(g.title, [
          for (final d in g.items)
            if (permissions.contains(d.permission)) d,
        ]),
    ].where((g) => g.items.isNotEmpty).toList();
    final items = [for (final g in groups) ...g.items];
    final auth = ref.watch(authControllerProvider);
    final user = auth is Authenticated ? auth.user : null;

    if (items.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: EcColors.surface,
          title: const EcBrandLogo.icon(height: 32),
          actions: [
            IconButton(
              tooltip: context.l10n.signOut,
              icon: const Icon(Icons.logout),
              onPressed: () =>
                  ref.read(authControllerProvider.notifier).signOut(),
            ),
          ],
        ),
        body: EcEmptyState(
          title: context.l10n.shellNoAccessTitle,
          message: context.l10n.shellNoAccessMessage,
        ),
      );
    }

    final entry = _entryFor(location, items);
    final group = groups
        .where((g) => entry != null && g.items.contains(entry))
        .firstOrNull;
    final sub = _subPage(location, entry);
    final clinicName = _clinicName(ref);

    final banner = access['writesAllowed'] == false
        ? Padding(
            padding: const EdgeInsets.fromLTRB(
              EcSpacing.lg,
              EcSpacing.md,
              EcSpacing.lg,
              0,
            ),
            child: EcInlineMessage(
              tone: EcStatusTone.warning,
              message: access['accessLevel'] == 'read_only'
                  ? context.l10n.shellReadOnlyBanner
                  : context.l10n.shellWritesDisabledBanner,
            ),
          )
        : null;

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
      brand: _Brand(clinicName: clinicName),
      brandCollapsed: const _BrandMark(),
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
        _BranchSelector(access: access),
        const LanguageSelector(),
        // On phones Notifications is in the menu; the header stays short.
        if (permissions.contains(ClinicPermission.clinicView) &&
            !EcBreakpoints.of(context).isCompact)
          IconButton(
            tooltip: context.l10n.navNotifications,
            icon: const Icon(Icons.notifications_none),
            onPressed: () => context.go('/clinic/notifications'),
          ),
        const SizedBox(width: EcSpacing.xs),
        _AccountMenu(
          name: user?.displayName,
          email: user?.email,
          role: memberRoleLabel(context.l10n, access['role']),
          clinicName: clinicName,
          canEditProfile: permissions.contains(ClinicPermission.clinicUpdate),
        ),
      ],
      banner: banner,
      footer: const _Footer(),
      // Pages swap in place: no slide or zoom when moving between sections.
      body: Theme(
        data: Theme.of(context).copyWith(pageTransitionsTheme: _instant),
        child: child,
      ),
    );
  }

  String? _clinicName(WidgetRef ref) {
    final profile = ref.watch(clinicProfileProvider).asData?.value;
    final name = (profile?['profile'] as Map?)?['name'];
    return name is String && name.trim().isNotEmpty ? name : null;
  }
}

final _instant = PageTransitionsTheme(
  builders: {
    for (final p in TargetPlatform.values) p: const _InstantTransition(),
  },
);

class _InstantTransition extends PageTransitionsBuilder {
  const _InstantTransition();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

/// Top of the expanded side panel: product mark, product name, clinic name.
class _Brand extends StatelessWidget {
  const _Brand({required this.clinicName});

  final String? clinicName;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _BrandMark(),
        const SizedBox(width: EcSpacing.md),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'EazyClinic',
                maxLines: 1,
                style: EcTypography.subsectionTitle.copyWith(
                  color: EcColors.surface,
                ),
              ),
              Text(
                clinicName ?? context.l10n.shellClinicWorkspace,
                key: const Key('shell-clinic-name'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: EcTypography.helper.copyWith(
                  color: EcColors.navOnDarkMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The official logo mark on a white tile (it is never recoloured).
class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: EcColors.surface,
        borderRadius: BorderRadius.circular(EcRadii.md),
      ),
      child: const Padding(
        padding: EdgeInsets.all(EcSpacing.xs + EcSpacing.xxs),
        child: EcBrandLogo.icon(height: 28),
      ),
    );
  }
}

/// Which branch the screens show. Navigation context only: choosing a branch
/// filters what is *shown*; it never grants access.
class _BranchSelector extends ConsumerWidget {
  const _BranchSelector({required this.access});

  final Map<String, Object?> access;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branches = ((access['branches'] as List?) ?? const [])
        .cast<Map<String, Object?>>();
    final allBranches = access['allBranches'] == true;
    final show = branches.length > 1 || (!allBranches && branches.isNotEmpty);
    if (!show) return const SizedBox.shrink();
    final active = ref.watch(activeBranchProvider);
    final compact = EcBreakpoints.of(context).isCompact;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EcSpacing.xs),
      // Read as "Branch, All branches", not just the selected value.
      child: MergeSemantics(
        child: Semantics(
          label: context.l10n.fieldBranch,
          child: Container(
            height: EcSizes.buttonHeightCompact,
            padding: const EdgeInsets.symmetric(horizontal: EcSpacing.md),
            decoration: BoxDecoration(
              border: Border.fromBorderSide(EcBorders.standard),
              borderRadius: BorderRadius.circular(EcRadii.md),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!compact) ...[
                  const Icon(
                    Icons.storefront_outlined,
                    size: EcIconSizes.sm,
                    color: EcColors.textSecondary,
                  ),
                  const SizedBox(width: EcSpacing.sm),
                ],
                DropdownButtonHideUnderline(
                  child: DropdownButton<String?>(
                    key: const Key('branch-selector'),
                    // Narrow on phones: long branch names are shortened.
                    isDense: compact,
                    selectedItemBuilder: compact
                        ? (context) => [
                            if (allBranches)
                              _short(context.l10n.filterAllBranches),
                            for (final b in branches) _short('${b['name']}'),
                          ]
                        : null,
                    value: branches.any((b) => b['branchId'] == active)
                        ? active
                        : null,
                    hint: Text(context.l10n.fieldBranch),
                    style: EcTypography.bodyStrong,
                    borderRadius: BorderRadius.circular(EcRadii.md),
                    items: [
                      if (allBranches)
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(context.l10n.filterAllBranches),
                        ),
                      for (final b in branches)
                        DropdownMenuItem<String?>(
                          value: b['branchId'] as String?,
                          child: Text('${b['name']}'),
                        ),
                    ],
                    onChanged: (v) =>
                        ref.read(activeBranchProvider.notifier).select(v),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _short(String label) => ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 96),
  child: Align(
    alignment: AlignmentDirectional.centerStart,
    child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
  ),
);

enum _AccountAction { profile, signOut }

/// The signed-in member: initials, name and role, with the account actions.
class _AccountMenu extends ConsumerWidget {
  const _AccountMenu({
    required this.role,
    required this.canEditProfile,
    this.name,
    this.email,
    this.clinicName,
  });

  final String? name;
  final String? email;
  final String role;
  final String? clinicName;
  final bool canEditProfile;

  String get _initials {
    final source = (name?.trim().isNotEmpty ?? false) ? name! : (email ?? '?');
    final parts = source
        .split(RegExp(r'[\s@._-]+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    return (parts.length == 1
            ? parts.first.substring(0, 1)
            : '${parts[0][0]}${parts[1][0]}')
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wide = !EcBreakpoints.of(context).isCompact;
    final display = (name?.trim().isNotEmpty ?? false) ? name! : (email ?? '');
    return PopupMenuButton<_AccountAction>(
      key: const Key('account-menu'),
      tooltip: context.l10n.shellAccount,
      position: PopupMenuPosition.under,
      onSelected: (a) => switch (a) {
        _AccountAction.profile => context.go('/clinic/profile'),
        _AccountAction.signOut =>
          ref.read(authControllerProvider.notifier).signOut(),
      },
      itemBuilder: (context) => [
        PopupMenuItem<_AccountAction>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(display, style: EcTypography.bodyStrong),
              if (email != null && email != display)
                Text(email!, style: EcTypography.helper),
              Text([role, ?clinicName].join(' · '), style: EcTypography.helper),
            ],
          ),
        ),
        const PopupMenuDivider(),
        if (canEditProfile)
          PopupMenuItem(
            value: _AccountAction.profile,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.local_hospital_outlined),
              title: Text(context.l10n.shellClinicProfile),
            ),
          ),
        PopupMenuItem(
          value: _AccountAction.signOut,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.logout),
            title: Text(context.l10n.signOut),
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: EcSpacing.sm,
          vertical: EcSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: EcColors.navy,
              child: Text(
                _initials,
                style: EcTypography.buttonSmall.copyWith(
                  color: EcColors.surface,
                ),
              ),
            ),
            if (wide) ...[
              const SizedBox(width: EcSpacing.sm),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 180),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      display,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EcTypography.bodyStrong,
                    ),
                    Text(role, maxLines: 1, style: EcTypography.helper),
                  ],
                ),
              ),
              const Icon(
                Icons.expand_more,
                size: EcIconSizes.md,
                color: EcColors.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Footer extends ConsumerWidget {
  const _Footer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(clientConfigProvider).environment;
    return EcAppFooter(
      // The legal name and the brand stay in Latin script in every language.
      start: context.l10n.footerCopyright(
        '${DateTime.now().year}',
        context.ltr('Avail404 (OPC) Private Limited'),
      ),
      end: [
        Text(
          context.l10n.footerTagline(context.ltr(AppInfo.name)),
          style: EcTypography.helper,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (!env.isProduction)
          EcStatusChip(
            label: env.wireName.toUpperCase(),
            tone: EcStatusTone.warning,
          ),
      ],
    );
  }
}

/// Navigation label in the user's language (also used by the breadcrumb).
String _navLabel(BuildContext context, _Dest d) {
  final t = context.l10n;
  return switch (d.path) {
    '/clinic' => t.navOverview,
    '/clinic/patients' => t.navPatients,
    '/clinic/appointments' => t.navAppointments,
    '/clinic/queue' => t.navQueue,
    '/clinic/laboratory' => t.navLaboratory,
    '/clinic/laboratory/orders' => t.navLabOrders,
    '/clinic/laboratory/tests' => t.navLabTests,
    '/clinic/laboratory/external' => t.navExternalLabs,
    '/clinic/billing/invoices' => t.navInvoices,
    '/clinic/billing/payments' => t.navPayments,
    '/clinic/billing/refunds' => t.navRefunds,
    '/clinic/expenses' => t.navExpenses,
    '/clinic/finance' => t.navFinance,
    '/clinic/finance/reports' => t.navFinanceReports,
    '/clinic/reports' => t.navReports,
    '/clinic/notifications' => t.navNotifications,
    '/clinic/doctors' => t.navDoctors,
    '/clinic/staff' => t.navStaff,
    '/clinic/invitations' => t.navInvitations,
    '/clinic/availability' => t.navAvailability,
    '/clinic/appointment-types' => t.navAppointmentTypes,
    '/clinic/billing/services' => t.navServicesCharges,
    '/clinic/branches' => t.navBranches,
    '/clinic/settings' => t.navClinicSettings,
    '/clinic/access' => t.navRolesAccess,
    '/clinic/compliance' => t.navCompliance,
    '/clinic/notifications/admin' => t.navNotificationAdmin,
    _ => d.label,
  };
}

/// Side-panel section header in the user's language.
String? _groupTitle(BuildContext context, String? title) {
  final t = context.l10n;
  return switch (title) {
    null => null,
    'Front desk' => t.navSectionFrontDesk,
    'Laboratory' => t.navSectionLaboratory,
    'Billing & finance' => t.navSectionBillingFinance,
    'Insights' => t.navSectionInsights,
    'Practice setup' => t.navSectionPracticeSetup,
    'Administration' => t.navSectionAdministration,
    _ => title,
  };
}

/// Last breadcrumb segment ("New", "Edit" ...) in the user's language.
String _subPageLabel(BuildContext context, _SubPage sub) {
  final t = context.l10n;
  return switch (sub) {
    _SubPage.newItem => t.crumbNew,
    _SubPage.edit => t.crumbEdit,
    _SubPage.import => t.crumbImport,
    _SubPage.details => t.crumbDetails,
    _SubPage.doctorQueue => t.crumbDoctorQueue,
  };
}

enum _SubPage { newItem, edit, import, details, doctorQueue }
