import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../config/auth_ui_config.dart';
import '../../regional/l10n_context.dart';
import '../application/auth_controller.dart';
import '../application/auth_providers.dart';
import '../application/auth_redirect.dart';
import '../domain/app_audience.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_state.dart';
import '../domain/verification_cooldown.dart';
import 'auth_layout.dart';
import 'pending_access_panel.dart';

/// Shown while the stored session is being checked. Protected routes are
/// unreachable until this resolves.
class AuthLoadingPage extends StatelessWidget {
  const AuthLoadingPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: EcColors.background,
    body: EcLoadingIndicator(message: context.l10n.checkingSession),
  );
}

/// Session could not be verified (offline or server problem).
class AuthErrorPage extends ConsumerWidget {
  const AuthErrorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authControllerProvider);
    final offline = state is AuthFailed && state.isNetwork;
    return Scaffold(
      backgroundColor: EcColors.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          EcErrorState(
            title: offline
                ? context.l10n.offlineTitle
                : context.l10n.cannotSignInTitle,
            message: offline
                ? context.l10n.offlineMessage
                : context.l10n.sessionVerifyFailed,
            onRetry: () => ref.read(authControllerProvider.notifier).retry(),
          ),
          TextButton(
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            child: Text(context.l10n.signOut),
          ),
        ],
      ),
    );
  }
}

/// Signed in, but this account may not use this application.
class AccessDeniedPage extends ConsumerWidget {
  const AccessDeniedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = ref.watch(authUiConfigProvider);
    final state = ref.watch(authControllerProvider);
    final reason = state is AccessDenied
        ? state.reason
        : AccessDeniedReason.notAuthorized;
    final (title, message, icon) = switch (reason) {
      AccessDeniedReason.suspended => (
        context.l10n.accountSuspendedTitle,
        context.l10n.accountSuspendedMessage,
        Icons.pause_circle_outline,
      ),
      AccessDeniedReason.disabled => (
        context.l10n.accountDisabledTitle,
        context.l10n.accountDisabledMessage,
        Icons.block,
      ),
      _ => (
        context.l10n.accessUnavailableTitle,
        ui.deniedHintIn(context.l10n),
        Icons.lock_outline,
      ),
    };
    return AuthScaffold(
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(icon, size: EcIconSizes.xl, color: EcColors.textSecondary),
          const SizedBox(height: EcSpacing.lg),
          Text(
            message,
            style: EcTypography.bodySecondary,
            textAlign: TextAlign.center,
          ),
          if (reason == AccessDeniedReason.notAuthorized) ...[
            // a clinic may have added this login and be waiting for an
            // answer (ADR 117); accepting refreshes the session
            const SizedBox(height: EcSpacing.xl),
            PendingAccessPanel(
              forPatient: ref.watch(appAudienceProvider) == AppAudience.patient,
              onChanged: () async {
                await ref.read(authControllerProvider.notifier).refreshAccess();
              },
            ),
          ],
          const SizedBox(height: EcSpacing.xl),
          EcSecondaryButton(
            label: context.l10n.signOut,
            icon: Icons.logout,
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
        ],
      ),
    );
  }
}

/// New account: waiting for the user to confirm their e-mail address.
class VerifyEmailPage extends ConsumerStatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  ConsumerState<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

enum _VerifyAction { check, resend }

class _VerifyEmailPageState extends ConsumerState<VerifyEmailPage> {
  /// The action in progress; both buttons are disabled while one runs.
  _VerifyAction? _running;
  String? _message;
  EcStatusTone _tone = EcStatusTone.success;

  /// When the last verification email was sent (from storage, then updated
  /// locally), driving the resend cooldown.
  DateTime? _lastSent;
  Timer? _ticker;

  AuthController get _controller => ref.read(authControllerProvider.notifier);

  /// The account the cooldown belongs to.
  String? _uid;

  static String? _uidOf(AuthState state) =>
      state is AccessDenied ? state.user?.uid : null;

