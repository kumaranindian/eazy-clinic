import 'package:country_config/country_config.dart';
import 'package:validation/validation.dart';

import '../../l10n/generated/app_localizations.dart';
import 'bidi_text.dart';
import 'regional_display.dart';

/// Form validator for a phone number field. Same rule as the backend
/// (`PhoneNumbers.normalize`): any valid number of any country, mobile or
/// landline; a number without a `+` country code is read in [country] (by
/// default the clinic's country). [mobileOnly] is for fields used to send
/// SMS or WhatsApp. Returns the error text (in the user's language when [t]
/// is given, else English), or null when valid.
String? phoneFieldError(
  String? value, {
  bool required = true,
  bool mobileOnly = false,
  String? country,
  AppLocalizations? t,
}) {
  final v = value?.trim() ?? '';
  if (v.isEmpty) {
    return required
        ? (t?.validationPhoneRequired ?? 'Phone number is required.')
        : null;
  }
  final check = PhoneNumbers.normalize(
    v,
    defaultCountry: country ?? RegionalDisplay.countryCode,
    mobileOnly: mobileOnly,
  );
  if (check.isValid) return null;
  if (t == null) return check.message;
  return check.failureCode == 'not_mobile'
      ? t.validationPhoneNotMobile
      : t.validationPhoneInvalid(ltrIsolate('+971 50 123 4567'));
}

/// Form validator for an email field ([Validators.email]); the error text
/// is in the user's language when [t] is given, else English.
String? emailFieldError(String? value, {AppLocalizations? t}) {
  final failure = Validators.email(value);
  if (failure == null || t == null) return failure?.message;
  return failure.code == 'required'
      ? t.validationEmailRequired
      : t.validationEmail;
}
