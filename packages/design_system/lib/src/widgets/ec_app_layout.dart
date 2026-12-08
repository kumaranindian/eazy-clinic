import 'package:flutter/material.dart';

import '../tokens/ec_breakpoints.dart';
import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';
import '../tokens/ec_typography.dart';
import 'ec_texts.dart';

/// One entry of the side panel.
class EcNavItem {
  const EcNavItem({
    required this.id,
    required this.label,
    required this.icon,
    IconData? selectedIcon,
  }) : selectedIcon = selectedIcon ?? icon;

  /// Stable identifier (usually the route); [EcAppLayout.selectedId] refers
  /// to it.
  final String id;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// A titled group of side-panel entries ("Front desk", "Billing").
class EcNavSection {
  const EcNavSection({required this.items, this.title});

  /// Shown above the group when the panel is expanded; null for the first,
  /// untitled group.
  final String? title;
  final List<EcNavItem> items;
}

/// Application frame for the web apps: a navy side panel with grouped
/// navigation, a white header and an optional footer around the page.
///
/// Only [body] changes when the user navigates: the panel keeps its scroll
/// position and collapsed state, and the header and footer stay in place.
/// On phones the panel becomes a drawer opened from the header.
class EcAppLayout extends StatefulWidget {
  const EcAppLayout({
    required this.sections,
    required this.selectedId,
    required this.onSelected,
    required this.body,
    required this.brand,
    required this.brandCollapsed,
    this.title,
    this.actions = const [],
    this.footer,
    this.banner,
    super.key,
  });

  final List<EcNavSection> sections;
  final String? selectedId;
  final ValueChanged<String> onSelected;
  final Widget body;

  /// Top of the panel when expanded (logo, organisation name).
  final Widget brand;

  /// Top of the panel when collapsed to icons.
  final Widget brandCollapsed;

  /// Start of the header: usually a breadcrumb.
  final Widget? title;

  /// End of the header: selectors, notifications, the account menu.
  final List<Widget> actions;

  /// Below the page (hidden on phones).
  final Widget? footer;

  /// Between the header and the page (subscription or access notices).
  final Widget? banner;

  @override
  State<EcAppLayout> createState() => _EcAppLayoutState();
}

class _EcAppLayoutState extends State<EcAppLayout> {
  /// The user's choice; null follows the window size.
  bool? _collapsed;

  Widget _nav({required bool collapsed, VoidCallback? afterSelect}) =>
      _SidePanel(
        sections: widget.sections,
        selectedId: widget.selectedId,
        collapsed: collapsed,
        brand: collapsed ? widget.brandCollapsed : widget.brand,
        onSelected: (id) {
          afterSelect?.call();
          widget.onSelected(id);
        },
      );

  @override
  Widget build(BuildContext context) {
    final size = EcBreakpoints.of(context);
    // The page has its own semantics container: the body is usually a nested
    // navigator whose route barrier would otherwise hide the panel and header
    // from screen readers (QA retest, 7 Dec 2026).
    final page = Semantics(
      container: true,
      explicitChildNodes: true,
      child: widget.body,
    );
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.banner != null) widget.banner!,
        Expanded(child: page),
        if (widget.footer != null && !size.isCompact) widget.footer!,
      ],
    );

    if (size.isCompact) {
      return Scaffold(
        backgroundColor: EcColors.background,
        drawer: Drawer(
          width: EcSizes.sideNavWidth + EcSpacing.xxl,
          backgroundColor: EcColors.navy,
          shape: const RoundedRectangleBorder(),
          child: Builder(
            builder: (context) => _nav(
              collapsed: false,
              afterSelect: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Builder(
                builder: (context) => _Header(
                  leading: IconButton(
                    tooltip: EcTexts.of(context).openNavigation,
                    icon: const Icon(Icons.menu),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                  title: widget.title,
                  actions: widget.actions,
                ),
              ),
              Expanded(child: content),
            ],
          ),
        ),
      );
    }

    final collapsed = _collapsed ?? !size.isExpandedOrLarger;
    return Scaffold(
      backgroundColor: EcColors.background,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _nav(collapsed: collapsed),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(
                  leading: IconButton(
                    key: const Key('nav-collapse'),
                    tooltip: collapsed
                        ? EcTexts.of(context).expandNavigation
                        : EcTexts.of(context).collapseNavigation,
                    icon: Icon(collapsed ? Icons.menu : Icons.menu_open),
                    onPressed: () => setState(() => _collapsed = !collapsed),
                  ),
                  title: widget.title,
                  actions: widget.actions,
                ),
                Expanded(child: content),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.leading, required this.actions, this.title});

  final Widget leading;
  final Widget? title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Container(
        height: EcSizes.headerHeight,
        padding: const EdgeInsets.symmetric(horizontal: EcSpacing.sm),
        decoration: const BoxDecoration(
          color: EcColors.surface,
          border: Border(bottom: EcBorders.standard),
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: EcSpacing.sm),
            Expanded(child: title ?? const SizedBox.shrink()),
            ...actions,
          ],
        ),
      ),
    );
  }
}

class _SidePanel extends StatelessWidget {
  const _SidePanel({
    required this.sections,
    required this.selectedId,
    required this.collapsed,
    required this.brand,
    required this.onSelected,
  });

