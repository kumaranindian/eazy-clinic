import 'dart:async';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'support/fakes.dart';

class Harness {
  Harness({
    FakeAuthRepository? repo,
    FakeAuthApi? api,
    this.audience = AppAudience.patient,
    this.registration = true,
    FakeCooldownStore? cooldown,
    TestClock? clock,
  }) : repo = repo ?? FakeAuthRepository(),
       api = api ?? FakeAuthApi(),
       cooldown = cooldown ?? FakeCooldownStore(),
       clock = clock ?? TestClock();

  final FakeAuthRepository repo;
  final FakeAuthApi api;
  final FakeCooldownStore cooldown;
  final TestClock clock;
  final AppAudience audience;
  final bool registration;
  late GoRouter router;

  Widget build() {
    return ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(repo),
        authApiProvider.overrideWithValue(api),
        appAudienceProvider.overrideWithValue(audience),
        verificationCooldownStoreProvider.overrideWithValue(cooldown),
        authClockProvider.overrideWithValue(clock.call),
        authUiConfigProvider.overrideWithValue(
          AuthUiConfig(
            appName: 'Test',
            audienceLabel: 'Sign in to test',
            registrationEnabled: registration,
            registrationNote: 'Registration grants no access.',
          ),
        ),
        _routerProvider.overrideWith((ref) {
          router = buildAuthAwareRouter(
            ref,
            registrationEnabled: registration,
            publicPaths: const {},
            routes: [
              GoRoute(
                path: '/',
                builder: (c, s) => const Scaffold(body: Text('PROTECTED HOME')),
              ),
              GoRoute(
                path: '/patients/:id',
                builder: (c, s) =>
                    Scaffold(body: Text('PATIENT ${s.pathParameters['id']}')),
              ),
            ],
          );
          return router;
        }),
      ],
      child: Consumer(
        builder: (context, ref, _) => MaterialApp.router(
          theme: EcTheme.light(),
          routerConfig: ref.watch(_routerProvider),
        ),
      ),
    );
  }
}

final _routerProvider = Provider<GoRouter>((ref) => throw UnimplementedError());

