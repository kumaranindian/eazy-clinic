/// What an activation link allows (ADR 117), as the backend reports it for
/// `GET /account-activation?token=`. The link never signs anyone in: it can
/// only choose the first password of a login a clinic created.
class ActivationInfo {
  const ActivationInfo({
    required this.canSetPassword,
    this.kind,
    this.email,
    this.clinicName,
    this.role,
  });

  factory ActivationInfo.fromJson(Map<String, Object?> json) {
    String? s(String k) => json[k] is String ? json[k]! as String : null;
    return ActivationInfo(
      canSetPassword: json['next'] == 'set_password',
      kind: s('kind'),
      email: s('email'),
      clinicName: s('clinicName'),
      role: s('role'),
    );
  }

  /// True for a login with no password yet; otherwise the holder signs in.
  final bool canSetPassword;

  /// `staff`, `doctor` or `patient`.
  final String? kind;
  final String? email;
  final String? clinicName;
  final String? role;

  bool get isPatient => kind == 'patient';
  bool get isDoctor => kind == 'doctor' || role == 'doctor';
}

/// Why an activation request failed.
enum ActivationError {
  /// Unknown, revoked, used or expired link (indistinguishable on purpose).
  invalidLink,

  /// The login already has a password: sign in instead.
  passwordAlreadySet,
  weakPassword,
  tooManyAttempts,
  network,
  unknown,
}

class ActivationException implements Exception {
  const ActivationException(this.error);

  final ActivationError error;

  @override
  String toString() => 'ActivationException(${error.name})';
}

/// Public, unauthenticated activation-link endpoints.
abstract interface class AccountActivationApi {
  Future<ActivationInfo> activationInfo(String token);

  Future<void> setFirstPassword(String token, String password);
}
