import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_info.dart';
import '../../core/config/client_config_provider.dart';

/// Parts shared by the clinic and the platform administration layouts, so
/// both work and look the same: side panel brand, account menu, footer and
/// instant page changes.

/// Pages swap in place: no slide or zoom when moving between sections.
final shellInstantTransitions = PageTransitionsTheme(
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

/// Top of the expanded side panel: product mark, product name and a second
/// line (the clinic's name, or "Platform admin").
class ShellBrand extends StatelessWidget {
  const ShellBrand({required this.subtitle, this.subtitleKey, super.key});

  final String subtitle;
  final Key? subtitleKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const ShellBrandMark(),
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
                subtitle,
                key: subtitleKey,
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
class ShellBrandMark extends StatelessWidget {
  const ShellBrandMark({super.key});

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

/// An extra entry in the account menu (above "Sign out").
class ShellMenuAction {
  const ShellMenuAction(this.icon, this.label, this.onSelected);
  final IconData icon;
  final String label;
  final VoidCallback onSelected;
}

/// The signed-in person: initials, name and role, with the account actions.
class ShellAccountMenu extends ConsumerWidget {
  const ShellAccountMenu({
    required this.role,
    this.name,
    this.email,
    this.context,
    this.actions = const [],
    super.key,
  });

  final String? name;
  final String? email;
  final String role;

  /// Shown after the role in the menu ("Clinic owner · Green Valley").
  final String? context;
  final List<ShellMenuAction> actions;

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
    const signOut = -1;
    return PopupMenuButton<int>(
      key: const Key('account-menu'),
      tooltip: context.l10n.shellAccount,
      position: PopupMenuPosition.under,
      onSelected: (i) => i == signOut
          ? ref.read(authControllerProvider.notifier).signOut()
          : actions[i].onSelected(),
      itemBuilder: (_) => [
        PopupMenuItem<int>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(display, style: EcTypography.bodyStrong),
              if (email != null && email != display)
                Text(email!, style: EcTypography.helper),
              Text(
                [role, ?this.context].join(' · '),
                style: EcTypography.helper,
              ),
            ],
          ),
        ),
        const PopupMenuDivider(),
        for (var i = 0; i < actions.length; i++)
          PopupMenuItem(
            value: i,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(actions[i].icon),
              title: Text(actions[i].label),
            ),
          ),
        PopupMenuItem(
          value: signOut,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.logout),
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

class ShellFooter extends ConsumerWidget {
  const ShellFooter({super.key});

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