void main() {
  setUp(() => TestWidgetsFlutterBinding.ensureInitialized());

  Future<void> pump(WidgetTester t, Harness h) async {
    t.view.physicalSize = const Size(900, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(h.build());
    await t.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  /// Leaves the focused field (like tabbing or clicking elsewhere).
  Future<void> blur(WidgetTester t) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pump();
  }

  /// What route transitions and rebuilds do on the web: focus-node
  /// properties change (and listeners fire) without any field being focused.
  Future<void> focusNoise(WidgetTester t) async {
    for (final e in find.byType(EditableText).evaluate()) {
      final node = (e.widget as EditableText).focusNode;
      node
        ..canRequestFocus = false
        ..canRequestFocus = true;
    }
    await t.pump();
  }

  void expectNoFieldErrors(WidgetTester t) {
    for (final s in t.stateList<FormFieldState<String>>(
      find.byType(TextFormField),
    )) {
      expect(s.hasError, isFalse, reason: 'error: ${s.errorText}');
    }
    expect(find.textContaining('is required'), findsNothing);
  }

  group('startup & protected navigation', () {
    testWidgets('unauthenticated user is sent to login', (t) async {
      await pump(t, Harness());
      expect(find.text('Sign in'), findsWidgets);
      expect(find.text('PROTECTED HOME'), findsNothing);
    });

    testWidgets('protected content is never shown while resolving', (t) async {
      final repo = FakeAuthRepository(initial: testUser);
      final api = FakeAuthApi()..sessions = [activeSession()];
      final h = Harness(repo: repo, api: api);
      t.view.physicalSize = const Size(900, 1600);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(h.build());
      // First frame: backend has not answered yet.
      expect(find.text('PROTECTED HOME'), findsNothing);
      expect(find.text('Checking your session…'), findsOneWidget);
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsOneWidget);
    });

    testWidgets('deep link survives login', (t) async {
      final h = Harness();
      await pump(t, h);
      h.router.go('/patients/42');
      await t.pumpAndSettle();
      expect(find.text('PATIENT 42'), findsNothing);
      expect(find.text('Sign in'), findsWidgets);

      h.api.initializeResult = activeSession();
      await t.enterText(field('Email'), 'a@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(find.text('PATIENT 42'), findsOneWidget);
    });

    testWidgets('logout closes protected screens', (t) async {
      final h = Harness(
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()..sessions = [activeSession()],
      );
      await pump(t, h);
      expect(find.text('PROTECTED HOME'), findsOneWidget);
      final container = ProviderScope.containerOf(
        t.element(find.text('PROTECTED HOME')),
      );
      await container.read(authControllerProvider.notifier).signOut();
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsNothing);
      expect(find.text('Sign in'), findsWidgets);
      h.router.go('/');
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsNothing);
    });

    testWidgets('authenticated user is moved off the login screen', (t) async {
      final h = Harness(
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()..sessions = [activeSession()],
      );
      await pump(t, h);
      h.router.go('/login');
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsOneWidget);
    });

    testWidgets('suspended account sees the suspended screen', (t) async {
      final h = Harness(
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()
          ..sessions = [activeSession(status: AccountStatus.suspended)],
      );
      await pump(t, h);
      expect(find.text('Account suspended'), findsOneWidget);
      h.router.go('/');
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsNothing);
    });

    testWidgets('unauthorized role sees access-not-available', (t) async {
      final h = Harness(
        audience: AppAudience.doctor,
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()..sessions = [activeSession()],
      );
      await pump(t, h);
      expect(find.text('Access not available'), findsOneWidget);
      expect(find.text('PROTECTED HOME'), findsNothing);
    });

    testWidgets('a clinic invitation can be accepted from access-denied '
        '(ADR 117)', (t) async {
      final api = FakeAuthApi()
        ..sessions = [
          activeSession(),
          activeSession(
            memberships: [
              const MembershipSummaryDto(tenantId: 't1', role: 'doctor'),
            ],
          ),
        ]
        ..pending = [
          const PendingAccessInvite(
            tenantId: 't1',
            id: 'inv_1',
            forPatient: false,
            clinicName: 'Lake Clinic',
            role: 'doctor',
          ),
        ];
      final h = Harness(
        audience: AppAudience.doctor,
        repo: FakeAuthRepository(initial: testUser),
        api: api,
      );
      await pump(t, h);
      expect(find.text('Access not available'), findsOneWidget);
      expect(find.text('Lake Clinic'), findsOneWidget);
      expect(api.lastForPatient, isFalse);
      await t.tap(find.text('Accept'));
      await t.pumpAndSettle();
      expect(api.accepted, ['inv_1']);
      expect(find.text('PROTECTED HOME'), findsOneWidget);
    });

    testWidgets('declining asks first and changes nothing else', (t) async {
      final api = FakeAuthApi()
        ..sessions = [activeSession()]
        ..pending = [
          const PendingAccessInvite(
            tenantId: 't1',
            id: 'inv_1',
            forPatient: false,
            clinicName: 'Lake Clinic',
            role: 'doctor',
          ),
        ];
      final h = Harness(
        audience: AppAudience.doctor,
        repo: FakeAuthRepository(initial: testUser),
        api: api,
      );
      await pump(t, h);
      await t.tap(find.widgetWithText(OutlinedButton, 'Decline'));
      await t.pumpAndSettle();
      expect(find.text('Decline this clinic?'), findsOneWidget);
      await t.tap(find.text('Decline').last);
      await t.pumpAndSettle();
      expect(api.declined, ['inv_1']);
      expect(find.text('Lake Clinic'), findsNothing);
      expect(find.text('Access not available'), findsOneWidget);
    });

    testWidgets('network failure shows retry, not the app', (t) async {
      final h = Harness(
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()
          ..sessions = [
            const AuthApiException(isNetwork: true),
            activeSession(),
          ],
      );
      await pump(t, h);
      expect(find.text('You appear to be offline'), findsOneWidget);
      await t.tap(find.text('Try again'));
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsOneWidget);
    });

    testWidgets('revoked session returns to login with a notice', (t) async {
      final h = Harness(
        repo: FakeAuthRepository(initial: testUser),
        api: FakeAuthApi()
          ..sessions = [
            const AuthApiException(code: ApiErrorCode.sessionRevoked),
          ],
      );
      await pump(t, h);
      expect(
        find.text('Your session has ended. Please sign in again.'),
        findsOneWidget,
      );
    });
  });

  group('login form', () {
    testWidgets('validates email and password', (t) async {
      await pump(t, Harness());
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pump();
      expect(find.text('Email is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);
      await t.enterText(field('Email'), 'not-an-email');
      await t.pump();
      expect(find.text('Enter a valid email address.'), findsOneWidget);
    });

    testWidgets('password visibility toggle', (t) async {
      await pump(t, Harness());
      bool obscured() => t
          .widget<EditableText>(
            find.descendant(
              of: field('Password'),
              matching: find.byType(EditableText),
            ),
          )
          .obscureText;
      expect(obscured(), isTrue);
      await t.tap(find.byTooltip('Show password'));
      await t.pump();
      expect(obscured(), isFalse);
      await t.tap(find.byTooltip('Hide password'));
      await t.pump();
      expect(obscured(), isTrue);
    });

    testWidgets('invalid credentials show a generic error and clear password', (
      t,
    ) async {
      final repo = FakeAuthRepository()
        ..signInFailure = const AuthFailure(AuthFailureCode.invalidCredentials);
      await pump(t, Harness(repo: repo));
      await t.enterText(field('Email'), 'a@b.co');
      await t.enterText(field('Password'), 'wrongpass1');
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(
        find.text('The email or password is incorrect. Please try again.'),
        findsOneWidget,
      );
      expect(
        t
            .widget<EditableText>(
              find.descendant(
                of: field('Password'),
                matching: find.byType(EditableText),
              ),
            )
            .controller
            .text,
        isEmpty,
      );
    });

    testWidgets('network error message', (t) async {
      final repo = FakeAuthRepository()
        ..signInFailure = const AuthFailure(AuthFailureCode.network);
      await pump(t, Harness(repo: repo));
      await t.enterText(field('Email'), 'a@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(find.textContaining('Cannot reach the server'), findsOneWidget);
    });

    testWidgets('disabled account message', (t) async {
      final repo = FakeAuthRepository()
        ..signInFailure = const AuthFailure(AuthFailureCode.accountDisabled);
      await pump(t, Harness(repo: repo));
      await t.enterText(field('Email'), 'a@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(find.textContaining('has been disabled'), findsOneWidget);
    });

    testWidgets('registration link hidden when disabled', (t) async {
      await pump(t, Harness(registration: false));
      expect(find.text('Create account'), findsNothing);
      // clinic-provisioned logins (ADR 117) set their first password here
      expect(find.text('First time here?'), findsOneWidget);
      await t.tap(find.text('Set your password'));
      await t.pumpAndSettle();
      expect(find.text('Reset your password'), findsWidgets);
    });
  });

  group('registration form', () {
    Future<void> open(WidgetTester t, Harness h) async {
      await pump(t, h);
      await t.tap(find.text('Create account'));
      await t.pumpAndSettle();
    }

    testWidgets('validates every field and terms', (t) async {
      await open(t, Harness());
      await t.tap(find.widgetWithText(FilledButton, 'Create account'));
      await t.pump();
      expect(find.text('Full name is required.'), findsOneWidget);
      expect(find.text('Email is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);
      expect(find.text('Please confirm your password.'), findsOneWidget);
      expect(
        find.text('You must accept the terms to continue.'),
        findsOneWidget,
      );
    });

    testWidgets('rejects weak password and mismatch', (t) async {
      await open(t, Harness());
      await t.enterText(field('Password'), 'short');
      await t.enterText(field('Confirm password'), 'different1');
      await blur(t); // errors appear when a field is left
      expect(
        find.text('Password must be at least 8 characters.'),
        findsOneWidget,
      );
      expect(find.text('Passwords do not match.'), findsOneWidget);
    });

    testWidgets('submits valid data and shows verification step', (t) async {
      final h = Harness()
        ..api.initializeResult = activeSession(status: AccountStatus.pending);
      await open(t, h);
      await t.enterText(field('Full name'), 'New Person');
      await t.enterText(field('Email'), 'new@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.enterText(field('Confirm password'), 'secret123');
      await t.tap(find.byType(Checkbox));
      await t.pump();
      await t.tap(find.widgetWithText(FilledButton, 'Create account'));
      await t.pumpAndSettle();
      expect(find.text('Verify your email'), findsOneWidget);
      expect(h.api.initializeCalls, 1);
      // the signup email was just sent: Resend opens already cooling down
      expect(h.cooldown.sent['u2'], h.clock.now);
      expect(find.text('Resend in 60s'), findsOneWidget);
      expect(
        t
            .widget<ButtonStyleButton>(
              find.ancestor(
                of: find.text('Resend in 60s'),
                matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
              ),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('opens clean after "Create account" on the login screen', (
      t,
    ) async {
      final h = Harness();
      await pump(t, h);
      // the user was in a login field, then moved on without typing
      await t.tap(field('Email'));
      await t.pump();
      await t.tap(field('Password'));
      await t.pump();
      await t.tap(find.text('Create account'));
      await t.pumpAndSettle();
      expect(find.text('Create your account'), findsOneWidget);
      expectNoFieldErrors(t);
      await focusNoise(t);
      expectNoFieldErrors(t);
    });

    testWidgets('focus-node changes without focus are not a blur', (t) async {
      await open(t, Harness());
      await focusNoise(t);
      expectNoFieldErrors(t);
    });

    testWidgets('going to Sign in and back gives a fresh form', (t) async {
      await open(t, Harness());
      await t.enterText(field('Email'), 'half');
      await blur(t);
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      await t.tap(field('Full name')); // in a field while leaving
      await t.pump();
      await t.tap(find.widgetWithText(TextButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(find.text('Create your account'), findsNothing);
      expectNoFieldErrors(t); // login starts clean
      await focusNoise(t);
      expectNoFieldErrors(t);
      await t.tap(find.text('Create account'));
      await t.pumpAndSettle();
      expectNoFieldErrors(t); // register starts clean again
      expect(find.text('half'), findsNothing);
    });

    testWidgets('email already in use is reported without leaking details', (
      t,
    ) async {
      final h = Harness(
        repo: FakeAuthRepository()
          ..registerFailure = const AuthFailure(AuthFailureCode.emailInUse),
      );
      await open(t, h);
      await t.enterText(field('Full name'), 'New Person');
      await t.enterText(field('Email'), 'new@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.enterText(field('Confirm password'), 'secret123');
      await t.tap(find.byType(Checkbox));
      await t.pump();
      await t.tap(find.widgetWithText(FilledButton, 'Create account'));
      await t.pumpAndSettle();
      expect(find.textContaining('may already exist'), findsOneWidget);
    });

    testWidgets('untouched fields show no errors before submit', (t) async {
      await open(t, Harness());
      await t.enterText(field('Full name'), 'A'); // too short, still focused
      await t.pump();
      expect(find.textContaining('at least'), findsNothing);
      expect(find.text('Email is required.'), findsNothing);
      expect(find.text('Please confirm your password.'), findsNothing);
    });

    testWidgets('a field is validated when it is left', (t) async {
      await open(t, Harness());
      await t.enterText(field('Email'), 'not-an-email');
      await t.pump();
      expect(find.text('Enter a valid email address.'), findsNothing);
      await t.tap(field('Password')); // move on
      await t.pump();
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      // the field just entered is not judged yet
      expect(find.text('Password is required.'), findsNothing);
    });

    testWidgets('an error clears while typing once it has been shown', (
      t,
    ) async {
      await open(t, Harness());
      await t.enterText(field('Email'), 'not-an-email');
      await blur(t);
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      await t.enterText(field('Email'), 'fixed@b.co'); // no blur needed
      await t.pump();
      expect(find.text('Enter a valid email address.'), findsNothing);
      await t.enterText(field('Email'), 'broken'); // live from now on
      await t.pump();
      expect(find.text('Enter a valid email address.'), findsOneWidget);
    });

    testWidgets('after a submit every field re-validates while typing', (
      t,
    ) async {
      await open(t, Harness());
      await t.tap(find.widgetWithText(FilledButton, 'Create account'));
      await t.pump();
      expect(find.text('Full name is required.'), findsOneWidget);
      await t.enterText(field('Full name'), 'New Person');
      await t.pump();
      expect(find.text('Full name is required.'), findsNothing);
    });

    testWidgets('confirm password follows changes to the password', (t) async {
      await open(t, Harness());
      await t.enterText(field('Password'), 'secret123');
      await t.enterText(field('Confirm password'), 'secret123');
      await blur(t);
      expect(find.text('Passwords do not match.'), findsNothing);
      await t.enterText(field('Password'), 'secret1234');
      await t.pump();
      expect(find.text('Passwords do not match.'), findsOneWidget);
      await t.enterText(field('Password'), 'secret123');
      await t.pump();
      expect(find.text('Passwords do not match.'), findsNothing);
    });

    testWidgets('an untouched confirm field is not judged by password edits', (
      t,
    ) async {
      await open(t, Harness());
      await t.enterText(field('Password'), 'secret123');
      await t.pump();
      expect(find.text('Please confirm your password.'), findsNothing);
      expect(find.text('Passwords do not match.'), findsNothing);
    });
  });

  group('verify email', () {
    const unverified = AuthUser(
      uid: 'u1',
      email: 'a@b.co',
      emailVerified: false,
    );

    Harness pending({FakeCooldownStore? cooldown, TestClock? clock}) => Harness(
      repo: FakeAuthRepository(initial: unverified),
      api: FakeAuthApi()
        ..sessions = [activeSession(status: AccountStatus.pending)],
      cooldown: cooldown,
      clock: clock,
    );

    Finder button(String label) => find.ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
    );

    bool enabled(WidgetTester t, String label) =>
        t.widget<ButtonStyleButton>(button(label)).onPressed != null;

    testWidgets('unverified accounts land on the verify screen', (t) async {
      final h = pending();
      await pump(t, h);
      expect(find.text('Verify your email'), findsOneWidget);
      h.router.go('/patients/7'); // every protected route
      await t.pumpAndSettle();
      expect(find.text('Verify your email'), findsOneWidget);
      expect(find.text('PATIENT 7'), findsNothing);
    });

    testWidgets('"I\'ve verified" while unverified explains what to do', (
      t,
    ) async {
      final h = pending();
      await pump(t, h);
      await t.tap(button("I've verified my email"));
      await t.pumpAndSettle();
      expect(
        find.text(
          "Your email isn't verified yet. Please open the link we sent, then "
          'try again.',
        ),
        findsOneWidget,
      );
      expect(h.repo.reloadCalls, 1);
      expect(find.text('Verify your email'), findsOneWidget);
      expect(enabled(t, "I've verified my email"), isTrue);
    });

    testWidgets('"I\'ve verified" once verified opens the app', (t) async {
      final h = pending();
      h.repo.reloadResult = const AuthUser(
        uid: 'u1',
        email: 'a@b.co',
        emailVerified: true,
      );
      h.api.sessions = [
        activeSession(status: AccountStatus.pending),
        activeSession(),
      ];
      await pump(t, h);
      await t.tap(button("I've verified my email"));
      await t.pumpAndSettle();
      expect(find.text('PROTECTED HOME'), findsOneWidget);
    });

    testWidgets('the check shows progress and ignores double taps', (t) async {
      final h = pending();
      await pump(t, h);
      h.repo.reloadGate = Completer<void>();
      await t.tap(button("I've verified my email"));
      await t.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(
        t.widget<ButtonStyleButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
      await t.tap(find.byType(FilledButton), warnIfMissed: false);
      h.repo.reloadGate!.complete();
      await t.pumpAndSettle();
      expect(h.repo.reloadCalls, 1);
    });

    testWidgets('a failed check is reported inline', (t) async {
      final h = pending();
      h.repo.reloadFailure = const AuthFailure(AuthFailureCode.network);
      await pump(t, h);
      await t.tap(button("I've verified my email"));
      await t.pumpAndSettle();
      expect(find.textContaining('Cannot reach the server'), findsOneWidget);
    });

    testWidgets('resend waits out the cooldown, counting down', (t) async {
      final clock = TestClock();
      final store = FakeCooldownStore()..sent['u1'] = clock.now;
      final h = pending(cooldown: store, clock: clock);
      await pump(t, h);
      expect(find.text('Resend in 60s'), findsOneWidget);
      expect(enabled(t, 'Resend in 60s'), isFalse);
      clock.advance(const Duration(seconds: 15));
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Resend in 45s'), findsOneWidget);
      clock.advance(const Duration(seconds: 45));
      await t.pump(const Duration(seconds: 1));
      expect(enabled(t, 'Resend verification email'), isTrue);
    });

    Future<void> signInUnverified(WidgetTester t, Harness h) async {
      h.api.initializeResult = activeSession(status: AccountStatus.pending);
      await pump(t, h);
      await t.enterText(field('Email'), 'a@b.co');
      await t.enterText(field('Password'), 'secret123');
      await t.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await t.pumpAndSettle();
      expect(find.text('Verify your email'), findsOneWidget);
    }

    testWidgets('sign-in shortly after an email was sent shows the wait', (
      t,
    ) async {
      final clock = TestClock();
      final store = FakeCooldownStore()
        ..sent['u1'] = clock.now.subtract(const Duration(seconds: 30));
      await signInUnverified(t, Harness(cooldown: store, clock: clock));
      expect(find.text('Resend in 30s'), findsOneWidget);
      expect(enabled(t, 'Resend in 30s'), isFalse);
    });

    testWidgets('sign-in long after the last email: Resend is available', (
      t,
    ) async {
      final clock = TestClock();
      final store = FakeCooldownStore()
        ..sent['u1'] = clock.now.subtract(const Duration(minutes: 2));
      await signInUnverified(t, Harness(cooldown: store, clock: clock));
      expect(enabled(t, 'Resend verification email'), isTrue);
    });

    testWidgets('sign-in with no email ever sent: Resend is available', (
      t,
    ) async {
      final clock = TestClock();
      // another account on this device sent one just now: not ours
      final store = FakeCooldownStore()..sent['someone-else'] = clock.now;
      await signInUnverified(t, Harness(cooldown: store, clock: clock));
      expect(enabled(t, 'Resend verification email'), isTrue);
    });

    testWidgets('the cooldown survives a reload or a new sign-in', (t) async {
      final clock = TestClock();
      // stored by an earlier visit: a fresh app start reads it back
      final store = FakeCooldownStore()
        ..sent['u1'] = clock.now.subtract(const Duration(seconds: 20));
      await pump(t, pending(cooldown: store, clock: clock));
      expect(find.text('Resend in 40s'), findsOneWidget);
    });

    testWidgets('a successful resend confirms and restarts the cooldown', (
      t,
    ) async {
      final clock = TestClock();
      final store = FakeCooldownStore();
      final h = pending(cooldown: store, clock: clock);
      await pump(t, h);
      await t.tap(button('Resend verification email'));
      await t.pump();
      await t.pump();
      expect(find.text('Verification email sent to a@b.co.'), findsOneWidget);
      expect(find.text('Resend in 60s'), findsOneWidget);
      expect(h.repo.verificationEmails, 1);
      expect(store.sent['u1'], clock.now);
    });

    testWidgets('too-many-requests keeps the message and restarts the wait', (
      t,
    ) async {
      final h = pending();
      h.repo.verificationFailure = const AuthFailure(
        AuthFailureCode.tooManyRequests,
      );
      await pump(t, h);
      await t.tap(button('Resend verification email'));
      await t.pump();
      await t.pump();
      expect(find.textContaining('Too many attempts'), findsOneWidget);
      expect(find.text('Resend in 60s'), findsOneWidget);
    });
  });

  group('forgot password', () {
    Future<void> open(WidgetTester t, Harness h) async {
      await pump(t, h);
      await t.tap(find.text('Forgot password?'));
      await t.pumpAndSettle();
    }

    testWidgets('opens clean from login and returns to a clean login', (
      t,
    ) async {
      final h = Harness();
      await pump(t, h);
      await t.tap(field('Email')); // in a login field while leaving
      await t.pump();
      await t.tap(find.text('Forgot password?'));
      await t.pumpAndSettle();
      expect(find.text('Send reset link'), findsOneWidget);
      expectNoFieldErrors(t);
      await focusNoise(t);
      expectNoFieldErrors(t);
      await t.tap(find.text('Back to sign in'));
      await t.pumpAndSettle();
      expectNoFieldErrors(t);
    });

    testWidgets('validates email', (t) async {
      await open(t, Harness());
      await t.tap(find.widgetWithText(FilledButton, 'Send reset link'));
      await t.pump();
      expect(find.text('Email is required.'), findsOneWidget);
    });

    testWidgets('navigates to a neutral confirmation screen', (t) async {
      final h = Harness();
      await open(t, h);
      await t.enterText(field('Email'), 'a@b.co');
      await t.tap(find.widgetWithText(FilledButton, 'Send reset link'));
      await t.pumpAndSettle();
      expect(h.repo.resetRequests, ['a@b.co']);
      expect(find.text('Check your email'), findsOneWidget);
      expect(find.textContaining('If an account exists'), findsOneWidget);
      await t.tap(find.text('Back to sign in'));
      await t.pumpAndSettle();
      expect(find.text('Forgot password?'), findsOneWidget);
    });

    testWidgets('shows rate-limit errors', (t) async {
      final h = Harness(
        repo: FakeAuthRepository()
          ..resetFailure = const AuthFailure(AuthFailureCode.tooManyRequests),
      );
      await open(t, h);
      await t.enterText(field('Email'), 'a@b.co');
      await t.tap(find.widgetWithText(FilledButton, 'Send reset link'));
      await t.pumpAndSettle();
      expect(find.textContaining('Too many attempts'), findsOneWidget);
    });
  });

  group('activation link (ADR 117)', () {
    Future<Harness> open(WidgetTester t, FakeAuthApi api) async {
      final h = Harness(api: api, registration: false);
      await pump(t, h);
      h.router.go('/activate?token=ecinv_abc');
      await t.pumpAndSettle();
      return h;
    }

    testWidgets('a new login chooses its first password', (t) async {
      final api = FakeAuthApi()
        ..activation = const ActivationInfo(
          canSetPassword: true,
          kind: 'doctor',
          email: 'ravi@clinic.test',
          clinicName: 'Lake Clinic',
          role: 'doctor',
        );
      await open(t, api);
      expect(find.text('Set up your EazyClinic login'), findsWidgets);
      expect(find.text('ravi@clinic.test · Lake Clinic'), findsOneWidget);
      await t.enterText(field('Password'), 'Secret-pass1');
      await t.enterText(field('Confirm password'), 'Other-pass1');
      await t.tap(find.widgetWithText(FilledButton, 'Set password'));
      await t.pumpAndSettle();
      expect(find.text('Passwords do not match.'), findsOneWidget);
      expect(api.passwordsSet, isEmpty);
      await t.enterText(field('Confirm password'), 'Secret-pass1');
      await t.tap(find.widgetWithText(FilledButton, 'Set password'));
      await t.pumpAndSettle();
      expect(api.passwordsSet, [('ecinv_abc', 'Secret-pass1')]);
      expect(find.text('Password set'), findsWidgets);
      expect(find.textContaining('Doctor app'), findsOneWidget);
      await t.tap(find.text('Go to sign in'));
      await t.pumpAndSettle();
      expect(find.text('Forgot password?'), findsOneWidget);
    });

    testWidgets('an existing login is only told to sign in', (t) async {
      final api = FakeAuthApi()
        ..activation = const ActivationInfo(
          canSetPassword: false,
          kind: 'patient',
          email: 'asha@mail.test',
        );
      await open(t, api);
      expect(find.byType(TextFormField), findsNothing);
      expect(find.textContaining('already has a password'), findsOneWidget);
      expect(find.textContaining('Patient app'), findsOneWidget);
    });

    testWidgets('a bad or expired link says so and offers nothing else', (
      t,
    ) async {
      final api = FakeAuthApi()
        ..activation = const ActivationException(ActivationError.invalidLink);
      await open(t, api);
      expect(find.textContaining('invalid or has expired'), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);
    });
  });
}
