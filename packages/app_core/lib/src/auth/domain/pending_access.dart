/// Access a clinic has offered to an e-mail that already had an EazyClinic
/// login (ADR 117). The owner of that login decides: nothing is shared and
/// no role starts until they accept.
class PendingAccessInvite {
  const PendingAccessInvite({
    required this.tenantId,
    required this.id,
    required this.forPatient,
    this.clinicName,
    this.role,
    this.expiresAt,
  });

  /// Parses one entry of `GET /me/invitations` (staff and doctors) or
  /// `GET /me/patient-invitations` ([forPatient]). Entries without the ids
  /// needed to answer them are dropped (null).
  static PendingAccessInvite? tryParse(
    Object? json, {
    required bool forPatient,
  }) {
    if (json is! Map) return null;
    final tenantId = json['tenantId'];
    final id = forPatient ? json['patientId'] : json['invitationId'];
    if (tenantId is! String || id is! String) return null;
    final clinicName = json['clinicName'];
    final role = json['role'];
    final expiresAt = json['expiresAt'];
    return PendingAccessInvite(
      tenantId: tenantId,
      id: id,
      forPatient: forPatient,
      clinicName: clinicName is String ? clinicName : null,
      role: role is String ? role : null,
      expiresAt: expiresAt is String ? DateTime.tryParse(expiresAt) : null,
    );
  }

  final String tenantId;

  /// The invitation id (staff and doctors) or the clinic's patient id.
  final String id;
  final bool forPatient;
  final String? clinicName;

  /// Clinic role wire name (staff and doctors only).
  final String? role;
  final DateTime? expiresAt;
}

/// The signed-in user's own pending clinic access. Every call is bound to
/// the caller's login on the server; nothing here is trusted for access.
abstract interface class PendingAccessApi {
  Future<List<PendingAccessInvite>> pendingAccess({required bool forPatient});

  Future<void> acceptAccess(PendingAccessInvite invite);

  Future<void> declineAccess(PendingAccessInvite invite);
}

/// Used when the configured [AuthApi] has no backend (tests, previews).
class NoPendingAccessApi implements PendingAccessApi {
  const NoPendingAccessApi();

  @override
  Future<List<PendingAccessInvite>> pendingAccess({
    required bool forPatient,
  }) async => const [];

  @override
  Future<void> acceptAccess(PendingAccessInvite invite) async {}

  @override
  Future<void> declineAccess(PendingAccessInvite invite) async {}
}
