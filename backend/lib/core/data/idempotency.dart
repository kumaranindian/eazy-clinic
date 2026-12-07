import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../errors/api_exception.dart';
import 'document_store.dart';

/// `Idempotency-Key` handling for create requests (patients, branches,
/// plans, subscriptions).
///
/// The client generates one key per form submission and sends it again when
/// it retries (after a timeout or a dropped connection). The first request
/// that succeeds records the key **in the same commit** as the record it
/// created, so a retry, even one racing the original, returns that record
/// instead of creating a second one or consuming another number (MRN).
///
/// A key is scoped to the caller and the operation, and bound to the request
/// body: reusing it for a different body is a 409. A failed request records
/// nothing, so the same key can be sent again after fixing the input.
///
/// The header is optional on these endpoints (older clients keep working);
/// money-moving endpoints keep their own mandatory keys (billing).
class IdempotencyKey {
  IdempotencyKey._(this.path, this.fingerprint);

  /// Document that records the key (`.../request_idempotency/{hash}`).
  final String path;

  /// Hash of the canonical request body.
  final String fingerprint;

  static final RegExp _pattern = RegExp(r'^[A-Za-z0-9_\-]{8,64}$');

  /// The key of a request, or null when the client sent none. [collection]
  /// is the tenant's (`tenants/{id}/request_idempotency`) or the platform's
  /// (`platform_request_idempotency`) collection. An invalid header is a 400.
  static IdempotencyKey? from(
    String? header, {
    required String collection,
    required String uid,
    required String operation,
    required Map<String, Object?> body,
  }) {
    if (header == null) return null;
    if (!_pattern.hasMatch(header)) {
      throw const ApiException.badRequest(
        'Idempotency-Key must be 8-64 letters, digits, - or _.',
      );
    }
    return IdempotencyKey._(
      '$collection/${_hash('$uid:$operation:$header')}',
      _hash(jsonEncode(_canon(body))),
    );
  }

  /// Id of the record an earlier request with this key created, or null.
  Future<String?> priorId(DocumentStore store) async =>
      _check(await store.get(path));

  /// As [priorId], inside a transaction (settles concurrent retries).
  Future<String?> priorIdIn(TxContext tx) async => _check(await tx.get(path));

  /// Write that records the key; commit it with the created record.
  CreateOp record(String resourceType, String resourceId, DateTime now) =>
      CreateOp(path, {
        'fingerprint': fingerprint,
        'resourceType': resourceType,
        'resourceId': resourceId,
        'createdAt': now,
        // Firestore TTL can remove keys after this time (see DATABASE_SCHEMA).
        'expiresAt': now.add(const Duration(days: 7)),
      });

  String? _check(DocData? prior) {
    if (prior == null) return null;
    if (prior['fingerprint'] != fingerprint) {
      throw const ApiException.conflict(
        'This Idempotency-Key was already used for a different request.',
      );
    }
    return '${prior['resourceId']}';
  }

  static Object? _canon(Object? v) {
    if (v is Map) {
      final keys = v.keys.map((e) => '$e').toList()..sort();
      return {for (final k in keys) k: _canon(v[k])};
    }
    if (v is List) return v.map(_canon).toList();
    return v;
  }

  static String _hash(String s) => sha256.convert(utf8.encode(s)).toString();
}
