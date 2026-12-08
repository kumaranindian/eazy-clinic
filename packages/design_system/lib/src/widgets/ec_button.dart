import 'package:flutter/material.dart';

import '../tokens/ec_dimensions.dart';
import 'ec_texts.dart';

/// Primary action button (Healthcare Red). Use once per screen section.
///
/// Pass `onPressed: null` for the disabled state and `isLoading: true` while
/// an action is in flight (taps are ignored while loading).
class EcPrimaryButton extends StatelessWidget {
  const EcPrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.compact = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: _style(compact),
      child: _ButtonContent(
        label: label,
        icon: icon,
        isLoading: isLoading,
        loadingColor: Theme.of(context).colorScheme.onPrimary,
      ),
    );
  }
}

/// Secondary action button (Medical Blue outline).
class EcSecondaryButton extends StatelessWidget {
  const EcSecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.compact = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: _style(compact),
      child: _ButtonContent(
        label: label,
        icon: icon,
        isLoading: isLoading,
        loadingColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}

/// Full-size buttons fill the width they are given (forms, sign-in). Compact
/// buttons are inline actions (page headers, toolbars, dialogs): they take
/// their label's width when laid out loosely (a `Wrap`, a dialog's action
/// bar) and still fill a tight slot (`Expanded`, `SizedBox`). An infinite
/// minimum width made every header action stretch across the page.
ButtonStyle _style(bool compact) => ButtonStyle(
  minimumSize: WidgetStatePropertyAll(
    compact
        ? const Size(EcSizes.compactButtonMinWidth, EcSizes.buttonHeightCompact)
        : const Size.fromHeight(EcSizes.buttonHeight),
  ),
);

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.isLoading,
    required this.loadingColor,
  });

  final String label;
  final IconData? icon;
  final bool isLoading;
  final Color loadingColor;

  @override
  Widget build(BuildContext context) {
    // Long labels (Tamil, Hindi) in a narrow slot end with an ellipsis
    // instead of overflowing the button.
    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    final content = icon == null
        ? text
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: EcIconSizes.md),
              const SizedBox(width: EcSpacing.sm),
              Flexible(child: text),
            ],
          );
    if (!isLoading) return content;
    // Keeps the button's name ("Register patient") while it works, so
    // screen readers and UI tests can still find it. The label stays laid
    // out (invisibly) so a content-sized button keeps its width.
    return Semantics(
      label: label,
      value: EcTexts.of(context).loading,
      excludeSemantics: true,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Visibility.maintain(visible: false, child: content),
          SizedBox(
            width: EcIconSizes.md,
            height: EcIconSizes.md,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: loadingColor,
            ),
          ),
        ],
      ),
    );
  }
}
