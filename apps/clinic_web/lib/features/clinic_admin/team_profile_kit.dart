import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Gender values accepted by the doctor and staff APIs (same list as the
/// backend's `genders`). Only used to pick the profile illustration.
const teamGenders = ['female', 'male', 'other', 'undisclosed'];

String genderLabel(AppLocalizations t, String g) => switch (g) {
  'female' => t.sexFemale,
  'male' => t.sexMale,
  'other' => t.sexOther,
  'undisclosed' => t.teamGenderUndisclosed,
  _ => g,
};

/// What each assignable role typically does, shown on the role picker.
/// Descriptive only: real access comes from the role's permissions.
String roleDescription(AppLocalizations t, ClinicRole r) => switch (r) {
  ClinicRole.clinicOwner => t.roleDescClinicOwner,
  ClinicRole.clinicAdmin => t.roleDescClinicAdmin,
  ClinicRole.doctor => t.roleDescDoctor,
  ClinicRole.receptionist => t.roleDescReceptionist,
  ClinicRole.nurse => t.roleDescNurse,
  ClinicRole.accountant => t.roleDescAccountant,
  ClinicRole.labTechnician => t.roleDescLabTechnician,
  ClinicRole.pharmacist => t.roleDescPharmacist,
};

/// Optional gender choice that drives the profile illustration.
class GenderPicker extends StatelessWidget {
  const GenderPicker({required this.value, required this.onChanged, super.key});

  final String? value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.fieldOptional(t.teamGender), style: EcTypography.label),
        const SizedBox(height: EcSpacing.xs),
        Wrap(
          spacing: EcSpacing.sm,
          runSpacing: EcSpacing.xs,
          children: [
            for (final g in teamGenders)
              ChoiceChip(
                key: Key('gender-$g'),
                label: Text(genderLabel(t, g)),
                selected: value == g,
                onSelected: (_) => onChanged(g),
              ),
          ],
        ),
        const SizedBox(height: EcSpacing.xs),
        Text(t.teamGenderHelper, style: EcTypography.helper),
      ],
    );
  }
}

/// Contact lines for a profile card from API fields. Email and phone stay
/// left to right in right-to-left languages.
List<EcProfileDetail> contactDetails(
  BuildContext context,
  Map<String, Object?> d,
) => [
  if ('${d['email'] ?? ''}'.isNotEmpty)
    EcProfileDetail(Icons.mail_outline, context.ltr(d['email'])),
  if ('${d['phone'] ?? ''}'.isNotEmpty)
    EcProfileDetail(Icons.phone_outlined, context.ltr(d['phone'])),
];

/// Joins the non-empty parts with " · ".
String joinParts(Iterable<Object?> parts) => parts
    .where((e) => e != null && '$e'.trim().isNotEmpty)
    .map((e) => '$e'.trim())
    .join(' · ');