  final List<EcNavSection> sections;
  final String? selectedId;
  final bool collapsed;
  final Widget brand;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: EcTexts.of(context).mainNavigation,
      child: Container(
        width: collapsed ? EcSizes.sideNavWidthCollapsed : EcSizes.sideNavWidth,
        color: EcColors.navy,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: EcSizes.headerHeight,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: collapsed ? EcSpacing.sm : EcSpacing.lg,
                  ),
                  child: Align(
                    alignment: collapsed
                        ? Alignment.center
                        : AlignmentDirectional.centerStart,
                    child: brand,
                  ),
                ),
              ),
              const Divider(height: 1, color: EcColors.navOnDarkDivider),
              // The brand stays put; the entries scroll when they do not fit.
              Expanded(
                child: ListView(
                  key: const PageStorageKey('ec-side-panel'),
                  padding: const EdgeInsets.symmetric(vertical: EcSpacing.sm),
                  children: [
                    for (var s = 0; s < sections.length; s++) ...[
                      if (sections[s].title != null)
                        _SectionTitle(
                          sections[s].title!,
                          collapsed: collapsed,
                          first: s == 0,
                        ),
                      for (final item in sections[s].items)
                        _PanelItem(
                          item: item,
                          selected: item.id == selectedId,
                          collapsed: collapsed,
                          onTap: () => onSelected(item.id),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(
    this.title, {
    required this.collapsed,
    required this.first,
  });

  final String title;
  final bool collapsed;
  final bool first;

  @override
  Widget build(BuildContext context) {
    if (collapsed) {
      // A rule keeps the groups apart without words.
      return first
          ? const SizedBox.shrink()
          : const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: EcSpacing.lg,
                vertical: EcSpacing.sm,
              ),
              child: Divider(height: 1, color: EcColors.navOnDarkDivider),
            );
    }
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: EcSpacing.lg + EcSpacing.xs,
        end: EcSpacing.lg,
        top: first ? EcSpacing.sm : EcSpacing.lg,
        bottom: EcSpacing.xs,
      ),
      child: Semantics(
        header: true,
        child: Text(
          title.toUpperCase(),
          style: EcTypography.navSection,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class _PanelItem extends StatelessWidget {
  const _PanelItem({
    required this.item,
    required this.selected,
    required this.collapsed,
    required this.onTap,
  });

  final EcNavItem item;
  final bool selected;
  final bool collapsed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? EcColors.surface : EcColors.navOnDarkMuted;
    final tile = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: EcSpacing.sm,
        vertical: EcSpacing.xxs,
      ),
      child: Material(
        color: selected ? EcColors.navOnDarkSelected : Colors.transparent,
        borderRadius: BorderRadius.circular(EcRadii.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(EcRadii.md),
          hoverColor: EcColors.navOnDarkHover,
          child: SizedBox(
            height: EcSizes.navItemHeight,
            child: Row(
              mainAxisAlignment: collapsed
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                if (!collapsed)
                  // The red marker shows the current page at a glance.
                  Container(
                    width: 3,
                    height: 20,
                    margin: const EdgeInsetsDirectional.only(end: EcSpacing.sm),
                    decoration: BoxDecoration(
                      color: selected ? EcColors.red : Colors.transparent,
                      borderRadius: BorderRadius.circular(EcRadii.pill),
                    ),
                  ),
                Icon(
                  selected ? item.selectedIcon : item.icon,
                  color: color,
                  size: EcIconSizes.md,
                ),
                if (!collapsed) ...[
                  const SizedBox(width: EcSpacing.md),
                  Expanded(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (selected
                                  ? EcTypography.bodyStrong
                                  : EcTypography.body)
                              .copyWith(color: color),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    // One node per entry, named exactly as shown, with its own tap action, so
    // screen readers and browser automation find "Patients" directly.
    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: item.label,
      onTap: onTap,
      excludeSemantics: true,
      child: collapsed ? Tooltip(message: item.label, child: tile) : tile,
    );
  }
}

/// A breadcrumb for [EcAppLayout.title]: earlier parts are links when they
/// have an action, the last part is the current page.
class EcBreadcrumb extends StatelessWidget {
  const EcBreadcrumb(this.parts, {super.key});

  /// (label, action) from the outermost to the current page.
  final List<(String, VoidCallback?)> parts;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    // Narrow headers (phones) show only the current page.
    builder: (context, box) =>
        _trail(box.maxWidth < 240 ? parts.sublist(parts.length - 1) : parts),
  );

  Widget _trail(List<(String, VoidCallback?)> parts) {
    if (parts.isEmpty) return const SizedBox.shrink();
    final children = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      final (label, onTap) = parts[i];
      final last = i == parts.length - 1;
      if (i > 0) {
        children.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: EcSpacing.xs),
            child: Icon(
              Icons.chevron_right,
              size: EcIconSizes.sm,
              color: EcColors.textSecondary,
            ),
          ),
        );
      }
      final text = Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: last ? EcTypography.subsectionTitle : EcTypography.bodySecondary,
      );
      children.add(
        Flexible(
          flex: last ? 2 : 1,
          child: !last && onTap != null
              ? InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(EcRadii.sm),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: EcSpacing.xxs,
                      vertical: EcSpacing.xs,
                    ),
                    child: text,
                  ),
                )
              : Semantics(header: last, child: text),
        ),
      );
    }
    return Row(children: children);
  }
}

/// The footer of [EcAppLayout]: legal line at the start, product and build
/// details at the end.
class EcAppFooter extends StatelessWidget {
  const EcAppFooter({required this.start, this.end = const [], super.key});

  final String start;
  final List<Widget> end;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: EcSizes.footerHeight,
      padding: const EdgeInsets.symmetric(horizontal: EcSpacing.xl),
      decoration: const BoxDecoration(
        color: EcColors.surface,
        border: Border(top: EcBorders.standard),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              start,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: EcTypography.helper,
            ),
          ),
          for (final w in end) ...[const SizedBox(width: EcSpacing.lg), w],
        ],
      ),
    );
  }
}
