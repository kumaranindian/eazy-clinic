import 'dart:convert';

import 'package:backend/core/data/document_store.dart';
import 'package:backend/core/data/firestore_document_store.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

/// Google's front end can reject a request with an HTML 400 before it reaches
/// Firestore. Observed live against the dev project; the store retries once.
void main() {
  http.Response frontEnd400() => http.Response(
    '<!DOCTYPE html><title>Error 400 (Bad Request)</title>',
    400,
    headers: {'content-type': 'text/html; charset=UTF-8'},
  );

  http.Response doc() => http.Response(
    jsonEncode({
      'name': 'projects/p/databases/(default)/documents/things/a',
      'fields': {
        'name': {'stringValue': 'A'},
      },
    }),
    200,
    headers: {'content-type': 'application/json'},
  );

  FirestoreDocumentStore storeWith(List<http.Response> replies, List<int> n) {
    var i = 0;
    return FirestoreDocumentStore(
      projectId: 'p',
      client: MockClient((_) async {
        n[0]++;
        return replies[i++];
      }),
    );
  }

  test('a front-end HTML 400 is retried once and the read succeeds', () async {
    final calls = [0];
    final store = storeWith([frontEnd400(), doc()], calls);
    expect(await store.get('things/a'), {'name': 'A'});
    expect(calls[0], 2);
  });

  test('a write rejected by the front end is retried once', () async {
    final calls = [0];
    final store = storeWith([
      frontEnd400(),
      http.Response('{}', 200, headers: {'content-type': 'application/json'}),
    ], calls);
    await store.commit([
      const UpdateOp('things/a', {'name': 'B'}),
    ]);
    expect(calls[0], 2);
  });

  test('a second front-end rejection fails without leaking the body', () async {
    final calls = [0];
    final store = storeWith([frontEnd400(), frontEnd400()], calls);
    await expectLater(
      store.get('things/a'),
      throwsA(
        isA<StoreException>()
            .having((e) => e.message, 'message', contains('text/html'))
            .having((e) => e.message, 'message', isNot(contains('<title>'))),
      ),
    );
    expect(calls[0], 2);
  });

  test(
    'a query error (JSON array) names the missing index, nothing else',
    () async {
      final calls = [0];
      final store = storeWith([
        http.Response(
          jsonEncode([
            {
              'error': {
                'code': 400,
                'status': 'FAILED_PRECONDITION',
                'message':
                    'The query requires an index. You can create it here: '
                    'https://console.firebase.google.com/v1/r/project/p/firestore/indexes?create_composite=abc',
              },
            },
          ]),
          400,
          headers: {'content-type': 'application/json; charset=UTF-8'},
        ),
      ], calls);
      await expectLater(
        store.query(const DocQuery('things')),
        throwsA(
          isA<StoreException>().having(
            (e) => e.message,
            'message',
            allOf(
              contains('FAILED_PRECONDITION'),
              contains('missing index: https://console.firebase.google.com/'),
              isNot(contains('The query requires')),
            ),
          ),
        ),
      );
      expect(calls[0], 1, reason: 'Firestore errors are not retried');
    },
  );

  test('other Firestore messages are never copied into the error', () async {
    final store = storeWith(
      [
        http.Response(
          jsonEncode([
            {
              'error': {
                'status': 'INVALID_ARGUMENT',
                'message': 'value "Ravi Kumar" is invalid',
              },
            },
          ]),
          400,
          headers: {'content-type': 'application/json'},
        ),
      ],
      [0],
    );
    await expectLater(
      store.query(const DocQuery('things')),
      throwsA(
        isA<StoreException>()
            .having((e) => e.message, 'message', contains('INVALID_ARGUMENT'))
            .having((e) => e.message, 'message', isNot(contains('Ravi'))),
      ),
    );
  });

  test('a Firestore JSON 400 is not retried', () async {
    final calls = [0];
    final store = storeWith([
      http.Response(
        jsonEncode({
          'error': {'status': 'FAILED_PRECONDITION'},
        }),
        400,
        headers: {'content-type': 'application/json'},
      ),
    ], calls);
    await expectLater(
      store.get('things/a'),
      throwsA(
        isA<StoreException>().having(
          (e) => e.message,
          'message',
          contains('FAILED_PRECONDITION'),
        ),
      ),
    );
    expect(calls[0], 1);
  });
}
