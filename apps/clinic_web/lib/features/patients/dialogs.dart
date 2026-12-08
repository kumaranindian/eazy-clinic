import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

enum FieldKind { text, multiline, date, choice, money }

/// One input of a record dialog.
class FieldSpec {
  const FieldSpec(
    this.key,
    this.label, {
    this.kind = FieldKind.text,
    this.options = const [],
    this.required = false,
    this.maxLength = 200,
    this.editable = true,
    this.optionLabel,
  });

  final String key;
  final String label;
  final FieldKind kind;
  final List<String> options;
  final bool required;
  final int maxLength;

  /// False for fields that cannot change after creation.
  final bool editable;

  /// Label of a choice option in the user's language. Without it, wire
  /// values (snake_case) are shown with [statusLabel] (localized for known
  /// statuses, otherwise made readable) and free labels stay as given.
  final String Function(AppLocalizations t, String option)? optionLabel;
}

/// Default label of a choice option (see [FieldSpec.optionLabel]).
String _optionText(AppLocalizations t, FieldSpec f, String v) {
  final custom = f.optionLabel;
  if (custom != null) return custom(t, v);
  return RegExp(r'^[a-z0-9_]+$').hasMatch(v) ? statusLabel(t, v) : v;
}

final RegExp _isoDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');
final RegExp _money = RegExp(r'^\d{1,9}(\.\d{1,2})?$');

/// Generic form dialog; returns the non-empty values or null when cancelled.
Future<Map<String, Object?>?> showRecordDialog(
  BuildContext context, {
  required String title,
  required List<FieldSpec> fields,
  Map<String, Object?> initial = const {},
  String? confirmLabel,
  String? note,
}) {
  return showDialog<Map<String, Object?>>(
    context: context,
    builder: (context) =>
        _RecordDialog(title, fields, initial, confirmLabel, note),
  );
}

class _RecordDialog extends StatefulWidget {
  const _RecordDialog(
    this.title,
    this.fields,
    this.initial,
    this.confirmLabel,
    this.note,
  );

  final String title;
  final List<FieldSpec> fields;
  final Map<String, Object?> initial;

  /// Defaults to "Save" in the user's language.
  final String? confirmLabel;
  final String? note;

  @override
  State<_RecordDialog> createState() => _RecordDialogState();
}

class _RecordDialogState extends State<_RecordDialog> {
  final _form = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _c;
  late final Map<String, String?> _choice;

  @override
  void initState() {
    super.initState();
    _c = {
      for (final f in widget.fields)
        if (f.kind != FieldKind.choice)
          f.key: TextEditingController(text: '${widget.initial[f.key] ?? ''}'),
    };
    _choice = {
      for (final f in widget.fields)
        if (f.kind == FieldKind.choice)
          f.key: widget.initial[f.key] as String? ?? (f.required ? null : null),
    };
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final out = <String, Object?>{};
    for (final f in widget.fields) {
      final v = f.kind == FieldKind.choice
          ? _choice[f.key]
          : _c[f.key]!.text.trim();
      if (v != null && v.isNotEmpty) out[f.key] = v;
    }
    Navigator.of(context).pop(out);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.note != null) ...[
                  EcInlineMessage(
                    tone: EcStatusTone.info,
                    message: widget.note!,
                  ),
                  const SizedBox(height: EcSpacing.md),
                ],
                for (final f in widget.fields)
                  if (f.editable || widget.initial[f.key] == null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: EcSpacing.md),
                      child: f.kind == FieldKind.choice
                          ? EcDropdown<String>(
                              label: f.label,
                              items: f.options,
                              value: _choice[f.key],
                              itemLabel: (v) => _optionText(t, f, v),
                              validator: (v) => f.required && v == null
                                  ? t.validationRequiredField(f.label)
                                  : null,
                              onChanged: (v) =>
                                  setState(() => _choice[f.key] = v),
                            )
                          : EcTextField(
                              label: f.kind == FieldKind.date
                                  ? t.dialogDateFieldLabel(f.label)
                                  : f.kind == FieldKind.money
                                  ? t.dialogMoneyFieldLabel(
                                      f.label,
                                      RegionalDisplay.currencyLabel(),
                                    )
                                  : f.label,
                              // The value stays ISO (YYYY-MM-DD); the date it
                              // means is shown in the user's language below.
                              helperText: f.kind == FieldKind.date
                                  ? _datePreview(_c[f.key]!.text)
                                  : null,
                              onChanged: f.kind == FieldKind.date
                                  ? (_) => setState(() {})
                                  : null,
                              controller: _c[f.key],
                              maxLength: f.maxLength,
                              maxLines: f.kind == FieldKind.multiline ? 3 : 1,
                              validator: (v) {
                                final text = (v ?? '').trim();
                                if (text.isEmpty) {
                                  return f.required
                                      ? t.validationRequiredField(f.label)
                                      : null;
                                }
                                if (f.kind == FieldKind.date &&
                                    !_isoDate.hasMatch(text)) {
                                  return t.dialogDateFormatError;
                                }
                                if (f.kind == FieldKind.money &&
                                    (!_money.hasMatch(
                                          text.replaceAll(',', ''),
                                        ) ||
                                        double.parse(
                                              text.replaceAll(',', ''),
                                            ) <=
                                            0)) {
                                  return t.dialogAmountFormatError;
                                }
                                return null;
                              },
                            ),
                    ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        EcPrimaryButton(
          label: widget.confirmLabel ?? t.save,
          compact: true,
          onPressed: _submit,
        ),
      ],
    );
  }
}

/// A typed ISO date shown in the user's language, or null while incomplete.
String? _datePreview(String text) {
  final v = text.trim();
  return _isoDate.hasMatch(v) && DateTime.tryParse(v) != null
      ? RegionalDisplay.shortDate(v)
      : null;
}

/// Asks for a reason (at least 5 characters). Null when cancelled.
/// [confirmLabel] defaults to "Continue" in the user's language.
Future<String?> askReason(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) async {
  final t = context.l10n;
  final r = await showRecordDialog(
    context,
    title: title,
    note: message,
    confirmLabel: confirmLabel ?? t.actionContinue,
    fields: [
      FieldSpec('reason', t.fieldReason, required: true, maxLength: 300),
    ],
  );
  final reason = r?['reason'] as String?;
  return reason != null && reason.length >= 5 ? reason : null;
}
