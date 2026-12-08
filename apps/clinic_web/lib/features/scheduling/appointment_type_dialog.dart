import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import 'scheduling_providers.dart';

/// Who may be booked for an appointment type.
enum TypeAudience { all, specialities, doctors }

/// The audience a stored type has: named doctors win over specialities.
TypeAudience audienceOf(Json type) {
  if (((type['doctorIds'] as List?) ?? const []).isNotEmpty) {
    return TypeAudience.doctors;
  }
  if (((type['specialities'] as List?) ?? const []).isNotEmpty) {
    return TypeAudience.specialities;
  }
  return TypeAudience.all;
}

/// "Paediatrics only", "2 doctors only" or null for a type open to everyone.
String? audienceLabel(AppLocalizations t, Json type) {
  final specs = ((type['specialities'] as List?) ?? const []).cast<Object?>();
  final docs = ((type['doctorIds'] as List?) ?? const []).length;
  return switch (audienceOf(type)) {
    TypeAudience.all => null,
    TypeAudience.specialities => t.apptTypeAudienceSpecialitiesOnly(
      specs.join(', '),
    ),
    TypeAudience.doctors => t.apptTypeAudienceDoctorsOnly(docs),
  };
}

/// New / edit form of an appointment type, including "Available for". The
/// result is the request body; the server enforces the rule on every
/// booking, walk-in and reschedule.
Future<Json?> showAppointmentTypeDialog(
  BuildContext context, {
  Json? existing,
}) => showDialog<Json>(
  context: context,
  builder: (_) => _TypeDialog(existing: existing),
);

class _TypeDialog extends ConsumerStatefulWidget {
  const _TypeDialog({this.existing});

  final Json? existing;

  @override
  ConsumerState<_TypeDialog> createState() => _TypeDialogState();
}

