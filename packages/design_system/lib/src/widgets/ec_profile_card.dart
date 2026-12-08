import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';
import '../tokens/ec_typography.dart';
import 'ec_role_avatar.dart';

/// One contact/detail line of an [EcProfileCard] (icon + text).
class EcProfileDetail {
  const EcProfileDetail(this.icon, this.text);
  final IconData icon;
  final String text;
}

/// Profile card for a clinic team member (doctor or staff): the role
/// illustration on a tinted band, the name, a role pill, a subtitle and
/// contact details. Used both as the live preview while creating a profile
/// and at the top of the profile page.
///
/// Stacks vertically below 520 px of available width.
class EcProfileCard extends StatelessWidget {
  const EcProfileCard({
    required this.name,
    required this.role,
    this.gender = EcAvatarGender.neutral,
    this.roleLabel,
    this.subtitle,
    this.details = const [],
    this.trailing,
    this.placeholderName = 'New team member',
    super.key,
  });

  final String name;
  final EcAvatarRole? role;
  final EcAvatarGender gender;

  /// Shown in the role pill; defaults to [EcAvatarRole.label].
  final String? roleLabel;
  final String? subtitle;
  final List<EcProfileDetail> details;

  /// Top-right corner, typically a status chip.
  final Widget? trailing;

  /// Shown (muted) while [name] is empty, e.g. in a create form.
  final String placeholderName;

  static const double _wideBreakpoint = 520;
  static const double _band = 56;

  @override
  Widget build(BuildContext context) {
    final tint = EcRoleAvatar.tintFor(role);
    return Material(
      color: EcColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: EcRadii.card,
        side: EcBorders.standard,
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, c) {
          final wide = c.maxWidth >= _wideBreakpoint;
          final avatarSize = wide ? 96.0 : 88.0;
          return Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: _band,
                child: ColoredBox(color: tint),
              ),
              if (wide)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    EcSpacing.xl,
                    EcSpacing.lg,
                    EcSpacing.xl,
                    EcSpacing.lg,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ring(avatarSize),
                      const SizedBox(width: EcSpacing.lg),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: _band - EcSpacing.lg + EcSpacing.sm,
                          ),
                          child: _info(CrossAxisAlignment.start),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    EcSpacing.lg,
                    EcSpacing.md,
                    EcSpacing.lg,
                    EcSpacing.lg,
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        _ring(avatarSize),
                        const SizedBox(height: EcSpacing.sm),
                        _info(CrossAxisAlignment.center),
                      ],
                    ),
                  ),
                ),
              if (trailing != null)
                Positioned(
                  top: EcSpacing.md,
                  right: EcSpacing.md,
                  child: trailing!,
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _ring(double size) => DecoratedBox(
    decoration: const BoxDecoration(
      color: EcColors.surface,
      shape: BoxShape.circle,
      boxShadow: EcShadows.card,
    ),
    child: Padding(
      padding: const EdgeInsets.all(3),
      child: EcRoleAvatar(
        role: role,
        gender: gender,
        size: size,
        semanticLabel: roleLabel,
      ),
    ),
  );

  Widget _info(CrossAxisAlignment align) {
    final empty = name.trim().isEmpty;
    final center = align == CrossAxisAlignment.center;
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          empty ? placeholderName : name.trim(),
          style: EcTypography.sectionTitle.copyWith(
            color: empty ? EcColors.textSecondary : EcColors.navy,
          ),
          textAlign: center ? TextAlign.center : TextAlign.start,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: EcSpacing.xs),
        EcRolePill(label: roleLabel ?? role?.label ?? 'Team member'),
        if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
          const SizedBox(height: EcSpacing.sm),
          Text(
            subtitle!,
            style: EcTypography.bodySecondary,
            textAlign: center ? TextAlign.center : TextAlign.start,
          ),
        ],
        if (details.isNotEmpty) ...[
          const SizedBox(height: EcSpacing.sm),
          Wrap(
            alignment: center ? WrapAlignment.center : WrapAlignment.start,
            spacing: EcSpacing.lg,
            runSpacing: EcSpacing.xs,
            children: [
              for (final d in details)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      d.icon,
                      size: EcIconSizes.sm,
                      color: EcColors.textSecondary,
                    ),
                    const SizedBox(width: EcSpacing.xs),
                    Flexible(
                      child: Text(
                        d.text,
                        style: EcTypography.bodySecondary,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Small navy-outlined pill naming a role.
class EcRolePill extends StatelessWidget {
  const EcRolePill({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: EcColors.infoBackground,
        borderRadius: BorderRadius.circular(EcRadii.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: EcSpacing.sm + EcSpacing.xxs,
          vertical: EcSpacing.xxs,
        ),
        child: Text(
          label,
          style: EcTypography.label.copyWith(color: EcColors.navy),
        ),
      ),
    );
  }
}

/// Selectable role option with its illustration, for role pickers.
class EcRoleChoiceTile extends StatelessWidget {
  const EcRoleChoiceTile({
    required this.role,
    required this.selected,
    required this.onTap,
    this.gender = EcAvatarGender.neutral,
    this.label,
    this.description,
    this.width = 168,
    super.key,
  });

  final EcAvatarRole? role;
  final EcAvatarGender gender;
  final bool selected;

  /// Null disables the tile.
  final VoidCallback? onTap;
  final String? label;
  final String? description;
  final double width;

  @override
  Widget build(BuildContext context) {
    final text = label ?? role?.label ?? 'Team member';
    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: text,
      onTap: onTap,
      excludeSemantics: true,
      child: SizedBox(
        width: width,
        child: Material(
          color: selected ? EcColors.infoBackground : EcColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: EcRadii.card,
            side: BorderSide(
              color: selected ? EcColors.blue : EcColors.border,
              width: selected ? 2 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(EcSpacing.md),
              child: Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      EcRoleAvatar(
                        role: role,
                        gender: gender,
                        size: 64,
                        semanticLabel: label,
                      ),
                      if (selected)
                        const Positioned(
                          right: -4,
                          bottom: -2,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: EcColors.surface,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_circle,
                              color: EcColors.blue,
                              size: 22,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: EcSpacing.sm),
                  Text(
                    text,
                    style: EcTypography.bodyStrong.copyWith(
                      color: selected ? EcColors.navy : EcColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (description != null) ...[
                    const SizedBox(height: EcSpacing.xxs),
                    Text(
                      description!,
                      style: EcTypography.helper,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
