// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'EazyClinic';

  @override
  String get retry => 'Try again';

  @override
  String get loading => 'Loading…';

  @override
  String get signOut => 'Sign out';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get language => 'Language';

  @override
  String get country => 'Country';

  @override
  String get selectCountry => 'Select your country';

  @override
  String get welcome => 'Welcome';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get languageSystem => 'Device language';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get searchHint => 'Search';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get errorStateTitle => 'Something went wrong';

  @override
  String get errorStateMessage => 'Please check your connection and try again.';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get createYourAccount => 'Create your account';

  @override
  String get newToApp => 'New to EazyClinic?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetYourPassword => 'Reset your password';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get fullName => 'Full name';

  @override
  String get acceptTerms =>
      'I accept the Terms of Service and acknowledge the Privacy Policy.';

  @override
  String get mustAcceptTerms => 'You must accept the terms to continue.';

  @override
  String get checkingSession => 'Checking your session…';

  @override
  String get offlineTitle => 'You appear to be offline';

  @override
  String get cannotSignInTitle => 'Cannot sign you in';

  @override
  String get offlineMessage => 'Check your internet connection and try again.';

  @override
  String get sessionVerifyFailed =>
      'We could not verify your session. Please try again.';

  @override
  String get accountSuspendedTitle => 'Account suspended';

  @override
  String get accountSuspendedMessage =>
      'This account has been suspended. Please contact EazyClinic support or your clinic administrator.';

  @override
  String get accountDisabledTitle => 'Account disabled';

  @override
  String get accountDisabledMessage =>
      'This account has been disabled. Please contact EazyClinic support.';

  @override
  String get accessUnavailableTitle => 'Access not available';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get verificationSentGeneric => 'We sent you a verification link.';

  @override
  String verificationSentTo(String email) {
    return 'We sent a verification link to $email.';
  }

  @override
  String get verifyEmailInstructions =>
      'Open the link in that email, then come back and continue. You will get access once your email is verified.';

  @override
  String get resendVerification => 'Resend verification email';

  @override
  String get verificationResent => 'Verification email sent.';

  @override
  String get emailNotVerifiedYet =>
      'Your email isn\'t verified yet. Please open the link we sent, then try again.';

  @override
  String verificationEmailSentTo(String email) {
    return 'Verification email sent to $email.';
  }

  @override
  String resendVerificationIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get checkYourEmailTitle => 'Check your email';

  @override
  String get resetLinkInfo =>
      'If an account exists for this email, a password reset link has been sent. Check your inbox and spam folder. The link expires after a short time.';

  @override
  String get verifiedMyEmail => 'I\'ve verified my email';

  @override
  String get useDifferentEmail => 'Use a different email';

  @override
  String validationRequired(String field) {
    return '$field is required.';
  }

  @override
  String get validationEmail => 'Enter a valid email address.';

  @override
  String get validationPhone => 'Enter a valid phone number.';

  @override
  String get validationPasswordLength =>
      'Password must be at least 8 characters.';

  @override
  String get validationPasswordMix =>
      'Password must contain letters and numbers.';

  @override
  String validationTooShort(String field, int min) {
    return '$field must be at least $min characters.';
  }

  @override
  String validationTooLong(String field, int max) {
    return '$field must be at most $max characters.';
  }

  @override
  String get passwordRequired => 'Password is required.';

  @override
  String get confirmPasswordPrompt => 'Please confirm your password.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorNetwork =>
      'Cannot reach the server. Check your connection and try again.';

  @override
  String get authInvalidCredentials =>
      'The email or password is incorrect. Please try again.';

  @override
  String get authAccountDisabled =>
      'This account has been disabled. Please contact support.';

  @override
  String get authEmailInUse =>
      'An account with this email may already exist. Try signing in or resetting your password.';

  @override
  String get authWeakPassword =>
      'Please choose a stronger password (8+ characters with letters and numbers).';

  @override
  String get authInvalidEmail => 'Please enter a valid email address.';

  @override
  String get authTooManyRequests =>
      'Too many attempts. Please wait a few minutes and try again.';

  @override
  String get authRequiresRecentLogin =>
      'For your security, please sign in again to continue.';

  @override
  String get navHome => 'Home';

  @override
  String get navAppointments => 'Appointments';

  @override
  String get navPatients => 'Patients';

  @override
  String get navBilling => 'Billing';

  @override
  String get navReports => 'Reports';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSettings => 'Settings';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navToday => 'Today';

  @override
  String get navQueue => 'Queue';

  @override
  String get navFollowups => 'Follow-ups';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get navAccount => 'Account';

  @override
  String get navRecords => 'Records';

  @override
  String get navClinics => 'Clinics';

  @override
  String get navOverview => 'Overview';

  @override
  String get navBranches => 'Branches';

  @override
  String get navLaboratory => 'Laboratory';

  @override
  String get bookAppointment => 'Book appointment';

  @override
  String get myAppointments => 'My appointments';

  @override
  String get prescriptions => 'Prescriptions';

  @override
  String get labReports => 'Lab reports';

  @override
  String get upcomingAppointment => 'Upcoming appointment';

  @override
  String get noAppointments => 'No appointments yet';

  @override
  String get statusBooked => 'Booked';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusCheckedIn => 'Checked in';

  @override
  String get statusInConsultation => 'In consultation';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusNoShow => 'No show';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusFinalized => 'Finalized';

  @override
  String get statusPaid => 'Paid';

  @override
  String get statusPartiallyPaid => 'Partially paid';

  @override
  String get statusOutstanding => 'Outstanding';

  @override
  String get statusRefunded => 'Refunded';

  @override
  String appointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments',
      one: '1 appointment',
      zero: 'No appointments',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String get statusPending => 'Pending';

  @override
  String get statusRescheduled => 'Rescheduled';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusWaiting => 'Waiting';

  @override
  String get statusCalled => 'Called';

  @override
  String get statusSkipped => 'Skipped';

  @override
  String get statusActive => 'Active';

  @override
  String get statusInactive => 'Inactive';

  @override
  String get statusSuspended => 'Suspended';

  @override
  String get statusDeactivated => 'Deactivated';

  @override
  String get statusInvited => 'Invited';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRevoked => 'Revoked';

  @override
  String get statusExpired => 'Expired';

  @override
  String get statusVerified => 'Verified';

  @override
  String get statusUnverified => 'Unverified';

  @override
  String get statusVerificationPending => 'Verification pending';

  @override
  String get statusUnderReview => 'Under review';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusSubmitted => 'Submitted';

  @override
  String get statusAdditionalInformationRequired =>
      'Additional information required';

  @override
  String get statusWithdrawn => 'Withdrawn';

  @override
  String get statusProvisioning => 'Provisioning';

  @override
  String get statusTrial => 'Trial';

  @override
  String get statusPastDue => 'Past due';

  @override
  String get statusClosed => 'Closed';

  @override
  String get statusArchived => 'Archived';

  @override
  String get statusMerged => 'Merged';

  @override
  String get statusPublished => 'Published';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusPermanentlyFailed => 'Permanently failed';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get statusQueued => 'Queued';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusRetryScheduled => 'Retry scheduled';

  @override
  String get statusConfigurationRequired => 'Configuration required';

  @override
  String get statusIntent => 'Intent';

  @override
  String get statusAuthorized => 'Authorized';

  @override
  String get statusCaptured => 'Captured';

  @override
  String get statusPartiallyRefunded => 'Partially refunded';

  @override
  String get statusDisputed => 'Disputed';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get statusRequested => 'Requested';

  @override
  String get statusSamplePending => 'Sample pending';

  @override
  String get statusSampleCollected => 'Sample collected';

  @override
  String get statusRecollectionRequired => 'Recollection required';

  @override
  String get statusResultEntered => 'Result entered';

  @override
  String get statusOpen => 'Open';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get statusNotAssessed => 'Not assessed';

  @override
  String get statusPendingEvidence => 'Pending evidence';

  @override
  String get statusNotApplicable => 'Not applicable';

  @override
  String get statusMonthly => 'Monthly';

  @override
  String get statusYearly => 'Yearly';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusScheduled => 'Scheduled';

  @override
  String get statusAmended => 'Amended';

  @override
  String get statusSuperseded => 'Superseded';

  @override
  String get statusDisabled => 'Disabled';

  @override
  String get statusRemoved => 'Removed';

  @override
  String get statusVoided => 'Voided';

  @override
  String get statusLinked => 'Linked';

  @override
  String get statusUnlinked => 'Unlinked';

  @override
  String get statusGranted => 'Granted';

  @override
  String get statusCollected => 'Collected';

  @override
  String get statusReceived => 'Received';

  @override
  String get statusIssued => 'Issued';

  @override
  String get roleSuperAdmin => 'Super admin';

  @override
  String get rolePlatformSupportAdmin => 'Support admin';

  @override
  String get roleClinicOwner => 'Clinic owner';

  @override
  String get roleClinicAdmin => 'Clinic admin';

  @override
  String get roleDoctor => 'Doctor';

  @override
  String get roleReceptionist => 'Receptionist';

  @override
  String get roleNurse => 'Nurse';

  @override
  String get roleAccountant => 'Accountant';

  @override
  String get roleLabTechnician => 'Lab technician';

  @override
  String get rolePharmacist => 'Pharmacist';

  @override
  String get sexMale => 'Male';

  @override
  String get sexFemale => 'Female';

  @override
  String get sexOther => 'Other';

  @override
  String get sexUnknown => 'Not stated';

  @override
  String ageSex(int age, String sex) {
    return '$age y · $sex';
  }

  @override
  String ageYears(int age) {
    return '$age y';
  }

  @override
  String get navLabOrders => 'Lab orders';

  @override
  String get navLabTests => 'Lab tests';

  @override
  String get navExternalLabs => 'External labs';

  @override
  String get navInvoices => 'Invoices';

  @override
  String get navPayments => 'Payments';

  @override
  String get navRefunds => 'Refunds';

  @override
  String get navExpenses => 'Expenses';

  @override
  String get navFinance => 'Finance';

  @override
  String get navFinanceReports => 'Finance reports';

  @override
  String get navDoctors => 'Doctors';

  @override
  String get navStaff => 'Staff';

  @override
  String get navInvitations => 'Invitations';

  @override
  String get navAvailability => 'Availability';

  @override
  String get navAppointmentTypes => 'Appointment types';

  @override
  String get navServicesCharges => 'Services & charges';

  @override
  String get navClinicSettings => 'Clinic settings';

  @override
  String get navRolesAccess => 'Roles & access';

  @override
  String get navCompliance => 'Compliance';

  @override
  String get navNotificationAdmin => 'Notification admin';

  @override
  String get navSectionFrontDesk => 'Front desk';

  @override
  String get navSectionLaboratory => 'Laboratory';

  @override
  String get navSectionBillingFinance => 'Billing & finance';

  @override
  String get navSectionInsights => 'Insights';

  @override
  String get navSectionPracticeSetup => 'Practice setup';

  @override
  String get navSectionAdministration => 'Administration';

  @override
  String get crumbNew => 'New';

  @override
  String get crumbEdit => 'Edit';

  @override
  String get crumbImport => 'Import';

  @override
  String get crumbDetails => 'Details';

  @override
  String get crumbDoctorQueue => 'Doctor queue';

  @override
  String get breadcrumbLabel => 'Breadcrumb';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionClose => 'Close';

  @override
  String get actionCreate => 'Create';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionRemove => 'Remove';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionNext => 'Next';

  @override
  String get actionPrevious => 'Previous';

  @override
  String get actionToday => 'Today';

  @override
  String get actionRefresh => 'Refresh';

  @override
  String get actionClearFilters => 'Clear filters';

  @override
  String get actionShowAll => 'Show all';

  @override
  String get actionView => 'View';

  @override
  String get actionOpen => 'Open';

  @override
  String get actionDownload => 'Download';

  @override
  String get actionUpload => 'Upload';

  @override
  String get actionExport => 'Export';

  @override
  String get actionImportCsv => 'Import CSV';

  @override
  String get actionSubmit => 'Submit';

  @override
  String get actionApply => 'Apply';

  @override
  String get actionDone => 'Done';

  @override
  String get actionYes => 'Yes';

  @override
  String get actionNo => 'No';

  @override
  String get actionActivate => 'Activate';

  @override
  String get actionDeactivate => 'Deactivate';

  @override
  String get actionSaveChanges => 'Save changes';

  @override
  String get filterAllStatuses => 'All statuses';

  @override
  String get filterAllBranches => 'All branches';

  @override
  String get filterAllDoctors => 'All doctors';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldBranch => 'Branch';

  @override
  String get fieldDoctor => 'Doctor';

  @override
  String get fieldPatient => 'Patient';

  @override
  String get fieldDate => 'Date';

  @override
  String get fieldTime => 'Time';

  @override
  String get fieldType => 'Type';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldReason => 'Reason';

  @override
  String get fieldAmount => 'Amount';

  @override
  String get fieldDescription => 'Description';

  @override
  String fieldOptional(String label) {
    return '$label (optional)';
  }

  @override
  String validationRequiredField(String label) {
    return '$label is required.';
  }

  @override
  String get emptyNothingHere => 'Nothing here yet';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      zero: 'No unread',
    );
    return '$_temp0';
  }

  @override
  String get rowsPerPage => 'Rows per page';

  @override
  String pageOf(int page, int pages) {
    return 'Page $page of $pages';
  }

  @override
  String footerCopyright(String year, String company) {
    return '© $year $company. All rights reserved.';
  }

  @override
  String footerTagline(String brand) {
    return '$brand · You Care. We Manage.';
  }

  @override
  String get noValue => '—';

  @override
  String get shellLoadingClinic => 'Loading your clinic…';

  @override
  String get shellNoAccessTitle => 'No access';

  @override
  String get shellNoAccessMessage => 'Your role has no sections yet.';

  @override
  String get shellReadOnlyBanner =>
      'Your subscription payment is overdue. You can view information but cannot make changes until it is renewed.';

  @override
  String get shellWritesDisabledBanner =>
      'Changes are currently disabled for this clinic.';

  @override
  String get shellClinicWorkspace => 'Clinic workspace';

  @override
  String get shellAccount => 'Account';

  @override
  String get shellClinicProfile => 'Clinic profile';

  @override
  String get navApplications => 'Applications';

  @override
  String get navTenants => 'Tenants';

  @override
  String get navPlans => 'Plans';

  @override
  String get navSubscriptions => 'Subscriptions';

  @override
  String get navCountries => 'Countries';

  @override
  String get navAdministrators => 'Administrators';

  @override
  String get navAuditLog => 'Audit log';

  @override
  String get platformAdminTitle => 'Platform admin';

  @override
  String get platformNoRole => 'No role';

  @override
  String get platformNoAccessMessage => 'Your platform role has no sections.';

  @override
  String get platformSupportAdminLong => 'Platform support admin';

  @override
  String get platformOverviewTitle => 'Platform overview';

  @override
  String platformOverviewSubtitle(String time) {
    return 'Counts are read from live data. Updated $time.';
  }

  @override
  String get platformStatsClinics => 'Clinics';

  @override
  String get platformStatRegisteredClinics => 'Registered clinics';

  @override
  String get platformStatActiveClinics => 'Active clinics';

  @override
  String get platformStatsApplications => 'Applications';

  @override
  String get platformStatPendingReview => 'Pending review';

  @override
  String get platformStatInfoRequested => 'Info requested';

  @override
  String get platformStatsSubscriptions => 'Subscriptions';

  @override
  String get platformStatTrials => 'Trials';

  @override
  String get platformPlanDistribution => 'Subscription plan distribution';

  @override
  String get platformNoPlansYet => 'No plans yet.';

  @override
  String platformSubscriptionsCount(String count) {
    return '$count subscriptions';
  }

  @override
  String get platformMrrTitle => 'Monthly recurring revenue';

  @override
  String get platformMrrUnavailable =>
      'Not available yet: online billing is not enabled, so there is no reliable revenue data.';

  @override
  String get platformRecentApplications => 'Recent clinic applications';

  @override
  String get platformViewAll => 'View all';

  @override
  String get platformNoApplicationsYet => 'No applications yet.';

  @override
  String get platformRecentlyApproved => 'Recently approved clinics';

  @override
  String get platformNoApprovedYet => 'No approved clinics yet.';

  @override
  String get platformRecentActivity => 'Recent platform activity';

  @override
  String get platformNoActivityYet => 'No activity yet.';

  @override
  String get platformActorSystem => 'system';

  @override
  String get adminsTitle => 'Platform administrators';

  @override
  String adminsSubtitle(String brand) {
    return 'People who can run the $brand platform. Support admins can read; super admins can change things.';
  }

  @override
  String get adminsAdd => 'Add administrator';

  @override
  String get adminsAddTitle => 'Add a platform administrator';

  @override
  String get adminsGrantRole => 'Grant role';

  @override
  String get adminsAddNote =>
      'The person must already have signed up and verified their e-mail address.';

  @override
  String get fieldEmailAddress => 'E-mail address';

  @override
  String get fieldRole => 'Role';

  @override
  String get adminsRoleGranted => 'Role granted';

  @override
  String adminsRemoveTitle(String name) {
    return 'Remove $name as administrator';
  }

  @override
  String get adminsRemoveRole => 'Remove role';

  @override
  String get adminsRemoveNote =>
      'They keep their account but lose all platform access at once.';

  @override
  String get adminsRoleRemoved => 'Role removed';

  @override
  String get applicationsTitle => 'Clinic applications';

  @override
  String applicationsSubtitle(String brand) {
    return 'Review clinics that want to join $brand.';
  }

  @override
  String get applicationsSearchHint => 'Search clinic name or application ID';

  @override
  String get applicationsEmptyTitle => 'No applications found';

  @override
  String get applicationsEmptyMessage =>
      'Applications appear here when a clinic submits its registration.';

  @override
  String applicationHeaderSubtitle(String id, String date) {
    return 'Application $id · submitted $date';
  }

  @override
  String get applicationStartReview => 'Start review';

  @override
  String get applicationReviewStarted => 'Review started.';

  @override
  String get applicationRequestInfo => 'Request information';

  @override
  String get applicationRequestInfoTitle => 'Request additional information';

  @override
  String get applicationRequestInfoMessage =>
      'The applicant will see this message and can respond.';

  @override
  String get applicationSendRequest => 'Send request';

  @override
  String get fieldMessage => 'Message';

  @override
  String get applicationInfoRequested => 'Information requested.';

  @override
  String get applicationReject => 'Reject';

  @override
  String get applicationRejectTitle => 'Reject application';

  @override
  String get applicationRejectMessage =>
      'The applicant will see the reason. This cannot be undone.';

  @override
  String get applicationRejected => 'Application rejected.';

  @override
  String get applicationApproveEllipsis => 'Approve…';

  @override
  String applicationInfoRequestedBanner(String message) {
    return 'Information requested: $message';
  }

  @override
  String applicationDecisionNote(String note) {
    return 'Decision note: $note';
  }

  @override
  String get applicationTenantSection => 'Tenant';

  @override
  String applicationOpenTenant(String id) {
    return 'Open tenant $id';
  }

  @override
  String get applicationClinicSection => 'Clinic';

  @override
  String get fieldRegistrationNumber => 'Registration number';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldWebsite => 'Website';

  @override
  String get fieldAddress => 'Address';

  @override
  String get fieldAddressLine1 => 'Line 1';

  @override
  String get fieldAddressLine2 => 'Line 2';

  @override
  String get fieldCity => 'City';

  @override
  String get fieldState => 'State';

  @override
  String get fieldCountry => 'Country';

  @override
  String get fieldPostalCode => 'PIN / postal code';

  @override
  String get applicationApplicantSection => 'Applicant / owner';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get fieldDesignation => 'Designation';

  @override
  String get applicationSignedInApplicant => 'Signed-in applicant';

  @override
  String get applicationExpectedUsage => 'Expected usage';

  @override
  String get applicationPatientsPerMonth => 'Patients per month';

  @override
  String get applicationPreferredPlan => 'Preferred plan';

  @override
  String get applicationStatusHistory => 'Status history';

  @override
  String get applicationInternalNotes =>
      'Internal notes (not visible to the applicant)';

  @override
  String get applicationAddNoteTitle => 'Add internal note';

  @override
  String get applicationAddNoteMessage => 'Only platform staff can see this.';

  @override
  String get applicationAddNote => 'Add note';

  @override
  String get fieldNote => 'Note';

  @override
  String get applicationNoteAdded => 'Note added.';

  @override
  String get applicationNoNotes => 'No notes.';

  @override
  String get applicationApprovedActive =>
      'Application approved. The clinic is active.';

  @override
  String get applicationApprovedProvisioningFailed =>
      'Approved, but provisioning did not finish. Open the tenant and retry provisioning.';

  @override
  String get applicationApproveTitle => 'Approve this clinic?';

  @override
  String get fieldOwner => 'Owner';

  @override
  String get fieldOwnerEmail => 'Owner email';

  @override
  String get fieldOwnerPhone => 'Owner phone';

  @override
  String get applicationRequestedPlan => 'Requested plan';

  @override
  String get valueNone => 'None';

  @override
  String get applicationApproveInfo =>
      'Approving creates a new clinic (tenant) and makes the applicant its owner. The clinic becomes active once setup completes. This is recorded in the audit log.';

  @override
  String get applicationPlansLoadFailed =>
      'Could not load plans. You can approve without a subscription.';

  @override
  String get applicationInitialPlan => 'Initial subscription plan (optional)';

  @override
  String get applicationNoSubscriptionYet => 'No subscription yet';

  @override
  String get applicationStartTrial => 'Start with a trial';

  @override
  String get fieldNoteOptional => 'Note (optional)';

  @override
  String get applicationApproveCreate => 'Approve and create clinic';

  @override
  String get validationRequiredShort => 'Required.';

  @override
  String get validationWholeNumber => 'Enter a whole number.';

  @override
  String validationWholeNumberMax(int max) {
    return 'Enter a whole number up to $max.';
  }

  @override
  String get validationEnterAmount => 'Enter an amount.';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String hoursOpens(String time) {
    return 'Opens $time';
  }

  @override
  String hoursCloses(String time) {
    return 'Closes $time';
  }

  @override
  String get hoursAddBreak => 'Add break';

  @override
  String get hoursClosed => 'Closed';

  @override
  String get hoursOvernight => 'Closes after midnight (overnight).';

  @override
  String get hoursBreak => 'Break';

  @override
  String get hoursTo => 'to';

  @override
  String get hoursRemoveBreak => 'Remove break';

  @override
  String get teamGender => 'Gender';

  @override
  String get teamGenderUndisclosed => 'Prefer not to say';

  @override
  String get teamGenderHelper =>
      'Sets the profile illustration. Other and \"Prefer not to say\" show the role emblem.';

  @override
  String get roleDescClinicOwner => 'Owns the clinic account';

  @override
  String get roleDescClinicAdmin => 'Runs the clinic, team and settings';

  @override
  String get roleDescDoctor => 'Consultations and prescriptions';

  @override
  String get roleDescReceptionist => 'Front desk, appointments and queue';

  @override
  String get roleDescNurse => 'Vitals and patient care';

  @override
  String get roleDescAccountant => 'Invoices, payments and expenses';

  @override
  String get roleDescLabTechnician => 'Lab orders and results';

  @override
  String get roleDescPharmacist => 'Medicines and dispensing';

  @override
  String get inviteCreatedTitle => 'Invitation created';

  @override
  String get inviteNotSentWarning =>
      'No email or SMS was sent: delivery is not configured. Copy this link and send it to the invitee. It is shown only once and works for one person only.';

  @override
  String inviteInvitee(String email) {
    return 'Invitee: $email';
  }

  @override
  String inviteExpires(String date) {
    return 'Expires $date';
  }

  @override
  String get inviteSameEmail =>
      'They must sign in (or register) with exactly this email address.';

  @override
  String get inviteLinkCopied => 'Link copied.';

  @override
  String get inviteCopyLink => 'Copy link';

  @override
  String get navOpenMenu => 'Open navigation menu';

  @override
  String get navExpand => 'Expand navigation';

  @override
  String get navCollapse => 'Collapse navigation';

  @override
  String get navMain => 'Main navigation';

  @override
  String brandSemanticLabel(String brand) {
    return '$brand. You Care. We Manage.';
  }

  @override
  String get dateRangeLabel => 'Date range';

  @override
  String get dateAnyTime => 'Any time';

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String get dateLast7Days => 'Last 7 days';

  @override
  String get dateLast30Days => 'Last 30 days';

  @override
  String get dateThisMonth => 'This month';

  @override
  String get dateLastMonth => 'Last month';

  @override
  String get dateLast12Months => 'Last 12 months';

  @override
  String get dateCustomRange => 'Custom range…';

  @override
  String get dateClear => 'Clear dates';

  @override
  String get pageFirst => 'First page';

  @override
  String get pagePrevious => 'Previous page';

  @override
  String get pageNext => 'Next page';

  @override
  String pageNumber(int page) {
    return 'Page $page';
  }

  @override
  String get listNounRecords => 'records';

  @override
  String get listNounRecord => 'record';

  @override
  String listShowingRange(int from, int to, String noun) {
    return 'Showing $from–$to $noun';
  }

  @override
  String listShowingRangeOf(int from, int to, int total, String noun) {
    return 'Showing $from–$to of $total $noun';
  }

  @override
  String listShowingFirst(int count, String noun) {
    return 'Showing the first $count $noun';
  }

  @override
  String listCount(int count, String noun, String nounOne) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count $noun',
      one: '1 $nounOne',
    );
    return '$_temp0';
  }

  @override
  String listNoMatching(String noun) {
    return 'No matching $noun';
  }

  @override
  String get listNoMatchingMessage =>
      'Nothing matches these filters. Widen the date range or clear the filters.';

  @override
  String get listNotCombined => 'Not combined with the filter beside it';

  @override
  String get listDateOf => 'Date of';

  @override
  String get listLoadMore => 'Load more';

  @override
  String get listCouldNotLoad => 'Could not load this list';

  @override
  String get commonNotPermitted => 'Not permitted';

  @override
  String get commonCouldNotLoadPage => 'Could not load this page';

  @override
  String get commonPleaseTryAgain => 'Please try again.';

  @override
  String get commonSomethingWentWrong =>
      'Something went wrong. Please try again.';

  @override
  String get commonUnlimited => 'Unlimited';

  @override
  String get commonAll => 'All';

  @override
  String get relativeToday => 'today';

  @override
  String get relativeTomorrow => 'tomorrow';

  @override
  String get relativeYesterday => 'yesterday';

  @override
  String relativeInDays(int days) {
    return 'in $days days';
  }

  @override
  String relativeDaysAgo(int days) {
    return '$days days ago';
  }

  @override
  String get appFrameMyClinic => 'My clinic';

  @override
  String get appFrameApplications => 'Applications';

  @override
  String get actionContinue => 'Continue';

  @override
  String dialogDateFieldLabel(String label) {
    return '$label (YYYY-MM-DD)';
  }

  @override
  String dialogMoneyFieldLabel(String label, String currency) {
    return '$label ($currency)';
  }

  @override
  String get dialogDateFormatError => 'Use the format YYYY-MM-DD.';

  @override
  String get dialogAmountFormatError => 'Enter an amount like 1250.50.';

  @override
  String get fieldGender => 'Gender';

  @override
  String get patientsSubtitle =>
      'Everyone registered at your clinic. Contact details are masked; open a record to see it in full.';

  @override
  String get patientsSearchHint => 'Search by name, MRN, phone or e-mail';

  @override
  String get patientsEmptyTitle => 'No patients found';

  @override
  String get patientsEmptyMessage =>
      'Register a patient, or change the search and filters.';

  @override
  String get patientRegister => 'Register patient';

  @override
  String get patientsNoun => 'patients';

  @override
  String get patientsNounOne => 'patient';

  @override
  String get patientColAgeSex => 'Age / sex';

  @override
  String get patientDateOfBirth => 'Date of birth';

  @override
  String get patientDobEstimated => 'Estimated';

  @override
  String get patientRegistered => 'Registered';

  @override
  String get patientAppLinked => 'App linked';

  @override
  String get patientGenderUndisclosed => 'Undisclosed';

  @override
  String patientAgeMonths(int months) {
    return '$months mo';
  }

  @override
  String patientAgeYearsApprox(int age) {
    return '~$age y';
  }

  @override
  String patientAgeAndSex(String age, String sex) {
    return '$age · $sex';
  }

  @override
  String patientRowSemantics(String name, String mrn, String status) {
    return '$name, $mrn, $status';
  }

  @override
  String get patientConsentRequired =>
      'Registration needs the patient\'s consent. Ask them and tick the box only if they agree.';

  @override
  String get patientMaybeAlreadySaved =>
      'This registration may already have been saved. Check the patient list before registering again.';

  @override
  String get patientEditTitle => 'Edit patient';

  @override
  String get patientEditSubtitle =>
      'Identity, MRN and branch cannot be changed here.';

  @override
  String get patientRegisterSubtitle =>
      'The clinic ID and MRN are assigned automatically.';

  @override
  String get patientPersonalDetails => 'Personal details';

  @override
  String get patientChooseBranch => 'Choose a branch.';

  @override
  String get patientPreferredName => 'Preferred name';

  @override
  String get patientAgeOnly => 'Age only';

  @override
  String get patientAgeInYears => 'Age in years';

  @override
  String get patientAgeHelper => 'Saved as an estimated date of birth.';

  @override
  String get patientAgeInvalid => 'Enter the age in whole years (0-125).';

  @override
  String get patientDobFieldLabel => 'Date of birth (YYYY-MM-DD)';

  @override
  String get patientDobInvalid =>
      'Use the format YYYY-MM-DD, or choose \"Age only\".';

  @override
  String get patientChooseOne => 'Choose one.';

  @override
  String get patientBloodGroup => 'Blood group';

  @override
  String get patientBloodUnknown => 'Unknown';

  @override
  String get patientOccupation => 'Occupation';

  @override
  String get patientContact => 'Contact';

  @override
  String get patientPhoneOrEmail => 'Enter a phone number or an email address.';

  @override
  String get patientAlternatePhone => 'Alternate phone';

  @override
  String get patientPreferredLanguage => 'Preferred language (e.g. en, hi)';

  @override
  String get patientPreferredContact => 'Preferred contact method';

  @override
  String get patientContactSms => 'Sms';

  @override
  String get patientContactWhatsapp => 'Whatsapp';

  @override
  String get patientAddressOptional => 'Address (optional)';

  @override
  String get patientAddressLine1 => 'Address line 1';

  @override
  String get patientAddressLine2 => 'Address line 2';

  @override
  String get patientCity => 'City';

  @override
  String get patientState => 'State';

  @override
  String get patientPostalCode => 'PIN / postal code';

  @override
  String get patientAddress => 'Address';

  @override
  String get patientPin => 'PIN';

  @override
  String patientValidationMinChars(String label, int min) {
    return '$label must be at least $min characters.';
  }

  @override
  String get patientGuardianSection => 'Guardian (for a minor)';

  @override
  String get patientGuardianInfo =>
      'A minor needs a guardian. Verification is your attestation after seeing a document; a relationship label alone proves nothing.';

  @override
  String get patientGuardianName => 'Guardian name';

  @override
  String get patientRelationship => 'Relationship';

  @override
  String get patientGuardianPhone => 'Guardian phone';

  @override
  String get patientDocumentSeen => 'Document seen';

  @override
  String get patientCheckGovernmentId => 'Government id sighted';

  @override
  String get patientCheckBirthCertificate => 'Birth certificate sighted';

  @override
  String get patientCheckCourtOrder => 'Court order sighted';

  @override
  String get patientCheckOtherDocument => 'Other document sighted';

  @override
  String get patientCheckKnownInPerson => 'Known patient in person';

  @override
  String get patientRestrictedNotes => 'Restricted notes';

  @override
  String get patientRestrictedNotesLabel =>
      'Notes visible to clinical staff only';

  @override
  String get patientConsentSection => 'Consent';

  @override
  String get patientConsentHow => 'How was it given?';

  @override
  String get patientMethodInPersonSigned => 'In person signed';

  @override
  String get patientMethodInPersonVerbal => 'In person verbal';

  @override
  String get patientMethodDigitalForm => 'Digital form';

  @override
  String get patientMethodPhoneRecorded => 'Phone recorded';

  @override
  String get patientConsentReference => 'Form / reference number (optional)';

  @override
  String get patientConsentByGuardian =>
      'The verified guardian has given this consent';

  @override
  String get patientConsentByPatient => 'The patient has given this consent';

  @override
  String get patientConsentLeaveUnticked =>
      'Leave unticked unless they clearly agreed.';

  @override
  String get patientConsentDefaultText =>
      'I agree that this clinic may collect, store and use my personal and medical information to provide my care.';

  @override
  String get patientDuplicateTitle => 'Possible duplicate patients';

  @override
  String get patientDuplicateInfo =>
      'Records are never merged automatically. Check these people; if this is a different person, say why and continue.';

  @override
  String patientDuplicateMatch(
    String birth,
    String phone,
    String level,
    String reasons,
  ) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'High match',
      'medium': 'Medium match',
      'low': 'Low match',
      'other': 'Possible match',
    });
    return '$birth · $phone · $_temp0 ($reasons)';
  }

  @override
  String get patientMatchNameBirth => 'Name and birth date';

  @override
  String get patientMatchPhoneAddress => 'Phone and address';

  @override
  String get patientDuplicateWhy => 'Why is this a different person?';

  @override
  String get patientGoBack => 'Go back';

  @override
  String get patientDifferentPerson => 'Different person, continue';

  @override
  String get listSeparator => ', ';

  @override
  String get patientAgeEstimated => 'Age estimated';

  @override
  String patientAboutYearsEstimated(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'About $age years (estimated DOB)',
      one: 'About 1 year (estimated DOB)',
    );
    return '$_temp0';
  }

  @override
  String get teamSearchByName => 'Search by name';

  @override
  String get teamSpeciality => 'Speciality';

  @override
  String get teamRole => 'Role';

  @override
  String get teamDesignation => 'Designation';

  @override
  String get teamDepartment => 'Department';

  @override
  String get teamDateOfBirth => 'Date of birth';

  @override
  String get teamDateOfBirthIso => 'Date of birth (YYYY-MM-DD)';

  @override
  String get teamNoBranchYet => 'No branch yet';

  @override
  String get teamLogin => 'Login';

  @override
  String get teamAccountNone => 'None';

  @override
  String get teamInviteToSignIn => 'Invite to sign in';

  @override
  String get teamInvitationPendingNote =>
      'An invitation is pending. Manage it under Invitations.';

  @override
  String get teamNoActiveBranches =>
      'No active branches yet. You can assign branches later.';

  @override
  String get doctorsSubtitleAll => 'All doctors you can see.';

  @override
  String get doctorsSubtitleBranch =>
      'Doctors assigned to the selected branch.';

  @override
  String get doctorsEmptyTitle => 'No doctors found';

  @override
  String get doctorsEmptyMessage =>
      'Add a doctor profile, then assign them to a branch.';

  @override
  String get doctorAdd => 'Add doctor';

  @override
  String get doctorHasLogin => 'Has login';

  @override
  String get doctorProfileTitle => 'Doctor profile';

  @override
  String get doctorDeactivateTitle => 'Deactivate doctor?';

  @override
  String get doctorDeactivateMessage =>
      'The profile and assignment history are kept. This frees a doctor seat.';

  @override
  String get doctorDeactivated => 'Doctor deactivated.';

  @override
  String get doctorActivated => 'Doctor activated.';

  @override
  String doctorRegShort(String number) {
    return 'Reg. $number';
  }

  @override
  String get doctorProfessionalProfile => 'Professional profile';

  @override
  String get doctorQualifications => 'Qualifications';

  @override
  String get doctorRegistrationNumber => 'Registration number';

  @override
  String get doctorRegistrationCouncil => 'Registration council';

  @override
  String get doctorExperience => 'Experience';

  @override
  String doctorYears(int count) {
    return '$count years';
  }

  @override
  String get doctorLanguages => 'Languages';

  @override
  String get doctorConsultationFee => 'Consultation fee';

  @override
  String get doctorAssignToBranch => 'Assign to branch';

  @override
  String get doctorNotAssigned => 'Not assigned to any branch.';

  @override
  String doctorBranchSince(String date) {
    return 'Since $date';
  }

  @override
  String doctorBranchSinceFee(String date, String fee) {
    return 'Since $date · fee $fee';
  }

  @override
  String get doctorRemoveFromBranch => 'Remove from branch';

  @override
  String get doctorRemoveFromBranchTitle => 'Remove from branch?';

  @override
  String get doctorRemoveFromBranchMessage =>
      'The assignment is ended and kept in the history.';

  @override
  String get doctorAssignmentEnded => 'Assignment ended.';

  @override
  String get doctorAssigned => 'Doctor assigned.';

  @override
  String doctorBranchFeeOptional(String currency) {
    return 'Branch consultation fee in $currency (optional)';
  }

  @override
  String get doctorAssign => 'Assign';

  @override
  String get doctorEditTitle => 'Edit doctor';

  @override
  String get doctorFormSubtitle =>
      'A doctor has one profile and can work at several branches. A login is created later through an invitation.';

  @override
  String get doctorNewPlaceholder => 'New doctor';

  @override
  String get doctorQualificationsInput => 'Qualifications (comma separated)';

  @override
  String get doctorSubSpeciality => 'Sub-speciality';

  @override
  String get doctorYearsOfExperience => 'Years of experience';

  @override
  String get doctorLanguagesInput => 'Languages (comma separated)';

  @override
  String doctorDefaultFee(String currency) {
    return 'Default consultation fee ($currency)';
  }

  @override
  String get doctorBiography => 'Biography';

  @override
  String get doctorMedicalRegistration => 'Medical registration';

  @override
  String get doctorRegistrationCouncilState => 'Registration council / state';

  @override
  String get staffSubtitleAll => 'People who work at your clinic.';

  @override
  String get staffSubtitleBranch => 'Staff of the selected branch.';

  @override
  String get staffEmptyTitle => 'No staff yet';

  @override
  String get staffEmptyMessage =>
      'Add a staff member and invite them to sign in.';

  @override
  String get staffAdd => 'Add staff';

  @override
  String get staffAccessConfirmMessage =>
      'The person keeps their EazyClinic account; only their access to this clinic changes.';

  @override
  String get staffProfileTitle => 'Staff profile';

  @override
  String get staffSendInvitation => 'Send invitation';

  @override
  String get staffActivated => 'Staff member activated.';

  @override
  String get staffSuspend => 'Suspend';

  @override
  String get staffSuspended => 'Staff member suspended.';

  @override
  String get staffSuspendTitle => 'Suspend access?';

  @override
  String get staffDeactivated => 'Staff member deactivated.';

  @override
  String get staffDeactivateTitle => 'Deactivate this person?';

  @override
  String staffInvitationPendingUntil(String date) {
    return 'Invitation pending until $date. Resend or revoke it from the Invitations page.';
  }

  @override
  String get staffInvitationExpired =>
      'The invitation has expired. Resend it from the Invitations page.';

  @override
  String get staffJoined => 'Joined';

  @override
  String get staffNotActivatedYet => 'Not activated yet';

  @override
  String get staffAccessSection => 'Access';

  @override
  String get staffEditTitle => 'Edit staff member';

  @override
  String get staffAddTitle => 'Add staff member';

  @override
  String get staffFormSubtitle =>
      'They get access only after accepting an invitation with this email address.';

  @override
  String get staffChooseBranch =>
      'Choose at least one branch, or all branches.';

  @override
  String get staffNewPlaceholder => 'New staff member';

  @override
  String get staffJoiningDateIso => 'Joining date (YYYY-MM-DD)';

  @override
  String get staffRoleAndBranches => 'Role and branches';

  @override
  String get staffAllBranchesAccess => 'Access to all branches';

  @override
  String get staffRoleChangedElsewhere =>
      'Role and branches of an invited or active person are changed under Roles & access.';

  @override
  String get staffInviteNow => 'Create the invitation now';

  @override
  String get staffInviteNowHelp => 'Uses one staff seat of your plan.';

  @override
  String get invitationsSubtitle =>
      'Single-use links that let people join your clinic. Delivery by email/SMS is not set up: share links yourself.';

  @override
  String get invitationsEmptyTitle => 'No invitations';

  @override
  String get invitationsEmptyMessage =>
      'Invitations appear here when you invite staff or doctors.';

  @override
  String get invitationKindStaff => 'Staff';

  @override
  String get invitationKindDoctor => 'Doctor';

  @override
  String invitationRowMeta(String kind, String role, String date) {
    return '$kind · $role · expires $date';
  }

  @override
  String get invitationResend => 'Resend';

  @override
  String get invitationRevoke => 'Revoke';

  @override
  String get invitationRevokeTitle => 'Revoke invitation?';

  @override
  String get invitationRevokeMessage => 'The link stops working immediately.';

  @override
  String get invitationRevoked => 'Invitation revoked.';

  @override
  String get finFindPatient => 'Find patient';

  @override
  String get finChangePatient => 'Change patient';

  @override
  String get finPatientSearchLabel => 'Name, patient number or phone';

  @override
  String get finNoPatientsFound => 'No patients found.';

  @override
  String get finHistory => 'History';

  @override
  String get finApprove => 'Approve';

  @override
  String get finReject => 'Reject';

  @override
  String get finCategory => 'Category';

  @override
  String get finPayment => 'Payment';

  @override
  String get finClinic => 'Clinic';

  @override
  String get finCurrency => 'Currency';

  @override
  String get finFilterByStatus => 'Filter by status';

  @override
  String get finDownloadPdf => 'Download PDF';

  @override
  String get finPdfDownloaded => 'PDF downloaded';

  @override
  String get finQuantity => 'Quantity';

  @override
  String get finService => 'Service';

  @override
  String get finUnitPrice => 'Unit price';

  @override
  String get finReference => 'Reference';

  @override
  String get paymentMethodCash => 'Cash';

  @override
  String get paymentMethodUpi => 'Upi';

  @override
  String get paymentMethodCard => 'Card';

  @override
  String get paymentMethodBankTransfer => 'Bank transfer';

  @override
  String get paymentMethodCheque => 'Cheque';

  @override
  String get paymentMethodOnline => 'Online';

  @override
  String get invoicesSubtitle =>
      'Bills raised for patients. Amounts are calculated by the server.';

  @override
  String get invoicesSearchHint => 'Invoice number (INV-000001)';

  @override
  String get invoicesEmptyTitle => 'No invoices';

  @override
  String get invoicesEmptyMessage => 'Create an invoice to start billing.';

  @override
  String get invoiceNew => 'New invoice';

  @override
  String invoiceDueOn(String date) {
    return 'due $date';
  }

  @override
  String invoiceDueAmount(String amount) {
    return 'Due $amount';
  }

  @override
  String get invoiceNewSubtitle =>
      'Choose the patient, then add services on the next screen.';

  @override
  String get invoiceLinkedToAppointment =>
      'This invoice will be linked to the appointment you came from.';

  @override
  String get invoiceCreateDraft => 'Create draft';

  @override
  String get invoiceUpdated => 'Invoice updated.';

  @override
  String invoiceTitleNumber(String number) {
    return 'Invoice $number';
  }

  @override
  String get invoiceDraftTitle => 'Draft invoice';

  @override
  String get invoicePatientAccount => 'Patient account';

  @override
  String invoiceOverdueSince(String date, String amount) {
    return 'Overdue since $date. $amount is outstanding.';
  }

  @override
  String get invoiceDateLabel => 'Invoice date';

  @override
  String get invoiceDueDateLabel => 'Due date';

  @override
  String get invoiceLines => 'Lines';

  @override
  String get invoiceAddService => 'Add service';

  @override
  String get invoiceCustomItem => 'Custom item';

  @override
  String get invoiceNoLines =>
      'No lines yet. Add a service from the catalogue.';

  @override
  String invoiceLineQuantity(String quantity, String price) {
    return '$quantity × $price';
  }

  @override
  String invoiceLineDiscount(String amount) {
    return 'discount $amount';
  }

  @override
  String invoiceLineTax(String amount, String rule) {
    return 'tax $amount ($rule)';
  }

  @override
  String get invoiceRemoveLine => 'Remove line';

  @override
  String get invoiceTotals => 'Totals';

  @override
  String get invoiceDiscount => 'Discount';

  @override
  String get invoiceSubtotal => 'Subtotal';

  @override
  String get invoiceDiscounts => 'Discounts';

  @override
  String get invoiceTax => 'Tax';

  @override
  String get invoiceGrandTotal => 'Grand total';

  @override
  String get invoiceDebitNotes => 'Debit notes';

  @override
  String get invoiceCreditNotes => 'Credit notes';

  @override
  String get invoiceFromAdvanceCredit => 'From advance credit';

  @override
  String get invoiceAdjustments => 'Adjustments';

  @override
  String get invoiceCreditNote => 'Credit note';

  @override
  String get invoiceDebitNote => 'Debit note';

  @override
  String get invoiceFinalize => 'Finalize invoice';

  @override
  String get invoiceFinalizeConfirmTitle => 'Finalize invoice?';

  @override
  String get invoiceFinalizeConfirmBody =>
      'The prices and tax are fixed. Later changes need a credit or debit note.';

  @override
  String get invoiceFinalizeAction => 'Finalize';

  @override
  String get invoiceFinalized => 'Invoice finalized.';

  @override
  String get invoiceCreditDebitNote => 'Credit / debit note';

  @override
  String get invoiceCancel => 'Cancel invoice';

  @override
  String get invoiceCancelMessage =>
      'A cancelled invoice stays on record with your reason.';

  @override
  String get invoiceCancelled => 'Invoice cancelled.';

  @override
  String get invoiceCatalogueEmpty =>
      'The service catalogue is empty. Add services first, or use a custom item.';

  @override
  String get invoiceAddServiceNote =>
      'The server applies the current catalogue price and tax.';

  @override
  String get invoiceCustomItemNote =>
      'For a one-off charge that is not in the catalogue.';

  @override
  String get invoiceDiscountTitle => 'Invoice discount';

  @override
  String get invoiceDiscountNote =>
      'Your role has a discount limit set by the clinic. Leave the value empty to remove the discount.';

  @override
  String get invoiceDiscountValue => 'Value (percent, or rupees for fixed)';

  @override
  String get invoiceDiscountApplied => 'Discount applied.';

  @override
  String get discountTypePercent => 'Percent';

  @override
  String get discountTypeFixed => 'Fixed';

  @override
  String get invoiceAdjustTitle => 'Credit or debit note';

  @override
  String get invoiceAdjustNote =>
      'A credit note reduces what is owed (never below zero). Money already paid is returned through a refund.';

  @override
  String get noteTypeCredit => 'Credit';

  @override
  String get noteTypeDebit => 'Debit';

  @override
  String get invoiceNoteRecorded => 'Note recorded.';

  @override
  String get invoiceField => 'Invoice';

  @override
  String get paymentCollect => 'Collect payment';

  @override
  String paymentCollectNote(String amount) {
    return 'Record money you have actually received. $amount is outstanding.';
  }

  @override
  String get paymentRecord => 'Record payment';

  @override
  String get paymentAmountReceived => 'Amount received';

  @override
  String get paymentMethod => 'Method';

  @override
  String get paymentReferenceHint =>
      'Transaction reference (UPI / card / bank / cheque)';

  @override
  String get paymentReference => 'Transaction reference';

  @override
  String get paymentRecorded => 'Payment recorded.';

  @override
  String get paymentRecordAdvance => 'Record advance';

  @override
  String get paymentAdvanceNote =>
      'The amount is kept as credit for this patient and can be applied to invoices later.';

  @override
  String get paymentAdvanceRecorded => 'Advance recorded.';

  @override
  String get paymentsSubtitle => 'Money received at the clinic.';

  @override
  String get paymentsSearchHint => 'Search is by filter below';

  @override
  String get paymentsEmptyTitle => 'No payments yet';

  @override
  String get paymentsEmptyMessage =>
      'Payments appear here once collected against an invoice or as an advance.';

  @override
  String paymentTitle(String number) {
    return 'Payment $number';
  }

  @override
  String get paymentViewReceipt => 'View receipt';

  @override
  String get paymentReceived => 'Received';

  @override
  String get paymentReceivedBy => 'Received by';

  @override
  String get paymentAppliedToInvoices => 'Applied to invoices';

  @override
  String get paymentAdvanceCredit => 'Advance (credit)';

  @override
  String get paymentAppliedTo => 'Applied to';

  @override
  String get paymentKeptAsAdvance => 'Kept entirely as advance credit.';

  @override
  String get refundRequest => 'Request refund';

  @override
  String get refundRequestNote =>
      'A refund needs approval, and is recorded only when the money is actually paid back.';

  @override
  String get refundInvoiceAgainst => 'Invoice to refund against';

  @override
  String get refundAmount => 'Amount to refund';

  @override
  String get refundRequested => 'Refund requested.';

  @override
  String receiptTitle(String number) {
    return 'Receipt $number';
  }

  @override
  String get receiptSubtitle =>
      'A copy of this receipt can be opened again at any time.';

  @override
  String get receiptNumber => 'Receipt number';

  @override
  String receiptBalanceAfter(String amount) {
    return 'Balance after this payment: $amount';
  }

  @override
  String get receiptAdvanceKept => 'Advance kept as credit';

  @override
  String receiptPatientOutstanding(String amount) {
    return 'Total outstanding for this patient now: $amount';
  }

  @override
  String get patientAccountSubtitle =>
      'Invoices, outstanding balance and advance credit.';

  @override
  String get patientNothingOwed => 'Nothing is owed.';

  @override
  String get patientAdvanceCredit => 'Advance credit';

  @override
  String get patientAvailableCredit => 'Available credit';

  @override
  String get patientApplyCreditToInvoice => 'Apply credit to an invoice';

  @override
  String get patientNoCreditHistory => 'No credit history.';

  @override
  String patientLedgerBalance(String amount) {
    return 'balance $amount';
  }

  @override
  String get creditAdvanceIn => 'Advance in';

  @override
  String get creditApplied => 'Applied';

  @override
  String get creditRefundOut => 'Refund out';

  @override
  String get patientNoOutstandingInvoice =>
      'No invoice has an outstanding balance.';

  @override
  String patientInvoiceDueChoice(String number, String amount) {
    return '$number — $amount due';
  }

  @override
  String get patientApplyCredit => 'Apply credit';

  @override
  String get patientApplyCreditNote =>
      'The credit is applied oldest first; the server limits the amount to what is left.';

  @override
  String get patientCreditApplied => 'Credit applied.';

  @override
  String get tenantsTitle => 'Tenants';

  @override
  String tenantsSubtitle(String brand) {
    return 'Clinics that have been approved on $brand.';
  }

  @override
  String get tenantsSearchHint => 'Search clinic name';

  @override
  String get tenantsEmptyTitle => 'No tenants found';

  @override
  String get tenantsEmptyMessage =>
      'Tenants are created when a clinic application is approved.';

  @override
  String tenantHeaderSubtitle(String id, String slug) {
    return 'Tenant $id · /$slug';
  }

  @override
  String get tenantRetryProvisioning => 'Retry provisioning';

  @override
  String get tenantProvisioningRetried => 'Provisioning retried.';

  @override
  String get tenantSuspend => 'Suspend';

  @override
  String get tenantSuspendTitle => 'Suspend clinic';

  @override
  String get tenantSuspendMessage =>
      'The clinic loses access immediately. Its data is kept.';

  @override
  String get tenantSuspended => 'Clinic suspended.';

  @override
  String get tenantReactivate => 'Reactivate';

  @override
  String get tenantReactivateTitle => 'Reactivate clinic';

  @override
  String get tenantReactivateMessage =>
      'Requires a valid subscription. Access is restored only if backend checks pass.';

  @override
  String get tenantReactivated => 'Clinic reactivated.';

  @override
  String get tenantClose => 'Close clinic';

  @override
  String get tenantCloseMessage =>
      'Closing is final: the subscription is cancelled and the clinic cannot be reopened. No clinical or financial data is deleted.';

  @override
  String get tenantClosePermanently => 'Close clinic permanently';

  @override
  String get tenantClosed => 'Clinic closed.';

  @override
  String tenantProvisioningFailed(String error) {
    return 'Provisioning failed ($error). The clinic is not active yet. Retry when the cause is fixed.';
  }

  @override
  String tenantLastStatusReason(String reason) {
    return 'Last status reason: $reason';
  }

  @override
  String get tenantOverview => 'Overview';

  @override
  String get fieldTenantId => 'Tenant ID';

  @override
  String get fieldSlug => 'Slug';

  @override
  String get fieldCreated => 'Created';

  @override
  String get fieldApproved => 'Approved';

  @override
  String get fieldApprovedBy => 'Approved by';

  @override
  String get fieldOwnerAccountId => 'Owner account ID';

  @override
  String get tenantApplicationSection => 'Application';

  @override
  String tenantApplicationLink(String id, String status) {
    return '$id ($status)';
  }

  @override
  String get tenantSubscriptionSection => 'Subscription';

  @override
  String get tenantAssignSubscription => 'Assign subscription';

  @override
  String get tenantNoSubscription => 'No subscription.';

  @override
  String get fieldPlan => 'Plan';

  @override
  String planNameVersion(String name, String version) {
    return '$name (v$version)';
  }

  @override
  String get fieldPrice => 'Price';

  @override
  String pricePerInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price / monthly',
      'yearly': '$price / yearly',
      'other': '$price / $interval',
    });
    return '$_temp0';
  }

  @override
  String get fieldEnds => 'Ends';

  @override
  String get tenantOpenSubscription => 'Open subscription';

  @override
  String get tenantProvisioningSection => 'Provisioning';

  @override
  String get fieldJobStatus => 'Job status';

  @override
  String get fieldAttempts => 'Attempts';

  @override
  String get fieldLastError => 'Last error';

  @override
  String get tenantAuditHistory => 'Audit history';

  @override
  String get tenantNoEntries => 'No entries.';

  @override
  String get tenantSubscriptionAssigned => 'Subscription assigned.';

  @override
  String get tenantStartAsTrial => 'Start as a trial';

  @override
  String get actionAssign => 'Assign';

  @override
  String get auditTitle => 'Audit log';

  @override
  String get auditSubtitle =>
      'Append-only record of who did what, when and why. Entries cannot be edited or deleted.';

  @override
  String get auditNounMany => 'entries';

  @override
  String get auditNounOne => 'entry';

  @override
  String get fieldCategory => 'Category';

  @override
  String get auditAllCategories => 'All categories';

  @override
  String get fieldAction => 'Action';

  @override
  String get auditActionHint => 'e.g. tenant.suspended';

  @override
  String get fieldActorUid => 'Actor UID';

  @override
  String get auditEmptyTitle => 'No audit entries';

  @override
  String get auditEmptyMessage =>
      'Platform actions will be listed here as they happen.';

  @override
  String get fieldWhen => 'When';

  @override
  String get fieldTarget => 'Target';

  @override
  String get fieldClinic => 'Clinic';

  @override
  String get auditPlatform => 'Platform';

  @override
  String get fieldActor => 'Actor';

  @override
  String get auditActorSystem => 'System';

  @override
  String get auditNothingRecorded => 'Nothing recorded.';

  @override
  String get auditEntry => 'Entry';

  @override
  String get fieldOutcome => 'Outcome';

  @override
  String get fieldTargetId => 'Target ID';

  @override
  String get auditPlatformLevel => 'Platform-level';

  @override
  String get fieldActorRole => 'Actor role';

  @override
  String get fieldRequestId => 'Request ID';

  @override
  String get fieldEntryId => 'Entry ID';

  @override
  String get auditBefore => 'Before';

  @override
  String get auditAfter => 'After';

  @override
  String get auditCatAppointmentType => 'Appointment type';

  @override
  String get auditCatBranch => 'Branch';

  @override
  String get auditCatClinic => 'Clinic';

  @override
  String get auditCatClinicApplication => 'Clinic application';

  @override
  String get auditCatComplianceCredential => 'Compliance credential';

  @override
  String get auditCatComplianceEvidence => 'Compliance evidence';

  @override
  String get auditCatComplianceItem => 'Compliance item';

  @override
  String get auditCatComplianceProfile => 'Compliance profile';

  @override
  String get auditCatCountry => 'Country';

  @override
  String get auditCatDoctor => 'Doctor';

  @override
  String get auditCatDoctorAvailability => 'Doctor availability';

  @override
  String get auditCatInvitation => 'Invitation';

  @override
  String get auditCatMember => 'Member';

  @override
  String get auditCatPaymentEligibility => 'Payment eligibility';

  @override
  String get auditCatPlatformUser => 'Platform user';

  @override
  String get auditCatRole => 'Role';

  @override
  String get auditCatScheduleException => 'Schedule exception';

  @override
  String get auditCatStaff => 'Staff';

  @override
  String get auditCatSubscription => 'Subscription';

  @override
  String get auditCatSubscriptionPlan => 'Subscription plan';

  @override
  String get auditCatTaxPolicy => 'Tax policy';

  @override
  String get auditCatTenant => 'Tenant';

  @override
  String minutesShort(Object minutes) {
    return '$minutes min';
  }

  @override
  String validationWholeNumberRange(int min, int max) {
    return 'Enter a whole number from $min to $max.';
  }

  @override
  String apptTypeAudienceSpecialitiesOnly(String specialities) {
    return '$specialities only';
  }

  @override
  String apptTypeAudienceDoctorsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doctors only',
      one: '1 doctor only',
    );
    return '$_temp0';
  }

  @override
  String get apptTypeChooseSpeciality => 'Choose at least one speciality.';

  @override
  String get apptTypeChooseDoctor => 'Choose at least one doctor.';

  @override
  String get apptTypeNewTitle => 'New appointment type';

  @override
  String get apptTypeEditTitle => 'Edit appointment type';

  @override
  String get apptTypeDurationLabel => 'Duration (minutes)';

  @override
  String get apptTypeBufferLabel => 'Buffer after (minutes)';

  @override
  String get apptTypeFeeLabel => 'Default fee (paise, optional)';

  @override
  String get apptTypeAvailableFor => 'Available for';

  @override
  String get apptTypeAudienceTheseSpecialities => 'These specialities';

  @override
  String get apptTypeAudienceTheseDoctors => 'These doctors';

  @override
  String get apptTypeNoSpecialities => 'No doctor has a speciality yet.';

  @override
  String get apptTypeAudienceNote =>
      'Other doctors will not see this type when booking. Existing bookings are not changed.';

  @override
  String get apptTypesSubtitle =>
      'Visit kinds with their duration and buffer. Slots are built from these.';

  @override
  String get apptTypesEmptyTitle => 'No appointment types yet';

  @override
  String get apptTypesEmptyMessage =>
      'Add a type such as \"General consultation\" before booking.';

  @override
  String get apptTypesNew => 'New type';

  @override
  String get apptTypeCreated => 'Appointment type created.';

  @override
  String get apptTypeUpdated => 'Appointment type updated.';

  @override
  String get apptTypeActivated => 'Appointment type activated.';

  @override
  String get apptTypeDeactivated => 'Appointment type deactivated.';

  @override
  String apptTypeDurationWithBuffer(Object minutes, Object buffer) {
    return '$minutes min + $buffer min buffer';
  }

  @override
  String get schedTitle => 'Doctor availability';

  @override
  String get schedSubtitle =>
      'Weekly hours per branch, leave, holidays and special days.';

  @override
  String get schedSaved => 'Schedule saved.';

  @override
  String get schedSavedShort => 'Saved.';

  @override
  String get schedChooseBranchFirst => 'Choose a branch first.';

  @override
  String get schedChooseBranch => 'Choose a branch.';

  @override
  String get schedBranchHolidayTitle => 'Branch holiday or closure';

  @override
  String get schedDoctorLeaveTitle => 'Doctor leave or special hours';

  @override
  String get schedExceptionNote =>
      'Existing appointments in the period are not cancelled: they are listed so you can reschedule or cancel them yourself.';

  @override
  String get schedFirstDay => 'First day';

  @override
  String get schedLastDayOptional => 'Last day (optional)';

  @override
  String get schedOnlyFrom => 'Only from (HH:MM, optional)';

  @override
  String get schedOnlyUntil => 'Only until (HH:MM, optional)';

  @override
  String get schedSpecialDayHours =>
      'Working hours for a special day (09:00-13:00)';

  @override
  String schedAffectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments need attention',
      one: '1 appointment needs attention',
    );
    return '$_temp0';
  }

  @override
  String get schedAffectedMessage =>
      'They are still booked. Open each one to reschedule or cancel it.';

  @override
  String get schedLoadingDoctors => 'Loading doctors…';

  @override
  String get schedDoctorsLoadFailed => 'Doctors could not be loaded.';

  @override
  String get schedNoDoctorsYet => 'No doctors yet.';

  @override
  String get schedNoDoctorsAtBranch => 'No doctors at this branch yet.';

  @override
  String get schedChooseDoctorTitle => 'Choose a doctor';

  @override
  String get schedChooseDoctorMessage =>
      'Pick a branch and a doctor to see or edit their schedule.';

  @override
  String get schedWeeklyTitle => 'Weekly schedules';

  @override
  String get schedNew => 'New schedule';

  @override
  String get schedNone => 'No schedule yet: this doctor cannot be booked.';

  @override
  String schedFrom(String branch, String from) {
    return '$branch · from $from';
  }

  @override
  String schedFromTo(String branch, String from, String to) {
    return '$branch · from $from to $to';
  }

  @override
  String schedDayHours(String day, String hours) {
    return '$day: $hours';
  }

  @override
  String get schedClosed => 'closed';

  @override
  String schedSessionsWithBreaks(String sessions, String breaks) {
    return '$sessions (breaks $breaks)';
  }

  @override
  String schedDefaults(
    Object duration,
    Object buffer,
    Object perSlot,
    String timezone,
  ) {
    return 'Default $duration min, buffer $buffer min, $perSlot per slot · $timezone';
  }

  @override
  String get schedEndTitle => 'End this schedule?';

  @override
  String get schedEndMessage =>
      'The doctor cannot be booked for these dates any more. The schedule is kept as history.';

  @override
  String get schedEndAction => 'End schedule';

  @override
  String get schedEnded => 'Schedule ended.';

  @override
  String get schedLeaveTitle => 'Leave and special days';

  @override
  String get schedAddLeave => 'Add leave';

  @override
  String get schedHolidaysTitle => 'Branch holidays and closures';

  @override
  String get schedAddHoliday => 'Add holiday';

  @override
  String get schedNothingUpcoming => 'Nothing upcoming.';

  @override
  String schedExceptionDay(String type, String date) {
    return '$type: $date';
  }

  @override
  String schedExceptionDays(String type, String start, String end) {
    return '$type: $start to $end';
  }

  @override
  String schedExceptionHours(String text, String hours) {
    return '$text ($hours)';
  }

  @override
  String get schedDeclaredByDoctor => 'declared by the doctor';

  @override
  String get schedCancelEntryTitle => 'Cancel this entry?';

  @override
  String get schedCancelEntryMessage =>
      'The doctor becomes bookable again for these dates.';

  @override
  String get schedCancelEntryAction => 'Cancel entry';

  @override
  String get schedEntryCancelled => 'Entry cancelled.';

  @override
  String get schedRangesInvalid => 'Use 09:00-13:00, 17:00-20:00';

  @override
  String get schedNewWeekly => 'New weekly schedule';

  @override
  String get schedEditWeekly => 'Edit weekly schedule';

  @override
  String get schedWeeklyHelp =>
      'Write each day as time ranges, for example 09:00-13:00, 17:00-20:00. Leave a day empty when the doctor does not work. Times are in the branch time zone.';

  @override
  String get schedSessions => 'Sessions';

  @override
  String get schedBreaks => 'Breaks';

  @override
  String get schedSlotMin => 'Slot (min)';

  @override
  String get schedBufferMin => 'Buffer (min)';

  @override
  String get schedPerSlot => 'Per slot';

  @override
  String get schedEffectiveFrom => 'Effective from (YYYY-MM-DD)';

  @override
  String get schedUntilOptional => 'Until (optional)';

  @override
  String get schedSaveSchedule => 'Save schedule';

  @override
  String get schedExceptionClinicHoliday => 'Clinic holiday';

  @override
  String get schedExceptionBranchClosure => 'Branch closure';

  @override
  String get schedExceptionEmergency => 'Emergency unavailability';

  @override
  String get schedExceptionDoctorLeave => 'Doctor leave';

  @override
  String get schedExceptionPersonalLeave => 'Personal leave';

  @override
  String get schedExceptionSickLeave => 'Sick leave';

  @override
  String get schedExceptionSpecialDay => 'Special working day';

  @override
  String get queueDoctorSubtitle =>
      'Today\'s patients for one doctor: call, skip and complete.';

  @override
  String get queueLive => 'Live';

  @override
  String get queueLiveTooltip => 'The page refreshes itself every few seconds.';

  @override
  String get queueRefreshNow => 'Refresh now';

  @override
  String get queueChooseDoctorMessage =>
      'Pick the branch and doctor whose queue you want to run.';

  @override
  String get queueNoShow => 'No-show';

  @override
  String get queueNowServing => 'Now serving';

  @override
  String get queueNext => 'Next';

  @override
  String get queueCallNext => 'Call next';

  @override
  String get queueNextCalled => 'Next patient called.';

  @override
  String queueUpdatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String get queueEmptyTitle => 'Nobody checked in yet';

  @override
  String get queueEmptyMessage =>
      'Patients appear here after check-in or as walk-ins.';

  @override
  String queuePosition(Object position) {
    return 'Position $position';
  }

  @override
  String get queuePriority => 'Priority';

  @override
  String get queueReasonRecorded => 'This is recorded in the queue history.';

  @override
  String get queueActionCall => 'Call';

  @override
  String get queueActionSkip => 'Skip';

  @override
  String get queueActionRecall => 'Recall';

  @override
  String get queueActionStart => 'Start';

  @override
  String get queueActionRestore => 'Restore';

  @override
  String get queueActionComplete => 'Complete';

  @override
  String get queuePatientCalled => 'Patient called.';

  @override
  String get queuePatientSkipped => 'Patient skipped.';

  @override
  String get queuePrioritySet => 'Priority set.';

  @override
  String get queuePatientRecalled => 'Patient recalled.';

  @override
  String get queueConsultationStarted => 'Consultation started.';

  @override
  String get queuePatientRestored => 'Patient back in the queue.';

  @override
  String get queueConsultationCompleted => 'Consultation completed.';

  @override
  String get queueRemoved => 'Removed from the queue.';

  @override
  String get queueGivePriorityTitle => 'Give priority?';

  @override
  String get queueGivePriorityMessage =>
      'Only for urgent cases. The reason is recorded.';

  @override
  String get queueGivePriority => 'Give priority';

  @override
  String get queueRemoveTitle => 'Remove from queue?';

  @override
  String get queueOpenQueue => 'Open queue';

  @override
  String get boardSubtitle =>
      'Today\'s appointments for every doctor at the branch, as they happen.';

  @override
  String get boardLiveTooltip =>
      'The board refreshes itself every few seconds.';

  @override
  String get boardChooseBranchTitle => 'Choose a branch';

  @override
  String get boardChooseBranchMessage =>
      'Pick a branch here or in the header to see its doctors and their patients today.';

  @override
  String boardTodayDate(String date) {
    return 'Today, $date';
  }

  @override
  String get boardYetToArrive => 'Yet to arrive';

  @override
  String boardTotalSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String get boardTruncated =>
      'This branch has more appointments today than the board shows. Use Appointments for the full list.';

  @override
  String get boardNoDoctorsTitle => 'No doctors at this branch';

  @override
  String get boardNoDoctorsMessage =>
      'Assign doctors to the branch to see their appointments here.';

  @override
  String boardDoctorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doctors · scroll sideways to see each one',
      one: '1 doctor',
    );
    return '$_temp0';
  }

  @override
  String get boardPreviousDoctors => 'Previous doctors';

  @override
  String get boardMoreDoctors => 'More doctors';

  @override
  String boardDoctorSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments today',
      one: '1 appointment today',
    );
    return '$name, $_temp0';
  }

  @override
  String apptBookedCount(int count) {
    return '$count booked';
  }

  @override
  String boardWaitingCount(int count) {
    return '$count waiting';
  }

  @override
  String boardDoneCount(int count) {
    return '$count done';
  }

  @override
  String get boardNoAppointmentsToday => 'No appointments today.';

  @override
  String boardWaitingPosition(Object position) {
    return 'Waiting · #$position';
  }

  @override
  String get boardLeftQueue => 'Left queue';

  @override
  String get apptSubtitle =>
      'Calendar and list of bookings. Slots and conflicts come from the server.';

  @override
  String get apptWalkIn => 'Walk-in';

  @override
  String get apptViewDay => 'Day';

  @override
  String get apptViewWeek => 'Week';

  @override
  String get apptViewMonth => 'Month';

  @override
  String get apptViewList => 'List';

  @override
  String apptRangeLabel(String from, String to) {
    return '$from → $to';
  }

  @override
  String get apptSearchLabel => 'Search patient, MRN or reference';

  @override
  String get apptAttentionNote =>
      'Showing upcoming bookings that clash with leave or a holiday. Reschedule or cancel each one.';

  @override
  String apptRangeTruncated(int count) {
    return 'Showing the first $count bookings. Narrow the range or filter by doctor to see the rest.';
  }

  @override
  String get apptNoAvailabilityInfo => 'No availability information.';

  @override
  String get apptNotAvailable => 'Not available';

  @override
  String get apptNotAvailableDot => 'Not available.';

  @override
  String apptWorking(String ranges) {
    return 'Working: $ranges';
  }

  @override
  String apptBreaksLine(String ranges) {
    return 'Breaks: $ranges';
  }

  @override
  String apptBlockedLine(String ranges) {
    return 'Blocked: $ranges';
  }

  @override
  String get apptNoOpenSlots => 'No open slots.';

  @override
  String get apptNoAppointmentsTitle => 'No appointments';

  @override
  String get apptNoAppointmentsMessage =>
      'Nothing is booked for this period and filters.';

  @override
  String apptToken(String token) {
    return 'token $token';
  }

  @override
  String get apptNeedsAttentionTooltip =>
      'Needs attention: the doctor is unavailable';

  @override
  String get apptOverlapTooltip =>
      'Overlaps another appointment of this doctor';

  @override
  String apptWeekRowStatus(String line, String status) {
    return '$line ($status)';
  }

  @override
  String apptPickerSelected(String name, String mrn) {
    return 'Patient: $name · $mrn';
  }

  @override
  String get apptFindPatient => 'Find patient (name, MRN or phone)';

  @override
  String get apptChangePatient => 'Change patient';

  @override
  String get apptSearching => 'Searching…';

  @override
  String get apptSearchFailed => 'Search failed.';

  @override
  String get apptNoPatientFound => 'No patient found.';

  @override
  String get apptRegisterNewPatient => 'Register a new patient';

  @override
  String get apptNoFreeTimesToday =>
      'No free times are left today, so tomorrow is shown. Change the date to pick another day.';

  @override
  String get apptWalkInAdded => 'Walk-in added';

  @override
  String get apptTokenLabel => 'Token';

  @override
  String apptSeenAround(String time, String doctor) {
    return 'Seen around $time by $doctor';
  }

  @override
  String get apptWalkInTitle => 'Walk-in patient';

  @override
  String get apptWalkInSubtitle =>
      'Adds the patient to today\'s queue in the next free slot. A full day cannot be overbooked.';

  @override
  String get apptBookSubtitle =>
      'Choose who, with whom and when. Available times come from the server.';

  @override
  String get apptStepPatient => '1. Patient';

  @override
  String get apptStepBranchDoctorType => '2. Branch, doctor and type';

  @override
  String get apptStepDateTime => '3. Date and time';

  @override
  String get apptStepReview => '3. Review';

  @override
  String get apptStepReviewConfirm => '4. Review and confirm';

  @override
  String get apptLoadingBranches => 'Loading branches…';

  @override
  String get apptBranchesLoadFailed => 'Branches could not be loaded.';

  @override
  String get apptNoActiveBranches => 'No active branches yet.';

  @override
  String get apptAddBranch => 'Add branch';

  @override
  String get apptAddDoctor => 'Add doctor';

  @override
  String get apptTypeField => 'Appointment type';

  @override
  String get apptLoadingTypes => 'Loading appointment types…';

  @override
  String get apptTypesLoadFailed => 'Appointment types could not be loaded.';

  @override
  String get apptNoTypesYet => 'No appointment types yet.';

  @override
  String get apptCreateType => 'Create appointment type';

  @override
  String apptTypeWithDuration(String name, Object minutes) {
    return '$name ($minutes min)';
  }

  @override
  String get apptChooseAllToSeeTimes =>
      'Choose a patient, branch, doctor, type and date to see times.';

  @override
  String get apptNoFreeTimesOnDate => 'No free times on this date.';

  @override
  String apptReviewWalkIn(String patient) {
    return '$patient will be added to today\'s queue.';
  }

  @override
  String apptReviewBooking(String patient, String date, String time) {
    return '$patient on $date at $time.';
  }

  @override
  String get apptCompleteSteps => 'Complete the steps above.';

  @override
  String get apptAddWalkIn => 'Add walk-in';

  @override
  String get apptConfirmBooking => 'Confirm booking';

  @override
  String get apptCancelTitle => 'Cancel appointment?';

  @override
  String get apptCancelCheckedInMessage =>
      'The patient has checked in. Cancelling removes them from the queue.';

  @override
  String get apptCancelMessage =>
      'The slot becomes free again. The booking stays on record.';

  @override
  String get apptCancelAction => 'Cancel appointment';

  @override
  String get apptCancelled => 'Appointment cancelled.';

  @override
  String get apptCreateInvoice => 'Create invoice';

  @override
  String get apptConfirmed => 'Appointment confirmed.';

  @override
  String get apptCheckIn => 'Check in';

  @override
  String get apptCheckedIn => 'Patient checked in.';

  @override
  String get apptReschedule => 'Reschedule';

  @override
  String get apptMarkNoShow => 'Mark no-show';

  @override
  String get apptMarkNoShowTitle => 'Mark as no-show?';

  @override
  String get apptNoShowMessage =>
      'The patient did not arrive. The slot is released.';

  @override
  String get apptMarkedNoShow => 'Marked as no-show.';

  @override
  String get apptCompleted => 'Appointment completed.';

  @override
  String get apptDoctorUnavailable =>
      'The doctor is unavailable at this time. Reschedule or cancel the appointment.';

  @override
  String get apptSectionAppointment => 'Appointment';

  @override
  String get apptReference => 'Reference';

  @override
  String get apptWhen => 'When';

  @override
  String get apptBookedVia => 'Booked via';

  @override
  String get apptRescheduledTo => 'Rescheduled to';

  @override
  String get apptRescheduledFrom => 'Rescheduled from';

  @override
  String get apptRescheduledNote => 'rescheduled';

  @override
  String get apptHistory => 'History';

  @override
  String get apptNoHistory => 'No history yet.';

  @override
  String get apptRescheduleTitle => 'Reschedule appointment';

  @override
  String apptRescheduleNow(String date, String time, String doctor) {
    return 'Now: $date $time with $doctor. The old booking is kept as history.';
  }

  @override
  String get apptDoctorNoTypes => 'This doctor offers no appointment types.';

  @override
  String apptTypeNotOffered(String type, String doctor) {
    return '$type is not offered by $doctor. Choose another type for the new booking.';
  }

  @override
  String get apptCurrentType => 'The current type';

  @override
  String get apptLoadingTimes => 'Loading times…';

  @override
  String get apptTimesLoadFailed => 'Could not load times.';

  @override
  String get apptPatientTabIntro =>
      'Visits and bookings at this clinic, newest first. No clinical notes are shown here.';

  @override
  String get apptBook => 'Book';

  @override
  String get apptPatientNoBookings => 'This patient has no bookings yet.';

  @override
  String get apptSourceWalkIn => 'Walk in';

  @override
  String get apptSourcePatientApp => 'Patient app';

  @override
  String get apptSourceClinicAdmin => 'Clinic admin';

  @override
  String get apptSourceDoctor => 'Doctor';

  @override
  String get apptSourceReception => 'Reception';

  @override
  String get apptSourceQueue => 'Queue';

  @override
  String get apptSourcePatient => 'Patient';

  @override
  String get apptSourceClinic => 'Clinic';

  @override
  String get apptSourceSystem => 'System';

  @override
  String get accessTabMembers => 'Members';

  @override
  String get accessTabRoles => 'Roles';

  @override
  String get accessTabMatrix => 'Permission matrix';

  @override
  String get accessRolesSubtitle =>
      'Each role starts from the standard permissions. The owner can add or remove permissions per role; the owner role itself cannot be changed.';

  @override
  String get accessCustomised => 'Customised';

  @override
  String get accessYouCanAssign => 'You can assign';

  @override
  String get accessEditPermissions => 'Edit permissions';

  @override
  String get accessRoleReset => 'Role returned to the standard permissions';

  @override
  String get accessPermissionsSaved => 'Permissions saved';

  @override
  String get accessReasonMin => 'Give a reason (at least 5 characters).';

  @override
  String accessPermissionsOf(String role) {
    return 'Permissions of $role';
  }

  @override
  String get accessDialogNote =>
      'Changes apply to everyone with this role at once and are recorded. Clinical records can still only be written by a doctor.';

  @override
  String get accessOwnerOnly => 'Owner only';

  @override
  String get accessAddedForClinic => 'Added for this clinic';

  @override
  String get accessRemovedForClinic => 'Removed for this clinic';

  @override
  String get accessReasonLabel => 'Reason for the change';

  @override
  String get accessUseStandard => 'Use standard permissions';

  @override
  String get accessMatrixSubtitle =>
      'What each role may do. Enforced by the server on every request.';

  @override
  String get accessPermission => 'Permission';

  @override
  String get accessAllowed => 'Allowed';

  @override
  String get accessNotAllowed => 'Not allowed';

  @override
  String get accessMembersSubtitle =>
      'People with access to this clinic. Their Firebase account is separate: removing access here never deletes it.';

  @override
  String get accessMembersEmptyTitle => 'No members';

  @override
  String get accessMembersEmptyMessage =>
      'Members appear here once invitations are accepted.';

  @override
  String accessYou(String name) {
    return '$name (you)';
  }

  @override
  String accessBranchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branch(es)',
    );
    return '$_temp0';
  }

  @override
  String accessMemberMeta(String role, String branches) {
    return '$role · $branches';
  }

  @override
  String get accessChangeRole => 'Change role';

  @override
  String get accessRoleUpdated => 'Role updated.';

  @override
  String get accessBranchAccess => 'Branch access';

  @override
  String get accessBranchAccessUpdated => 'Branch access updated.';

  @override
  String get accessNewRole => 'New role';

  @override
  String get refundsSubtitle =>
      'Requests, approvals and payouts. A refund never edits the original payment.';

  @override
  String get refundsEmptyTitle => 'No refunds';

  @override
  String get refundsEmptyMessage => 'Refunds are requested from a payment.';

  @override
  String get refundAdvance => 'Advance';

  @override
  String refundTitle(String amount) {
    return 'Refund $amount';
  }

  @override
  String get refundAdvanceCredit => 'advance credit';

  @override
  String get refundOriginalPayment => 'Original payment';

  @override
  String get refundRequestedAt => 'Requested';

  @override
  String get refundPaidBackBy => 'Paid back by';

  @override
  String get refundAttempts => 'Attempts';

  @override
  String get refundFailure => 'Failure';

  @override
  String get refundApproved => 'Refund approved.';

  @override
  String get refundAbandon => 'Abandon refund';

  @override
  String get refundRejectTitle => 'Reject refund';

  @override
  String get refundRejectMessage => 'The patient\'s payment stays as it is.';

  @override
  String get refundRejected => 'Refund rejected.';

  @override
  String get refundRetryPayout => 'Retry payout';

  @override
  String get refundRecordPayout => 'Record payout';

  @override
  String get refundRecordPayoutNote =>
      'Record how the money was actually paid back.';

  @override
  String get refundOutcome => 'Outcome';

  @override
  String get refundFailureReason => 'Failure reason (if failed)';

  @override
  String get refundUpdated => 'Refund updated.';

  @override
  String get expensesSubtitle => 'Clinic and branch spending with approval.';

  @override
  String get expensesEmptyTitle => 'No expenses';

  @override
  String get expensesEmptyMessage => 'Add an expense to track clinic spending.';

  @override
  String get expenseNew => 'New expense';

  @override
  String get expenseCategories => 'Categories';

  @override
  String get expenseNoVendor => 'no vendor';

  @override
  String get expenseAddCategoryFirst => 'Add an expense category first.';

  @override
  String get expenseEdit => 'Edit expense';

  @override
  String get expenseVendor => 'Vendor / payee';

  @override
  String get expensePaymentMethod => 'Payment method';

  @override
  String get expenseReceiptRef => 'Receipt / bill reference';

  @override
  String get expenseSavedDraft => 'Expense saved as a draft.';

  @override
  String get expenseUpdated => 'Expense updated.';

  @override
  String get expenseClinicWide => 'Clinic-wide';

  @override
  String get expenseReceiptReference => 'Receipt reference';

  @override
  String expensePaidBy(String date, String method) {
    return '$date by $method';
  }

  @override
  String get expenseSubmitForApproval => 'Submit for approval';

  @override
  String get expenseSubmitted => 'Expense submitted.';

  @override
  String get expenseApproved => 'Expense approved.';

  @override
  String get expenseRejectTitle => 'Reject expense';

  @override
  String get expenseRejectMessage => 'The submitter will see your reason.';

  @override
  String get expenseRejected => 'Expense rejected.';

  @override
  String get expenseRecord => 'Record';

  @override
  String get expenseCategoriesTitle => 'Expense categories';

  @override
  String get expenseCategoriesSubtitle =>
      'Rent, supplies, utilities and so on, as your clinic names them.';

  @override
  String get expenseAddCategory => 'Add category';

  @override
  String get expenseCategoryAdded => 'Category added.';

  @override
  String get expenseNoCategories => 'No categories';

  @override
  String get expenseNoCategoriesMessage =>
      'Add the categories your clinic uses.';

  @override
  String financeAsOf(String date) {
    return 'As of $date. Collections are money received, not profit.';
  }

  @override
  String get financePartialData => 'Partial data: narrow the period';

  @override
  String get financeCollected => 'Collected';

  @override
  String get financeNetCollected => 'Net collected';

  @override
  String get financeLast7Days => 'Last 7 days';

  @override
  String get financeThisMonth => 'This month';

  @override
  String get financeInvoiced => 'Invoiced';

  @override
  String get financeExpensesApproved => 'Expenses approved';

  @override
  String get financeExpensesPaid => 'Expenses paid';

  @override
  String financeOutstandingInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Outstanding ($count invoices)',
      one: 'Outstanding (1 invoice)',
    );
    return '$_temp0';
  }

  @override
  String financeOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Overdue ($count invoices)',
      one: 'Overdue (1 invoice)',
    );
    return '$_temp0';
  }

  @override
  String get financePaymentMethodsMonth => 'Payment methods this month';

  @override
  String get financeNoPaymentsMonth => 'No payments this month.';

  @override
  String get financeBranchWiseMonth => 'Branch-wise this month';

  @override
  String get financeNoActivityMonth => 'No activity this month.';

  @override
  String financeBranchLine(String invoiced, String refunded) {
    return 'Invoiced $invoiced · refunded $refunded';
  }

  @override
  String get financeDoctorRevenue => 'Consultation revenue by doctor (billed)';

  @override
  String get financeNoConsultationLines =>
      'No consultation lines billed this month.';

  @override
  String financeConsultationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count consultations',
      one: '1 consultation',
    );
    return '$_temp0';
  }

  @override
  String get financeOpenReports => 'Open reports';

  @override
  String get financeServicesTitle => 'Services and charges';

  @override
  String get financeServicesSubtitle =>
      'Prices and tax used when billing. Changing a price never alters a finalized invoice.';

  @override
  String get financeSearchServices => 'Search services';

  @override
  String get financeNoServices => 'No services yet';

  @override
  String get financeNoServicesMessage =>
      'Add consultation fees and other charges to start billing.';

  @override
  String get financeNewService => 'New service';

  @override
  String get financeEditService => 'Edit service';

  @override
  String get financeTaxRules => 'Tax rules';

  @override
  String financeServiceVersion(String version) {
    return 'version $version';
  }

  @override
  String get financePriceHistory => 'Price history';

  @override
  String financePriceVersion(String version, String amount) {
    return 'Version $version · $amount';
  }

  @override
  String get financeServiceAdded => 'Service added.';

  @override
  String get financeServiceUpdated => 'Service updated.';

  @override
  String get financeNoTaxExempt => 'No tax (exempt)';

  @override
  String get financeCurrentRule => 'Current rule';

  @override
  String get financeTaxConfigNote =>
      'Tax rates are your clinic\'s configuration. Have your accountant confirm them.';

  @override
  String get financeDefaultPrice => 'Default price';

  @override
  String get financeAmountInvalid => 'Enter an amount, e.g. 500 or 1250.50.';

  @override
  String get financeTaxRule => 'Tax rule';

  @override
  String get financeLoadingTaxRules => 'Loading tax rules…';

  @override
  String get financeTaxRulesFailed =>
      'Tax rules could not be loaded; the service can be saved without tax.';

  @override
  String get serviceCategoryConsultation => 'Consultation';

  @override
  String get serviceCategoryFollowUp => 'Follow up consultation';

  @override
  String get serviceCategoryRegistration => 'Registration';

  @override
  String get serviceCategoryProcedure => 'Procedure';

  @override
  String get serviceCategoryDiagnostic => 'Diagnostic';

  @override
  String get serviceCategoryLaboratory => 'Laboratory';

  @override
  String get serviceCategoryCustom => 'Custom';

  @override
  String get financeTaxRulesSubtitle =>
      'The product ships no tax rates. Enter the components your clinic charges and have them confirmed by your accountant or tax advisor.';

  @override
  String get financeNewTaxRule => 'New tax rule';

  @override
  String get financeTaxRuleName => 'Name (for example GST 18%)';

  @override
  String get financeFirstComponentName => 'First component name';

  @override
  String get financeFirstComponentRate => 'First component rate (%)';

  @override
  String get financeSecondComponentName => 'Second component name (optional)';

  @override
  String get financeSecondComponentRate => 'Second component rate (%)';

  @override
  String get financePricesAre => 'Prices are';

  @override
  String get taxModeExclusive => 'Exclusive';

  @override
  String get taxModeInclusive => 'Inclusive';

  @override
  String get financeRatesInvalid => 'Enter rates like 9 or 2.5.';

  @override
  String get financeTaxRuleAdded => 'Tax rule added.';

  @override
  String get financeNoTaxRules => 'No tax rules';

  @override
  String get financeNoTaxRulesMessage =>
      'Services are billed without tax until you add a rule.';

  @override
  String get financePriceIncludesTax => 'price includes tax';

  @override
  String get financeTaxAddedToPrice => 'tax added to price';

  @override
  String get financeReportCollections => 'Collections';

  @override
  String get financeReportBranchWise => 'Branch-wise';

  @override
  String get financeReportDoctorWise => 'Doctor-wise';

  @override
  String get financeReportsSubtitle =>
      'Aggregated by the server for the period you choose.';

  @override
  String get financeFromDate => 'From (YYYY-MM-DD)';

  @override
  String get financeToDate => 'To (YYYY-MM-DD)';

  @override
  String get financeDatesInvalid => 'Use dates like 2026-06-01.';

  @override
  String get financeTooManyRecords =>
      'Too many records for this period. Narrow the dates for complete figures.';

  @override
  String get financeByMethod => 'By method';

  @override
  String get financeByStatus => 'By status';

  @override
  String get financeByCategory => 'By category';

  @override
  String get financeAgeing => 'Ageing';

  @override
  String get financeNoRecords => 'No records in this period.';

  @override
  String get reportColPeriod => 'Period';

  @override
  String get reportColInvoiceNumber => 'Invoice number';

  @override
  String get reportColPatientName => 'Patient name';

  @override
  String get reportColPatientMrn => 'Patient MRN';

  @override
  String get reportColDaysOverdue => 'Days overdue';

  @override
  String get reportColInvoices => 'Invoices';

  @override
  String get reportColCurrent => 'Current';

  @override
  String get reportColDays1to30 => '1–30 days';

  @override
  String get reportColDays31to60 => '31–60 days';

  @override
  String get reportColDays61to90 => '61–90 days';

  @override
  String get reportColOver90 => 'Over 90 days';

  @override
  String get reportColApprovedAndPaid => 'Approved and paid';

  @override
  String get reportColRevenue => 'Revenue';

  @override
  String get reportColConsultations => 'Consultations';

  @override
  String get reportColAmountPaid => 'Amount paid';

  @override
  String get reportColTotal => 'Total';

  @override
  String get reportColBranchName => 'Branch';

  @override
  String get reportColDoctor => 'Doctor';

  @override
  String commonRequiredMinChars(String label, int min) {
    return '$label is required (at least $min characters).';
  }

  @override
  String get complianceStatusEvidenceNeeded => 'Evidence needed';

  @override
  String get complianceStatusEvidenceApproved => 'Evidence approved';

  @override
  String get complianceReadinessUnconfirmed =>
      'Waiting for a reviewer to confirm which registers apply to your clinic.';

  @override
  String get complianceReadinessAwaitingLegal =>
      'The registers that apply have not been validated by counsel yet.';

  @override
  String get complianceReadinessIncomplete =>
      'Some requirements still need evidence or review.';

  @override
  String get complianceReadinessAllApproved =>
      'All required evidence has been approved by a reviewer. This is not a certification and not legal advice.';

  @override
  String get complianceReadinessNoCountry =>
      'Your clinic has no legal country yet. Contact support.';

  @override
  String get complianceValid => 'Valid';

  @override
  String get complianceExpiringSoon => 'Expiring soon';

  @override
  String get complianceNoEndDate => 'No end date recorded';

  @override
  String get complianceVerifiedByReviewer => 'Verified by reviewer';

  @override
  String get complianceRejectedByReviewer => 'Rejected by reviewer';

  @override
  String get complianceNotVerified => 'Not verified';

  @override
  String get complianceKindLicense => 'License';

  @override
  String get complianceKindRegistration => 'Registration';

  @override
  String get complianceKindCertificate => 'Certificate';

  @override
  String get complianceKindPolicy => 'Policy';

  @override
  String get complianceKindAssessment => 'Assessment';

  @override
  String get complianceKindAgreement => 'Agreement';

  @override
  String get complianceKindOther => 'Other';

  @override
  String get complianceKindFacilityLicense => 'Facility license';

  @override
  String get complianceKindFacilityRegistration => 'Facility registration';

  @override
  String get complianceKindPractitionerRegistration =>
      'Practitioner registration';

  @override
  String get complianceKindPractitionerLicense => 'Practitioner license';

  @override
  String get complianceSubjectFacility => 'Facility';

  @override
  String get complianceSubjectPractitioner => 'Practitioner';

  @override
  String get complianceSubjectPlatform => 'Platform';

  @override
  String get complianceCategoryStatutory => 'Statutory';

  @override
  String get complianceCategoryContractual => 'Contractual';

  @override
  String get complianceCategoryPlatformControl => 'Platform control';

  @override
  String get complianceCategoryOptionalIntegration => 'Optional integration';

  @override
  String get complianceSubtitle =>
      'Evidence for the registers that apply to your clinic. A platform reviewer approves evidence.';

  @override
  String get complianceNoRegistersForCountry =>
      'No registers for your country yet';

  @override
  String get complianceRegistersAppearHere =>
      'Registers appear here once your country has them.';

  @override
  String complianceVersion(String version) {
    return 'Version $version';
  }

  @override
  String get complianceValidatedByCounsel => 'Validated by counsel';

  @override
  String get complianceNotValidatedByCounsel => 'Not validated by counsel';

  @override
  String get complianceAppliesToClinic => 'Applies to your clinic';

  @override
  String get complianceDoesNotApply => 'Does not apply';

  @override
  String get complianceApplicabilityNotConfirmed =>
      'Applicability not confirmed';

  @override
  String get complianceRecordedNotApply =>
      'A reviewer has recorded that this register does not apply.';

  @override
  String get complianceMustConfirmApplies =>
      'A reviewer must confirm that this register applies before you can add evidence.';

  @override
  String get complianceNeededBeforeGoLive => 'Needed before go-live';

  @override
  String complianceExpiredOn(String date) {
    return 'Expired on $date';
  }

  @override
  String complianceApprovalValidUntil(String date) {
    return 'Approval valid until $date';
  }

  @override
  String complianceValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get complianceRequirementChanged =>
      'This requirement changed after it was approved. New evidence is needed.';

  @override
  String complianceReviewerNote(String note) {
    return 'Reviewer note: $note';
  }

  @override
  String get complianceUploadEvidence => 'Upload evidence';

  @override
  String get complianceUploadNewEvidence => 'Upload new evidence';

  @override
  String get complianceDownloadFile => 'Download file';

  @override
  String get complianceFileDownloaded => 'File downloaded.';

  @override
  String get complianceEvidenceSubmitted => 'Evidence submitted for review.';

  @override
  String get complianceEnterExpiryDate => 'Enter the expiry date.';

  @override
  String get complianceDateFormatHint => 'Use the format 2027-03-31.';

  @override
  String get complianceDocumentType => 'Document type';

  @override
  String get complianceFieldTitle => 'Title';

  @override
  String get complianceEnterTitle => 'Enter a title.';

  @override
  String get complianceDocumentNumberOptional => 'Document number (optional)';

  @override
  String get complianceValidUntilField => 'Valid until (YYYY-MM-DD)';

  @override
  String get complianceValidUntilOptionalField =>
      'Valid until (optional, YYYY-MM-DD)';

  @override
  String get complianceChooseFile => 'Choose file';

  @override
  String get complianceChangeFile => 'Change file';

  @override
  String get complianceFileTypesHint => 'PDF, PNG or JPEG, up to 3 MB';

  @override
  String get complianceChooseAFile => 'Choose a file.';

  @override
  String get complianceCredentialsAndLicences => 'Credentials and licences';

  @override
  String complianceValidCount(String count) {
    return 'Valid: $count';
  }

  @override
  String complianceExpiringSoonCount(String count) {
    return 'Expiring soon: $count';
  }

  @override
  String complianceExpiredCount(String count) {
    return 'Expired: $count';
  }

  @override
  String complianceNotVerifiedCount(String count) {
    return 'Not verified: $count';
  }

  @override
  String get complianceAddCredential => 'Add credential';

  @override
  String get complianceCredentialSaved => 'Credential saved.';

  @override
  String get complianceNoCredentialsYet => 'No credentials recorded yet.';

  @override
  String get complianceNoCredentials => 'No credentials recorded.';

  @override
  String complianceCredentialLine(String authority, String number) {
    return '$authority · No. $number';
  }

  @override
  String complianceCredentialLineValid(
    String authority,
    String number,
    String date,
  ) {
    return '$authority · No. $number · valid until $date';
  }

  @override
  String get complianceAttachDocument => 'Attach document';

  @override
  String get complianceDocumentSubmitted => 'Document submitted for review.';

  @override
  String get complianceArchive => 'Archive';

  @override
  String get complianceArchiveCredentialTitle => 'Archive this credential?';

  @override
  String get complianceArchiveCredentialMessage =>
      'It will no longer be tracked or raise expiry alerts.';

  @override
  String get complianceCredentialArchived => 'Credential archived.';

  @override
  String get complianceEnterName => 'Enter a name.';

  @override
  String get complianceEnterAuthorityCode => 'Enter the authority code.';

  @override
  String get complianceEnterAuthorityName => 'Enter the authority name.';

  @override
  String get complianceEnterNumber => 'Enter the number.';

  @override
  String get complianceAppliesTo => 'Applies to';

  @override
  String get complianceFacilityName => 'Facility name';

  @override
  String get compliancePractitionerName => 'Practitioner name';

  @override
  String get complianceAuthorityCodeField => 'Authority code (e.g. DHA, NMC)';

  @override
  String get complianceIssuingAuthority => 'Issuing authority';

  @override
  String get complianceLicenceNumber => 'Licence or registration number';

  @override
  String get complianceRegistersTitle => 'Compliance registers';

  @override
  String get complianceRegistersSubtitle =>
      'Country, jurisdiction and authority registers, and the evidence clinics submit against them.';

  @override
  String get complianceSeedBaseline => 'Seed baseline registers';

  @override
  String get complianceSeedDone =>
      'Baseline registers checked. Existing registers were not changed.';

  @override
  String get complianceEvidenceWaiting => 'Evidence waiting for review';

  @override
  String get complianceNothingWaiting => 'Nothing is waiting for review.';

  @override
  String get complianceCredentialDocument => 'Credential document';

  @override
  String complianceQueueSubtitle(String clinic, String when) {
    return 'Clinic $clinic · submitted $when';
  }

  @override
  String get complianceReview => 'Review';

  @override
  String get complianceRegisters => 'Registers';

  @override
  String get complianceNoRegistersYet => 'No registers yet';

  @override
  String get complianceSeedToStart => 'Seed the baseline registers to start.';

  @override
  String complianceRequirementsCount(int count, String authority) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$authority · $count requirements',
    );
    return '$_temp0';
  }

  @override
  String get complianceClinicTitle => 'Clinic compliance';

  @override
  String get complianceApplicabilityMessage =>
      'This decides whether the register applies to this clinic. It is recorded with your reason.';

  @override
  String get complianceApplicabilityUpdated => 'Applicability updated.';

  @override
  String get complianceApplies => 'Applies';

  @override
  String get complianceNotConfirmed => 'Not confirmed';

  @override
  String get complianceConfirmApplies => 'Confirm it applies';

  @override
  String get complianceConfirmAppliesTitle =>
      'Confirm that this register applies?';

  @override
  String get complianceMarkNotApplicable => 'Mark not applicable';

  @override
  String get complianceMarkRegisterNaTitle =>
      'Mark this register not applicable?';

  @override
  String get complianceResetUnknown => 'Reset to unknown';

  @override
  String get complianceResetTitle => 'Reset applicability?';

  @override
  String get complianceRejectEvidenceTitle => 'Reject this evidence?';

  @override
  String get complianceRejectEvidenceMessage =>
      'The clinic will see your reason and can upload new evidence.';

  @override
  String get complianceReject => 'Reject';

  @override
  String get complianceApproveEvidenceTitle => 'Approve this evidence?';

  @override
  String get complianceApproveEvidenceMessage =>
      'Only approve after you have checked the document. The approval expires with the document.';

  @override
  String get complianceApprove => 'Approve';

  @override
  String get complianceEvidenceApproved => 'Evidence approved.';

  @override
  String get complianceEvidenceRejected => 'Evidence rejected.';

  @override
  String get complianceRecordedWithReason =>
      'This is recorded with your reason.';

  @override
  String get complianceRequirementUpdated => 'Requirement updated.';

  @override
  String get complianceMarkRequirementNaTitle =>
      'Mark this requirement not applicable?';

  @override
  String get complianceAskEvidenceAgain => 'Ask for evidence again';

  @override
  String get complianceReopenTitle => 'Reopen this requirement?';

  @override
  String get complianceCredentials => 'Credentials';

  @override
  String get complianceVerify => 'Verify';

  @override
  String get complianceCredentialVerified => 'Credential verified.';

  @override
  String get complianceRejectCredentialTitle => 'Reject this credential?';

  @override
  String get complianceRejectCredentialMessage =>
      'The clinic will see your reason.';

  @override
  String get complianceCredentialRejected => 'Credential rejected.';

  @override
  String get planNoTrial => 'No trial';

  @override
  String planTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String planDoctorsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doctors',
      one: '1 doctor',
    );
    return '$_temp0';
  }

  @override
  String planBranchesLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches',
      one: '1 branch',
    );
    return '$_temp0';
  }

  @override
  String planStaffLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count staff',
      one: '1 staff',
    );
    return '$_temp0';
  }

  @override
  String planPatientsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patients',
      one: '1 patient',
    );
    return '$_temp0';
  }

  @override
  String get planUnlimitedDoctors => 'Unlimited doctors';

  @override
  String get planUnlimitedBranches => 'Unlimited branches';

  @override
  String get planUnlimitedStaff => 'Unlimited staff';

  @override
  String get planUnlimitedPatients => 'Unlimited patients';

  @override
  String get planUnlimited => 'Unlimited';

  @override
  String get planLimitMaxBranches => 'Max branches';

  @override
  String get planLimitMaxDoctors => 'Max doctors';

  @override
  String get planLimitMaxStaff => 'Max staff';

  @override
  String get planLimitMaxPatients => 'Max patients';

  @override
  String get planFeatureAppointments => 'Appointments';

  @override
  String get planFeaturePatientManagement => 'Patient management';

  @override
  String get planFeatureDoctorWorkspace => 'Doctor workspace';

  @override
  String get planFeaturePrescriptions => 'Prescriptions';

  @override
  String get planFeatureBilling => 'Billing';

  @override
  String get planFeatureReports => 'Reports';

  @override
  String get planFeatureLaboratory => 'Laboratory';

  @override
  String get planFeaturePatientMobileApp => 'Patient mobile app';

  @override
  String get planFeatureMultipleBranches => 'Multiple branches';

  @override
  String get planFeatureAdvancedAnalytics => 'Advanced analytics';

  @override
  String planPerInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'per month',
      'yearly': 'per year',
      'other': 'per $interval',
    });
    return '$_temp0';
  }

  @override
  String planPriceEveryInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price per month',
      'yearly': '$price per year',
      'other': '$price per $interval',
    });
    return '$_temp0';
  }

  @override
  String planPricePerLabel(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'Price per month',
      'yearly': 'Price per year',
      'other': 'Price per $interval',
    });
    return '$_temp0';
  }

  @override
  String countOfTotal(int count, int total) {
    return '$count of $total';
  }

  @override
  String get plansTitle => 'Subscription plans';

  @override
  String get plansSubtitle =>
      'The plan catalogue: price, usage limits and included features. Limits are enforced by the backend.';

  @override
  String get plansNounMany => 'plans';

  @override
  String get plansNounOne => 'plan';

  @override
  String get plansInCatalogue => 'Plans in catalogue';

  @override
  String get plansActive => 'Active plans';

  @override
  String get plansInactive => 'Inactive plans';

  @override
  String get plansLiveSubscriptions => 'Live subscriptions';

  @override
  String get fieldBilling => 'Billing';

  @override
  String get plansAllIntervals => 'All intervals';

  @override
  String get plansEmptyTitle => 'No plans yet';

  @override
  String get plansEmptyMessage =>
      'Create a plan, then activate it so tenants can be assigned to it.';

  @override
  String get planNew => 'New plan';

  @override
  String planRowSemantic(String name, String status) {
    return 'Plan $name, $status';
  }

  @override
  String get fieldTrial => 'Trial';

  @override
  String get fieldLimits => 'Limits';

  @override
  String get fieldFeatures => 'Features';

  @override
  String get fieldClinics => 'Clinics';

  @override
  String get fieldUpdated => 'Updated';

  @override
  String planVersionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get planPricingSection => 'Pricing and billing';

  @override
  String get fieldBillingInterval => 'Billing interval';

  @override
  String get fieldCurrency => 'Currency';

  @override
  String get fieldTrialPeriod => 'Trial period';

  @override
  String get planUsageLimits => 'Usage limits';

  @override
  String planIncludedCount(int count) {
    return 'Included ($count)';
  }

  @override
  String get planNoFeatures => 'No features included.';

  @override
  String planNotIncludedCount(int count) {
    return 'Not included ($count)';
  }

  @override
  String get planRecordSection => 'Record';

  @override
  String get fieldPlanId => 'Plan ID';

  @override
  String get fieldVersion => 'Version';

  @override
  String get fieldLastUpdated => 'Last updated';

  @override
  String planIdSubtitle(String id) {
    return 'Plan $id';
  }

  @override
  String get planDeactivateTitle => 'Deactivate plan?';

  @override
  String get planDeactivateMessage =>
      'New subscriptions can no longer use this plan. Plans with live subscriptions cannot be deactivated.';

  @override
  String get planDeactivated => 'Plan deactivated.';

  @override
  String get planActivated => 'Plan activated.';

  @override
  String get planClinicsOnPlan => 'Clinics on this plan';

  @override
  String get planFeaturesIncluded => 'Features included';

  @override
  String get planNoLiveSubscriptions => 'No live subscriptions use this plan.';

  @override
  String planClinicSemantic(String name) {
    return 'Clinic $name';
  }

  @override
  String get fieldSubscription => 'Subscription';

  @override
  String get planIncluded => 'Included';

  @override
  String get planNotIncluded => 'Not included';

  @override
  String get planWholeNumber => 'Enter a whole number (0 or more).';

  @override
  String get planPriceInvalid => 'Enter an amount in rupees, e.g. 999.00.';

  @override
  String get formFixFields =>
      'Some fields need attention. Check the form above.';

  @override
  String get planSaveFailed =>
      'The plan could not be saved. Check the plan list before trying again.';

  @override
  String get planEdit => 'Edit plan';

  @override
  String get planEditSubtitle =>
      'Saving creates a new plan version. Existing subscriptions keep the terms they were assigned with.';

  @override
  String get planNewSubtitle =>
      'New plans start inactive. Activate the plan when it is ready to be assigned.';

  @override
  String get planDetailsSection => 'Plan details';

  @override
  String get planName => 'Plan name';

  @override
  String get planNameInvalid => 'Enter a name (2–80 characters).';

  @override
  String get planDescriptionHelper =>
      'Shown to platform admins when assigning plans.';

  @override
  String planPriceField(String currency) {
    return 'Price ($currency)';
  }

  @override
  String get planTrialDaysField => 'Trial (days)';

  @override
  String get planTrialHelper => '0 for no trial.';

  @override
  String get planLimitsHelp => 'Leave a limit empty for unlimited.';

  @override
  String get planCreate => 'Create plan';

  @override
  String get labFlagLow => 'Low';

  @override
  String get labFlagHigh => 'High';

  @override
  String get labFlagAbnormal => 'Abnormal';

  @override
  String get labFlagCriticalLow => 'Critical low';

  @override
  String get labFlagCriticalHigh => 'Critical high';

  @override
  String get labFlagCritical => 'Critical';

  @override
  String get labFlagUnitMismatch => 'Unit differs from range';

  @override
  String get labFlagNoRange => 'No reference range';

  @override
  String get labFlagNormal => 'Normal';

  @override
  String get labTileOrdersToday => 'Orders today';

  @override
  String get labTileOpenOrders => 'Open orders';

  @override
  String get labTileSamplesToCollect => 'Samples to collect';

  @override
  String get labTileInProcessing => 'In processing';

  @override
  String get labTileAwaitingVerification => 'Awaiting verification';

  @override
  String get labTileReportsPublished => 'Reports published';

  @override
  String get labTileRecollections => 'Recollections needed';

  @override
  String get labTileSamplesRejected => 'Samples rejected';

  @override
  String get labTileUrgentOpen => 'Urgent or emergency open';

  @override
  String get labDashboardSubtitle =>
      'Live counts from laboratory orders and samples.';

  @override
  String get labTruncated =>
      'Very many orders match; figures cover the most recent ones only.';

  @override
  String get labDefinitions => 'Definitions';

  @override
  String get labOrdersTitle => 'Laboratory orders';

  @override
  String get labOrdersSubtitle =>
      'Requests from doctors and the laboratory desk.';

  @override
  String get labOrderSearchHint => 'Order number (exact)';

  @override
  String get labPriority => 'Priority';

  @override
  String get labOrdersEmptyTitle => 'No laboratory orders';

  @override
  String get labOrdersEmptyMessage =>
      'Orders appear here when a doctor or the desk requests tests.';

  @override
  String get labNewOrder => 'New order';

  @override
  String get labPriorityRoutine => 'Routine';

  @override
  String get labPriorityUrgent => 'Urgent';

  @override
  String get labPriorityEmergency => 'Emergency';

  @override
  String get labAddTestsFirst => 'Add tests to the catalogue first.';

  @override
  String labNewOrderFor(String patient) {
    return 'New order for $patient';
  }

  @override
  String get labCreateOrder => 'Create order';

  @override
  String get labTest => 'Test';

  @override
  String get labOrderCreated => 'Order created';

  @override
  String get labAccept => 'Accept';

  @override
  String get labRejectOrder => 'Reject this order';

  @override
  String get labAddSample => 'Add sample';

  @override
  String get labSampleAdded => 'Sample added';

  @override
  String get labVerifyResults => 'Verify results';

  @override
  String get labReturnForCorrection => 'Return for correction';

  @override
  String get labReturned => 'Returned';

  @override
  String get labPublishReport => 'Publish report';

  @override
  String get labReportPublished => 'Report published';

  @override
  String get labSubmitForVerification => 'Submit for verification';

  @override
  String get labSubmittedForVerification => 'Submitted for verification';

  @override
  String get labUploadExternal => 'Upload external report';

  @override
  String get labCancelOrder => 'Cancel order';

  @override
  String get labCancelThisOrder => 'Cancel this order';

  @override
  String get labOrderCancelled => 'Order cancelled';

  @override
  String get labOrder => 'Order';

  @override
  String get labRequestedBy => 'Requested by';

  @override
  String get labDesk => 'Laboratory desk';

  @override
  String get labCreated => 'Created';

  @override
  String get labSource => 'Source';

  @override
  String get labExternalLab => 'External laboratory';

  @override
  String get labInHouseLab => 'In-house laboratory';

  @override
  String get labRejectedCancelled => 'Rejected / cancelled';

  @override
  String get labTests => 'Tests';

  @override
  String get labFastingRequired => 'Fasting required';

  @override
  String get labEnterResults => 'Enter results';

  @override
  String get labSamples => 'Samples';

  @override
  String get labNoSamples => 'No samples yet.';

  @override
  String get labReportUploaded =>
      'Report uploaded. A colleague must review it before it is published.';

  @override
  String get labResultsSavedDraft => 'Results saved as a draft';

  @override
  String labCollectSample(String number) {
    return 'Collect sample $number';
  }

  @override
  String get labRecordCollection => 'Record collection';

  @override
  String get labCollectNote =>
      'Check the patient\'s identity first: ask them to confirm their name and enter the patient number printed on their card.';

  @override
  String get labConfirmMrn => 'Patient number (confirm identity)';

  @override
  String get labSampleLabel => 'Sample label / barcode';

  @override
  String get labSampleCollectedMsg => 'Sample collected';

  @override
  String labRejectSampleTitle(String number) {
    return 'Reject sample $number';
  }

  @override
  String get labRejectSample => 'Reject sample';

  @override
  String get labSampleRejectedMsg =>
      'Sample rejected. Recollection is required.';

  @override
  String labSampleLabelValue(String identifier) {
    return 'Label $identifier';
  }

  @override
  String labSampleCollectedAt(String date) {
    return 'Collected $date';
  }

  @override
  String get labCollect => 'Collect';

  @override
  String get labRecollectionRequested => 'Recollection requested';

  @override
  String get labRequestRecollection => 'Request recollection';

  @override
  String labMustBeNumber(String name) {
    return '$name must be a number.';
  }

  @override
  String get labEnterOneValue => 'Enter at least one value.';

  @override
  String labResultsTitle(String test) {
    return 'Results: $test';
  }

  @override
  String get labSaveDraft => 'Save draft';

  @override
  String get labResults => 'Results';

  @override
  String get labAmend => 'Amend';

  @override
  String labAmendedRevision(String revision, String reason) {
    return 'Amended: revision $revision. $reason';
  }

  @override
  String get labNoRangeConfigured => 'No reference range configured';

  @override
  String labRangeUpTo(String high) {
    return 'up to $high';
  }

  @override
  String labRangeFrom(String low) {
    return 'from $low';
  }

  @override
  String labReferenceRange(String range) {
    return 'Reference $range';
  }

  @override
  String labReferenceRangeWithSource(String range, String source) {
    return 'Reference $range ($source)';
  }

  @override
  String get labAmendWhy => 'Why is this being amended?';

  @override
  String get labAmendNote =>
      'The previous values are kept. The amended results must be verified by someone else before the report is republished.';

  @override
  String get labAmendmentSaved => 'Amendment saved. Verification is required.';

  @override
  String labReportVersion(String number, String version) {
    return '$number · version $version';
  }

  @override
  String get labNotReviewed => 'Not yet reviewed by this clinic';

  @override
  String labPublishedAt(String date) {
    return 'Published $date';
  }

  @override
  String get labReportDownloaded => 'Report downloaded';

  @override
  String get labTestsTitle => 'Laboratory tests';

  @override
  String get labTestsSubtitle =>
      'The catalogue. Reference ranges are set by this clinic and always carry their source.';

  @override
  String get labTestSearchHint => 'Test name';

  @override
  String get labNoTests => 'No tests yet';

  @override
  String get labNoTestsMessage => 'Add the tests your laboratory offers.';

  @override
  String get labAddTest => 'Add test';

  @override
  String labTurnaroundHours(String hours) {
    return '$hours h';
  }

  @override
  String get labCategoryHematology => 'Hematology';

  @override
  String get labCategoryBiochemistry => 'Biochemistry';

  @override
  String get labCategoryClinicalPathology => 'Clinical pathology';

  @override
  String get labCategoryMicrobiology => 'Microbiology';

  @override
  String get labCategorySerology => 'Serology';

  @override
  String get labCategoryImmunology => 'Immunology';

  @override
  String get labCategoryOther => 'Other';

  @override
  String get labSampleBlood => 'Blood';

  @override
  String get labSampleSerum => 'Serum';

  @override
  String get labSamplePlasma => 'Plasma';

  @override
  String get labSampleUrine => 'Urine';

  @override
  String get labSampleStool => 'Stool';

  @override
  String get labSampleSwab => 'Swab';

  @override
  String get labSampleSputum => 'Sputum';

  @override
  String get labSampleTissue => 'Tissue';

  @override
  String get labSampleCsf => 'CSF';

  @override
  String get labAddTestTitle => 'Add a laboratory test';

  @override
  String get labAddTestNote =>
      'This form adds a test with one measured value. Use the reference range fields only with figures approved by your laboratory.';

  @override
  String get labCode => 'Code';

  @override
  String get labSampleType => 'Sample type';

  @override
  String get labTurnaround => 'Turnaround (hours)';

  @override
  String labPrice(String currency) {
    return 'Price ($currency)';
  }

  @override
  String get labMeasuredValueName => 'Measured value name';

  @override
  String get labUnit => 'Unit';

  @override
  String get labReferenceLow => 'Reference low';

  @override
  String get labReferenceHigh => 'Reference high';

  @override
  String get labReferenceSource => 'Reference source';

  @override
  String get labTurnaroundWhole => 'Turnaround must be a whole number.';

  @override
  String get labTestAdded => 'Test added';

  @override
  String get labExternalTitle => 'External laboratories';

  @override
  String get labExternalSubtitle =>
      'Laboratories that run tests this clinic does not. Their reports are labelled as external.';

  @override
  String get labAddLaboratory => 'Add laboratory';

  @override
  String get labAddExternalTitle => 'Add an external laboratory';

  @override
  String get labContactPerson => 'Contact person';

  @override
  String get labLaboratoryAdded => 'Laboratory added';

  @override
  String get labNoExternal => 'No external laboratories yet.';

  @override
  String get addressSection => 'Address';

  @override
  String get addressLine1 => 'Address line 1';

  @override
  String get addressLine2 => 'Address line 2';

  @override
  String get addressCity => 'City';

  @override
  String get addressState => 'State';

  @override
  String get addressPostalCode => 'PIN / postal code';

  @override
  String get addressPinCode => 'PIN code';

  @override
  String get branchesSubtitle =>
      'Locations of your clinic. Limits come from your subscription.';

  @override
  String get branchesSearchHint => 'Search name or code';

  @override
  String get branchesEmptyTitle => 'No branches yet';

  @override
  String get branchesEmptyMessage =>
      'Create your first branch to start assigning doctors and staff.';

  @override
  String get branchNew => 'New branch';

  @override
  String branchCodeLine(String code, String id) {
    return 'Code $code · $id';
  }

  @override
  String get branchDeactivateTitle => 'Deactivate branch?';

  @override
  String get branchDeactivateMessage =>
      'The branch stays on record with its history but can no longer be used. A clinic needs at least one active branch.';

  @override
  String get branchDeactivated => 'Branch deactivated.';

  @override
  String get branchActivated => 'Branch activated.';

  @override
  String get branchTimeZone => 'Time zone';

  @override
  String get branchClinicDefault => 'Clinic default';

  @override
  String get branchOperatingHours => 'Operating hours';

  @override
  String get branchUsesClinicHours => 'Uses the clinic hours.';

  @override
  String branchDoctorsCount(int count) {
    return 'Doctors ($count)';
  }

  @override
  String get branchNoDoctors => 'No doctors assigned.';

  @override
  String branchStaffCount(int count) {
    return 'Staff ($count)';
  }

  @override
  String get branchNoStaff => 'No staff assigned.';

  @override
  String get branchEditTitle => 'Edit branch';

  @override
  String get branchName => 'Branch name';

  @override
  String get branchCode => 'Branch code';

  @override
  String get branchCodeInvalid => 'Use 2–12 letters, digits or hyphens.';

  @override
  String get branchOwnHours => 'This branch has its own hours';

  @override
  String get branchOwnHoursHelp => 'Otherwise it follows the clinic hours.';

  @override
  String get branchCreate => 'Create branch';

  @override
  String get branchTypeMain => 'Main';

  @override
  String get branchTypeSatellite => 'Satellite';

  @override
  String get branchTypeClinic => 'Clinic';

  @override
  String get branchTypeDiagnostic => 'Diagnostic';

  @override
  String get branchTypeOther => 'Other';

  @override
  String get clinicTypeGeneralMedicine => 'General medicine';

  @override
  String get clinicTypePaediatrics => 'Paediatrics';

  @override
  String get clinicTypeDentistry => 'Dentistry';

  @override
  String get clinicTypeDermatology => 'Dermatology';

  @override
  String get clinicTypeGynaecology => 'Gynaecology';

  @override
  String get clinicTypePhysiotherapy => 'Physiotherapy';

  @override
  String get clinicTypeMultiSpecialty => 'Multi specialty';

  @override
  String get clinicTypeOther => 'Other';

  @override
  String get clinicProfileEditTitle => 'Edit clinic profile';

  @override
  String get clinicProfileEditSubtitle =>
      'Identity, ownership and verification status cannot be edited here.';

  @override
  String get clinicProfileLogoUpdated => 'Logo updated.';

  @override
  String get clinicProfileLogo => 'Logo';

  @override
  String get clinicProfileUploadLogo => 'Upload logo';

  @override
  String get clinicProfileChangeLogo => 'Change logo';

  @override
  String get clinicProfileLogoHelp => 'PNG, JPEG or WebP, up to 512 KB.';

  @override
  String get clinicProfileClinic => 'Clinic';

  @override
  String get clinicProfileName => 'Clinic name';

  @override
  String get clinicProfileSpecialities => 'Specialities (comma separated)';

  @override
  String get clinicProfileWebsite => 'Website';

  @override
  String get clinicProfileContact => 'Contact';

  @override
  String get clinicProfileAltEmail => 'Alternate email';

  @override
  String get clinicProfileAltPhone => 'Alternate phone';

  @override
  String get settingsTimeZoneRequired => 'Choose the clinic time zone.';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get settingsSubtitleEdit =>
      'Regional settings and operating hours. Branches can override the hours.';

  @override
  String get settingsSubtitleView =>
      'You can view these settings; only clinic owners and admins can change them.';

  @override
  String get settingsChooseTimeZone =>
      'Choose your clinic time zone. It is never assumed.';

  @override
  String get settingsRegional => 'Regional';

  @override
  String get settingsCurrency => 'Currency';

  @override
  String get settingsCurrencyHelp => 'Set by the clinic\'s country.';

  @override
  String get settingsDefaultAppointment => 'Default appointment (minutes)';

  @override
  String get settingsDefaultConsultation => 'Default consultation (minutes)';

  @override
  String get settingsDoctorPolicy => 'Doctor policy';

  @override
  String get settingsRequireRegistration =>
      'Require a medical registration number for every doctor';

  @override
  String get settingsWeeklyHours => 'Weekly operating hours';

  @override
  String get settingsHolidays => 'Holidays';

  @override
  String get settingsAddHoliday => 'Add holiday';

  @override
  String get settingsNoHolidays => 'No holidays.';

  @override
  String get settingsHolidayName => 'Holiday name';

  @override
  String get settingsHolidayNameHint => 'e.g. Republic Day';

  @override
  String get settingsRemoveHoliday => 'Remove holiday';

  @override
  String get settingsSpecialDays => 'Special working days';

  @override
  String get settingsAddDay => 'Add day';

  @override
  String get settingsNoSpecialDays =>
      'None. Special days are one-off openings, e.g. a Sunday camp (10:00–13:00 by default).';

  @override
  String get settingsRemoveSpecialDay => 'Remove special day';

  @override
  String get settingsSave => 'Save settings';

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNameMr => 'Marathi';

  @override
  String get languageNameTa => 'Tamil';

  @override
  String get languageNameTe => 'Telugu';

  @override
  String get languageNameBn => 'Bengali';

  @override
  String get languageNameGu => 'Gujarati';

  @override
  String get languageNameKn => 'Kannada';

  @override
  String get languageNameMl => 'Malayalam';

  @override
  String get languageNamePa => 'Punjabi';

  @override
  String get patientTabOverview => 'Overview';

  @override
  String get patientTabHistory => 'Medical history';

  @override
  String get patientTabAllergies => 'Allergies';

  @override
  String get patientTabMedications => 'Medications';

  @override
  String get patientTabAlerts => 'Alerts';

  @override
  String get patientTabConsent => 'Consent';

  @override
  String get patientTabDocuments => 'Documents';

  @override
  String get patientTabIdentity => 'Identity';

  @override
  String get patientTabAudit => 'Audit';

  @override
  String patientHeaderSubtitle(String mrn, String birth, String sex) {
    return '$mrn · $birth · $sex';
  }

  @override
  String get patientBilling => 'Billing';

  @override
  String get patientArchive => 'Archive';

  @override
  String get patientActivated => 'Patient activated.';

  @override
  String get patientDeactivated => 'Patient deactivated.';

  @override
  String get patientDeactivateTitle => 'Deactivate patient?';

  @override
  String get patientDeactivateMessage => 'The record and its history are kept.';

  @override
  String get patientArchived => 'Patient archived.';

  @override
  String get patientArchiveTitle => 'Archive patient?';

  @override
  String get patientArchiveMessage =>
      'Archived records stay on file but cannot be changed or reactivated.';

  @override
  String patientAlertLine(String title, String message) {
    return '$title: $message';
  }

  @override
  String get patientNoAllergyInfo =>
      'No allergy information recorded. This does not mean the patient has no known allergies.';

  @override
  String patientAllergyBanner(String list) {
    return 'Allergies: $list';
  }

  @override
  String patientAllergySevere(String allergen) {
    return '$allergen (severe)';
  }

  @override
  String patientAllergyUnverified(String allergen) {
    return '$allergen (unverified)';
  }

  @override
  String patientAllergySevereUnverified(String allergen) {
    return '$allergen (severe) (unverified)';
  }

  @override
  String get patientPersonalInformation => 'Personal information';

  @override
  String get patientUnknownBranch => 'Unknown branch';

  @override
  String get patientClinicId => 'Clinic ID';

  @override
  String get patientMobileApp => 'Mobile app';

  @override
  String get patientNotLinked => 'Not linked';

  @override
  String get patientLastUpdated => 'Last updated';

  @override
  String get patientContactAndAddress => 'Contact and address';

  @override
  String get patientLanguage => 'Language';

  @override
  String get patientPreferredContactShort => 'Preferred contact';

  @override
  String get patientGuardian => 'Guardian';

  @override
  String get patientVerification => 'Verification';

  @override
  String patientVerifiedByStaff(String method) {
    return 'Verified by staff ($method)';
  }

  @override
  String get patientNotVerified => 'Not verified';

  @override
  String get patientEmergencyContacts => 'Emergency contacts';

  @override
  String get patientNoEmergencyContact => 'No emergency contact recorded.';

  @override
  String patientEmergencyContactName(String name, String relationship) {
    return '$name ($relationship)';
  }

  @override
  String patientEmergencyContactPreferred(String name, String relationship) {
    return '$name ($relationship) · preferred';
  }

  @override
  String get patientAddContact => 'Add contact';

  @override
  String get patientReplaceMainContact => 'Replace main contact';

  @override
  String get patientEmergencyContact => 'Emergency contact';

  @override
  String get patientEmergencyContactSaved => 'Emergency contact saved.';

  @override
  String patientSourceLabel(String source) {
    return 'Source: $source';
  }

  @override
  String get patientVerifiedByClinician => 'Verified by clinician';

  @override
  String get patientRecordWhereFrom => 'Where does this come from?';

  @override
  String get patientRecordUpdateNote =>
      'Changing this clears its clinician verification. The previous version is kept.';

  @override
  String get patientUpdated => 'Updated.';

  @override
  String get patientRecordLoadError => 'Could not load this information';

  @override
  String get patientNothingRecorded => 'Nothing recorded yet';

  @override
  String get patientMarkVerified => 'Mark as verified';

  @override
  String get patientMarkedVerified => 'Marked as verified.';

  @override
  String get actionLoadMore => 'Load more';

  @override
  String get patientHistoryAdd => 'Add history entry';

  @override
  String get patientHistoryUpdate => 'Update history entry';

  @override
  String get patientHistoryAdded => 'History entry added.';

  @override
  String get patientHistoryNone =>
      'No history entry has been recorded. This does not confirm that there is none.';

  @override
  String get patientHistoryIntro =>
      'Conditions, surgeries, hospital stays, family and immunization history.';

  @override
  String patientHistoryRelative(String category, String relative) {
    return '$category · $relative';
  }

  @override
  String patientHistorySince(String text, String date) {
    return '$text · since $date';
  }

  @override
  String get patientFieldCategory => 'Category';

  @override
  String get patientFieldConditionProcedure =>
      'Condition / procedure / vaccine';

  @override
  String get patientFieldRelative => 'Relative (family history)';

  @override
  String get patientFieldOnsetDate => 'Onset date';

  @override
  String get patientFieldResolvedDate => 'Resolved date';

  @override
  String get patientFieldEventDate => 'Procedure / vaccination date';

  @override
  String get patientFieldProvider => 'Hospital / surgeon / provider';

  @override
  String get patientAllergyAdd => 'Add allergy';

  @override
  String get patientAllergyUpdate => 'Update allergy';

  @override
  String get patientAllergyAdded => 'Allergy added.';

  @override
  String get patientAllergyNone =>
      'No allergy has been recorded. This does not confirm that there is none.';

  @override
  String get patientAllergyNote =>
      'New allergies stay \"unverified\" until a doctor verifies them.';

  @override
  String get patientAllergyIntro =>
      'Absence of a record does not mean no known allergies.';

  @override
  String patientAllergySubtitle(String category, String severity) {
    return '$category · severity $severity';
  }

  @override
  String get patientFieldAllergen => 'Allergen';

  @override
  String get patientFieldReaction => 'Reaction';

  @override
  String get patientFieldSeverity => 'Severity';

  @override
  String get patientMedicationAdd => 'Add medication';

  @override
  String get patientMedicationUpdate => 'Update medication';

  @override
  String get patientMedicationAdded => 'Medication added.';

  @override
  String get patientMedicationNone =>
      'No medication has been recorded. This does not confirm that there is none.';

  @override
  String get patientMedicationNote =>
      'This is a history of medicines, not a prescription. Prescribing comes later.';

  @override
  String get patientMedicationIntro =>
      'Medicines the patient has taken or is taking, as reported or recorded.';

  @override
  String get patientFieldMedicine => 'Medicine';

  @override
  String get patientFieldGenericName => 'Generic name';

  @override
  String get patientFieldStrength => 'Strength';

  @override
  String get patientFieldDosage => 'Dosage';

  @override
  String get patientFieldRoute => 'Route';

  @override
  String get patientFieldFrequency => 'Frequency';

  @override
  String get patientFieldStartDate => 'Start date';

  @override
  String get patientFieldEndDate => 'End date';

  @override
  String get patientFieldPrescriber => 'Prescribed by';

  @override
  String get patientAlertAdd => 'Add alert';

  @override
  String get patientAlertUpdate => 'Update alert';

  @override
  String get patientAlertAdded => 'Alert added.';

  @override
  String get patientAlertNone =>
      'No alert has been recorded. This does not confirm that there is none.';

  @override
  String get patientAlertNote =>
      'Medical and allergy alerts can only be created by clinical staff.';

  @override
  String get patientAlertIntro =>
      'Important information shown at the top of the patient record.';

  @override
  String get patientFieldTitle => 'Title';

  @override
  String get patientFieldMessage => 'Message';

  @override
  String get patientFieldPriority => 'Priority';

  @override
  String patientThreeParts(String a, String b, String c) {
    return '$a · $b · $c';
  }

  @override
  String get patientConsentIntro =>
      'Each consent is specific, recorded with who gave it, and can be withdrawn at any time.';

  @override
  String get patientRecordConsent => 'Record consent';

  @override
  String get patientConsentRecorded => 'Consent recorded.';

  @override
  String get patientConsentLoadError => 'Could not load consents';

  @override
  String get patientNoConsent => 'No consent recorded';

  @override
  String get patientNoConsentMessage => 'Nothing is assumed from silence.';

  @override
  String patientConsentDecided(
    String when,
    String by,
    String method,
    String version,
  ) {
    return 'Decided $when · by $by · $method · text v$version';
  }

  @override
  String patientConsentRevokedAt(String when, String reason) {
    return 'Revoked $when: $reason';
  }

  @override
  String get patientRevokeConsentTitle => 'Revoke consent?';

  @override
  String get patientRevokeConsentMessage =>
      'New processing that depends on this consent stops. The original record is kept as evidence.';

  @override
  String get patientRevoke => 'Revoke';

  @override
  String get patientConsentRevoked => 'Consent revoked.';

  @override
  String get patientPurpose => 'Purpose';

  @override
  String get patientDescribePurpose => 'Describe the purpose';

  @override
  String get patientTheDecision => 'The decision';

  @override
  String get patientDecisionAgreed => 'Agreed';

  @override
  String get patientDecisionDeclined => 'Declined';

  @override
  String get patientMinorGuardianDecision =>
      'This patient is a minor: the decision is recorded as given by the verified guardian.';

  @override
  String get patientRecord => 'Record';

  @override
  String get patientConsentDataProcessing => 'Data processing';

  @override
  String get patientConsentCommSms => 'Communication sms';

  @override
  String get patientConsentCommEmail => 'Communication email';

  @override
  String get patientConsentCommWhatsapp => 'Communication whatsapp';

  @override
  String get patientConsentFamilyAccess => 'Family access';

  @override
  String get patientConsentRecordSharing => 'Record sharing';

  @override
  String get patientConsentDocumentProcessing => 'Document processing';

  @override
  String get patientConsentAccountLinking => 'Account linking';

  @override
  String get patientGrantorPatient => 'Patient';

  @override
  String get patientGrantorGuardian => 'Guardian';

  @override
  String patientUploadTitle(String file) {
    return 'Upload $file';
  }

  @override
  String get patientUploadNote =>
      'Needs the patient\'s document consent. Files are stored privately for this clinic only.';

  @override
  String get patientDocumentName => 'Document name';

  @override
  String get patientFieldSource => 'Source';

  @override
  String get patientFieldAccess => 'Access';

  @override
  String get patientDocumentUploaded => 'Document uploaded.';

  @override
  String get patientDocumentsIntro =>
      'Reports and records for this clinic. Access is checked and logged every time.';

  @override
  String get patientUploadDocument => 'Upload document';

  @override
  String get patientDocumentsLoadError => 'Could not load documents';

  @override
  String get patientNoDocuments => 'No documents';

  @override
  String get patientNoDocumentsMessage =>
      'Upload an external report or scanned record.';

  @override
  String get patientFileSize => 'Size';

  @override
  String patientFileSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get patientUploaded => 'Uploaded';

  @override
  String get patientRemoveDocumentTitle => 'Remove document?';

  @override
  String get patientRemoveDocumentMessage =>
      'It is hidden from the list. The stored file is retained under the clinic\'s retention policy.';

  @override
  String get patientDocumentRemoved => 'Document removed.';

  @override
  String get patientRestricted => 'Restricted';

  @override
  String get patientAccountLink => 'Patient account link';

  @override
  String get patientLinkedToAccount => 'Linked to a patient account';

  @override
  String get patientLinkingInfo =>
      'Linking lets the patient see their own information at this clinic in the app. It never shares this record with another clinic, and a matching phone number or e-mail never links anything.';

  @override
  String get patientIssueLinkCode => 'Issue link code';

  @override
  String get patientIssueCode => 'Issue code';

  @override
  String get patientIssueCodeNote =>
      'Check the patient\'s identity in person first. The patient enters the code in their app with a verified e-mail. It works once and expires in 24 hours.';

  @override
  String get patientHowIdentified => 'How did you identify them?';

  @override
  String get patientConfirmIdentity => 'Confirm identity check';

  @override
  String get patientConfirmIdentityMessage =>
      'I have identified this patient in person and they asked to link their account.';

  @override
  String get patientConfirmAndIssue => 'Confirm and issue';

  @override
  String get patientUnlinkAccount => 'Unlink account';

  @override
  String get patientUnlinkTitle => 'Unlink patient account?';

  @override
  String get patientUnlinkMessage =>
      'The clinic keeps this record. The patient can be linked again later.';

  @override
  String get patientUnlink => 'Unlink';

  @override
  String get patientAccountUnlinked => 'Account unlinked.';

  @override
  String get patientFamilyDependents => 'Family and dependents';

  @override
  String get patientFamilyInfo =>
      'Family relationships belong to the patient\'s own account and are managed by the patient in the app. Clinics see no relationship details, and a relationship never gives access to this record.';

  @override
  String get patientLinkCode => 'Link code';

  @override
  String get patientLinkCodeWarning =>
      'Shown only once. Give it to the patient in person; do not send it by message.';

  @override
  String patientExpires(String when) {
    return 'Expires $when';
  }

  @override
  String get actionCopy => 'Copy';

  @override
  String get patientAuditIntro =>
      'Who did what, and when. Entries hold references only, never clinical content.';

  @override
  String get patientAuditLoadError => 'Could not load the audit history';

  @override
  String get patientNoEntries => 'No entries';

  @override
  String get patientNothingRecordedYet => 'Nothing recorded yet.';

  @override
  String patientTwoParts(String a, String b) {
    return '$a · $b';
  }

  @override
  String get patientOptCondition => 'Condition';

  @override
  String get patientOptChronicCondition => 'Chronic condition';

  @override
  String get patientOptPreviousIllness => 'Previous illness';

  @override
  String get patientOptSurgery => 'Surgery';

  @override
  String get patientOptHospitalization => 'Hospitalization';

  @override
  String get patientOptFamilyHistory => 'Family history';

  @override
  String get patientOptImmunization => 'Immunization';

  @override
  String get patientOptLifestyle => 'Lifestyle';

  @override
  String get patientOptEnteredInError => 'Entered in error';

  @override
  String get patientOptDrug => 'Drug';

  @override
  String get patientOptFood => 'Food';

  @override
  String get patientOptEnvironmental => 'Environmental';

  @override
  String get patientOptInsect => 'Insect';

  @override
  String get patientOptLatex => 'Latex';

  @override
  String get patientOptOther => 'Other';

  @override
  String get patientOptMild => 'Mild';

  @override
  String get patientOptModerate => 'Moderate';

  @override
  String get patientOptSevere => 'Severe';

  @override
  String get patientOptUnknown => 'Unknown';

  @override
  String get patientOptCurrent => 'Current';

  @override
  String get patientOptDiscontinued => 'Discontinued';

  @override
  String get patientOptMedical => 'Medical';

  @override
  String get patientOptAllergy => 'Allergy';

  @override
  String get patientOptSpecialAssistance => 'Special assistance';

  @override
  String get patientOptCommunication => 'Communication';

  @override
  String get patientOptAdministrative => 'Administrative';

  @override
  String get patientOptInfo => 'Info';

  @override
  String get patientOptWarning => 'Warning';

  @override
  String get patientOptCritical => 'Critical';

  @override
  String get patientOptPatientReported => 'Patient reported';

  @override
  String get patientOptCaregiverReported => 'Caregiver reported';

  @override
  String get patientOptClinicRecorded => 'Clinic recorded';

  @override
  String get patientOptImported => 'Imported';

  @override
  String get patientOptPreviousReport => 'Previous report';

  @override
  String get patientOptLabReport => 'Lab report';

  @override
  String get patientOptScannedRecord => 'Scanned record';

  @override
  String get patientOptReferral => 'Referral';

  @override
  String get patientOptPatientPrescription => 'Patient prescription';

  @override
  String get patientOptPatientProvided => 'Patient provided';

  @override
  String get patientOptExternalClinic => 'External clinic';

  @override
  String get patientOptClinicScanned => 'Clinic scanned';

  @override
  String get patientOptNormal => 'Normal';

  @override
  String complianceRegistersCount(String count) {
    return 'Registers: $count';
  }

  @override
  String complianceAwaitingLegalCount(String count) {
    return 'Awaiting legal validation: $count';
  }

  @override
  String complianceEvidenceAwaitingCount(String count) {
    return 'Evidence awaiting review: $count';
  }

  @override
  String complianceConfirmedApplicabilitiesCount(String count) {
    return 'Confirmed applicabilities: $count';
  }

  @override
  String complianceClinicSubtitle(String clinic, String country) {
    return 'Clinic $clinic · country $country';
  }

  @override
  String get complianceCountryNotAssigned => 'not assigned';

  @override
  String complianceJurisdictionChip(String country, String jurisdiction) {
    return '$country · $jurisdiction';
  }

  @override
  String complianceQueueTitle(String requirement, String register) {
    return '$requirement · $register';
  }

  @override
  String get subscriptionsTitle => 'Subscriptions';

  @override
  String get subscriptionsSubtitle =>
      'Each clinic\'s plan, term and status. Admin-managed; no online payments are connected yet.';

  @override
  String get subscriptionsNounMany => 'subscriptions';

  @override
  String get subscriptionsNounOne => 'subscription';

  @override
  String get subscriptionsOnTrial => 'On trial';

  @override
  String get fieldDateRange => 'Date range';

  @override
  String get subscriptionsAllPlans => 'All plans';

  @override
  String get subscriptionsEmptyTitle => 'No subscriptions yet';

  @override
  String get subscriptionsEmptyMessage =>
      'Assign a plan to an approved clinic to create a subscription.';

  @override
  String subscriptionRowSemantic(String clinic, String status) {
    return 'Subscription of $clinic, $status';
  }

  @override
  String get fieldStarted => 'Started';

  @override
  String subscriptionLapsed(String when) {
    return 'Lapsed $when';
  }

  @override
  String subscriptionRecorded(String status) {
    return 'Recorded: $status';
  }

  @override
  String get subscriptionAuditNote => 'This is recorded in the audit log.';

  @override
  String get subscriptionExtendTrial => 'Extend trial';

  @override
  String subscriptionExtendTrialBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Extend trial by $days days',
      one: 'Extend trial by 1 day',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionExtend => 'Extend';

  @override
  String get subscriptionTrialExtended => 'Trial extended.';

  @override
  String get subscriptionRenew => 'Renew';

  @override
  String get subscriptionRenewed => 'Subscription renewed.';

  @override
  String get subscriptionMarkPastDue => 'Mark past due';

  @override
  String get subscriptionMarkedPastDue => 'Marked past due.';

  @override
  String get subscriptionChangePlan => 'Change plan';

  @override
  String get subscriptionPlanChanged => 'Plan changed.';

  @override
  String get subscriptionSuspendTitle => 'Suspend subscription';

  @override
  String get subscriptionSuspended => 'Subscription suspended.';

  @override
  String get subscriptionCancelTitle => 'Cancel subscription';

  @override
  String get subscriptionCancelled => 'Subscription cancelled.';

  @override
  String subscriptionTreatedExpired(String status) {
    return 'Recorded status is \"$status\" but its end date has passed, so it is treated as expired. Renew it to restore access.';
  }

  @override
  String get subscriptionTermsSection => 'Terms (snapshot at assignment)';

  @override
  String get fieldTenant => 'Tenant';

  @override
  String get fieldTrialEnds => 'Trial ends';

  @override
  String get fieldCancellationReason => 'Cancellation reason';

  @override
  String get fieldPreviousSubscription => 'Previous subscription';

  @override
  String get subscriptionOverridesTitle => 'Entitlement overrides';

  @override
  String get subscriptionSaveOverrides => 'Save entitlement overrides';

  @override
  String get subscriptionOverridesSaved => 'Overrides saved.';

  @override
  String get subscriptionNoOverrides => 'None. The plan defaults apply.';

  @override
  String get valueEnabled => 'Enabled';

  @override
  String get valueDisabled => 'Disabled';

  @override
  String get subscriptionHistory => 'History';

  @override
  String get subscriptionDaysField => 'Days (1–90)';

  @override
  String get subscriptionDaysInvalid => 'Enter 1 to 90.';

  @override
  String get subscriptionChooseNewPlan => 'Choose the new plan';

  @override
  String get subscriptionPlanDefault => 'Plan default';

  @override
  String get importPluralPatients => 'patients';

  @override
  String get importPluralDoctors => 'doctors';

  @override
  String get importPluralStaff => 'staff members';

  @override
  String get importPluralServices => 'services';

  @override
  String get importPluralAppointmentTypes => 'appointment types';

  @override
  String get importNounPatient => 'patient';

  @override
  String get importNounDoctor => 'doctor';

  @override
  String get importNounStaff => 'staff member';

  @override
  String get importNounService => 'service';

  @override
  String get importNounAppointmentType => 'appointment type';

  @override
  String get importListStaff => 'staff';

  @override
  String get importListServices => 'services and charges';

  @override
  String importCountPatients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patients',
      one: '1 patient',
    );
    return '$_temp0';
  }

  @override
  String importCountDoctors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doctors',
      one: '1 doctor',
    );
    return '$_temp0';
  }

  @override
  String importCountStaff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count staff members',
      one: '1 staff member',
    );
    return '$_temp0';
  }

  @override
  String importCountServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
    );
    return '$_temp0';
  }

  @override
  String importCountAppointmentTypes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointment types',
      one: '1 appointment type',
    );
    return '$_temp0';
  }

  @override
  String get importTemplateDownloaded => 'Template downloaded.';

  @override
  String get importReportDownloaded => 'Report downloaded.';

  @override
  String get importCouldNotSave => 'The file could not be saved.';

  @override
  String get importNothingHereTitle => 'Nothing to import here';

  @override
  String get importTypeMissing => 'This import type does not exist.';

  @override
  String importTitle(String plural) {
    return 'Import $plural';
  }

  @override
  String importSubtitle(String plural) {
    return 'Add many $plural at once from a CSV file. Every row is checked the same way as when you add one by hand.';
  }

  @override
  String importBackTo(String list) {
    return 'Back to $list';
  }

  @override
  String get importStep1 => '1. Download the template';

  @override
  String importTemplateHelp(String noun) {
    return 'Fill one row per $noun, then save the file as CSV (in Excel: File → Save As → \"CSV UTF-8\"). Keep the header row. Rows starting with # are ignored. Dates are YYYY-MM-DD; separate several values in one cell with \";\".';
  }

  @override
  String importSeats(String limit, String plural, String used) {
    return 'Your plan allows $limit $plural; $used are in use. Rows beyond the limit are not imported.';
  }

  @override
  String get importDownloadTemplate => 'Download template';

  @override
  String importColumnGuide(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Column guide ($count columns)',
    );
    return '$_temp0';
  }

  @override
  String get importColColumn => 'Column';

  @override
  String get importColRequired => 'Required';

  @override
  String get importColWhatToEnter => 'What to enter';

  @override
  String importValues(String values) {
    return 'Values: $values.';
  }

  @override
  String importBranchesYouCanUse(String list) {
    return 'Branches you can use: $list.';
  }

  @override
  String get importStep2 => '2. Upload your file';

  @override
  String get importChooseCsv => 'Choose CSV file';

  @override
  String get importChooseAnother => 'Choose another file';

  @override
  String importFileLine(String name, String count) {
    return '$name · $count';
  }

  @override
  String get importCheckingRows => 'Checking rows';

  @override
  String importProgress(String label, int done, int total) {
    return '$label: $done of $total';
  }

  @override
  String get importStep3 => '3. Review and import';

  @override
  String importReadyCount(int count) {
    return '$count ready to import';
  }

  @override
  String importNeedFixingCount(int count) {
    return '$count need fixing';
  }

  @override
  String get importFixingHelp =>
      'Rows that need fixing are not imported. Download them, correct the problems and import that file afterwards.';

  @override
  String get importDownloadProblems => 'Download rows that need fixing';

  @override
  String get importConsent =>
      'I confirm that every patient in this file (or the guardian of a minor) agreed to the clinic processing their data, as recorded in the consent columns.';

  @override
  String get importNothingToImport => 'Nothing to import';

  @override
  String importAction(String count) {
    return 'Import $count';
  }

  @override
  String get importColLine => 'Line';

  @override
  String get importColProblem => 'Problem';

  @override
  String importShowingFirst(int shown, int total) {
    return 'Showing the first $shown. The download has all $total.';
  }

  @override
  String get importImporting => 'Importing…';

  @override
  String get importFinished => 'Import finished';

  @override
  String get importImportingRows => 'Importing rows';

  @override
  String get importKeepOpen => 'Keep this page open until the import finishes.';

  @override
  String get importStopping => 'Stopping after this part…';

  @override
  String get importStop => 'Stop';

  @override
  String importSummaryImported(String count) {
    return '$count imported.';
  }

  @override
  String importSummaryFailed(int count) {
    return '$count could not be imported.';
  }

  @override
  String importSummarySkipped(int count) {
    return '$count needed fixing and were skipped.';
  }

  @override
  String importSummaryNotSent(int count) {
    return '$count were not sent (stopped).';
  }

  @override
  String importFailureKept(String error) {
    return '$error Rows imported so far are kept; the report below lists them.';
  }

  @override
  String get importDownloadNotImported => 'Download rows not imported';

  @override
  String importView(String plural) {
    return 'View $plural';
  }

  @override
  String get importAnother => 'Import another file';

  @override
  String get importRecent => 'Recent imports';

  @override
  String get importColStarted => 'Started';

  @override
  String get importColFile => 'File';

  @override
  String get importColBy => 'By';

  @override
  String get importColImported => 'Imported';

  @override
  String get importColNotImported => 'Not imported';

  @override
  String get importStatusFinished => 'Finished';

  @override
  String get importStatusNotFinished => 'Not finished';

  @override
  String get importErrNotCsv =>
      'Choose a .csv file. In Excel use File → Save As → \"CSV UTF-8\".';

  @override
  String get importErrTooLarge =>
      'The file is larger than 2 MB. Split it into smaller files.';

  @override
  String importErrUnreadable(String detail) {
    return 'The file could not be read: $detail';
  }

  @override
  String importErrUnreadableLine(int line, String detail) {
    return 'The file could not be read (line $line): $detail';
  }

  @override
  String get importErrNoRows =>
      'The file has no rows to import. Rows starting with # are ignored.';

  @override
  String importErrTooManyRows(int rows, int max) {
    return 'The file has $rows rows; up to $max can be imported at once. Split it into smaller files.';
  }

  @override
  String importDuplicate(String columns, int line) {
    return 'Same $columns as line $line.';
  }

  @override
  String commonAndJoin(String first, String second) {
    return '$first and $second';
  }

  @override
  String get notifSubtitle => 'Messages for you about this clinic.';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get notifAllMarkedRead => 'All marked as read';

  @override
  String get notifPreferences => 'Preferences';

  @override
  String notifUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
    );
    return '$_temp0';
  }

  @override
  String notifUnreadCapped(int count) {
    return '$count+ unread';
  }

  @override
  String get notifEmptyTitle => 'No notifications';

  @override
  String get notifEmptyMessage =>
      'New messages about appointments, reports and the clinic appear here.';

  @override
  String get notifDismiss => 'Dismiss';

  @override
  String get notifDismissed => 'Dismissed';

  @override
  String get notifPrefsSaved => 'Preferences saved';

  @override
  String get notifPrefsTitle => 'Notification preferences';

  @override
  String get notifPrefsSubtitle =>
      'Service messages always appear in your notification centre. You choose which ones also reach you as push, email, SMS or WhatsApp.';

  @override
  String get notifChannels => 'Channels';

  @override
  String get notifPush => 'Push notifications';

  @override
  String get notifChannelSetupNote =>
      'Used only if your clinic has set this channel up.';

  @override
  String get notifMessages => 'Messages';

  @override
  String get notifEssentialNote =>
      'Service message: always shown in the app. This switch controls extra channels.';

  @override
  String get notifOptionalNote => 'Optional. Sent only if you turn it on.';

  @override
  String get notifAdminTitle => 'Notification administration';

  @override
  String get notifAdminSubtitle =>
      'Delivery monitoring, templates and channels for this clinic.';

  @override
  String get notifDeliveries => 'Deliveries';

  @override
  String get notifTemplates => 'Templates';

  @override
  String get notifHealthFailed => 'Failed';

  @override
  String get notifHealthRetryBacklog => 'Waiting to send';

  @override
  String get notifHealthConfigRequired => 'Need configuration';

  @override
  String get notifHealthEventsWaiting => 'Events waiting';

  @override
  String get notifSentMeaning =>
      '\"Sent\" means the provider accepted the message. It does not confirm that the person received it.';

  @override
  String get notifFilterByStatus => 'Filter by status';

  @override
  String get notifDeliveriesEmptyTitle => 'No deliveries';

  @override
  String get notifDeliveriesEmptyMessage =>
      'Deliveries appear when notifications are created.';

  @override
  String notifDeliveryMeta(String when, int count) {
    return '$when · attempts $count';
  }

  @override
  String get notifRetryTitle => 'Retry this delivery?';

  @override
  String get notifRetryMessage =>
      'The message is sent again to the same recipient. This is recorded in the audit trail.';

  @override
  String get notifRetry => 'Retry';

  @override
  String get notifRetryStarted => 'Retry started';

  @override
  String get notifNewTemplate => 'New template';

  @override
  String notifTemplateNote(
    String clinicNameToken,
    String doctorNameToken,
    String dateToken,
    String timeToken,
  ) {
    return 'Use $clinicNameToken, $doctorNameToken, $dateToken and $timeToken where the event allows them. Never put clinical details in a message.';
  }

  @override
  String get notifEvent => 'Event';

  @override
  String get notifChannel => 'Channel';

  @override
  String get notifLanguageCode => 'Language (2 letters)';

  @override
  String get notifSubject => 'Subject';

  @override
  String get notifMessage => 'Message';

  @override
  String get notifTemplateCreated => 'Template created';

  @override
  String notifTemplateBuiltIn(String version) {
    return 'Built in · version $version';
  }

  @override
  String notifTemplateClinic(String version) {
    return 'This clinic · version $version';
  }

  @override
  String get notifPreview => 'Preview';

  @override
  String get notifEditTemplate => 'Edit template';

  @override
  String notifEditTemplateNote(int version) {
    return 'Saving creates version $version. Earlier versions are kept.';
  }

  @override
  String get notifTemplateSaved => 'Template saved';

  @override
  String get notifChannelPaused => 'Paused: queued messages wait';

  @override
  String get notifChannelConfigured => 'Configured';

  @override
  String get notifChannelNotConfigured =>
      'Configuration required: no provider is set up for this environment';

  @override
  String get notifChannelResumed => 'Channel resumed';

  @override
  String get notifChannelPausedDone => 'Channel paused';

  @override
  String get notifResume => 'Resume';

  @override
  String get notifPause => 'Pause';

  @override
  String get notifChannelInApp => 'In app';

  @override
  String get notifChannelPush => 'Push';

  @override
  String get notifChannelEmail => 'Email';

  @override
  String get notifChannelSms => 'Sms';

  @override
  String get notifChannelWhatsapp => 'Whatsapp';

  @override
  String get notifEventAppointmentBooked => 'Appointment booked';

  @override
  String get notifEventAppointmentConfirmed => 'Appointment confirmed';

  @override
  String get notifEventAppointmentRescheduled => 'Appointment rescheduled';

  @override
  String get notifEventAppointmentCancelled => 'Appointment cancelled';

  @override
  String get notifEventAppointmentReminder => 'Appointment reminder';

  @override
  String get notifEventTokenGenerated => 'Token generated';

  @override
  String get notifEventDoctorCalling => 'Doctor calling';

  @override
  String get notifEventQueueChanged => 'Queue changed';

  @override
  String get notifEventSummaryAvailable => 'Summary available';

  @override
  String get notifEventPrescriptionAvailable => 'Prescription available';

  @override
  String get notifEventReportAvailable => 'Report available';

  @override
  String get notifEventFollowupReminder => 'Followup reminder';

  @override
  String get notifEventInvoiceGenerated => 'Invoice generated';

  @override
  String get notifEventPaymentReceived => 'Payment received';

  @override
  String get notifEventRefundStatus => 'Refund status';

  @override
  String get notifEventLabSampleRejected => 'Lab sample rejected';

  @override
  String get notifEventSecurityEvent => 'Security event';

  @override
  String get notifEventComplianceExpiry => 'Compliance expiry';

  @override
  String get notifEventClinicAnnouncement => 'Clinic announcement';

  @override
  String get countryWarnNeverReviewed => 'Not reviewed yet';

  @override
  String get countryWarnNoReviewSources => 'No review sources recorded';

  @override
  String get countryWarnNoTimezone => 'No suggested time zone';

  @override
  String get countryWarnNoCurrencies => 'No supported currencies listed';

  @override
  String get countryWarnPostalPattern =>
      'Postal code required but no format set';

  @override
  String get countryWarnNoNativeName => 'No native-language name';

  @override
  String get countryWarnInvalidProfile =>
      'Stored profile is invalid and is hidden from onboarding';

  @override
  String get countriesTitle => 'Countries';

  @override
  String get countriesSubtitle =>
      'Where new clinics can register. A clinic\'s legal country is fixed when it is approved and can only be corrected by an audited migration.';

  @override
  String get countriesBackfillReport => 'Backfill report';

  @override
  String get countriesSeed => 'Seed India and UAE';

  @override
  String get countriesSeeded =>
      'Baseline profiles checked. Existing profiles were not changed.';

  @override
  String get countriesEmptyTitle => 'No countries yet';

  @override
  String get countriesEmptyMessage =>
      'Seed the reviewed India and UAE profiles, or add a country through the API.';

  @override
  String get countryUpdated => 'Country updated.';

  @override
  String countryNameCode(String name, String code) {
    return '$name ($code)';
  }

  @override
  String get countryOnboardingOpen => 'Onboarding open';

  @override
  String get countryOnboardingPaused => 'Onboarding paused';

  @override
  String get countryInvalid => 'Invalid';

  @override
  String countryVersion(String version) {
    return 'version $version';
  }

  @override
  String countryActiveClinics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active clinics',
      one: '1 active clinic',
    );
    return '$_temp0';
  }

  @override
  String get countryPauseOnboarding => 'Pause onboarding';

  @override
  String get countryOpenOnboarding => 'Open onboarding';

  @override
  String get countryPauseOnboardingTitle => 'Pause onboarding?';

  @override
  String get countryOpenOnboardingTitle => 'Open onboarding?';

  @override
  String get countryPauseOnboardingMessage =>
      'New clinics will not be able to choose this country. Existing clinics are not affected.';

  @override
  String get countryOpenOnboardingMessage =>
      'New clinics will be able to choose this country. The review date and sources must be recorded first.';

  @override
  String get countryDisableBlocked =>
      'Not allowed while clinics use this country.';

  @override
  String get countryDisableHint => 'Disable this country.';

  @override
  String get countryDisable => 'Disable';

  @override
  String countryDisableTitle(String code) {
    return 'Disable $code?';
  }

  @override
  String get countryDisableMessage =>
      'The country can no longer be used. No clinics use it.';

  @override
  String get backfillTitle => 'Country backfill report';

  @override
  String get backfillSubtitle =>
      'Dry run: classifies clinics without a legal country from what the applicant entered. Nothing is changed until you assign a country to a clinic below.';

  @override
  String get backfillBack => 'Back to countries';

  @override
  String backfillAlreadyAssigned(String count) {
    return 'Already assigned: $count';
  }

  @override
  String backfillClass(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'verified',
      'ambiguous': 'ambiguous',
      'unmapped': 'unmapped',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String backfillClassCount(String kind, String count) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'verified: $count',
      'ambiguous': 'ambiguous: $count',
      'unmapped': 'unmapped: $count',
      'other': '$kind: $count',
    });
    return '$_temp0';
  }

  @override
  String get backfillNothingTitle => 'Nothing to migrate';

  @override
  String get backfillNothingMessage =>
      'Every clinic already has a legal country.';

  @override
  String backfillCandidate(String code) {
    return 'Candidate: $code';
  }

  @override
  String get backfillAssignCountry => 'Assign country…';

  @override
  String get backfillCountryAssigned => 'Country assigned.';

  @override
  String backfillAssignTitle(String clinic) {
    return 'Assign country to $clinic';
  }

  @override
  String get backfillAssignInfo =>
      'This sets the clinic\'s legal country. It is audited and cannot be changed by the clinic.';

  @override
  String get backfillChooseCountry => 'Choose a country.';

  @override
  String get validationMin3Chars => 'Enter at least 3 characters.';

  @override
  String get applyClinicTypeGeneralMedicine => 'General medicine';

  @override
  String get applyClinicTypePaediatrics => 'Paediatrics';

  @override
  String get applyClinicTypeDentistry => 'Dentistry';

  @override
  String get applyClinicTypeDermatology => 'Dermatology';

  @override
  String get applyClinicTypeGynaecology => 'Gynaecology';

  @override
  String get applyClinicTypePhysiotherapy => 'Physiotherapy';

  @override
  String get applyClinicTypeMultiSpecialty => 'Multi specialty';

  @override
  String get applyClinicTypeOther => 'Other';

  @override
  String get applyThisField => 'This field';

  @override
  String get applyPostalCodeLower => 'postal code';

  @override
  String applyEnterValidLabel(String label) {
    return 'Enter a valid $label.';
  }

  @override
  String get applyUrlInvalid => 'Enter a full http(s) address.';

  @override
  String get applyLoadingCountries => 'Loading countries…';

  @override
  String get applyCountriesLoadFailed => 'Could not load countries.';

  @override
  String applyNoCountries(String brand) {
    return 'Clinic registration is not open in any country yet. Please contact $brand support.';
  }

  @override
  String get applyTitle => 'Register your clinic';

  @override
  String get applySubtitle =>
      'Tell us about your clinic. A platform administrator reviews every application. Submitting does not give access to any clinic yet.';

  @override
  String get applyMyApplications => 'My applications';

  @override
  String get applyClinicName => 'Clinic name';

  @override
  String get applyClinicType => 'Clinic type / speciality';

  @override
  String get applyRegistrationNumber => 'Registration number (if any)';

  @override
  String get applyClinicEmail => 'Clinic email';

  @override
  String get applyClinicPhone => 'Clinic phone';

  @override
  String get applyWebsiteOptional => 'Website (optional)';

  @override
  String get applyDescriptionOptional => 'Description (optional)';

  @override
  String get applyAddressLine1 => 'Address line 1';

  @override
  String get applyAddressLine2Optional => 'Address line 2 (optional)';

  @override
  String get fieldPostalCodeShort => 'Postal code';

  @override
  String get applyMobileNumber => 'Mobile number';

  @override
  String get applyDesignationOptional => 'Professional designation (optional)';

  @override
  String get applyNumberOfDoctors => 'Number of doctors';

  @override
  String get applyNumberOfStaff => 'Number of staff';

  @override
  String get applySubmit => 'Submit application';

  @override
  String get reportKindQueues => 'Queues';

  @override
  String get reportKindConsultations => 'Consultations';

  @override
  String get reportNotEnoughData => 'Not enough data';

  @override
  String get reportFromIso => 'From (YYYY-MM-DD)';

  @override
  String get reportToIso => 'To (YYYY-MM-DD)';

  @override
  String reportDateFormatHint(String example) {
    return 'Use dates like $example.';
  }

  @override
  String get reportsSubtitle =>
      'Figures computed from the clinic\'s own records for the period you choose.';

  @override
  String reportFreshness(String when, String from, String to, String timezone) {
    return 'Last updated $when · period $from to $to ($timezone)';
  }

  @override
  String reportLastUpdated(String when) {
    return 'Last updated $when';
  }

  @override
  String get reportNoShowRate => 'No-show rate';

  @override
  String get reportQueueTokens => 'Queue tokens';

  @override
  String get reportNewRegistrations => 'New registrations';

  @override
  String get reportActivePatients => 'Active patients';

  @override
  String get reportReportsPublished => 'Reports published';

  @override
  String get reportGrossBilled => 'Gross billed';

  @override
  String get reportOutstandingOnInvoices => 'Outstanding on these invoices';

  @override
  String get reportPerDay => 'Appointments per day';

  @override
  String get reportOpen => 'Open report';

  @override
  String get reportUnavailable => 'Not available for your role or plan.';

  @override
  String get reportTruncated =>
      'Too many records: these figures are incomplete.';

  @override
  String reportPeriod(String from, String to) {
    return 'Period $from to $to';
  }

  @override
  String get reportAll => 'All reports';

  @override
  String get reportExportCsv => 'Export CSV';

  @override
  String get reportExportPdf => 'Export PDF';

  @override
  String get reportExportDownloadedExpiry =>
      'Export downloaded. The file link expires in 6 hours.';

  @override
  String get reportSummary => 'Summary';

  @override
  String get reportTable => 'Table';

  @override
  String get reportNoRows => 'No records in this period.';

  @override
  String get reportHowCalculated => 'How these figures are calculated';

  @override
  String get reportRecentExports => 'Your recent exports';

  @override
  String get reportNoExports => 'No exports yet.';

  @override
  String reportExportRows(String when, int count) {
    return '$when · $count rows';
  }

  @override
  String get reportExportDownloaded => 'Export downloaded';

  @override
  String get dashGoodMorning => 'Good morning';

  @override
  String get dashGoodAfternoon => 'Good afternoon';

  @override
  String get dashGoodEvening => 'Good evening';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashNoShow => 'No-show';

  @override
  String get dashWalkIn => 'Walk-in';

  @override
  String dashCheckInAt(String time) {
    return 'Check-in $time';
  }

  @override
  String dashWalkInToken(String token) {
    return 'Walk-in token $token';
  }

  @override
  String get dashOnDuty => 'On duty';

  @override
  String get dashOnLeave => 'On leave';

  @override
  String get dashNoHoursSet => 'No hours set';

  @override
  String get dashOffToday => 'Off today';

  @override
  String dashAway(String spans) {
    return 'away $spans';
  }

  @override
  String dashClosureKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'clinic_holiday': 'Clinic holiday',
      'branch_closure': 'Branch closed',
      'emergency_unavailability': 'Closed (emergency)',
      'sick_leave': 'sick leave',
      'personal_leave': 'personal leave',
      'other': 'leave',
    });
    return '$_temp0';
  }

  @override
  String dashDoctorOnLeave(String name, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'sick_leave': 'sick leave',
      'personal_leave': 'personal leave',
      'other': 'leave',
    });
    return '$name on $_temp0';
  }

  @override
  String dashDoctorUnavailable(String name) {
    return '$name unavailable';
  }

  @override
  String dashWithTime(String text, String from, String to) {
    return '$text $from–$to';
  }

  @override
  String dashUntil(String text, String date) {
    return '$text until $date';
  }

  @override
  String dashSpecialHours(String name, String spans) {
    return '$name: special hours $spans';
  }

  @override
  String dashChangedHours(String name, String spans) {
    return '$name: changed hours $spans';
  }

  @override
  String dashFullyBookedSuffix(String text) {
    return '$text · fully booked';
  }

  @override
  String get dashFullyBooked => 'Fully booked';

  @override
  String get dashADoctor => 'A doctor';

  @override
  String get dashHoliday => 'Holiday';

  @override
  String get dashLeaveDay => 'Leave';

  @override
  String get dashClosed => 'Closed';

  @override
  String get dashVerifyTitle => 'Clinic profile is not verified.';

  @override
  String get dashVerifyText => 'Check the details on your profile.';

  @override
  String get dashVerifyAction => 'Verify';

  @override
  String dashHoursTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doctors can\'t be booked',
      one: '1 doctor can\'t be booked',
    );
    return '$_temp0';
  }

  @override
  String get dashHoursText => '— no weekly schedule.';

  @override
  String get dashHoursAction => 'Set hours';

  @override
  String dashClashTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings clash',
      one: '1 booking clashes',
    );
    return '$_temp0';
  }

  @override
  String get dashClashText => 'with leave or a holiday.';

  @override
  String get dashReview => 'Review';

  @override
  String dashDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count draft invoices',
      one: '1 draft invoice',
    );
    return '$_temp0';
  }

  @override
  String dashDraftsTitleCapped(int count) {
    return '$count+ draft invoices';
  }

  @override
  String get dashDraftsText => 'not finalised.';

  @override
  String get dashLoading => 'Loading';

  @override
  String get dashLoadError => 'Could not load this';

  @override
  String get dashNoActiveBranch => 'No active branch';

  @override
  String get dashNoActiveBranchMessage =>
      'Add or activate a branch to see appointments, doctors and bookings here.';

  @override
  String get dashAddBranch => 'Add a branch';

  @override
  String get dashWalkInButton => 'Walk-in';

  @override
  String get dashNeedsAttention => 'Needs attention';

  @override
  String get dashAppointmentsToday => 'Appointments today';

  @override
  String dashAppointmentsBreakdown(int booked, int walkIns, int cancelled) {
    return '$booked booked · $walkIns walk-in · $cancelled cancelled';
  }

  @override
  String get dashNextPatient => 'Next patient';

  @override
  String get dashNoMoreToday => 'No more today';

  @override
  String get dashWalkInsToday => 'Walk-ins today';

  @override
  String get dashNoWalkInsYet => 'No walk-ins yet';

  @override
  String dashTokenSeenAround(String token, String time) {
    return 'Token $token · seen around $time';
  }

  @override
  String dashSeenAround(String time) {
    return 'seen around $time';
  }

  @override
  String get dashCollectedToday => 'Collected today';

  @override
  String dashPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments',
      one: '1 payment',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices in draft',
      one: '1 invoice in draft',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraftCapped(int count) {
    return '$count+ invoices in draft';
  }

  @override
  String get dashTodaysSchedule => 'Today\'s schedule';

  @override
  String get dashOpenQueue => 'Open queue';

  @override
  String get dashNoAppointmentsToday => 'No appointments today';

  @override
  String get dashNoAppointmentsTodayMessage =>
      'Bookings for this branch appear here as they come in.';

  @override
  String dashShowingFirst(int count) {
    return 'Showing the first $count. Open Appointments for the full day.';
  }

  @override
  String dashScheduleRowSemantics(
    String time,
    String name,
    String detail,
    String status,
  ) {
    return '$time, $name, $detail, $status';
  }

  @override
  String get dashDoctorsToday => 'Doctors today';

  @override
  String get dashNoDoctorsAssigned => 'No doctors are assigned to this branch.';

  @override
  String get dashComingUp => 'Coming up';

  @override
  String get dashNothingComingUp =>
      'No leave, holidays or full days in the next 7 days.';

  @override
  String get dashBookingsThisWeek => 'Bookings this week';

  @override
  String dashWeekTotal(String range, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments',
      one: '1 appointment',
    );
    return '$range · $_temp0';
  }

  @override
  String dashDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String dashDayRangeSameMonth(String from, String to) {
    return '$from–$to';
  }

  @override
  String dashBarSemantics(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments',
      one: '1 appointment',
    );
    return '$day: $_temp0';
  }

  @override
  String dashBarClosedSemantics(String day, String reason) {
    return '$day: $reason';
  }

  @override
  String dashBarFullyBooked(String text) {
    return '$text, fully booked';
  }

  @override
  String dashBarToday(String text) {
    return '$text, today';
  }

  @override
  String get dashPlanAndClinic => 'Plan & clinic';

  @override
  String get dashPlan => 'Plan';

  @override
  String get dashClinicLogo => 'Clinic logo';

  @override
  String dashClinicIdLine(String id) {
    return 'Clinic ID $id';
  }

  @override
  String get dashEditProfile => 'Edit profile';

  @override
  String dashUsageUnlimited(String used) {
    return '$used · Unlimited';
  }

  @override
  String dashUsageOf(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String dashUsageSemantics(String label, String text) {
    return '$label: $text';
  }

  @override
  String dashUsageAtLimit(String label, String text) {
    return '$label: $text, at the limit';
  }

  @override
  String get myApplicationsTitle => 'My clinic applications';

  @override
  String get myApplicationsEmptyTitle => 'No applications yet';

  @override
  String get myApplicationsEmptyMessage =>
      'Register your clinic to get started.';

  @override
  String get myApplicationsRegister => 'Register a clinic';

  @override
  String myApplicationsRowSubtitle(String date, String id) {
    return 'Submitted $date · $id';
  }

  @override
  String myApplicationIdSubtitle(String id) {
    return 'Application $id';
  }

  @override
  String get myApplicationWithdraw => 'Withdraw';

  @override
  String get myApplicationWithdrawTitle => 'Withdraw application?';

  @override
  String get myApplicationWithdrawMessage =>
      'You can submit a new application afterwards.';

  @override
  String get myApplicationWithdrawn => 'Application withdrawn.';

  @override
  String get myApplicationApproved =>
      'Your clinic has been approved. Sign out and back in if you do not see it yet.';

  @override
  String myApplicationNotApproved(String reason) {
    return 'Not approved: $reason';
  }

  @override
  String get myApplicationNoReason => 'no reason given';

  @override
  String myApplicationNeedInfo(String message) {
    return 'We need more information: $message';
  }

  @override
  String myApplicationWithTeam(String brand) {
    return 'Your application is with the $brand team. You will see the decision here.';
  }

  @override
  String get myApplicationRespond => 'Respond';

  @override
  String get myApplicationRespondTitle => 'Respond to the request';

  @override
  String get myApplicationRespondMessage =>
      'Your answer goes back to the reviewer and your application is re-submitted.';

  @override
  String get myApplicationSendResponse => 'Send response';

  @override
  String get myApplicationYourResponse => 'Your response';

  @override
  String get myApplicationResponseSent => 'Response sent.';

  @override
  String get fieldSubmitted => 'Submitted';

  @override
  String get myApplicationProgress => 'Progress';

  @override
  String get inviteJoinClinic => 'Join a clinic';

  @override
  String get inviteLinkIncomplete =>
      'This invitation link is incomplete. Ask the clinic to send it again.';

  @override
  String inviteSignedInAs(String email) {
    return 'You are signed in as $email. The invitation only works for the email address it was sent to.';
  }

  @override
  String get inviteYourAccount => 'your account';

  @override
  String get inviteAccept => 'Accept invitation';

  @override
  String get inviteUseDifferentAccount => 'Use a different account';

  @override
  String get clinicHomeTitle => 'Your clinic';

  @override
  String get clinicHomeSubtitle =>
      'Clinic management modules will appear here as they are released.';

  @override
  String get clinicHomeReadOnly =>
      'Your subscription payment is overdue. You can view existing information but cannot make changes until it is renewed.';

  @override
  String get clinicHomeIncludedFeatures => 'Included features';

  @override
  String clinicHomeSuspended(String brand) {
    return 'Your clinic is suspended. Contact $brand support.';
  }

  @override
  String get clinicHomeClosed => 'Your clinic account is closed.';

  @override
  String get clinicHomeProvisioning =>
      'Your clinic is still being set up. Please check back shortly.';

  @override
  String clinicHomeExpired(String brand) {
    return 'Your subscription has expired. Contact $brand to renew it.';
  }

  @override
  String get clinicHomeCancelled => 'Your subscription was cancelled.';

  @override
  String clinicHomeSubSuspended(String brand) {
    return 'Your subscription is suspended. Contact $brand support.';
  }

  @override
  String get clinicHomeNoSubscription =>
      'Your clinic does not have a subscription yet.';

  @override
  String clinicHomeRestricted(String brand) {
    return 'Access to your clinic is restricted. Contact $brand support.';
  }

  @override
  String get foundationDescription => 'Clinic Management Web';

  @override
  String foundationEnvironment(String name) {
    return 'Environment: $name';
  }

  @override
  String get foundationPhase0 => 'Phase 0 foundation';

  @override
  String get foundationOpenDesignSystem => 'Open design system';

  @override
  String get actionRetry => 'Retry';

  @override
  String get authClinicAudience => 'Sign in to manage your clinic';

  @override
  String authClinicRegistrationNote(String brand) {
    return 'Creating an account does not give access to a clinic. Access is granted by your clinic or by $brand.';
  }

  @override
  String get authClinicDeniedHint =>
      'Your account is signed in but has not been given access to a clinic yet. Ask your clinic administrator to invite you.';

  @override
  String get statusFull => 'Full';

  @override
  String get statusReadOnly => 'Read only';

  @override
  String get statusBlocked => 'Blocked';

  @override
  String get validationPhoneRequired => 'Phone number is required.';

  @override
  String get validationPhoneNotMobile =>
      'Enter a mobile number: messages cannot be sent to a landline.';

  @override
  String validationPhoneInvalid(String example) {
    return 'Enter a valid phone number. For another country, start with + and the country code (e.g. $example).';
  }

  @override
  String get validationEmailRequired => 'Email is required.';

  @override
  String get apptNewDateLabel => 'New date';

  @override
  String get pendingAccessTitle => 'Clinic access waiting for you';

  @override
  String get pendingAccessStaffHint =>
      'A clinic added this email to its team. Accept to start working there, or decline if you do not recognise it.';

  @override
  String get pendingAccessPatientHint =>
      'A clinic registered you as a patient with this email. Accept to see your visits, prescriptions and reports from that clinic.';

  @override
  String get pendingAccessAccept => 'Accept';

  @override
  String get pendingAccessDecline => 'Decline';

  @override
  String get pendingAccessDeclineTitle => 'Decline this clinic?';

  @override
  String pendingAccessDeclineMessage(String clinic) {
    return '$clinic will not get access to your account. The clinic can invite you again later.';
  }

  @override
  String pendingAccessAccepted(String clinic) {
    return 'You are now connected to $clinic.';
  }

  @override
  String get pendingAccessDeclined => 'Invitation declined.';

  @override
  String get pendingAccessActionFailed =>
      'That did not work. Please try again.';

  @override
  String get pendingAccessLoadFailed =>
      'We could not check for clinic invitations.';

  @override
  String get pendingAccessUnnamedClinic => 'A clinic';

  @override
  String get pendingAccessAsPatient => 'As a patient';

  @override
  String pendingAccessAsRole(String role) {
    return 'As $role';
  }

  @override
  String get firstTimeHere => 'First time here?';

  @override
  String get setYourPassword => 'Set your password';

  @override
  String get patientNoAccessTitle => 'Your clinic gives you access';

  @override
  String get patientNoAccessMessage =>
      'EazyClinic accounts for patients are created by your clinic. Ask the clinic to add your email and give you app access, then use the email they send to set your password.';

  @override
  String inviteDeliveryEmailSent(String email) {
    return 'We emailed $email a link to set a password. They then sign in with this email.';
  }

  @override
  String inviteDeliveryExistingLogin(String email) {
    return '$email already has an EazyClinic login, so nothing was emailed. After signing in they see this request and must accept it.';
  }

  @override
  String inviteDeliveryNotSent(String email) {
    return 'No email was sent. Copy the link below and share it with $email.';
  }

  @override
  String inviteDeliveryFailed(String email) {
    return 'The email to $email could not be sent. Copy the link below and share it, or use Resend later.';
  }

  @override
  String get inviteLinkHelp =>
      'Activation link (works once, only for this email):';

  @override
  String get giveAppAccess => 'Give app access';

  @override
  String get giveAppAccessHelp =>
      'Creates a login for this email and emails a link to set the password.';

  @override
  String get patientGiveAppAccessHelp =>
      'Lets the patient use the EazyClinic patient app with this email. Adults only.';

  @override
  String appAccessNotGiven(String reason) {
    return 'Saved, but app access was not given: $reason';
  }

  @override
  String get appAccessSectionTitle => 'App access';

  @override
  String get appAccessNone => 'This patient does not use the app yet.';

  @override
  String get appAccessPending =>
      'Waiting for the patient to set a password or accept.';

  @override
  String get appAccessLinked => 'Connected to the patient app.';

  @override
  String get appAccessExpired =>
      'The activation link expired. Resend to create a new one.';

  @override
  String get appAccessDeclined => 'The patient declined the connection.';

  @override
  String get appAccessRevoked => 'App access was withdrawn before it was used.';

  @override
  String get appAccessResend => 'Resend';

  @override
  String get appAccessRevoke => 'Withdraw';

  @override
  String get appAccessRevokeTitle => 'Withdraw app access?';

  @override
  String get appAccessRevokeMessage =>
      'The activation link stops working. The patient record is not changed.';

  @override
  String get appAccessRevokedToast => 'App access withdrawn.';

  @override
  String get appAccessNeedsEmail => 'Add an email address to give app access.';

  @override
  String get activateTitle => 'Set up your EazyClinic login';

  @override
  String activateFor(String email, String clinic) {
    return '$email · $clinic';
  }

  @override
  String get activateChoosePassword => 'Choose a password for this login.';

  @override
  String get activateSubmit => 'Set password';

  @override
  String get activateDoneTitle => 'Password set';

  @override
  String activateDone(String email) {
    return 'Sign in with $email. The first time, we ask you to confirm your email address.';
  }

  @override
  String activateSignInExisting(String email) {
    return 'This login already has a password. Sign in with $email to continue.';
  }

  @override
  String get activateInvalid =>
      'This link is invalid or has expired. Ask your clinic for a new one.';

  @override
  String get activateWherePatient =>
      'Open the EazyClinic Patient app and sign in.';

  @override
  String get activateWhereDoctor =>
      'Sign in with the EazyClinic Doctor app or Doctor Workspace on the web.';

  @override
  String get activateGoToSignIn => 'Go to sign in';

  @override
  String get navClinicPlan => 'Plan';

  @override
  String get navPlanRequests => 'Plan requests';

  @override
  String get planDirectionUpgrade => 'Upgrade';

  @override
  String get planDirectionDowngrade => 'Downgrade';

  @override
  String get planDirectionChange => 'Change';

  @override
  String get clinicPlanTitle => 'Plan';

  @override
  String get clinicPlanSubtitle =>
      'What your plan includes, how much of it you use, and the plans you can move to.';

  @override
  String get clinicPlanRestricted =>
      'Your clinic\'s access is limited right now. You can still ask for another plan here.';

  @override
  String clinicPlanPending(String plan, String date) {
    return 'Your request to move to $plan was sent on $date. The EazyClinic team will review it.';
  }

  @override
  String get clinicPlanWithdraw => 'Withdraw request';

  @override
  String clinicPlanWithdrawConfirm(String plan) {
    return 'Withdraw your request to move to $plan?';
  }

  @override
  String get clinicPlanWithdrawn => 'Request withdrawn';

  @override
  String get clinicPlanCurrent => 'Current plan';

  @override
  String get clinicPlanNone =>
      'Your clinic has no plan at the moment. Choose one below and the EazyClinic team will set it up.';

  @override
  String get clinicPlanNoPlanName => 'No plan';

  @override
  String get clinicPlanUsage => 'Usage';

  @override
  String get clinicPlanOthers => 'Other plans';

  @override
  String get clinicPlanNoOthers => 'No other plans are available right now.';

  @override
  String get clinicPlanRequestUpgrade => 'Request upgrade';

  @override
  String get clinicPlanRequestDowngrade => 'Request downgrade';

  @override
  String get clinicPlanRequestChange => 'Request this plan';

  @override
  String clinicPlanExceeds(String limits) {
    return 'You already use more than this plan allows: $limits.';
  }

  @override
  String clinicPlanLoses(String features) {
    return 'Not included in this plan: $features.';
  }

  @override
  String clinicPlanDialogTitle(String direction) {
    String _temp0 = intl.Intl.selectLogic(direction, {
      'upgrade': 'Request an upgrade',
      'downgrade': 'Request a downgrade',
      'other': 'Request a plan change',
    });
    return '$_temp0';
  }

  @override
  String clinicPlanDialogBody(String from, String to) {
    return 'We will ask the EazyClinic team to move your clinic from $from to $to. Nothing changes until they approve it.';
  }

  @override
  String get clinicPlanPaymentNote =>
      'A plan change does not renew or pay for your subscription. The EazyClinic team will contact you about any payment.';

  @override
  String get clinicPlanNoteLabel => 'Message to the EazyClinic team (optional)';

  @override
  String get clinicPlanSend => 'Send request';

  @override
  String get clinicPlanSent => 'Request sent to the EazyClinic team';

  @override
  String get clinicPlanHistory => 'Requests';

  @override
  String get clinicPlanHistoryEmpty => 'No plan change requests yet.';

  @override
  String clinicPlanFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String clinicPlanDecisionNote(String note) {
    return 'Note from the EazyClinic team: $note';
  }

  @override
  String get clinicPlanViewPlans => 'View plans';

  @override
  String get planRequestsTitle => 'Plan change requests';

  @override
  String get planRequestsSubtitle =>
      'Clinics asking to move to another plan. Approving changes the plan at once; payment is handled separately.';

  @override
  String get planRequestsNounMany => 'requests';

  @override
  String get planRequestsNounOne => 'request';

  @override
  String get planRequestsEmptyTitle => 'No plan change requests';

  @override
  String get planRequestsEmptyMessage =>
      'Requests that clinics send from their Plan page appear here.';

  @override
  String planRequestRowSemantic(String clinic, String status) {
    return 'Plan change request from $clinic, $status';
  }

  @override
  String get planRequestChange => 'Change';

  @override
  String get planRequestRequestedBy => 'Requested by';

  @override
  String get planRequestSent => 'Sent';

  @override
  String planRequestDetailTitle(String clinic) {
    return '$clinic: plan change';
  }

  @override
  String get planRequestApprove => 'Approve';

  @override
  String get planRequestReject => 'Reject';

  @override
  String get planRequestApproveTitle => 'Approve plan change';

  @override
  String planRequestApproveBody(String clinic, String plan) {
    return '$clinic moves to $plan now. Price, limits and features come from the plan; the subscription\'s status and dates stay as they are.';
  }

  @override
  String get planRequestNoteForClinic => 'Note for the clinic (optional)';

  @override
  String get planRequestApproved => 'Plan changed';

  @override
  String get planRequestRejectTitle => 'Reject plan change';

  @override
  String get planRequestRejectMessage =>
      'The clinic sees this reason on its Plan page.';

  @override
  String get planRequestRejected => 'Request rejected';

  @override
  String get planRequestPlanMoved =>
      'The clinic\'s plan has changed since this request was sent.';

  @override
  String planRequestExceedsWarn(String limits) {
    return 'The clinic uses more than the requested plan allows ($limits). Approving removes nothing, but new records of that kind are refused until usage is within the limit.';
  }

  @override
  String planRequestLosesWarn(String features) {
    return 'These features stop working for the clinic: $features.';
  }

  @override
  String get planRequestDetails => 'Request';

  @override
  String get planRequestCurrentNow => 'Plan now';

  @override
  String get planRequestRequested => 'Requested plan';

  @override
  String get planRequestSubscription => 'Subscription';

  @override
  String get planRequestClinicNote => 'Message from the clinic';

  @override
  String get planRequestUsageNow => 'Usage now against the requested plan';

  @override
  String planRequestUsageOf(String used, String limit) {
    return '$used of $limit';
  }

  @override
  String get planRequestDecision => 'Decision';

  @override
  String get platformStatPlanRequests => 'Plan requests waiting';

  @override
  String platformPlanRequestsWaiting(String count) {
    return 'Waiting for a decision: $count';
  }

  @override
  String get backAgainToExit => 'Press back again to exit';

  @override
  String get platformNavSectionClinics => 'Clinics';

  @override
  String get platformNavSectionPlans => 'Plans & billing';

  @override
  String get platformNavSectionPlatform => 'Platform';
}