class _TypeDialogState extends ConsumerState<_TypeDialog> {
  final _form = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _c = {
    for (final k in const [
      'name',
      'description',
      'durationMinutes',
      'bufferMinutes',
      'defaultFeeMinor',
    ])
      k: TextEditingController(text: '${widget.existing?[k] ?? ''}'),
  };
  late TypeAudience _audience = widget.existing == null
      ? TypeAudience.all
      : audienceOf(widget.existing!);
  late final Set<String> _specs = {
    for (final s in (widget.existing?['specialities'] as List?) ?? const [])
      '$s',
  };
  late final Set<String> _doctors = {
    for (final d in (widget.existing?['doctorIds'] as List?) ?? const []) '$d',
  };
  String? _audienceError;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  String? _number(String? v, {required int min, required int max}) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return null;
    final n = int.tryParse(t);
    return n == null || n < min || n > max
        ? context.l10n.validationWholeNumberRange(min, max)
        : null;
  }

  void _submit() {
    final formOk = _form.currentState!.validate();
    final missing = switch (_audience) {
      TypeAudience.all => null,
      TypeAudience.specialities =>
        _specs.isEmpty ? context.l10n.apptTypeChooseSpeciality : null,
      TypeAudience.doctors =>
        _doctors.isEmpty ? context.l10n.apptTypeChooseDoctor : null,
    };
    setState(() => _audienceError = missing);
    if (!formOk || missing != null) return;
    String text(String k) => _c[k]!.text.trim();
    Navigator.of(context).pop(<String, Object?>{
      'name': text('name'),
      if (text('description').isNotEmpty) 'description': text('description'),
      'durationMinutes': int.parse(text('durationMinutes')),
      if (text('bufferMinutes').isNotEmpty)
        'bufferMinutes': int.parse(text('bufferMinutes')),
      if (text('defaultFeeMinor').isNotEmpty)
        'defaultFeeMinor': int.parse(text('defaultFeeMinor')),
      // both lists are always sent, so switching back to "all" clears them
      'specialities': _audience == TypeAudience.specialities
          ? _specs.toList()
          : <String>[],
      'doctorIds': _audience == TypeAudience.doctors
          ? _doctors.toList()
          : <String>[],
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final doctorValue = ref.watch(doctorChoicesProvider(null));
    final doctors = doctorValue.asData?.value ?? const <Json>[];
    // specialities of the clinic's doctors, plus any already on the type
    final specialities = {
      for (final d in doctors)
        if ('${d['specialty'] ?? ''}'.trim().isNotEmpty)
          '${d['specialty']}'.trim(),
      ..._specs,
    }.toList()..sort();
    return AlertDialog(
      title: Text(
        widget.existing == null ? t.apptTypeNewTitle : t.apptTypeEditTitle,
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                EcTextField(
                  label: t.fieldName,
                  controller: _c['name'],
                  maxLength: 60,
                  validator: (v) => (v ?? '').trim().length < 2
                      ? t.validationRequiredField(t.fieldName)
                      : null,
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.fieldDescription,
                  controller: _c['description'],
                  maxLength: 300,
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.apptTypeDurationLabel,
                  controller: _c['durationMinutes'],
                  maxLength: 3,
                  validator: (v) => (v ?? '').trim().isEmpty
                      ? t.validationRequiredField(t.apptTypeDurationLabel)
                      : _number(v, min: 5, max: 240),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.apptTypeBufferLabel,
                  controller: _c['bufferMinutes'],
                  maxLength: 3,
                  validator: (v) => _number(v, min: 0, max: 120),
                ),
                const SizedBox(height: EcSpacing.md),
                EcTextField(
                  label: t.apptTypeFeeLabel,
                  controller: _c['defaultFeeMinor'],
                  maxLength: 9,
                  validator: (v) => _number(v, min: 0, max: 100000000),
                ),
                const SizedBox(height: EcSpacing.md),
                EcDropdown<TypeAudience>(
                  key: const Key('type-audience'),
                  label: t.apptTypeAvailableFor,
                  items: TypeAudience.values,
                  value: _audience,
                  itemLabel: (a) => switch (a) {
                    TypeAudience.all => t.filterAllDoctors,
                    TypeAudience.specialities =>
                      t.apptTypeAudienceTheseSpecialities,
                    TypeAudience.doctors => t.apptTypeAudienceTheseDoctors,
                  },
                  onChanged: (a) => setState(() {
                    _audience = a ?? TypeAudience.all;
                    _audienceError = null;
                  }),
                ),
                if (_audience != TypeAudience.all) ...[
                  const SizedBox(height: EcSpacing.sm),
                  if (doctorValue.isLoading && !doctorValue.hasValue)
                    Text(t.schedLoadingDoctors)
                  else if (_audience == TypeAudience.specialities &&
                      specialities.isEmpty)
                    Text(
                      t.apptTypeNoSpecialities,
                      style: EcTypography.bodySecondary,
                    )
                  else
                    Wrap(
                      spacing: EcSpacing.sm,
                      runSpacing: EcSpacing.xs,
                      children: [
                        if (_audience == TypeAudience.specialities)
                          for (final s in specialities)
                            FilterChip(
                              key: Key('type-spec-$s'),
                              label: Text(s),
                              selected: _specs.contains(s),
                              onSelected: (v) => setState(
                                () => v ? _specs.add(s) : _specs.remove(s),
                              ),
                            )
                        else
                          for (final d in doctors)
                            FilterChip(
                              key: Key('type-doctor-${d['doctorId']}'),
                              label: Text('${d['fullName']}'),
                              selected: _doctors.contains(d['doctorId']),
                              onSelected: (v) => setState(
                                () => v
                                    ? _doctors.add('${d['doctorId']}')
                                    : _doctors.remove('${d['doctorId']}'),
                              ),
                            ),
                      ],
                    ),
                  if (_audienceError != null) ...[
                    const SizedBox(height: EcSpacing.xs),
                    Text(
                      _audienceError!,
                      style: EcTypography.helper.copyWith(
                        color: EcColors.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: EcSpacing.xs),
                  Text(t.apptTypeAudienceNote, style: EcTypography.helper),
                ],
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
          key: const Key('type-save'),
          label: widget.existing == null ? t.actionCreate : t.save,
          compact: true,
          onPressed: _submit,
        ),
      ],
    );
  }
}
