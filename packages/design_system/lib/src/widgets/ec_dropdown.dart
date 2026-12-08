import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';
import 'ec_texts.dart';

/// Standard dropdown, styled like [EcTextField].
///
/// A Material dropdown with no items is silently disabled: clicks do nothing
/// and nothing says why. So the field is never left like that:
/// * [isLoading]: disabled with a spinner and [loadingText] ("Loading
///   doctors…") until the choices arrive;
/// * no items: disabled with [emptyText] ("No appointment types yet") and,
///   when given, [emptyAction] (e.g. a "Create appointment type" link);
/// * [disabledText]: disabled with a reason ("Choose a branch first").
///
/// A click (or Enter/Space) while [isLoading] is remembered: the field takes
/// focus and its menu opens by itself when the choices arrive, as long as it
/// still has focus then (clicking elsewhere, e.g. choosing another branch,
/// cancels it). If nothing arrives, the empty or error text shows instead.
class EcDropdown<T> extends StatefulWidget {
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
  State<EcDropdown<T>> createState() => _EcDropdownState<T>();
}

class _EcDropdownState<T> extends State<EcDropdown<T>> {
  /// The dropdown's own node (used once it is enabled).
  final _field = FocusNode(debugLabel: 'EcDropdown');

  /// Holds focus for a click made while loading.
  final _waiting = FocusNode(debugLabel: 'EcDropdown.waiting');
  bool _openWhenLoaded = false;

  @override
  void initState() {
    super.initState();
    _waiting.addListener(() {
      // focus went elsewhere: forget the click
      if (!_waiting.hasFocus && !_field.hasFocus) _openWhenLoaded = false;
    });
  }

  @override
  void dispose() {
    _field.dispose();
    _waiting.dispose();
    super.dispose();
  }

  bool get _enabled =>
      !widget.isLoading &&
      widget.disabledText == null &&
      widget.items.isNotEmpty;

  void _rememberClick() {
    if (!widget.isLoading) return;
    _openWhenLoaded = true;
    _waiting.requestFocus();
  }

  @override
  void didUpdateWidget(EcDropdown<T> old) {
    super.didUpdateWidget(old);
    if (!_openWhenLoaded || widget.isLoading) return;
    // loading finished
    _openWhenLoaded = false;
    if (!_enabled || !_waiting.hasFocus) return; // empty, failed or left
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _field.context;
      if (!mounted || !_enabled || ctx == null) return;
      _field.requestFocus();
      Actions.maybeInvoke(ctx, const ActivateIntent());
    });
  }

  @override
  Widget build(BuildContext context) {
    final widget = this.widget;
    final items = widget.items;
    final isLoading = widget.isLoading;
    final itemLabel = widget.itemLabel;
    final prefixIcon = widget.prefixIcon;
    final emptyAction = widget.emptyAction;
    final blockedBy = widget.disabledText;
    final empty = !isLoading && blockedBy == null && items.isEmpty;
    final enabled = !isLoading && blockedBy == null && items.isNotEmpty;
    final helper = isLoading
        ? (widget.loadingText ?? EcTexts.of(context).loadingEllipsis)
        : blockedBy ?? (empty ? widget.emptyText : null) ?? widget.helperText;
    final dropdown = DropdownButtonFormField<T>(
      focusNode: _field,
      // `value` is used because the pinned Flutter 3.32 has no `initialValue`
      // on DropdownButtonFormField. Migrate when the SDK is upgraded.
      value: enabled && items.contains(widget.value) ? widget.value : null,
      isExpanded: true,
      validator: widget.validator,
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
      onChanged: enabled ? widget.onChanged : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: widget.label,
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
    // The same tree whether loading or not (the dropdown keeps its state);
    // only while loading does it catch clicks and Enter/Space.
    final field = Actions(
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => _rememberClick(),
        ),
      },
      child: Focus(
        focusNode: _waiting,
        // focusable throughout (turning that off when loading ends would drop
        // the focus the click took); only a Tab stop while loading
        skipTraversal: !isLoading,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: isLoading ? _rememberClick : null,
          child: dropdown,
        ),
      ),
    );
    if (!empty || emptyAction == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [field, emptyAction],
    );
  }
}
