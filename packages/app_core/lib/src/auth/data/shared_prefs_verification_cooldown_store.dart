import 'package:shared_preferences/shared_preferences.dart';

import '../domain/verification_cooldown.dart';

/// [VerificationCooldownStore] in the device's key-value storage
/// (`localStorage` on the web, SharedPreferences on Android).
///
/// Only a timestamp per uid is stored; it is not sensitive.
class SharedPrefsVerificationCooldownStore
    implements VerificationCooldownStore {
  SharedPrefsVerificationCooldownStore([Future<SharedPreferences>? prefs])
    : _prefs = prefs;

  Future<SharedPreferences>? _prefs;

  Future<SharedPreferences> get _instance =>
      _prefs ??= SharedPreferences.getInstance();

  static String keyFor(String uid) => 'ec.verifyEmail.lastSent.$uid';

  @override
  Future<DateTime?> lastSent(String uid) async {
    final ms = (await _instance).getInt(keyFor(uid));
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  @override
  Future<void> markSent(String uid, DateTime at) async {
    await (await _instance).setInt(keyFor(uid), at.millisecondsSinceEpoch);
  }
}
