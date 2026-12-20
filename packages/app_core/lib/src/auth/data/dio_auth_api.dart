import 'package:api_contracts/api_contracts.dart';
import 'package:dio/dio.dart';

import '../domain/account_activation.dart';
import '../domain/auth_api.dart';
import '../domain/auth_repository.dart';
import '../domain/pending_access.dart';

/// Backend client built on Dio. The bearer token is read from the identity
/// provider for every request (the SDK refreshes it when needed) and is never
/// stored here. Nothing in this class logs requests, headers or bodies.
class DioAuthApi implements AuthApi, PendingAccessApi, AccountActivationApi {
  DioAuthApi({required String baseUrl, required AuthRepository auth, Dio? dio})
    : _auth = auth,
      _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: '$baseUrl$apiV1Prefix',
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
              headers: {'accept': 'application/json'},
              validateStatus: (_) => true, // errors are parsed from envelope
            ),
          );

  final AuthRepository _auth;
  final Dio _dio;

  @override
  Future<AuthSessionDto> getSession() async =>
      AuthSessionDto.fromJson(await _send('GET', '/auth/session'));

  @override
  Future<AuthSessionDto> initializeProfile() async =>
      AuthSessionDto.fromJson(await _send('POST', '/auth/profile/initialize'));

  @override
  Future<void> logout({bool allDevices = false}) async {
    await _send('POST', '/auth/logout', body: {'allDevices': allDevices});
  }

  @override
  Future<List<PendingAccessInvite>> pendingAccess({
    required bool forPatient,
  }) async {
    final data = await _sendRaw(
      'GET',
      forPatient ? '/me/patient-invitations' : '/me/invitations',
    );
    return [
      for (final item in data is List ? data : const <Object?>[])
        ?PendingAccessInvite.tryParse(item, forPatient: forPatient),
    ];
  }

  @override
  Future<void> acceptAccess(PendingAccessInvite invite) =>
      _sendRaw('POST', '${_invitePath(invite)}/accept');

  @override
  Future<void> declineAccess(PendingAccessInvite invite) =>
      _sendRaw('POST', '${_invitePath(invite)}/decline');

  // ---- activation link (public: no bearer token is sent) ----

  @override
  Future<ActivationInfo> activationInfo(String token) async =>
      ActivationInfo.fromJson(
        await _public('GET', '/account-activation', query: {'token': token}),
      );

  @override
  Future<void> setFirstPassword(String token, String password) async {
    await _public(
      'POST',
      '/account-activation',
      body: {'token': token, 'password': password},
    );
  }

  Future<Map<String, Object?>> _public(
    String method,
    String path, {
    Map<String, Object?>? query,
    Object? body,
  }) async {
    final Response<Object?> r;
    try {
      r = await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        options: Options(method: method),
      );
    } on DioException {
      throw const ActivationException(ActivationError.network);
    }
    final status = r.statusCode ?? 0;
    if (status >= 200 && status < 300) {
      final data = (r.data as Map?)?['data'];
      return (data as Map?)?.cast<String, Object?>() ?? const {};
    }
    throw ActivationException(switch (status) {
      400 || 404 => ActivationError.invalidLink,
      409 => ActivationError.passwordAlreadySet,
      422 => ActivationError.weakPassword,
      429 => ActivationError.tooManyAttempts,
      _ => ActivationError.unknown,
    });
  }

  String _invitePath(PendingAccessInvite i) =>
      '/me/${i.forPatient ? 'patient-invitations' : 'invitations'}/'
      '${Uri.encodeComponent(i.tenantId)}/${Uri.encodeComponent(i.id)}';

  Future<Map<String, Object?>> _send(
    String method,
    String path, {
    Object? body,
  }) async {
    final data = await _sendRaw(method, path, body: body);
    return (data as Map?)?.cast<String, Object?>() ?? const {};
  }

  /// The envelope's `data` (a map or a list), or an [AuthApiException].
  Future<Object?> _sendRaw(String method, String path, {Object? body}) async {
    var response = await _request(method, path, body, forceRefresh: false);
    // An expired token is refreshed once by the SDK and retried.
    if (_errorCode(response) == ApiErrorCode.tokenExpired) {
      response = await _request(method, path, body, forceRefresh: true);
    }
    final status = response.statusCode ?? 0;
    if (status >= 200 && status < 300) {
      return (response.data as Map?)?['data'];
    }
    throw AuthApiException(code: _errorCode(response));
  }

  Future<Response<Object?>> _request(
    String method,
    String path,
    Object? body, {
    required bool forceRefresh,
  }) async {
    final token = await _auth.idToken(forceRefresh: forceRefresh);
    if (token == null) {
      throw const AuthApiException(code: ApiErrorCode.unauthenticated);
    }
    try {
      return await _dio.request<Object?>(
        path,
        data: body,
        options: Options(
          method: method,
          headers: {'authorization': 'Bearer $token'},
        ),
      );
    } on DioException {
      throw const AuthApiException(isNetwork: true);
    }
  }

  ApiErrorCode? _errorCode(Response<Object?> r) {
    final data = r.data;
    if (data is! Map) return null;
    final error = data['error'];
    return error is Map
        ? ApiErrorCode.tryParse(error['code'] as String?)
        : null;
  }
}
