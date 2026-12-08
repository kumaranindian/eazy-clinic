/// How long the "Resend verification email" button waits after an email was
/// sent (at sign-up or by a resend). Firebase rate-limits verification emails
/// per user, so resending at once only produces "too many attempts".
const Duration verificationResendCooldown = Duration(seconds: 60);

/// Remembers, per account, when the last verification email was sent, so the
/// cooldown survives a page refresh or signing in again on the same device.
///
/// This is a UX aid only: Firebase enforces the real rate limit. It stores a
/// timestamp per uid and nothing else (no email address, no token).
abstract interface class VerificationCooldownStore {
  /// When the last verification email for [uid] was sent, or `null`.
  Future<DateTime?> lastSent(String uid);

  /// Records that a verification email for [uid] was sent at [at].
  Future<void> markSent(String uid, DateTime at);
}

/// Time left before another verification email may be requested; zero when
/// none is pending. A last-sent time in the future (clock changed) counts as
/// "just sent", so the wait never exceeds [cooldown].
Duration verificationCooldownRemaining({
  required DateTime? lastSent,
  required DateTime now,
  Duration cooldown = verificationResendCooldown,
}) {
  if (lastSent == null) return Duration.zero;
  final elapsed = now.difference(lastSent);
  if (elapsed.isNegative) return cooldown;
  final left = cooldown - elapsed;
  return left.isNegative ? Duration.zero : left;
}
