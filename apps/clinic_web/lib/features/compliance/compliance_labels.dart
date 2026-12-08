import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';

/// Plain-language labels for compliance statuses. The wording never says a
/// clinic "is compliant": it describes where the evidence stands.
String complianceStatusLabel(AppLocalizations t, Object? s) => switch ('$s') {
  'not_assessed' => t.statusNotAssessed,
  'pending_evidence' => t.complianceStatusEvidenceNeeded,
  'under_review' => t.statusUnderReview,
  'approved' => t.complianceStatusEvidenceApproved,
  'rejected' => t.statusRejected,
  'expired' => t.statusExpired,
  'not_applicable' => t.statusNotApplicable,
  _ => '$s',
};

EcStatusTone complianceStatusTone(Object? s) => switch ('$s') {
  'approved' => EcStatusTone.success,
  'under_review' => EcStatusTone.info,
  'pending_evidence' => EcStatusTone.warning,
  'rejected' || 'expired' => EcStatusTone.error,
  _ => EcStatusTone.neutral,
};

String readinessLabel(AppLocalizations t, Object? r) => switch ('$r') {
  'applicability_unconfirmed' => t.complianceReadinessUnconfirmed,
  'awaiting_legal_validation' => t.complianceReadinessAwaitingLegal,
  'incomplete' => t.complianceReadinessIncomplete,
  'all_required_evidence_approved' => t.complianceReadinessAllApproved,
  'country_not_assigned' => t.complianceReadinessNoCountry,
  _ => '$r',
};

EcStatusTone readinessTone(Object? r) => switch ('$r') {
  'all_required_evidence_approved' => EcStatusTone.success,
  'incomplete' => EcStatusTone.warning,
  _ => EcStatusTone.info,
};

String validityLabel(AppLocalizations t, Object? v) => switch ('$v') {
  'valid' => t.complianceValid,
  'expiring' => t.complianceExpiringSoon,
  'expired' => t.statusExpired,
  'noExpiry' => t.complianceNoEndDate,
  _ => '$v',
};

EcStatusTone validityTone(Object? v) => switch ('$v') {
  'valid' => EcStatusTone.success,
  'expiring' => EcStatusTone.warning,
  'expired' => EcStatusTone.error,
  _ => EcStatusTone.neutral,
};

String humanizeKey(Object? v) {
  final s = '${v ?? ''}'.replaceAll(RegExp(r'[_.-]'), ' ').trim();
  return s.isEmpty ? '—' : s[0].toUpperCase() + s.substring(1);
}

/// Evidence and credential kinds, requirement subjects and categories (wire
/// values from the compliance registers). Unknown values read as words.
String complianceTermLabel(AppLocalizations t, Object? v) => switch ('$v') {
  'license' => t.complianceKindLicense,
  'registration' => t.complianceKindRegistration,
  'certificate' => t.complianceKindCertificate,
  'policy' => t.complianceKindPolicy,
  'assessment' => t.complianceKindAssessment,
  'agreement' => t.complianceKindAgreement,
  'other' => t.complianceKindOther,
  'facility_license' => t.complianceKindFacilityLicense,
  'facility_registration' => t.complianceKindFacilityRegistration,
  'practitioner_registration' => t.complianceKindPractitionerRegistration,
  'practitioner_license' => t.complianceKindPractitionerLicense,
  'facility' => t.complianceSubjectFacility,
  'practitioner' => t.complianceSubjectPractitioner,
  'platform' => t.complianceSubjectPlatform,
  'statutory' => t.complianceCategoryStatutory,
  'contractual' => t.complianceCategoryContractual,
  'platform_control' => t.complianceCategoryPlatformControl,
  'optional_integration' => t.complianceCategoryOptionalIntegration,
  _ => humanizeKey(v),
};

String verificationLabel(AppLocalizations t, Object? v) => switch ('$v') {
  'verified' => t.complianceVerifiedByReviewer,
  'rejected' => t.complianceRejectedByReviewer,
  _ => t.complianceNotVerified,
};

EcStatusTone verificationTone(Object? v) => switch ('$v') {
  'verified' => EcStatusTone.success,
  'rejected' => EcStatusTone.error,
  _ => EcStatusTone.neutral,
};
