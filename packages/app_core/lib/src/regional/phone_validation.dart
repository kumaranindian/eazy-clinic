import 'package:country_config/country_config.dart';

import 'regional_display.dart';

/// Form validator for a phone number field. Same rule as the backend
/// (`PhoneNumbers.normalize`): any valid number of any country, mobile or
/// landline; a number without a `+` country code is read in [country] (by
/// default the clinic's country). [mobileOnly] is for fields used to send
/// SMS or WhatsApp. Returns the error text, or null when valid.
String? phoneFieldError(
  String? value, {
  bool required = true,
  bool mobileOnly = false,
  String? country,
}) {
  final v = value?.trim() ?? '';
  if (v.isEmpty) return required ? 'Phone number is required.' : null;
  final check = PhoneNumbers.normalize(
    v,
    defaultCountry: country ?? RegionalDisplay.countryCode,
    mobileOnly: mobileOnly,
  );
  return check.isValid ? null : check.message;
}
