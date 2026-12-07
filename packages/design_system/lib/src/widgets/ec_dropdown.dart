import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';

/// Standard dropdown, styled like [EcTextField].
///
/// A Material dropdown with no items is silently disabled: clicks do nothing
/// and nothing says why. So the field is never left like that:
/// * [isLoading]: disabled with a spinner and [loadingText] ("Loading
///   doctors…") until the choices arrive;
/// * no items: disabled with [emptyText] ("No appointment types yet") and,
///   when given, [emptyAction] (e.g. a "Create appointment type" link);
/// * [disabledText]: disabled with a reason ("Choose a branch first").
class EcDropdown<T> extends StatelessWidget {
  const EcDropdown({
    required this.label,
    required this.items,
    required this.onChanged,
    this.value,
    this.itemLabel,
    this.validator,
    this.prefixIcon,
    this.isLoading = false,
    this.loadingText,
    this.emptyText,
    this.emptyAction,
    this.disabledText,
    this.helperText,
    super.key,
  });

  final String label;
  final List<T> items;
  final T? value;

  /// Text for each item. Defaults to `toString()`.
  final String Function(T item)? itemLabel;
  final ValueChanged<T?>? onChanged;
  final FormFieldValidator<T>? validator;
  final IconData? prefixIcon;

  final bool isLoading;
  final String? loadingText;
  final String? emptyText;
  final Widget? emptyAction;
  final String? disabledText;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    final blockedBy = disabledText;
    final empty = !isLoading && blockedBy == null && items.isEmpty;
    final enabled = !isLoading && blockedBy == null && items.isNotEmpty;
    final helper = isLoading
        ? (loadingText ?? 'Loading…')
        : blockedBy ?? (empty ? emptyText : null) ?? helperText;
    final field = DropdownButtonFormField<T>(
      // `value` is used because the pinned Flutter 3.32 has no `initialValue`
      // on DropdownButtonFormField. Migrate when the SDK is upgraded.
      value: enabled && items.contains(value) ? value : null,
      isExpanded: true,
      validator: validator,
      icon: isLoading
          ? const SizedBox(
              width: EcIconSizes.sm,
              height: EcIconSizes.sm,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(
              Icons.keyboard_arrow_down,
              color: EcColors.textSecondary,
            ),
      onChanged: enabled ? onChanged : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        helperMaxLines: 2,
        prefixIcon: prefixIcon == null
            ? null
            : Icon(
                prefixIcon,
                size: EcIconSizes.md,
                color: EcColors.textSecondary,
              ),
      ),
      items: [
        for (final item in items)
          DropdownMenuItem<T>(
            value: item,
            child: Text(itemLabel?.call(item) ?? item.toString()),
          ),
      ],
    );
    if (!empty || emptyAction == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [field, emptyAction!],
    );
  }
}
