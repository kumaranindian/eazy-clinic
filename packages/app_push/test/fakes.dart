import 'dart:async';

import 'package:app_push/app_push.dart';

class FakePushPlatform implements PushPlatform {
  FakePushPlatform({
    this.supported = true,
    this.permission = true,
    this.tokenValue = 'fcm-token-1',
  });

  @override
  final bool supported;
  bool permission;
  String? tokenValue;
  PushMessage? launch;
  int inits = 0;
  int permissionAsks = 0;
  int deletes = 0;

  final refresh = StreamController<String>.broadcast();
  final foreground = StreamController<PushMessage>.broadcast();
  final opened = StreamController<PushMessage>.broadcast();

  @override
  Future<void> init() async => inits++;

  @override
  Future<bool> requestPermission() async {
    permissionAsks++;
    return permission;
  }

  @override
  Future<String?> token() async => tokenValue;

  @override
  Stream<String> get onTokenRefresh => refresh.stream;

  @override
  Stream<PushMessage> get onForeground => foreground.stream;

  @override
  Stream<PushMessage> get onOpened => opened.stream;

  @override
  Future<PushMessage?> takeLaunchMessage() async {
    final m = launch;
    launch = null;
    return m;
  }

  @override
  Future<void> deleteToken() async => deletes++;
}

class FakeDeviceApi implements PushDeviceApi {
  final registered = <(String, String)>[];
  final unregistered = <String>[];
  bool fail = false;

  @override
  Future<void> register({
    required String deviceId,
    required String token,
  }) async {
    if (fail) throw StateError('offline');
    registered.add((deviceId, token));
  }

  @override
  Future<void> unregister({required String deviceId}) async {
    if (fail) throw StateError('offline');
    unregistered.add(deviceId);
  }
}
