import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:utilities/utilities.dart';

import 'app.dart';
import 'core/config/client_config_provider.dart';
import 'features/workspace/push/push_service.dart';

/// Build-time configuration, supplied with
/// `--dart-define-from-file=../../environments/<env>/app.json`.
/// See environments/README.md. Contains no secrets.
const String _appEnv = String.fromEnvironment('APP_ENV');
const String _apiBaseUrl = String.fromEnvironment('API_BASE_URL');
const String _fbApiKey = String.fromEnvironment('FIREBASE_API_KEY');
const String _fbAppId = String.fromEnvironment('FIREBASE_APP_ID');
const String _fbSenderId = String.fromEnvironment(
  'FIREBASE_MESSAGING_SENDER_ID',
);
const String _fbProjectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
const String _fbAuthDomain = String.fromEnvironment('FIREBASE_AUTH_DOMAIN');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // date symbols for every supported language (regional formatting)
  await RegionalDisplay.ensureInitialized();
  final ClientConfig config;
  final FirebaseClientConfig firebase;
  try {
    config = ClientConfig.validated(appEnv: _appEnv, apiBaseUrl: _apiBaseUrl);
    firebase = FirebaseClientConfig.validated(
      apiKey: _fbApiKey,
      appId: _fbAppId,
      messagingSenderId: _fbSenderId,
      projectId: _fbProjectId,
      authDomain: _fbAuthDomain,
    );
  } on ConfigurationException catch (e) {
    // Fail loudly and safely: a misconfigured build must never silently talk
    // to the wrong environment.
    runApp(ConfigurationErrorApp(message: e.message));
    return;
  }

  await initializeFirebase(firebase);
  final authRepository = FirebaseAuthRepository();

  runApp(
    ProviderScope(
      overrides: [
        clientConfigProvider.overrideWithValue(config),
        authRepositoryProvider.overrideWithValue(authRepository),
        authApiProvider.overrideWithValue(
          DioAuthApi(baseUrl: config.apiBaseUrl, auth: authRepository),
        ),
        apiClientProvider.overrideWith(
          (ref) => ApiClient(
            baseUrl: config.apiBaseUrl,
            auth: authRepository,
            onSessionInvalid: () => ref
                .read(authControllerProvider.notifier)
                .handleSessionInvalid(),
          ),
        ),
        // push messages in the notification bar on Android (ADR 118); the
        // web build has no push and refreshes when the tab comes back
        ...doctorPushOverrides(
          FirebasePushPlatform(
            channelName: 'Clinic updates',
            channelDescription: 'Appointments, queue and results that need you',
          ),
        ),
        appAudienceProvider.overrideWithValue(AppAudience.doctor),
        authUiConfigProvider.overrideWithValue(
          const AuthUiConfig(
            appName: 'Doctor Workspace',
            audienceLabel: 'Sign in to your doctor workspace',
            registrationEnabled: false,
            registrationNote: null,
            deniedHint:
                'This login does not have a doctor role at any clinic yet. Your clinic adds you with your email and sends a link to set your password. If a clinic invitation is waiting, it is shown below.',
          ),
        ),
      ],
      child: const EazyClinicApp(),
    ),
  );
}
