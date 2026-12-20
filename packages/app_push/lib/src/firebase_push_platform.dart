import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'push_message.dart';
import 'push_platform.dart';

/// Firebase Cloud Messaging on Android (ADR 118).
///
/// * App in the background or closed: FCM itself puts the message in the
///   notification bar, on [pushChannelId] (named by the backend and created
///   here at start-up).
/// * App open: FCM does not show anything, so the message is shown here with
///   a local notification, on the same channel, and also handed to
///   [onForeground] so the screen refreshes.
/// * A tap on either kind of notification arrives on [onOpened], or through
///   [takeLaunchMessage] when the tap started the app.
///
/// Requires `Firebase.initializeApp` to have run.
class FirebasePushPlatform implements PushPlatform {
  FirebasePushPlatform({
    required this.channelName,
    required this.channelDescription,
    this.smallIcon = 'ic_stat_eazyclinic',
  });

  /// Shown in Android's notification settings for the app.
  final String channelName;
  final String channelDescription;

  /// Drawable resource for the status bar (white on transparent).
  final String smallIcon;

  final _local = FlutterLocalNotificationsPlugin();
  final _foreground = StreamController<PushMessage>.broadcast();
  final _opened = StreamController<PushMessage>.broadcast();
  Future<void>? _init;
  PushMessage? _launch;

  FirebaseMessaging get _fm => FirebaseMessaging.instance;

  @override
  bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<void> init() => _init ??= _setUp();

  Future<void> _setUp() async {
    if (!supported) return;
    await _local.initialize(
      InitializationSettings(android: AndroidInitializationSettings(smallIcon)),
      onDidReceiveNotificationResponse: (r) {
        final m = PushMessage.decode(r.payload);
        if (m != null) _opened.add(m);
      },
    );
    await _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          AndroidNotificationChannel(
            pushChannelId,
            channelName,
            description: channelDescription,
            importance: Importance.high,
          ),
        );
    FirebaseMessaging.onMessage.listen((rm) {
      final m = _fromRemote(rm);
      unawaited(_show(m));
      _foreground.add(m);
    });
    FirebaseMessaging.onMessageOpenedApp.listen(
      (rm) => _opened.add(_fromRemote(rm)),
    );
    // a tap that started the app: an FCM notification or one shown here
    final initial = await _fm.getInitialMessage();
    if (initial != null) {
      _launch = _fromRemote(initial);
    } else {
      final details = await _local.getNotificationAppLaunchDetails();
      if (details?.didNotificationLaunchApp ?? false) {
        _launch = PushMessage.decode(details!.notificationResponse?.payload);
      }
    }
  }

  static PushMessage _fromRemote(RemoteMessage rm) => PushMessage(
    title: rm.notification?.title,
    body: rm.notification?.body,
    data: {
      for (final e in rm.data.entries)
        if (e.value is String) e.key: e.value as String,
    },
  );

  Future<void> _show(PushMessage m) async {
    if (m.title == null && m.body == null) return;
    await _local.show(
      m.notificationId,
      m.title,
      m.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          pushChannelId,
          channelName,
          channelDescription: channelDescription,
          importance: Importance.high,
          priority: Priority.high,
          icon: smallIcon,
        ),
      ),
      payload: m.encode(),
    );
  }

  @override
  Future<bool> requestPermission() async {
    if (!supported) return false;
    final s = await _fm.requestPermission();
    return s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
  }

  @override
  Future<String?> token() async => supported ? _fm.getToken() : null;

  @override
  Stream<String> get onTokenRefresh =>
      supported ? _fm.onTokenRefresh : const Stream.empty();

  @override
  Stream<PushMessage> get onForeground => _foreground.stream;

  @override
  Stream<PushMessage> get onOpened => _opened.stream;

  @override
  Future<PushMessage?> takeLaunchMessage() async {
    await init();
    final m = _launch;
    _launch = null;
    return m;
  }

  @override
  Future<void> deleteToken() async {
    if (supported) await _fm.deleteToken();
  }
}
