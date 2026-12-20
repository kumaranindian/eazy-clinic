import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'push_platform.dart';

/// The backend side of device registration; each app knows its own routes
/// (`/patient/devices` for patients, `/notifications/devices` for staff).
abstract interface class PushDeviceApi {
  /// Tells the backend that [token] reaches the signed-in user on this
  /// install. Registering the same token again just refreshes it.
  Future<void> register({required String deviceId, required String token});

  /// Stops pushes to this install for the signed-in user.
  Future<void> unregister({required String deviceId});
}

/// A random id for this app install, kept across restarts (not a hardware
/// id: nothing identifies the phone or the person).
class PushInstallId {
  PushInstallId({Future<SharedPreferences> Function()? prefs})
    : _prefs = prefs ?? SharedPreferences.getInstance;

  static const _key = 'eazyclinic.push.installId';
  final Future<SharedPreferences> Function() _prefs;
  String? _cached;

  Future<String> get() async {
    final c = _cached;
    if (c != null) return c;
    final p = await _prefs();
    var id = p.getString(_key);
    if (id == null || !RegExp(r'^[A-Za-z0-9_-]{8,64}$').hasMatch(id)) {
      const chars =
          'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
      final r = Random.secure();
      id =
          'inst-${List.generate(24, (_) => chars[r.nextInt(chars.length)]).join()}';
      await p.setString(_key, id);
    }
    return _cached = id;
  }
}

/// Turns push messages on after sign-in and off before sign-out (ADR 118).
///
/// Never throws: push is a convenience on top of the in-app notification
/// list, so a refused permission, a missing token or a failed call only means
/// this phone gets no push messages until the next start.
class PushController {
  PushController({
    required this.platform,
    required PushDeviceApi Function() api,
    PushInstallId? installId,
  }) : _api = api,
       _installId = installId ?? PushInstallId();

  final PushPlatform platform;
  final PushDeviceApi Function() _api;
  final PushInstallId _installId;
  StreamSubscription<String>? _tokenRefresh;
  Future<bool>? _enabling;

  /// Whether the last [enable] registered this phone.
  bool get enabled => _enabled;
  bool _enabled = false;

  /// Asks for permission (once), gets the FCM token and registers it. Calls
  /// while one is running share its result.
  Future<bool> enable() =>
      _enabling ??= _enable().whenComplete(() => _enabling = null);

  Future<bool> _enable() async {
    if (!platform.supported) return false;
    try {
      await platform.init();
      if (!await platform.requestPermission()) return false;
      final token = await platform.token();
      if (token == null) return false;
      final id = await _installId.get();
      await _api().register(deviceId: id, token: token);
      _enabled = true;
      _tokenRefresh ??= platform.onTokenRefresh.listen((t) async {
        try {
          await _api().register(deviceId: id, token: t);
        } on Object {
          // retried at the next start
        }
      });
      return true;
    } on Object {
      return false;
    }
  }

  /// Unregisters this phone and drops its token, so the next person to sign
  /// in on it never sees the previous person's messages. Call it while the
  /// session still works.
  Future<void> disable() async {
    // nothing to wait for: no more token refreshes are registered after this
    unawaited(_tokenRefresh?.cancel());
    _tokenRefresh = null;
    _enabled = false;
    if (!platform.supported) return;
    try {
      await _api().unregister(deviceId: await _installId.get());
    } on Object {
      // the backend also drops tokens FCM reports as gone
    }
    try {
      await platform.deleteToken();
    } on Object {
      // best effort
    }
  }
}

/// The device side; overridden with [FirebasePushPlatform] in the Android
/// builds. Disabled by default (web, tests).
final pushPlatformProvider = Provider<PushPlatform>(
  (ref) => const DisabledPushPlatform(),
);

/// Each app overrides this with its own registration routes. Only read when
/// the platform supports push.
final pushDeviceApiProvider = Provider<PushDeviceApi>(
  (ref) => throw StateError('pushDeviceApiProvider must be overridden.'),
);

final pushControllerProvider = Provider<PushController>(
  (ref) => PushController(
    platform: ref.watch(pushPlatformProvider),
    api: () => ref.read(pushDeviceApiProvider),
  ),
);
