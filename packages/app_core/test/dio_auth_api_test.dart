import 'dart:convert';

import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

ResponseBody json(int status, Object body) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

void main() {
  final okSession = {
    'data': {
      'uid': 'u1',
      'accountStatus': 'active',
      'emailVerified': true,
      'accessGranted': true,
      'memberships': <Object>[],
    },
  };

  DioAuthApi build(ScriptedAdapter adapter, FakeAuthRepository repo) {
    final dio = Dio(
      BaseOptions(baseUrl: 'http://x/api/v1', validateStatus: (_) => true),
    )..httpClientAdapter = adapter;
    return DioAuthApi(baseUrl: 'http://x', auth: repo, dio: dio);
  }

  test('sends the bearer token and parses the session', () async {
    final adapter = ScriptedAdapter((_) => json(200, okSession));
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    final session = await api.getSession();
    expect(session.accessGranted, isTrue);
    expect(
      adapter.requests.single.headers['authorization'],
      'Bearer test-token',
    );
    expect(adapter.requests.single.path, '/auth/session');
  });

  test('never sends identity or role in the request body', () async {
    final adapter = ScriptedAdapter((_) => json(200, okSession));
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    await api.initializeProfile();
    expect(adapter.requests.single.data, isNull);
  });

  test('no token → unauthenticated without calling the network', () async {
    final adapter = ScriptedAdapter((_) => json(200, okSession));
    final api = build(adapter, FakeAuthRepository());
    await expectLater(
      api.getSession(),
      throwsA(
        isA<AuthApiException>().having(
          (e) => e.code,
          'code',
          ApiErrorCode.unauthenticated,
        ),
      ),
    );
    expect(adapter.requests, isEmpty);
  });

  test('maps error envelopes to error codes', () async {
    final adapter = ScriptedAdapter(
      (_) => json(403, {
        'error': {'code': 'account_suspended', 'message': 'x'},
      }),
    );
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    await expectLater(
      api.getSession(),
      throwsA(
        isA<AuthApiException>().having(
          (e) => e.code,
          'code',
          ApiErrorCode.accountSuspended,
        ),
      ),
    );
  });

  test('retries once after token_expired with a refreshed token', () async {
    var calls = 0;
    final adapter = ScriptedAdapter(
      (_) => ++calls == 1
          ? json(401, {
              'error': {'code': 'token_expired', 'message': 'x'},
            })
          : json(200, okSession),
    );
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    expect((await api.getSession()).uid, 'u1');
    expect(adapter.requests, hasLength(2));
  });

  test('transport failure is reported as a network error', () async {
    final adapter = ScriptedAdapter(
      (o) => throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      ),
    );
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    await expectLater(
      api.getSession(),
      throwsA(isA<AuthApiException>().having((e) => e.isNetwork, 'net', true)),
    );
  });

  test('logout sends allDevices', () async {
    final adapter = ScriptedAdapter(
      (_) => json(200, {'data': <String, Object?>{}}),
    );
    final api = build(adapter, FakeAuthRepository(initial: testUser));
    await api.logout(allDevices: true);
    expect(adapter.requests.single.data, <String, Object?>{'allDevices': true});
  });

  group('Firebase error mapping', () {
    test('credential errors share one message (no account enumeration)', () {
      for (final code in [
        'wrong-password',
        'user-not-found',
        'invalid-credential',
      ]) {
        expect(
          FirebaseAuthRepository.mapCode(code),
          AuthFailureCode.invalidCredentials,
        );
      }
    });
    test('other codes', () {
      expect(
        FirebaseAuthRepository.mapCode('user-disabled'),
        AuthFailureCode.accountDisabled,
      );
      expect(
        FirebaseAuthRepository.mapCode('too-many-requests'),
        AuthFailureCode.tooManyRequests,
      );
      expect(
        FirebaseAuthRepository.mapCode('network-request-failed'),
        AuthFailureCode.network,
      );
      expect(
        FirebaseAuthRepository.mapCode('email-already-in-use'),
        AuthFailureCode.emailInUse,
      );
      expect(
        FirebaseAuthRepository.mapCode('weak-password'),
        AuthFailureCode.weakPassword,
      );
      expect(
        FirebaseAuthRepository.mapCode('invalid-email'),
        AuthFailureCode.invalidEmail,
      );
      expect(FirebaseAuthRepository.mapCode('???'), AuthFailureCode.unknown);
    });
  });

  group('pending clinic access (ADR 117)', () {
    test('lists staff invitations and answers them by id', () async {
      final adapter = ScriptedAdapter(
        (o) => o.method == 'GET'
            ? json(200, {
                'data': [
                  {
                    'invitationId': 'inv_1',
                    'tenantId': 'ten_1',
                    'clinicName': 'Lake Clinic',
                    'role': 'doctor',
                  },
                  {'clinicName': 'missing ids'},
                ],
              })
            : json(200, {'data': <String, Object?>{}}),
      );
      final api = build(adapter, FakeAuthRepository(initial: testUser));
      final items = await api.pendingAccess(forPatient: false);
      expect(items, hasLength(1));
      expect(items.single.clinicName, 'Lake Clinic');
      expect(adapter.requests.first.path, '/me/invitations');
      await api.acceptAccess(items.single);
      expect(adapter.requests.last.path, '/me/invitations/ten_1/inv_1/accept');
      expect(adapter.requests.last.data, isNull);
    });

    test('patient invitations use the patient endpoints', () async {
      final adapter = ScriptedAdapter(
        (o) => o.method == 'GET'
            ? json(200, {
                'data': [
                  {'patientId': 'pat_1', 'tenantId': 'ten_1'},
                ],
              })
            : json(200, {'data': <String, Object?>{}}),
      );
      final api = build(adapter, FakeAuthRepository(initial: testUser));
      final items = await api.pendingAccess(forPatient: true);
      expect(adapter.requests.first.path, '/me/patient-invitations');
      await api.declineAccess(items.single);
      expect(
        adapter.requests.last.path,
        '/me/patient-invitations/ten_1/pat_1/decline',
      );
    });

    test('errors surface as AuthApiException', () async {
      final adapter = ScriptedAdapter(
        (_) => json(403, {
          'error': {'code': 'forbidden', 'message': 'no'},
        }),
      );
      final api = build(adapter, FakeAuthRepository(initial: testUser));
      await expectLater(
        api.pendingAccess(forPatient: false),
        throwsA(isA<AuthApiException>()),
      );
    });
  });

  group('activation link (ADR 117)', () {
    test('is public: no bearer token, even when signed in', () async {
      final adapter = ScriptedAdapter(
        (_) => json(200, {
          'data': {
            'next': 'set_password',
            'email': 'a@b.test',
            'kind': 'staff',
          },
        }),
      );
      final api = build(adapter, FakeAuthRepository(initial: testUser));
      final info = await api.activationInfo('ecinv_t');
      expect(info.canSetPassword, isTrue);
      final req = adapter.requests.single;
      expect(req.headers.containsKey('authorization'), isFalse);
      expect(req.path, '/account-activation');
      expect(req.queryParameters, {'token': 'ecinv_t'});
    });

    test('maps the server answers to activation errors', () async {
      for (final (status, error) in [
        (400, ActivationError.invalidLink),
        (409, ActivationError.passwordAlreadySet),
        (422, ActivationError.weakPassword),
        (429, ActivationError.tooManyAttempts),
      ]) {
        final api = build(
          ScriptedAdapter(
            (_) => json(status, {
              'error': {'code': 'x'},
            }),
          ),
          FakeAuthRepository(),
        );
        await expectLater(
          api.setFirstPassword('t', 'p'),
          throwsA(
            isA<ActivationException>().having((e) => e.error, 'error', error),
          ),
        );
      }
    });
  });
}
