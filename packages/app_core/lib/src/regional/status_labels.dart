import '../../l10n/generated/app_localizations.dart';

/// Localized label for a status value from the API (`checked_in`,
/// `partially_paid` ...). Unknown values fall back to a readable form of the
/// wire value (never the raw key with underscores). The wire value itself is
/// never changed: filters and requests keep sending it as is.
String statusLabel(AppLocalizations t, Object? wire) {
  final value = '${wire ?? ''}';
  return switch (value) {
    'booked' => t.statusBooked,
    'confirmed' => t.statusConfirmed,
    'checked_in' => t.statusCheckedIn,
    'in_consultation' => t.statusInConsultation,
    'completed' => t.statusCompleted,
    'cancelled' || 'canceled' => t.statusCancelled,
    'no_show' => t.statusNoShow,
    'draft' => t.statusDraft,
    'finalized' => t.statusFinalized,
    'paid' => t.statusPaid,
    'partially_paid' => t.statusPartiallyPaid,
    'outstanding' => t.statusOutstanding,
    'refunded' => t.statusRefunded,
    'pending' => t.statusPending,
    'rescheduled' => t.statusRescheduled,
    'in_progress' => t.statusInProgress,
    'waiting' => t.statusWaiting,
    'called' => t.statusCalled,
    'skipped' => t.statusSkipped,
    'active' => t.statusActive,
    'inactive' => t.statusInactive,
    'suspended' => t.statusSuspended,
    'deactivated' => t.statusDeactivated,
    'invited' => t.statusInvited,
    'accepted' => t.statusAccepted,
    'revoked' => t.statusRevoked,
    'expired' => t.statusExpired,
    'verified' => t.statusVerified,
    'unverified' => t.statusUnverified,
    'verification_pending' => t.statusVerificationPending,
    'under_review' => t.statusUnderReview,
    'approved' => t.statusApproved,
    'rejected' => t.statusRejected,
    'submitted' => t.statusSubmitted,
    'additional_information_required' => t.statusAdditionalInformationRequired,
    'withdrawn' => t.statusWithdrawn,
    'provisioning' => t.statusProvisioning,
    'trial' => t.statusTrial,
    'past_due' => t.statusPastDue,
    'closed' => t.statusClosed,
    'archived' => t.statusArchived,
    'merged' => t.statusMerged,
    'published' => t.statusPublished,
    'failed' => t.statusFailed,
    'permanently_failed' => t.statusPermanentlyFailed,
    'processing' => t.statusProcessing,
    'queued' => t.statusQueued,
    'sent' => t.statusSent,
    'delivered' => t.statusDelivered,
    'retry_scheduled' => t.statusRetryScheduled,
    'configuration_required' => t.statusConfigurationRequired,
    'intent' => t.statusIntent,
    'authorized' => t.statusAuthorized,
    'captured' => t.statusCaptured,
    'partially_refunded' => t.statusPartiallyRefunded,
    'disputed' => t.statusDisputed,
    'overdue' => t.statusOverdue,
    'requested' => t.statusRequested,
    'sample_pending' => t.statusSamplePending,
    'sample_collected' => t.statusSampleCollected,
    'recollection_required' => t.statusRecollectionRequired,
    'result_entered' => t.statusResultEntered,
    'open' => t.statusOpen,
    'resolved' => t.statusResolved,
    'not_assessed' => t.statusNotAssessed,
    'pending_evidence' => t.statusPendingEvidence,
    'not_applicable' => t.statusNotApplicable,
    'monthly' => t.statusMonthly,
    'yearly' => t.statusYearly,
    'ready' => t.statusReady,
    'scheduled' => t.statusScheduled,
    'amended' => t.statusAmended,
    'superseded' => t.statusSuperseded,
    'disabled' => t.statusDisabled,
    'removed' => t.statusRemoved,
    'voided' => t.statusVoided,
    'linked' => t.statusLinked,
    'unlinked' => t.statusUnlinked,
    'granted' => t.statusGranted,
    'collected' => t.statusCollected,
    'received' => t.statusReceived,
    'issued' => t.statusIssued,
    'full' => t.statusFull,
    'read_only' => t.statusReadOnly,
    'blocked' => t.statusBlocked,
    _ => _humanize(value),
  };
}

/// Localized name of a clinic or platform role (`clinic_owner` → "Clinic
/// owner"). Unknown roles (custom roles) fall back to a readable form.
String memberRoleLabel(AppLocalizations t, Object? wire) {
  final value = '${wire ?? ''}';
  return switch (value) {
    'super_admin' => t.roleSuperAdmin,
    'platform_support_admin' => t.rolePlatformSupportAdmin,
    'clinic_owner' => t.roleClinicOwner,
    'clinic_admin' => t.roleClinicAdmin,
    'doctor' => t.roleDoctor,
    'receptionist' => t.roleReceptionist,
    'nurse' => t.roleNurse,
    'accountant' => t.roleAccountant,
    'lab_technician' => t.roleLabTechnician,
    'pharmacist' => t.rolePharmacist,
    _ => _humanize(value),
  };
}

/// Localized sex/gender value (`male`, `female`, `other`, `unknown`).
String sexLabel(AppLocalizations t, Object? wire) {
  final value = '${wire ?? ''}'.toLowerCase();
  return switch (value) {
    'male' || 'm' => t.sexMale,
    'female' || 'f' => t.sexFemale,
    'other' => t.sexOther,
    'unknown' || '' => t.sexUnknown,
    _ => _humanize(value),
  };
}

String _humanize(String v) {
  final s = v.replaceAll(RegExp(r'[_.]'), ' ').trim();
  return s.isEmpty ? '—' : s[0].toUpperCase() + s.substring(1);
}
