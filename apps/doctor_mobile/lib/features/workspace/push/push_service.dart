import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import '../data/clinical_repository.dart';

/// Registers this phone for the signed-in doctor's push messages (ADR 118).
/// The backend binds the token to the login; it is never returned by any API.
class DoctorPushDevices implements PushDeviceApi {
  DoctorPushDevices(this._repo);

  final ClinicalRepository _repo;

  /// The backend's id for this registration (needed to remove it).
  String? _registrationId;

  @override
  Future<void> register({
    required String deviceId,
    required String token,
  }) async {
    final r = await _repo.send('POST', '/notifications/devices', {
      'deviceId': deviceId,
      'token': token,
      'platform': 'android',
    });
    final id = r['id'];
    if (id is String) _registrationId = id;
  }

  @override
  Future<void> unregister({required String deviceId}) async {
    final id = _registrationId;
    if (id == null) return;
    await _repo.send('DELETE', '/notifications/devices/$id');
    _registrationId = null;
  }
}

/// The app's push wiring. `main.dart` passes the Firebase platform; tests pass
/// a fake one and so exercise the same wiring.
List<Override> doctorPushOverrides(PushPlatform platform) => [
  pushPlatformProvider.overrideWithValue(platform),
  pushDeviceApiProvider.overrideWith(
    (ref) => DoctorPushDevices(ref.watch(clinicalRepositoryProvider)),
  ),
  // stop pushes to this phone while the session still works
  beforeSignOutProvider.overrideWith(
    (ref) =>
        () => ref.read(pushControllerProvider).disable(),
  ),
];

/// Where a notification (in-app entry or push message) leads. A convenience
/// only: the target screen and the API check access again.
String doctorNotificationRoute(Object? resourceType) => switch (resourceType) {
  'appointment' => '/today',
  'queue' => '/queue',
  'followup' => '/followups',
  _ => '/notifications',
};
