import 'dart:async';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:dio/dio.dart';

/// Test double for the identity provider. Lives in `test/` only.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({AuthUser? initial}) : _current = initial;

  final _controller = StreamController<AuthUser?>.broadcast();
  AuthUser? _current;

  AuthFailure? signInFailure;
  AuthFailure? registerFailure;
  AuthFailure? resetFailure;
  AuthFailure? signOutFailure;
  final List<String> resetRequests = [];
  int signOutCalls = 0;
  int registerCalls = 0;
  int verificationEmails = 0;
  AuthUser? reloadResult;
  AuthFailure? verificationFailure;
  AuthFailure? reloadFailure;
  int reloadCalls = 0;

  /// When set, [reload] waits for it (to observe the loading state).
  Completer<void>? reloadGate;

  void emit(AuthUser? user) {
    _current = user;
    _controller.add(user);
  }

  @override
  Stream<AuthUser?> authStateChanges() async* {
    yield _current;
    yield* _controller.stream;
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    if (signInFailure != null) throw signInFailure!;
    final user = AuthUser(uid: 'u1', email: email, emailVerified: true);
    emit(user);
    return user;
  }

  @override
  Future<AuthUser> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    registerCalls++;
    if (registerFailure != null) throw registerFailure!;
    final user = AuthUser(
      uid: 'u2',
      email: email,
      displayName: displayName,
      emailVerified: false,
    );
    emit(user);
    return user;
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    if (resetFailure != null) throw resetFailure!;
    resetRequests.add(email);
  }

  @override
  Future<void> sendEmailVerification() async {
    if (verificationFailure != null) throw verificationFailure!;
    verificationEmails++;
  }

  @override
  Future<AuthUser?> reload() async {
    reloadCalls++;
    if (reloadGate != null) await reloadGate!.future;
    if (reloadFailure != null) throw reloadFailure!;
    return reloadResult ?? _current;
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
    if (signOutFailure != null) throw signOutFailure!;
    emit(null);
  }

  @override
  Future<String?> idToken({bool forceRefresh = false}) async =>
      _current == null ? null : 'test-token';
}

class FakeAuthApi implements AuthApi, PendingAccessApi, AccountActivationApi {
  /// Activation link (ADR 117): the info returned, or an error to throw.
  Object activation = const ActivationInfo(canSetPassword: true);
  Object? setPasswordResult;
  final List<(String, String)> passwordsSet = [];

  @override
  Future<ActivationInfo> activationInfo(String token) async {
    final a = activation;
    if (a is Exception) throw a;
    return a as ActivationInfo;
  }

  @override
  Future<void> setFirstPassword(String token, String password) async {
    final r = setPasswordResult;
    if (r is Exception) throw r;
    passwordsSet.add((token, password));
  }

  /// Pending clinic access (ADR 117) and the answers given.
  List<PendingAccessInvite> pending = [];
  final List<String> accepted = [];
  final List<String> declined = [];
  bool? lastForPatient;

  @override
  Future<List<PendingAccessInvite>> pendingAccess({
    required bool forPatient,
  }) async {
    lastForPatient = forPatient;
    return List.of(pending);
  }

  @override
  Future<void> acceptAccess(PendingAccessInvite invite) async {
    accepted.add(invite.id);
    pending.removeWhere((i) => i.id == invite.id);
  }

  @override
  Future<void> declineAccess(PendingAccessInvite invite) async {
    declined.add(invite.id);
    pending.removeWhere((i) => i.id == invite.id);
  }

  /// Responses are consumed in order; the last one repeats.
  List<Object> sessions = [];
  Object? initializeResult;
  int sessionCalls = 0;
  int initializeCalls = 0;
  int logoutCalls = 0;
  bool logoutAllDevices = false;
  bool logoutFails = false;

  Future<AuthSessionDto> _next(List<Object> queue, int index) async {
    final item = queue[index < queue.length ? index : queue.length - 1];
    if (item is Exception) throw item;
    return item as AuthSessionDto;
  }

  @override
  Future<AuthSessionDto> getSession() => _next(sessions, sessionCalls++);

  @override
  Future<AuthSessionDto> initializeProfile() {
    initializeCalls++;
    final r = initializeResult;
    if (r is Exception) throw r;
    return Future.value(r as AuthSessionDto? ?? activeSession());
  }

  @override
  Future<void> logout({bool allDevices = false}) async {
    logoutCalls++;
    logoutAllDevices = allDevices;
    if (logoutFails) throw const AuthApiException(isNetwork: true);
  }
}

AuthSessionDto activeSession({
  PlatformRole? platformRole,
  List<MembershipSummaryDto> memberships = const [],
  AccountStatus status = AccountStatus.active,
}) => AuthSessionDto(
  uid: 'u1',
  accountStatus: status,
  emailVerified: status != AccountStatus.pending,
  accessGranted: status.canAccessProtectedFeatures,
  platformRole: platformRole,
  memberships: memberships,
);

const AuthUser testUser = AuthUser(
  uid: 'u1',
  email: 'user@example.test',
  displayName: 'Test User',
  emailVerified: true,
);

/// Dio adapter returning scripted responses.
class ScriptedAdapter implements HttpClientAdapter {
  ScriptedAdapter(this.handler);

  final ResponseBody Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

/// In-memory [VerificationCooldownStore]; [failing] simulates broken storage.
class FakeCooldownStore implements VerificationCooldownStore {
  final Map<String, DateTime> sent = {};
  bool failing = false;

  @override
  Future<DateTime?> lastSent(String uid) async {
    if (failing) throw StateError('storage unavailable');
    return sent[uid];
  }

  @override
  Future<void> markSent(String uid, DateTime at) async {
    if (failing) throw StateError('storage unavailable');
    sent[uid] = at;
  }
}

/// A clock tests move by hand.
class TestClock {
  TestClock([DateTime? start]) : now = start ?? DateTime.utc(2026, 12, 8, 9);

  DateTime now;

  DateTime call() => now;

  void advance(Duration d) => now = now.add(d);
}
