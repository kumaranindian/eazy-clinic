import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';
import 'ec_texts.dart';

/// Confirmation dialog. Returns `true` only when the user confirms.
///
/// Required for every destructive action (delete, deactivate, cancel). Set
/// [destructive] to style the confirm button as an error action.
Future<bool> showEcConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  String? cancelLabel,
  bool destructive = false,
}) async {
  final texts = EcTexts.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          style: TextButton.styleFrom(foregroundColor: EcColors.textSecondary),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel ?? texts.cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: destructive ? EcColors.error : EcColors.red,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel ?? texts.confirm),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Modal bottom sheet with consistent padding and safe-area handling.
Future<T?> showEcBottomSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    builder: (context) => SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          EcSpacing.lg,
          0,
          EcSpacing.lg,
          EcSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: builder(context),
      ),
    ),
  );
}