  @override
  void initState() {
    super.initState();
    _uid = _uidOf(ref.read(authControllerProvider));
    unawaited(_loadCooldown(_uid));
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  /// Shows a countdown only if an email for [uid] was really sent within the
  /// cooldown (at sign-up or by a resend); otherwise Resend stays available.
  Future<void> _loadCooldown(String? uid) async {
    final at = await _controller.verificationLastSent(uid);
    if (!mounted || uid != _uid || at == null) return;
    // a resend may have happened while storage was being read
    if (_lastSent != null && _lastSent!.isAfter(at)) return;
    _startCooldown(at);
  }

  /// Another account on the same screen: its own cooldown, not the last one's.
  void _onUserChanged(String? uid) {
    if (uid == _uid) return;
    _uid = uid;
    _ticker?.cancel();
    setState(() {
      _lastSent = null;
      _message = null;
    });
    unawaited(_loadCooldown(uid));
  }

  Duration get _remaining => verificationCooldownRemaining(
    lastSent: _lastSent,
    now: ref.read(authClockProvider)(),
  );

  void _startCooldown(DateTime at) {
    _ticker?.cancel();
    setState(() => _lastSent = at);
    final left = _remaining;
    if (left == Duration.zero) return;
    // The countdown also ends after its own number of ticks, so it can never
    // run forever if the clock stands still or jumps back.
    final maxTicks = (left.inMilliseconds / 1000).ceil();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (timer.tick >= maxTicks) _lastSent = null;
      });
      if (_remaining == Duration.zero) timer.cancel();
    });
  }

  void _show(String message, EcStatusTone tone) => setState(() {
    _message = message;
    _tone = tone;
  });

  /// "I've verified my email": reload the Firebase user and check the flag.
  /// Verified accounts are moved on by the router when the state changes.
  Future<void> _checkVerified() async {
    if (_running != null) return;
    final l10n = context.l10n;
    setState(() {
      _running = _VerifyAction.check;
      _message = null;
    });
    AuthFailure? failure;
    try {
      failure = await _controller.refreshAccess();
    } on Object {
      failure = const AuthFailure(AuthFailureCode.unknown);
    }
    if (!mounted) return;
    setState(() => _running = null);
    if (failure != null) {
      _show(
        failure.localized(l10n),
        failure.code == AuthFailureCode.emailNotVerified
            ? EcStatusTone.info
            : EcStatusTone.error,
      );
    }
  }

  Future<void> _resend(String? email) async {
    if (_running != null || _remaining > Duration.zero) return;
    final l10n = context.l10n;
    final clock = ref.read(authClockProvider);
    setState(() {
      _running = _VerifyAction.resend;
      _message = null;
    });
    AuthFailure? failure;
    try {
      failure = await _controller.resendVerificationEmail();
    } on Object {
      failure = const AuthFailure(AuthFailureCode.unknown);
    }
    if (!mounted) return;
    setState(() => _running = null);
    if (failure == null) {
      _startCooldown(clock());
      _show(
        email == null
            ? l10n.verificationResent
            : l10n.verificationEmailSentTo(email),
        EcStatusTone.success,
      );
    } else {
      // Firebase is already limiting this account: wait before trying again.
      if (failure.code == AuthFailureCode.tooManyRequests) {
        _startCooldown(clock());
      }
      _show(failure.localized(l10n), EcStatusTone.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(
      authControllerProvider,
      (_, next) => _onUserChanged(_uidOf(next)),
    );
    final state = ref.watch(authControllerProvider);
    final email = state is AccessDenied ? state.user?.email : null;
    final busy = _running != null;
    final remaining = _remaining;
    final waitSeconds = (remaining.inMilliseconds / 1000).ceil();
    return AuthScaffold(
      title: context.l10n.verifyEmailTitle,
      subtitle: email == null
          ? context.l10n.verificationSentGeneric
          : context.l10n.verificationSentTo(email),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_message != null) ...[
            EcInlineMessage(message: _message!, tone: _tone),
            const SizedBox(height: EcSpacing.lg),
          ],
          Text(
            context.l10n.verifyEmailInstructions,
            style: EcTypography.bodySecondary,
          ),
          const SizedBox(height: EcSpacing.xl),
          EcPrimaryButton(
            label: context.l10n.verifiedMyEmail,
            isLoading: _running == _VerifyAction.check,
            onPressed: busy ? null : _checkVerified,
          ),
          const SizedBox(height: EcSpacing.md),
          EcSecondaryButton(
            label: waitSeconds > 0
                ? context.l10n.resendVerificationIn(waitSeconds)
                : context.l10n.resendVerification,
            isLoading: _running == _VerifyAction.resend,
            onPressed: busy || waitSeconds > 0 ? null : () => _resend(email),
          ),
          TextButton(
            onPressed: busy ? null : () => _controller.signOut(),
            child: Text(context.l10n.signOut),
          ),
        ],
      ),
    );
  }
}

/// Confirmation after requesting a password reset. Deliberately identical for
/// every address so it cannot be used to discover which e-mails have accounts.
class PasswordResetSentPage extends StatelessWidget {
  const PasswordResetSentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: context.l10n.checkYourEmailTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.mark_email_read_outlined,
            size: EcIconSizes.xl,
            color: EcColors.blue,
          ),
          const SizedBox(height: EcSpacing.lg),
          Text(
            context.l10n.resetLinkInfo,
            style: EcTypography.bodySecondary,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: EcSpacing.xl),
          EcPrimaryButton(
            label: context.l10n.backToSignIn,
            onPressed: () => context.go(AuthPaths.login),
          ),
          const SizedBox(height: EcSpacing.md),
          EcSecondaryButton(
            label: context.l10n.useDifferentEmail,
            onPressed: () => context.go(AuthPaths.forgotPassword),
          ),
        ],
      ),
    );
  }
}
