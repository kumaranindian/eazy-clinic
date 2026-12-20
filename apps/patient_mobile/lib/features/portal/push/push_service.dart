import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import '../data/portal_repository.dart';

/// Registers this phone for the signed-in patient's push messages (ADR 118).
/// The backend keeps the token server-side only and binds it to the account
/// of the signed-in login; nothing here decides who receives what.
class PatientPushDevices implements PushDeviceApi {
  PatientPushDevices(this._repo);

  final PortalRepository _repo;

  @override
  Future<void> register({required String deviceId, required String token}) =>
      _repo.send('POST', '/patient/devices', {
        'deviceId': deviceId,
        'token': token,
        'platform': 'android',
      });

  @override
  Future<void> unregister({required String deviceId}) =>
      _repo.send('DELETE', '/patient/devices/$deviceId');
}

/// The app's push wiring (ADR 118). `main.dart` passes the Firebase
/// platform; tests pass a fake one and so exercise the same wiring.
List<Override> patientPushOverrides(PushPlatform platform) => [
  pushPlatformProvider.overrideWithValue(platform),
  pushDeviceApiProvider.overrideWith(
    (ref) => PatientPushDevices(ref.watch(portalRepositoryProvider)),
  ),
  // stop pushes to this phone while the session still works
  beforeSignOutProvider.overrideWith(
    (ref) =>
        () => ref.read(pushControllerProvider).disable(),
  ),
];

/// Where a notification (in-app entry or push message) leads. A convenience
/// only: the target screen and the API check access again.
String notificationRoute({
  Object? resourceType,
  Object? resourceId,
  Object? clinicId,
}) => switch (resourceType) {
  'appointment' when resourceId != null && clinicId != null =>
    '/appointments/$clinicId/$resourceId',
  'consultation' => '/records?tab=visits',
  'prescription' => '/records?tab=prescriptions',
  'invoice' || 'payment' || 'refund' => '/records?tab=bills',
  'lab_report' => '/records?tab=reports',
  _ => '/notifications',
};
