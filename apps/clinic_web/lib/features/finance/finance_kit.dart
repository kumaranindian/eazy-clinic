import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';

/// Rupees typed by a person → minor units (paise). `null` when invalid. The
/// backend validates again and does all calculations; this only converts input.
int? parseMinor(String? v) {
  final t = (v ?? '').trim().replaceAll(',', '');
  final m = RegExp(r'^(\d{1,9})(?:\.(\d{1,2}))?$').firstMatch(t);
  if (m == null) return null;
  final whole = int.parse(m.group(1)!);
  final frac = int.parse((m.group(2) ?? '').padRight(2, '0'));
  return whole * 100 + frac;
}

/// Minor units → text for an input field (`125050` → `1250.50`).
String minorToInput(Object? minor) {
  if (minor is! int) return '';
  return '${minor ~/ 100}.${(minor % 100).toString().padLeft(2, '0')}';
}

/// Percent typed by a person → basis points (`2.5` → `250`).
int? parseBps(String? v) {
  final t = (v ?? '').trim();
  final m = RegExp(r'^(\d{1,3})(?:\.(\d{1,2}))?$').firstMatch(t);
  if (m == null) return null;
  final bps =
      int.parse(m.group(1)!) * 100 +
      int.parse((m.group(2) ?? '').padRight(2, '0'));
  return bps > 10000 ? null : bps;
}

String bpsText(Object? bps) => bps is int
    ? '${(bps / 100).toStringAsFixed(bps % 100 == 0 ? 0 : 2)}%'
    : '—';

/// Localized name of a payment method wire value (`cash`, `upi` ...).
/// Methods a clinic configured itself fall back to a readable form.
String paymentMethodLabel(AppLocalizations t, Object? method) =>
    switch ('${method ?? ''}') {
      'cash' => t.paymentMethodCash,
      'upi' => t.paymentMethodUpi,
      'card' => t.paymentMethodCard,
      'bank_transfer' => t.paymentMethodBankTransfer,
      'cheque' => t.paymentMethodCheque,
      'online' => t.paymentMethodOnline,
      _ => Fmt.humanize(method),
    };

/// Wire values offered in a record-dialog choice field under localized
/// labels. The dialog returns the chosen label; [valueOf] maps it back so
/// requests always carry the wire value.
class LabeledChoices {
  LabeledChoices(this.values, this.labelOf);

  final List<String> values;
  final String Function(String value) labelOf;

  List<String> get options => [for (final v in values) labelOf(v)];

  /// The label to preselect for [value], or null when it is not offered.
  String? labelFor(Object? value) =>
      value is String && values.contains(value) ? labelOf(value) : null;

  /// The wire value behind a label the dialog returned.
  String? valueOf(Object? label) {
    for (final v in values) {
      if (labelOf(v) == label) return v;
    }
    return null;
  }
}

/// Gives a design-system button (which asks for unbounded width) the width of
/// its own content.
Widget sized(Widget button, [double minWidth = 0]) => ConstrainedBox(
  constraints: BoxConstraints(minWidth: minWidth),
  child: IntrinsicWidth(child: button),
);

/// One figure of a dashboard or summary.
class MoneyTile extends StatelessWidget {
  const MoneyTile(
    this.label,
    this.minor, {
    this.currency,
    this.tileKey,
    super.key,
  });

  final String label;
  final Object? minor;
  final Object? currency;
  final String? tileKey;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 220,
    child: EcCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Fmt.money(minor, currency),
            key: tileKey == null ? null : Key(tileKey!),
            style: EcTypography.sectionTitle,
          ),
          const SizedBox(height: 2),
          Text(label, style: EcTypography.bodySecondary),
        ],
      ),
    ),
  );
}

/// Finds a patient by name, number or phone. Returns the patient row.
Future<Map<String, Object?>?> pickPatient(BuildContext context) =>
    showDialog<Map<String, Object?>>(
      context: context,
      builder: (_) => const _PatientPicker(),
    );

class _PatientPicker extends ConsumerStatefulWidget {
  const _PatientPicker();

  @override
  ConsumerState<_PatientPicker> createState() => _PatientPickerState();
}

class _PatientPickerState extends ConsumerState<_PatientPicker> {
  final _q = TextEditingController();
  List<Map<String, Object?>>? _rows;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final rows = await ref.read(controlPlaneRepositoryProvider).getList(
        '/patients',
        {'q': _q.text.trim(), 'limit': '10'},
      );
      if (mounted) setState(() => _rows = rows);
    } on ApiFailure catch (e) {
      if (mounted) setState(() => _error = failureText(e, context.l10n));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.finFindPatient),
    content: SizedBox(
      width: 460,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: EcTextField(
                  label: context.l10n.finPatientSearchLabel,
                  controller: _q,
                  onSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: EcSpacing.sm),
              IconButton(
                tooltip: context.l10n.actionSearch,
                onPressed: _busy ? null : _search,
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          if (_error != null)
            EcInlineMessage(tone: EcStatusTone.error, message: _error!),
          if (_rows != null && _rows!.isEmpty)
            Text(context.l10n.finNoPatientsFound),
          if (_rows != null)
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final p in _rows!)
                    ListTile(
                      key: Key('pick-${p['patientId']}'),
                      title: Text('${p['fullName']}'),
                      subtitle: Text(context.ltr(p['mrn'] ?? '')),
                      onTap: () => Navigator.of(context).pop(p),
                    ),
                ],
              ),
            ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancel),
      ),
    ],
  );
}
