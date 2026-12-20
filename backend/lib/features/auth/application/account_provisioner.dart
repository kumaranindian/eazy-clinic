import 'package:api_contracts/api_contracts.dart';

import '../../../core/errors/api_exception.dart';
import '../../../core/logging/app_logger.dart';
import '../data/firebase_auth_admin.dart';

/// A login a clinic made sure exists for an e-mail it recorded.
class ProvisionedLogin {
  const ProvisionedLogin({required this.uid, required this.isNew});

  final String uid;

  /// Nobody has set a password on this login yet, so it is safe to send the
  /// set-password e-mail and to accept a first password from an activation
  /// link. `false` means somebody already uses this login: it is never
  /// touched, and any clinic access waits for its owner's approval.
  final bool isNew;
}

/// Creates Firebase logins for people a clinic adds (doctors, staff,
/// patients) and triggers Firebase's own set-password e-mail. It never resets
/// or changes a login someone already uses (ADR 117).
class AccountProvisioner {
  AccountProvisioner(this._admin, {AppLogger? logger}) : _logger = logger;

  final FirebaseAuthAdmin? _admin;
  final AppLogger? _logger;

  static const ApiException _unavailable = ApiException(
    ApiErrorCode.unavailable,
    'App access cannot be set up right now. Please try again later.',
  );

  FirebaseAuthAdmin get _a => _admin ?? (throw _unavailable);

  bool get available => _admin != null;

  /// Finds or creates the login for [email] (already lower-cased).
  Future<ProvisionedLogin> ensureLogin(
    String email, {
    String? displayName,
  }) async {
    try {
      var rec = await _a.lookupByEmail(email);
      if (rec == null) {
        try {
          final uid = await _a.createUser(
            email: email,
            displayName: displayName,
          );
          return ProvisionedLogin(uid: uid, isNew: true);
        } on AuthAdminEmailExists {
          rec = await _a.lookupByEmail(email); // created concurrently
        }
      }
      if (rec == null || rec.uid == null) throw _unavailable;
      if (rec.disabled) {
        throw const ApiException.conflict(
          'The login for this e-mail address is disabled. Contact support.',
        );
      }
      return ProvisionedLogin(uid: rec.uid!, isNew: !rec.hasPassword);
    } on AuthAdminException catch (e) {
      _logger?.error('provisioning.lookup_failed', {'error': e.message});
      throw _unavailable;
    }
  }

  /// Whether [uid] still has no password (decides whether a resend may send
  /// the set-password e-mail again).
  Future<bool> stillWithoutPassword(String uid) async {
    try {
      final rec = await _a.lookup(uid);
      return rec != null && !rec.disabled && !rec.hasPassword;
    } on AuthAdminException catch (e) {
      _logger?.error('provisioning.lookup_failed', {'error': e.message});
      throw _unavailable;
    }
  }

  /// Sends Firebase's set-password (password-reset) e-mail. Returns whether
  /// Firebase accepted it; a failure is logged, never fatal: staff can resend
  /// or share the activation link instead.
  Future<bool> sendSetupEmail(String email) async {
    if (_admin == null) return false;
    try {
      await _admin.sendPasswordSetupEmail(email);
      return true;
    } on AuthAdminException catch (e) {
      _logger?.warning('provisioning.setup_email_failed', {'error': e.message});
      return false;
    }
  }

  /// Sets the first password of a clinic-created login (activation link).
  /// Refuses when a password already exists, so a link can never take over a
  /// login somebody already uses.
  Future<void> setFirstPassword(String uid, String password) async {
    if (!await stillWithoutPassword(uid)) {
      throw const ApiException.conflict(
        'A password is already set for this login. Sign in instead.',
      );
    }
    try {
      await _a.setPassword(uid, password);
    } on AuthAdminWeakPassword {
      throw const ApiException.badRequest(
        'Choose a stronger password (at least 8 characters).',
      );
    } on AuthAdminException catch (e) {
      _logger?.error('provisioning.set_password_failed', {'error': e.message});
      throw _unavailable;
    }
  }
}
