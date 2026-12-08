import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';

/// Picks a text in the user's language.
typedef LocalizedText = String Function(AppLocalizations t);

/// Per-app wording and options for the shared authentication screens.
class AuthUiConfig {
  const AuthUiConfig({
    required this.appName,
    required this.audienceLabel,
    required this.registrationEnabled,
    this.registrationNote,
    this.deniedHint =
        'Your account is signed in but has not been given access to this '
        'application yet.',
    this.localizedAudienceLabel,
    this.localizedRegistrationNote,
    this.localizedDeniedHint,
  });

  /// e.g. "Clinic Management".
  final String appName;

  /// Shown under the logo, e.g. "Sign in to manage your clinic".
  final String audienceLabel;
  final bool registrationEnabled;

  /// Explains what registering does and does not grant.
  final String? registrationNote;

  /// Text of the "not authorized" screen.
  final String deniedHint;

  /// Translated versions of the texts above; the plain strings are the
  /// English fallback for apps that do not provide them.
  final LocalizedText? localizedAudienceLabel;
  final LocalizedText? localizedRegistrationNote;
  final LocalizedText? localizedDeniedHint;

  String audienceLabelIn(AppLocalizations t) =>
      localizedAudienceLabel?.call(t) ?? audienceLabel;
  String? registrationNoteIn(AppLocalizations t) =>
      localizedRegistrationNote?.call(t) ?? registrationNote;
  String deniedHintIn(AppLocalizations t) =>
      localizedDeniedHint?.call(t) ?? deniedHint;
}

/// Overridden in each app's `main()`.
final authUiConfigProvider = Provider<AuthUiConfig>(
  (ref) => throw StateError('authUiConfigProvider must be overridden.'),
);
