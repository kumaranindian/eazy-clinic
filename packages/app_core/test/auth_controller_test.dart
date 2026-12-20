import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fakes.dart';

ProviderContainer makeContainer(
  FakeAuthRepository repo,
  FakeAuthApi api, {
  AppAudience audience = AppAudience.patient,
  VerificationCooldownStore? cooldown,
  TestClock? clock,
}) {
  final c = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(repo),
      authApiProvider.overrideWithValue(api),
      appAudienceProvider.overrideWithValue(audience),
      verificationCooldownStoreProvider.overrideWithValue(
        cooldown ?? FakeCooldownStore(),
      ),
      authClockProvider.overrideWithValue((clock ?? TestClock()).call),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

Future<void> settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('session restoration', () {
    test('starts resolving, then unauthenticated when no user', () async {
      final c = makeContainer(FakeAuthRepository(), FakeAuthApi());
      expect(c.read(authControllerProvider), isA<AuthResolving>());
      await settle();
      expect(c.read(authControllerProvider), isA<Unauthenticated>());
    });

    test('restored user is verified with the backend before access', () async {
      final api = FakeAuthApi()..sessions = [activeSession()];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      expect(
        c.read(authControllerProvider),
        isA<AuthResolving>(),
        reason: 'protected routes stay closed until the backend answers',
      );
      await settle();
      expect(c.read(authControllerProvider), isA<Authenticated>());
      expect(api.sessionCalls, 1);
      expect(api.initializeCalls, 0, reason: 'restore is not a login');
    });

    test('unprovisioned account is provisioned once', () async {
      final api = FakeAuthApi()
        ..sessions = [
          const AuthApiException(code: ApiErrorCode.accountNotProvisioned),
        ];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      await settle();
      expect(api.initializeCalls, 1);
      expect(c.read(authControllerProvider), isA<Authenticated>());
    });

    test('revoked session signs the user out with a notice', () async {
      final repo = FakeAuthRepository(initial: testUser);
      final api = FakeAuthApi()
        ..sessions = [
          const AuthApiException(code: ApiErrorCode.sessionRevoked),
        ];
      final c = makeContainer(repo, api);
      c.read(authControllerProvider);
      await settle();
      final state = c.read(authControllerProvider);
      expect(state, isA<Unauthenticated>());
      expect((state as Unauthenticated).notice, isNotNull);
      expect(repo.signOutCalls, 1);
    });

    test('network failure keeps the user and allows retry', () async {
      final api = FakeAuthApi()
        ..sessions = [const AuthApiException(isNetwork: true), activeSession()];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      await settle();
      expect(c.read(authControllerProvider), isA<AuthFailed>());
      await c.read(authControllerProvider.notifier).retry();
      expect(c.read(authControllerProvider), isA<Authenticated>());
    });

    test('suspended account is denied', () async {
      final api = FakeAuthApi()
        ..sessions = [activeSession(status: AccountStatus.suspended)];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      await settle();
      final s = c.read(authControllerProvider);
      expect(s, isA<AccessDenied>());
      expect((s as AccessDenied).reason, AccessDeniedReason.suspended);
    });

    test('disabled account is denied', () async {
      final api = FakeAuthApi()
        ..sessions = [
          const AuthApiException(code: ApiErrorCode.accountDisabled),
        ];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      await settle();
      expect(
        (c.read(authControllerProvider) as AccessDenied).reason,
        AccessDeniedReason.disabled,
      );
    });

    test('pending account is asked to verify email', () async {
      final api = FakeAuthApi()
        ..sessions = [activeSession(status: AccountStatus.pending)];
      final c = makeContainer(FakeAuthRepository(initial: testUser), api);
      c.read(authControllerProvider);
      await settle();
      expect(
        (c.read(authControllerProvider) as AccessDenied).reason,
        AccessDeniedReason.emailUnverified,
      );
    });

    test('active account without app access is not authorized', () async {
      final api = FakeAuthApi()..sessions = [activeSession()];
      final c = makeContainer(
        FakeAuthRepository(initial: testUser),
        api,
        audience: AppAudience.doctor,
      );
      c.read(authControllerProvider);
      await settle();
      expect(
        (c.read(authControllerProvider) as AccessDenied).reason,
        AccessDeniedReason.notAuthorized,
      );
    });
  });

  group('sign in / register', () {
    test('successful sign in provisions and authenticates', () async {
      final repo = FakeAuthRepository();
      final api = FakeAuthApi()..initializeResult = activeSession();
      final c = makeContainer(repo, api);
      c.read(authControllerProvider);
      await settle();
      final failure = await c
          .read(authControllerProvider.notifier)
          .signIn(email: 'a@b.co', password: 'secret123');
      expect(failure, isNull);
      expect(c.read(authControllerProvider), isA<Authenticated>());
      expect(api.initializeCalls, 1);
    });

    test(
      'invalid credentials: failure returned, stays unauthenticated',
      () async {
        final repo = FakeAuthRepository()
          ..signInFailure = const AuthFailure(
            AuthFailureCode.invalidCredentials,
          );
        final c = makeContainer(repo, FakeAuthApi());
        c.read(authControllerProvider);
        await settle();
        final failure = await c
            .read(authControllerProvider.notifier)
            .signIn(email: 'a@b.co', password: 'bad');
        expect(failure?.code, AuthFailureCode.invalidCredentials);
        expect(c.read(authControllerProvider), isA<Unauthenticated>());
      },
    );

    test('registration with unverified email lands on verification', () async {
      final api = FakeAuthApi()
        ..initializeResult = activeSession(status: AccountStatus.pending);
      final c = makeContainer(FakeAuthRepository(), api);
      c.read(authControllerProvider);
      await settle();
      final failure = await c
          .read(authControllerProvider.notifier)
          .register(
            displayName: 'New User',
            email: 'n@b.co',
            password: 'secret123',
          );
      expect(failure, isNull);
      final s = c.read(authControllerProvider) as AccessDenied;
      expect(s.reason, AccessDeniedReason.emailUnverified);
    });

    test('registering as "doctor" style fields grants nothing', () async {
      // The controller API has no role or tenant parameter at all; access
      // comes only from the backend session, which is empty for new users.
      final api = FakeAuthApi()
        ..initializeResult = activeSession(status: AccountStatus.active);
      final c = makeContainer(
        FakeAuthRepository(),
        api,
        audience: AppAudience.doctor,
      );
      c.read(authControllerProvider);
      await settle();
      await c
          .read(authControllerProvider.notifier)
          .register(
            displayName: 'Dr Fake',
            email: 'd@b.co',
            password: 'abc12345',
          );
      expect(
        (c.read(authControllerProvider) as AccessDenied).reason,
        AccessDeniedReason.notAuthorized,
      );
    });

    test(
      'registration survives a failed profile initialization (retry)',
      () async {
        // The Firebase account is created, then the backend call fails: the user
        // stays signed in with a retry screen, and retry completes setup
        // without creating a second identity.
        final repo = FakeAuthRepository();
        final api = FakeAuthApi()
          ..initializeResult = const AuthApiException(isNetwork: true)
          ..sessions = [
            const AuthApiException(code: ApiErrorCode.accountNotProvisioned),
          ];
        final c = makeContainer(repo, api);
        c.read(authControllerProvider);
        await settle();
        await c
            .read(authControllerProvider.notifier)
            .register(
              displayName: 'New User',
              email: 'n@b.co',
              password: 'secret123',
            );
        expect(c.read(authControllerProvider), isA<AuthFailed>());

        api.initializeResult = activeSession(status: AccountStatus.pending);
        await c.read(authControllerProvider.notifier).retry();
        final s = c.read(authControllerProvider) as AccessDenied;
        expect(s.reason, AccessDeniedReason.emailUnverified);
        expect(
          repo.registerCalls,
          1,
          reason: 'identity must not be created twice',
        );
      },
    );

    test(
      'backend dead-session error during sign in closes the session',
      () async {
        final repo = FakeAuthRepository();
        final api = FakeAuthApi()
          ..initializeResult = const AuthApiException(
            code: ApiErrorCode.sessionRevoked,
          );
        final c = makeContainer(repo, api);
        c.read(authControllerProvider);
        await settle();
        await c
            .read(authControllerProvider.notifier)
            .signIn(email: 'a@b.co', password: 'secret123');
        await settle();
        expect(c.read(authControllerProvider), isA<Unauthenticated>());
      },
    );
  });

  group('sign out', () {
    Future<(ProviderContainer, FakeAuthRepository, FakeAuthApi)>
    signedIn() async {
      final repo = FakeAuthRepository(initial: testUser);
      final api = FakeAuthApi()..sessions = [activeSession()];
      final c = makeContainer(repo, api);
      c.read(authControllerProvider);
      await settle();
      expect(c.read(authControllerProvider), isA<Authenticated>());
      return (c, repo, api);
    }

    test('clears authenticated state and calls the backend', () async {
      final (c, repo, api) = await signedIn();
      final failure = await c.read(authControllerProvider.notifier).signOut();
      expect(failure, isNull);
      expect(c.read(authControllerProvider), isA<Unauthenticated>());
      expect(repo.signOutCalls, 1);
      expect(api.logoutCalls, 1);
    });

    test(
      'the before-sign-out hook runs first, while the session works',
      () async {
        final repo = FakeAuthRepository(initial: testUser);
        final api = FakeAuthApi()..sessions = [activeSession()];
        final order = <String>[];
        final c = ProviderContainer(
          overrides: [
            authRepositoryProvider.overrideWithValue(repo),
            authApiProvider.overrideWithValue(api),
            appAudienceProvider.overrideWithValue(AppAudience.patient),
            verificationCooldownStoreProvider.overrideWithValue(
              FakeCooldownStore(),
            ),
            beforeSignOutProvider.overrideWithValue(() async {
              order.add('hook (logout calls: ${api.logoutCalls})');
            }),
          ],
        );
        addTearDown(c.dispose);
        c.read(authControllerProvider);
        await settle();
        await c.read(authControllerProvider.notifier).signOut();
        expect(order, ['hook (logout calls: 0)']);
        expect(api.logoutCalls, 1);
        expect(c.read(authControllerProvider), isA<Unauthenticated>());
      },
    );

    test('a failing before-sign-out hook never blocks signing out', () async {
      final repo = FakeAuthRepository(initial: testUser);
      final api = FakeAuthApi()..sessions = [activeSession()];
      final c = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(repo),
          authApiProvider.overrideWithValue(api),
          appAudienceProvider.overrideWithValue(AppAudience.patient),
          verificationCooldownStoreProvider.overrideWithValue(
            FakeCooldownStore(),
          ),
          beforeSignOutProvider.overrideWithValue(
            () async => throw StateError('offline'),
          ),
        ],
      );
      addTearDown(c.dispose);
      c.read(authControllerProvider);
      await settle();
      await c.read(authControllerProvider.notifier).signOut();
      expect(repo.signOutCalls, 1);
      expect(c.read(authControllerProvider), isA<Unauthenticated>());
    });

    test('backend logout failure still signs out', () async {
      final (c, repo, api) = await signedIn();
      api.logoutFails = true;
      await c.read(authControllerProvider.notifier).signOut();
      expect(c.read(authControllerProvider), isA<Unauthenticated>());
      expect(repo.signOutCalls, 1);
    });

    test(
      'identity provider failure is reported but local state is cleared',
      () async {
        final (c, repo, _) = await signedIn();
        repo.signOutFailure = const AuthFailure(AuthFailureCode.network);
        final failure = await c.read(authControllerProvider.notifier).signOut();
        expect(failure?.code, AuthFailureCode.network);
        expect(c.read(authControllerProvider), isA<Unauthenticated>());
      },
    );

    test('allDevices is forwarded to the backend', () async {
      final (c, _, api) = await signedIn();
      await c.read(authControllerProvider.notifier).signOut(allDevices: true);
      expect(api.logoutAllDevices, isTrue);
    });
  });

  group('password reset', () {
    test('sends the reset email', () async {
      final repo = FakeAuthRepository();
      final c = makeContainer(repo, FakeAuthApi());
      final failure = await c
          .read(authControllerProvider.notifier)
          .sendPasswordReset('a@b.co');
      expect(failure, isNull);
      expect(repo.resetRequests, ['a@b.co']);
    });

    test('surfaces rate limiting', () async {
      final repo = FakeAuthRepository()
        ..resetFailure = const AuthFailure(AuthFailureCode.tooManyRequests);
      final c = makeContainer(repo, FakeAuthApi());
      final failure = await c
          .read(authControllerProvider.notifier)
          .sendPasswordReset('a@b.co');
      expect(failure?.code, AuthFailureCode.tooManyRequests);
    });
  });

  group('AppAudience', () {
    test('clinic web admits any active account (applicants included)', () {
      expect(AppAudience.clinicWeb.admits(activeSession()), isTrue);
      expect(
        AppAudience.clinicWeb.admits(
          activeSession(platformRole: PlatformRole.superAdmin),
        ),
        isTrue,
      );
    });

    test('doctor app requires the doctor role', () {
      final receptionist = activeSession(
        memberships: [
          const MembershipSummaryDto(tenantId: 't', role: 'receptionist'),
        ],
      );
      expect(AppAudience.doctor.admits(receptionist), isFalse);
      final doctor = activeSession(
        memberships: [
          const MembershipSummaryDto(tenantId: 't', role: 'doctor'),
        ],
      );
      expect(AppAudience.doctor.admits(doctor), isTrue);
    });

    test('inactive accounts are never admitted', () {
      for (final audience in AppAudience.values) {
        expect(
          audience.admits(activeSession(status: AccountStatus.suspended)),
          isFalse,
        );
      }
    });
  });

  group('email verification', () {
    const unverified = AuthUser(
      uid: 'u1',
      email: 'a@b.co',
      emailVerified: false,
    );
    const verified = AuthUser(uid: 'u1', email: 'a@b.co', emailVerified: true);

    Future<ProviderContainer> pendingUser({
      FakeAuthRepository? repo,
      FakeAuthApi? api,
      FakeCooldownStore? cooldown,
      TestClock? clock,
    }) async {
      final c = makeContainer(
        repo ?? FakeAuthRepository(initial: unverified),
        api ??
            (FakeAuthApi()
              ..sessions = [activeSession(status: AccountStatus.pending)]),
        cooldown: cooldown,
        clock: clock,
      );
      c.read(authControllerProvider);
      await settle();
      return c;
    }

    test('sign-up starts the resend cooldown', () async {
      final store = FakeCooldownStore();
      final clock = TestClock();
      final api = FakeAuthApi()
        ..initializeResult = activeSession(status: AccountStatus.pending);
      final c = makeContainer(
        FakeAuthRepository(),
        api,
        cooldown: store,
        clock: clock,
      );
      c.read(authControllerProvider);
      await settle();
      await c
          .read(authControllerProvider.notifier)
          .register(displayName: 'New', email: 'n@b.co', password: 'secret123');
      expect(store.sent['u2'], clock.now);
      expect(
        await c.read(authControllerProvider.notifier).verificationLastSent(),
        clock.now,
      );
    });

    test('broken storage never fails sign-up', () async {
      final api = FakeAuthApi()
        ..initializeResult = activeSession(status: AccountStatus.pending);
      final c = makeContainer(
        FakeAuthRepository(),
        api,
        cooldown: FakeCooldownStore()..failing = true,
      );
      c.read(authControllerProvider);
      await settle();
      final failure = await c
          .read(authControllerProvider.notifier)
          .register(displayName: 'New', email: 'n@b.co', password: 'secret123');
      expect(failure, isNull);
      expect(
        await c.read(authControllerProvider.notifier).verificationLastSent(),
        isNull,
      );
    });

    test('a successful resend restarts the cooldown', () async {
      final store = FakeCooldownStore();
      final clock = TestClock();
      final repo = FakeAuthRepository(initial: unverified);
      final c = await pendingUser(repo: repo, cooldown: store, clock: clock);
      expect(
        await c.read(authControllerProvider.notifier).resendVerificationEmail(),
        isNull,
      );
      expect(repo.verificationEmails, 1);
      expect(store.sent['u1'], clock.now);
    });

    test('too-many-requests also restarts the cooldown', () async {
      final store = FakeCooldownStore();
      final repo = FakeAuthRepository(initial: unverified)
        ..verificationFailure = const AuthFailure(
          AuthFailureCode.tooManyRequests,
        );
      final c = await pendingUser(repo: repo, cooldown: store);
      final failure = await c
          .read(authControllerProvider.notifier)
          .resendVerificationEmail();
      expect(failure?.code, AuthFailureCode.tooManyRequests);
      expect(store.sent, contains('u1'));
    });

    test('other resend failures do not start a cooldown', () async {
      final store = FakeCooldownStore();
      final repo = FakeAuthRepository(initial: unverified)
        ..verificationFailure = const AuthFailure(AuthFailureCode.network);
      final c = await pendingUser(repo: repo, cooldown: store);
      final failure = await c
          .read(authControllerProvider.notifier)
          .resendVerificationEmail();
      expect(failure?.code, AuthFailureCode.network);
      expect(store.sent, isEmpty);
    });

    test('still unverified: reports it and does not ask the backend', () async {
      final api = FakeAuthApi()
        ..sessions = [activeSession(status: AccountStatus.pending)];
      final repo = FakeAuthRepository(initial: unverified);
      final c = await pendingUser(repo: repo, api: api);
      final calls = api.sessionCalls;
      final failure = await c
          .read(authControllerProvider.notifier)
          .refreshAccess();
      expect(failure?.code, AuthFailureCode.emailNotVerified);
      expect(repo.reloadCalls, 1);
      expect(api.sessionCalls, calls);
      expect(
        (c.read(authControllerProvider) as AccessDenied).reason,
        AccessDeniedReason.emailUnverified,
      );
    });

    test('verified: the backend is asked again and access opens', () async {
      final api = FakeAuthApi()
        ..sessions = [
          activeSession(status: AccountStatus.pending),
          activeSession(),
        ];
      final repo = FakeAuthRepository(initial: unverified)
        ..reloadResult = verified;
      final c = await pendingUser(repo: repo, api: api);
      final failure = await c
          .read(authControllerProvider.notifier)
          .refreshAccess();
      expect(failure, isNull);
      expect(c.read(authControllerProvider), isA<Authenticated>());
    });

    test('verified in Firebase but not yet on the backend', () async {
      final api = FakeAuthApi()
        ..sessions = [activeSession(status: AccountStatus.pending)];
      final repo = FakeAuthRepository(initial: unverified)
        ..reloadResult = verified;
      final c = await pendingUser(repo: repo, api: api);
      final failure = await c
          .read(authControllerProvider.notifier)
          .refreshAccess();
      expect(failure?.code, AuthFailureCode.emailNotVerified);
    });

    test('a reload failure is returned, not thrown', () async {
      final repo = FakeAuthRepository(initial: unverified)
        ..reloadFailure = const AuthFailure(AuthFailureCode.tooManyRequests);
      final c = await pendingUser(repo: repo);
      final failure = await c
          .read(authControllerProvider.notifier)
          .refreshAccess();
      expect(failure?.code, AuthFailureCode.tooManyRequests);
    });
  });

  group('verification cooldown', () {
    final t0 = DateTime.utc(2026, 12, 8, 9);

    test('remaining time counts down to zero', () {
      expect(
        verificationCooldownRemaining(lastSent: null, now: t0),
        Duration.zero,
      );
      expect(
        verificationCooldownRemaining(
          lastSent: t0,
          now: t0.add(const Duration(seconds: 15)),
        ),
        const Duration(seconds: 45),
      );
      expect(
        verificationCooldownRemaining(
          lastSent: t0,
          now: t0.add(const Duration(seconds: 61)),
        ),
        Duration.zero,
      );
    });

    test(
      'a last-sent time in the future never waits longer than the cooldown',
      () {
        expect(
          verificationCooldownRemaining(
            lastSent: t0.add(const Duration(hours: 5)),
            now: t0,
          ),
          verificationResendCooldown,
        );
      },
    );

    test(
      'the device store keeps the time per account across instances',
      () async {
        SharedPreferences.setMockInitialValues({});
        await SharedPrefsVerificationCooldownStore().markSent('u1', t0);
        // a new instance = the page reloaded or the user signed in again
        final reloaded = SharedPrefsVerificationCooldownStore();
        expect(await reloaded.lastSent('u1'), t0.toLocal());
        expect(await reloaded.lastSent('someone-else'), isNull);
      },
    );
  });
}
