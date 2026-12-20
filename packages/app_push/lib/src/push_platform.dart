import 'push_message.dart';

/// The device side of push messaging. [FirebasePushPlatform] is the real one
/// (Android); [DisabledPushPlatform] is used on the web, in tests and when a
/// build has no Firebase messaging.
abstract interface class PushPlatform {
  /// Whether this platform can receive push messages at all.
  bool get supported;

  /// Sets up the notification channel and message listeners. Idempotent.
  Future<void> init();

  /// Asks the user to allow notifications (Android 13+ shows a dialog once).
  /// Returns whether they are allowed.
  Future<bool> requestPermission();

  /// The current FCM token, or `null` when none can be had.
  Future<String?> token();

  /// New tokens issued by FCM (the old one stops working).
  Stream<String> get onTokenRefresh;

  /// Messages that arrive while the app is open. They are already shown in
  /// the notification bar; listeners refresh what is on screen.
  Stream<PushMessage> get onForeground;

  /// Messages the user tapped in the notification bar.
  Stream<PushMessage> get onOpened;

  /// The message whose tap started the app, once; `null` afterwards.
  Future<PushMessage?> takeLaunchMessage();

  /// Forgets the token, so nothing more reaches this install.
  Future<void> deleteToken();
}

class DisabledPushPlatform implements PushPlatform {
  const DisabledPushPlatform();

  @override
  bool get supported => false;

  @override
  Future<void> init() async {}

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<String?> token() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Stream<PushMessage> get onForeground => const Stream.empty();

  @override
  Stream<PushMessage> get onOpened => const Stream.empty();

  @override
  Future<PushMessage?> takeLaunchMessage() async => null;

  @override
  Future<void> deleteToken() async {}
}
