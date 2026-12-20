import 'dart:convert';

import 'package:http/http.dart' as http;

/// What the identity provider says about an account.
class AuthUserRecord {
  const AuthUserRecord({
    required this.disabled,
    this.validSince,
    this.uid,
    this.email,
    this.emailVerified = false,
    this.hasPassword = false,
  });

  final bool disabled;

  /// Refresh tokens issued before this instant are revoked.
  final DateTime? validSince;

  final String? uid;
  final String? email;
  final bool emailVerified;

  /// Whether anyone has set a password on this account yet. A login created
  /// by a clinic has none until its owner uses the set-password e-mail or the
  /// activation link.
  final bool hasPassword;
}

/// Privileged Firebase Authentication operations (service account only).
abstract interface class FirebaseAuthAdmin {
  /// `null` when the Firebase user no longer exists.
  Future<AuthUserRecord?> lookup(String uid);

  /// The login registered for [email], or `null`.
  Future<AuthUserRecord?> lookupByEmail(String email);

  /// Creates a login for [email] with no password and an unverified e-mail.
  /// Returns its uid. Throws [AuthAdminEmailExists] if one already exists.
  Future<String> createUser({required String email, String? displayName});

  /// Asks Firebase to send its password-reset e-mail to [email]; used to let a
  /// clinic-created login choose its first password.
  Future<void> sendPasswordSetupEmail(String email);

  /// Sets the password of [uid]. Throws [AuthAdminWeakPassword] when Firebase
  /// rejects it.
  Future<void> setPassword(String uid, String password);

  /// Revokes all refresh tokens of [uid] (sets `validSince` to now).
  Future<void> revokeRefreshTokens(String uid);
}

class AuthAdminException implements Exception {
  const AuthAdminException(this.message);
  final String message;
  @override
  String toString() => 'AuthAdminException: $message';
}

class AuthAdminEmailExists extends AuthAdminException {
  const AuthAdminEmailExists() : super('EMAIL_EXISTS');
}

class AuthAdminWeakPassword extends AuthAdminException {
  const AuthAdminWeakPassword() : super('WEAK_PASSWORD');
}

/// Identity Toolkit REST implementation of [FirebaseAuthAdmin]. [client] must
/// carry service-account credentials.
class IdentityToolkitAuthAdmin implements FirebaseAuthAdmin {
  IdentityToolkitAuthAdmin({
    required this.projectId,
    required http.Client client,
    this.host = 'https://identitytoolkit.googleapis.com',
    DateTime Function()? clock,
  }) : _client = client,
       _clock = clock ?? DateTime.now;

  final String projectId;
  final String host;
  final http.Client _client;
  final DateTime Function() _clock;

  static const Map<String, String> _json = {'content-type': 'application/json'};

  Uri _uri(String op) => Uri.parse('$host/v1/projects/$projectId/$op');

  Future<Map<String, Object?>> _post(
    String op,
    Map<String, Object?> body,
    String what,
  ) async {
    final response = await _client.post(
      _uri(op),
      headers: _json,
      body: jsonEncode(body),
    );
    if (response.statusCode != 200) {
      final message = _errorMessage(response.body);
      if (message.startsWith('EMAIL_EXISTS')) {
        throw const AuthAdminEmailExists();
      }
      if (message.startsWith('WEAK_PASSWORD')) {
        throw const AuthAdminWeakPassword();
      }
      // the upstream message names no personal data; the status is enough
      throw AuthAdminException('$what failed (${response.statusCode}).');
    }
    return (jsonDecode(response.body) as Map).cast<String, Object?>();
  }

  static String _errorMessage(String body) {
    try {
      final error = (jsonDecode(body) as Map)['error'];
      if (error is Map) return '${error['message'] ?? ''}';
    } on FormatException {
      // not JSON
    }
    return '';
  }

  static AuthUserRecord? _record(Map<String, Object?> body) {
    final users = (body['users'] as List?) ?? const [];
    if (users.isEmpty) return null;
    final user = (users.first as Map).cast<String, Object?>();
    final seconds = int.tryParse('${user['validSince'] ?? ''}');
    return AuthUserRecord(
      disabled: user['disabled'] == true,
      validSince: seconds == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true),
      uid: user['localId'] as String?,
      email: user['email'] as String?,
      emailVerified: user['emailVerified'] == true,
      hasPassword:
          user['passwordHash'] != null || user['passwordUpdatedAt'] != null,
    );
  }

  @override
  Future<AuthUserRecord?> lookup(String uid) async => _record(
    await _post('accounts:lookup', {
      'localId': [uid],
    }, 'Account lookup'),
  );

  @override
  Future<AuthUserRecord?> lookupByEmail(String email) async => _record(
    await _post('accounts:lookup', {
      'email': [email],
    }, 'Account lookup'),
  );

  @override
  Future<String> createUser({
    required String email,
    String? displayName,
  }) async {
    final body = await _post('accounts', {
      'email': email,
      'emailVerified': false,
      if (displayName != null && displayName.isNotEmpty)
        'displayName': displayName,
    }, 'Account creation');
    final uid = body['localId'];
    if (uid is! String || uid.isEmpty) {
      throw const AuthAdminException('Account creation returned no id.');
    }
    return uid;
  }

  @override
  Future<void> sendPasswordSetupEmail(String email) async {
    await _post('accounts:sendOobCode', {
      'requestType': 'PASSWORD_RESET',
      'email': email,
    }, 'Set-password e-mail');
  }

  @override
  Future<void> setPassword(String uid, String password) async {
    await _post('accounts:update', {
      'localId': uid,
      'password': password,
    }, 'Password update');
  }

  @override
  Future<void> revokeRefreshTokens(String uid) async {
    final seconds = _clock().millisecondsSinceEpoch ~/ 1000;
    await _post('accounts:update', {
      'localId': uid,
      'validSince': '$seconds',
    }, 'Session revocation');
  }
}
