// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'ஈஸிகிளினிக்';

  @override
  String get retry => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get loading => 'ஏற்றுகிறது…';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get confirm => 'உறுதிப்படுத்து';

  @override
  String get save => 'சேமி';

  @override
  String get back => 'பின்செல்';

  @override
  String get language => 'மொழி';

  @override
  String get country => 'நாடு';

  @override
  String get selectCountry => 'உங்கள் நாட்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String get welcome => 'வரவேற்கிறோம்';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get languageSystem => 'சாதன மொழி';

  @override
  String get showPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get hidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get searchHint => 'தேடு';

  @override
  String get clearSearch => 'தேடலை அழி';

  @override
  String get errorStateTitle => 'ஏதோ தவறு நடந்தது';

  @override
  String get errorStateMessage =>
      'உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get signIn => 'உள்நுழை';

  @override
  String get createAccount => 'கணக்கை உருவாக்கு';

  @override
  String get createYourAccount => 'உங்கள் கணக்கை உருவாக்குங்கள்';

  @override
  String get newToApp => 'ஈஸிகிளினிக்கிற்குப் புதியவரா?';

  @override
  String get alreadyHaveAccount => 'ஏற்கனவே கணக்கு உள்ளதா?';

  @override
  String get forgotPassword => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா?';

  @override
  String get resetYourPassword => 'உங்கள் கடவுச்சொல்லை மீட்டமைக்கவும்';

  @override
  String get sendResetLink => 'மீட்டமைப்பு இணைப்பை அனுப்பு';

  @override
  String get backToSignIn => 'உள்நுழைவுக்குத் திரும்பு';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String get confirmPassword => 'கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get fullName => 'முழுப் பெயர்';

  @override
  String get acceptTerms =>
      'சேவை விதிமுறைகளை ஏற்கிறேன்; தனியுரிமைக் கொள்கையை அங்கீகரிக்கிறேன்.';

  @override
  String get mustAcceptTerms => 'தொடர விதிமுறைகளை ஏற்க வேண்டும்.';

  @override
  String get checkingSession => 'உங்கள் அமர்வைச் சரிபார்க்கிறது…';

  @override
  String get offlineTitle => 'நீங்கள் இணைப்பில் இல்லை எனத் தெரிகிறது';

  @override
  String get cannotSignInTitle => 'உங்களை உள்நுழைய முடியவில்லை';

  @override
  String get offlineMessage =>
      'உங்கள் இணைய இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get sessionVerifyFailed =>
      'உங்கள் அமர்வைச் சரிபார்க்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get accountSuspendedTitle => 'கணக்கு இடைநிறுத்தப்பட்டுள்ளது';

  @override
  String get accountSuspendedMessage =>
      'இந்தக் கணக்கு இடைநிறுத்தப்பட்டுள்ளது. ஈஸிகிளினிக் ஆதரவை அல்லது உங்கள் கிளினிக் நிர்வாகியைத் தொடர்பு கொள்ளவும்.';

  @override
  String get accountDisabledTitle => 'கணக்கு முடக்கப்பட்டுள்ளது';

  @override
  String get accountDisabledMessage =>
      'இந்தக் கணக்கு முடக்கப்பட்டுள்ளது. ஈஸிகிளினிக் ஆதரவைத் தொடர்பு கொள்ளவும்.';

  @override
  String get accessUnavailableTitle => 'அணுகல் கிடைக்கவில்லை';

  @override
  String get verifyEmailTitle => 'உங்கள் மின்னஞ்சலைச் சரிபார்க்கவும்';

  @override
  String get verificationSentGeneric =>
      'சரிபார்ப்பு இணைப்பை உங்களுக்கு அனுப்பினோம்.';

  @override
  String verificationSentTo(String email) {
    return '$email முகவரிக்கு சரிபார்ப்பு இணைப்பை அனுப்பினோம்.';
  }

  @override
  String get verifyEmailInstructions =>
      'அந்த மின்னஞ்சலில் உள்ள இணைப்பைத் திறந்து, பிறகு திரும்பி வந்து தொடரவும். மின்னஞ்சல் சரிபார்க்கப்பட்டதும் அணுகல் கிடைக்கும்.';

  @override
  String get resendVerification => 'சரிபார்ப்பு மின்னஞ்சலை மீண்டும் அனுப்பு';

  @override
  String get verificationResent => 'சரிபார்ப்பு மின்னஞ்சல் அனுப்பப்பட்டது.';

  @override
  String get emailNotVerifiedYet =>
      'உங்கள் மின்னஞ்சல் இன்னும் சரிபார்க்கப்படவில்லை. நாங்கள் அனுப்பிய இணைப்பைத் திறந்து, பின்னர் மீண்டும் முயற்சிக்கவும்.';

  @override
  String verificationEmailSentTo(String email) {
    return 'சரிபார்ப்பு மின்னஞ்சல் $email முகவரிக்கு அனுப்பப்பட்டது.';
  }

  @override
  String resendVerificationIn(int seconds) {
    return '$seconds வினாடிகளில் மீண்டும் அனுப்பலாம்';
  }

  @override
  String get checkYourEmailTitle => 'உங்கள் மின்னஞ்சலைப் பார்க்கவும்';

  @override
  String get resetLinkInfo =>
      'இந்த மின்னஞ்சலுக்குக் கணக்கு இருந்தால், கடவுச்சொல் மீட்டமைப்பு இணைப்பு அனுப்பப்பட்டுள்ளது. உங்கள் இன்பாக்ஸையும் ஸ்பேம் கோப்புறையையும் பார்க்கவும். இணைப்பு குறுகிய நேரத்தில் காலாவதியாகும்.';

  @override
  String get verifiedMyEmail => 'என் மின்னஞ்சலைச் சரிபார்த்துவிட்டேன்';

  @override
  String get useDifferentEmail => 'வேறு மின்னஞ்சலைப் பயன்படுத்து';

  @override
  String validationRequired(String field) {
    return '$field தேவை.';
  }

  @override
  String get validationEmail => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String get validationPhone => 'சரியான தொலைபேசி எண்ணை உள்ளிடவும்.';

  @override
  String get validationPasswordLength =>
      'கடவுச்சொல் குறைந்தது 8 எழுத்துகள் இருக்க வேண்டும்.';

  @override
  String get validationPasswordMix =>
      'கடவுச்சொல்லில் எழுத்துகளும் எண்களும் இருக்க வேண்டும்.';

  @override
  String validationTooShort(String field, int min) {
    return '$field குறைந்தது $min எழுத்துகள் இருக்க வேண்டும்.';
  }

  @override
  String validationTooLong(String field, int max) {
    return '$field அதிகபட்சம் $max எழுத்துகள் இருக்க வேண்டும்.';
  }

  @override
  String get passwordRequired => 'கடவுச்சொல் தேவை.';

  @override
  String get confirmPasswordPrompt => 'உங்கள் கடவுச்சொல்லை உறுதிப்படுத்தவும்.';

  @override
  String get passwordsDoNotMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get errorGeneric => 'ஏதோ தவறு நடந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get errorNetwork =>
      'சேவையகத்தை அடைய முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get authInvalidCredentials =>
      'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறானது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get authAccountDisabled =>
      'இந்தக் கணக்கு முடக்கப்பட்டுள்ளது. ஆதரவைத் தொடர்பு கொள்ளவும்.';

  @override
  String get authEmailInUse =>
      'இந்த மின்னஞ்சலுடன் கணக்கு ஏற்கனவே இருக்கலாம். உள்நுழையவும் அல்லது கடவுச்சொல்லை மீட்டமைக்கவும்.';

  @override
  String get authWeakPassword =>
      'வலுவான கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும் (எழுத்துகளும் எண்களும் உள்ள 8+ எழுத்துகள்).';

  @override
  String get authInvalidEmail => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String get authTooManyRequests =>
      'பல முறை முயற்சித்துவிட்டீர்கள். சில நிமிடங்கள் காத்திருந்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get authRequiresRecentLogin =>
      'உங்கள் பாதுகாப்பிற்காக, தொடர மீண்டும் உள்நுழையவும்.';

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navAppointments => 'சந்திப்புகள்';

  @override
  String get navPatients => 'நோயாளிகள்';

  @override
  String get navBilling => 'கட்டணம்';

  @override
  String get navReports => 'அறிக்கைகள்';

  @override
  String get navProfile => 'சுயவிவரம்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get navDashboard => 'டாஷ்போர்டு';

  @override
  String get navToday => 'இன்று';

  @override
  String get navQueue => 'வரிசை';

  @override
  String get navFollowups => 'தொடர் சந்திப்புகள்';

  @override
  String get navNotifications => 'அறிவிப்புகள்';

  @override
  String get navAccount => 'கணக்கு';

  @override
  String get navRecords => 'பதிவுகள்';

  @override
  String get navClinics => 'கிளினிக்குகள்';

  @override
  String get navOverview => 'மேலோட்டம்';

  @override
  String get navBranches => 'கிளைகள்';

  @override
  String get navLaboratory => 'ஆய்வகம்';

  @override
  String get bookAppointment => 'சந்திப்பை முன்பதிவு செய்';

  @override
  String get myAppointments => 'என் சந்திப்புகள்';

  @override
  String get prescriptions => 'மருந்துச் சீட்டுகள்';

  @override
  String get labReports => 'ஆய்வக அறிக்கைகள்';

  @override
  String get upcomingAppointment => 'வரவிருக்கும் சந்திப்பு';

  @override
  String get noAppointments => 'இன்னும் சந்திப்புகள் இல்லை';

  @override
  String get statusBooked => 'முன்பதிவு செய்யப்பட்டது';

  @override
  String get statusConfirmed => 'உறுதிசெய்யப்பட்டது';

  @override
  String get statusCheckedIn => 'வருகை பதிவு செய்யப்பட்டது';

  @override
  String get statusInConsultation => 'ஆலோசனையில்';

  @override
  String get statusCompleted => 'முடிந்தது';

  @override
  String get statusCancelled => 'ரத்து செய்யப்பட்டது';

  @override
  String get statusNoShow => 'வரவில்லை';

  @override
  String get statusDraft => 'வரைவு';

  @override
  String get statusFinalized => 'இறுதியானது';

  @override
  String get statusPaid => 'செலுத்தப்பட்டது';

  @override
  String get statusPartiallyPaid => 'பகுதியளவு செலுத்தப்பட்டது';

  @override
  String get statusOutstanding => 'நிலுவையில்';

  @override
  String get statusRefunded => 'திரும்பப் பெறப்பட்டது';

  @override
  String appointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சந்திப்புகள்',
      one: '1 சந்திப்பு',
      zero: 'சந்திப்புகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமிடங்களுக்கு முன்',
      one: '1 நிமிடத்துக்கு முன்',
    );
    return '$_temp0';
  }

  @override
  String get statusPending => 'நிலுவையில்';

  @override
  String get statusRescheduled => 'மறுதிட்டமிடப்பட்டது';

  @override
  String get statusInProgress => 'நடைபெறுகிறது';

  @override
  String get statusWaiting => 'காத்திருக்கிறார்';

  @override
  String get statusCalled => 'அழைக்கப்பட்டார்';

  @override
  String get statusSkipped => 'தவிர்க்கப்பட்டது';

  @override
  String get statusActive => 'செயலில்';

  @override
  String get statusInactive => 'செயலற்றது';

  @override
  String get statusSuspended => 'இடைநிறுத்தப்பட்டது';

  @override
  String get statusDeactivated => 'செயலிழக்கப்பட்டது';

  @override
  String get statusInvited => 'அழைப்பு அனுப்பப்பட்டது';

  @override
  String get statusAccepted => 'ஏற்கப்பட்டது';

  @override
  String get statusRevoked => 'அனுமதி நீக்கப்பட்டது';

  @override
  String get statusExpired => 'காலாவதியானது';

  @override
  String get statusVerified => 'சரிபார்க்கப்பட்டது';

  @override
  String get statusUnverified => 'சரிபார்க்கப்படவில்லை';

  @override
  String get statusVerificationPending => 'சரிபார்ப்பு நிலுவையில்';

  @override
  String get statusUnderReview => 'பரிசீலனையில்';

  @override
  String get statusApproved => 'அங்கீகரிக்கப்பட்டது';

  @override
  String get statusRejected => 'நிராகரிக்கப்பட்டது';

  @override
  String get statusSubmitted => 'சமர்ப்பிக்கப்பட்டது';

  @override
  String get statusAdditionalInformationRequired => 'கூடுதல் தகவல் தேவை';

  @override
  String get statusWithdrawn => 'விலக்கிக்கொள்ளப்பட்டது';

  @override
  String get statusProvisioning => 'அமைக்கப்படுகிறது';

  @override
  String get statusTrial => 'சோதனைக் காலம்';

  @override
  String get statusPastDue => 'தவணை கடந்தது';

  @override
  String get statusClosed => 'மூடப்பட்டது';

  @override
  String get statusArchived => 'காப்பகப்படுத்தப்பட்டது';

  @override
  String get statusMerged => 'ஒன்றிணைக்கப்பட்டது';

  @override
  String get statusPublished => 'வெளியிடப்பட்டது';

  @override
  String get statusFailed => 'தோல்வியடைந்தது';

  @override
  String get statusPermanentlyFailed => 'நிரந்தரமாகத் தோல்வியடைந்தது';

  @override
  String get statusProcessing => 'செயலாக்கத்தில்';

  @override
  String get statusQueued => 'வரிசையில் உள்ளது';

  @override
  String get statusSent => 'அனுப்பப்பட்டது';

  @override
  String get statusDelivered => 'சென்றடைந்தது';

  @override
  String get statusRetryScheduled => 'மீண்டும் முயற்சி திட்டமிடப்பட்டது';

  @override
  String get statusConfigurationRequired => 'அமைப்பு தேவை';

  @override
  String get statusIntent => 'தொடங்கப்பட்டது';

  @override
  String get statusAuthorized => 'அனுமதிக்கப்பட்டது';

  @override
  String get statusCaptured => 'பெறப்பட்டது';

  @override
  String get statusPartiallyRefunded => 'பகுதியளவு திருப்பியளிக்கப்பட்டது';

  @override
  String get statusDisputed => 'சர்ச்சையில் உள்ளது';

  @override
  String get statusOverdue => 'காலக்கெடு கடந்தது';

  @override
  String get statusRequested => 'கோரப்பட்டது';

  @override
  String get statusSamplePending => 'மாதிரி நிலுவையில்';

  @override
  String get statusSampleCollected => 'மாதிரி சேகரிக்கப்பட்டது';

  @override
  String get statusRecollectionRequired => 'மீண்டும் மாதிரி தேவை';

  @override
  String get statusResultEntered => 'முடிவு பதிவுசெய்யப்பட்டது';

  @override
  String get statusOpen => 'திறந்துள்ளது';

  @override
  String get statusResolved => 'தீர்க்கப்பட்டது';

  @override
  String get statusNotAssessed => 'மதிப்பிடப்படவில்லை';

  @override
  String get statusPendingEvidence => 'ஆதாரம் நிலுவையில்';

  @override
  String get statusNotApplicable => 'பொருந்தாது';

  @override
  String get statusMonthly => 'மாதாந்திரம்';

  @override
  String get statusYearly => 'ஆண்டுதோறும்';

  @override
  String get statusReady => 'தயார்';

  @override
  String get statusScheduled => 'திட்டமிடப்பட்டது';

  @override
  String get statusAmended => 'திருத்தப்பட்டது';

  @override
  String get statusSuperseded => 'மாற்றீடு செய்யப்பட்டது';

  @override
  String get statusDisabled => 'முடக்கப்பட்டது';

  @override
  String get statusRemoved => 'நீக்கப்பட்டது';

  @override
  String get statusVoided => 'செல்லாததாக்கப்பட்டது';

  @override
  String get statusLinked => 'இணைக்கப்பட்டது';

  @override
  String get statusUnlinked => 'இணைப்பு நீக்கப்பட்டது';

  @override
  String get statusGranted => 'வழங்கப்பட்டது';

  @override
  String get statusCollected => 'சேகரிக்கப்பட்டது';

  @override
  String get statusReceived => 'பெறப்பட்டது';

  @override
  String get statusIssued => 'வழங்கப்பட்டது';

  @override
  String get roleSuperAdmin => 'தலைமை நிர்வாகி';

  @override
  String get rolePlatformSupportAdmin => 'ஆதரவு நிர்வாகி';

  @override
  String get roleClinicOwner => 'கிளினிக் உரிமையாளர்';

  @override
  String get roleClinicAdmin => 'கிளினிக் நிர்வாகி';

  @override
  String get roleDoctor => 'மருத்துவர்';

  @override
  String get roleReceptionist => 'வரவேற்பாளர்';

  @override
  String get roleNurse => 'செவிலியர்';

  @override
  String get roleAccountant => 'கணக்காளர்';

  @override
  String get roleLabTechnician => 'ஆய்வக தொழில்நுட்பர்';

  @override
  String get rolePharmacist => 'மருந்தாளர்';

  @override
  String get sexMale => 'ஆண்';

  @override
  String get sexFemale => 'பெண்';

  @override
  String get sexOther => 'மற்றவை';

  @override
  String get sexUnknown => 'குறிப்பிடப்படவில்லை';

  @override
  String ageSex(int age, String sex) {
    return '$age வயது · $sex';
  }

  @override
  String ageYears(int age) {
    return '$age வயது';
  }

  @override
  String get navLabOrders => 'ஆய்வக ஆர்டர்கள்';

  @override
  String get navLabTests => 'ஆய்வகச் சோதனைகள்';

  @override
  String get navExternalLabs => 'வெளி ஆய்வகங்கள்';

  @override
  String get navInvoices => 'விலைப்பட்டியல்கள்';

  @override
  String get navPayments => 'கட்டணங்கள்';

  @override
  String get navRefunds => 'பணத்திருப்பங்கள்';

  @override
  String get navExpenses => 'செலவுகள்';

  @override
  String get navFinance => 'நிதி';

  @override
  String get navFinanceReports => 'நிதி அறிக்கைகள்';

  @override
  String get navDoctors => 'மருத்துவர்கள்';

  @override
  String get navStaff => 'பணியாளர்கள்';

  @override
  String get navInvitations => 'அழைப்புகள்';

  @override
  String get navAvailability => 'கிடைக்கும் நேரம்';

  @override
  String get navAppointmentTypes => 'சந்திப்பு வகைகள்';

  @override
  String get navServicesCharges => 'சேவைகள் & கட்டணங்கள்';

  @override
  String get navClinicSettings => 'கிளினிக் அமைப்புகள்';

  @override
  String get navRolesAccess => 'பங்குகள் & அணுகல்';

  @override
  String get navCompliance => 'இணக்கம்';

  @override
  String get navNotificationAdmin => 'அறிவிப்பு நிர்வாகம்';

  @override
  String get navSectionFrontDesk => 'வரவேற்பு மேசை';

  @override
  String get navSectionLaboratory => 'ஆய்வகம்';

  @override
  String get navSectionBillingFinance => 'கட்டணம் & நிதி';

  @override
  String get navSectionInsights => 'பகுப்பாய்வுகள்';

  @override
  String get navSectionPracticeSetup => 'கிளினிக் அமைப்பு';

  @override
  String get navSectionAdministration => 'நிர்வாகம்';

  @override
  String get crumbNew => 'புதியது';

  @override
  String get crumbEdit => 'திருத்து';

  @override
  String get crumbImport => 'இறக்குமதி';

  @override
  String get crumbDetails => 'விவரங்கள்';

  @override
  String get crumbDoctorQueue => 'மருத்துவர் வரிசை';

  @override
  String get breadcrumbLabel => 'வழித்தடம்';

  @override
  String get actionEdit => 'திருத்து';

  @override
  String get actionDelete => 'நீக்கு';

  @override
  String get actionClose => 'மூடு';

  @override
  String get actionCreate => 'உருவாக்கு';

  @override
  String get actionAdd => 'சேர்';

  @override
  String get actionRemove => 'அகற்று';

  @override
  String get actionSearch => 'தேடு';

  @override
  String get actionNext => 'அடுத்து';

  @override
  String get actionPrevious => 'முந்தையது';

  @override
  String get actionToday => 'இன்று';

  @override
  String get actionRefresh => 'புதுப்பி';

  @override
  String get actionClearFilters => 'வடிகட்டிகளை அழி';

  @override
  String get actionShowAll => 'அனைத்தையும் காட்டு';

  @override
  String get actionView => 'பார்';

  @override
  String get actionOpen => 'திற';

  @override
  String get actionDownload => 'பதிவிறக்கு';

  @override
  String get actionUpload => 'பதிவேற்று';

  @override
  String get actionExport => 'ஏற்றுமதி';

  @override
  String get actionImportCsv => 'CSV இறக்குமதி';

  @override
  String get actionSubmit => 'சமர்ப்பி';

  @override
  String get actionApply => 'பயன்படுத்து';

  @override
  String get actionDone => 'முடிந்தது';

  @override
  String get actionYes => 'ஆம்';

  @override
  String get actionNo => 'இல்லை';

  @override
  String get actionActivate => 'செயல்படுத்து';

  @override
  String get actionDeactivate => 'செயலிழக்கச் செய்';

  @override
  String get actionSaveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get filterAllStatuses => 'அனைத்து நிலைகளும்';

  @override
  String get filterAllBranches => 'அனைத்து கிளைகளும்';

  @override
  String get filterAllDoctors => 'அனைத்து மருத்துவர்களும்';

  @override
  String get fieldStatus => 'நிலை';

  @override
  String get fieldBranch => 'கிளை';

  @override
  String get fieldDoctor => 'மருத்துவர்';

  @override
  String get fieldPatient => 'நோயாளி';

  @override
  String get fieldDate => 'தேதி';

  @override
  String get fieldTime => 'நேரம்';

  @override
  String get fieldType => 'வகை';

  @override
  String get fieldName => 'பெயர்';

  @override
  String get fieldPhone => 'தொலைபேசி';

  @override
  String get fieldNotes => 'குறிப்புகள்';

  @override
  String get fieldReason => 'காரணம்';

  @override
  String get fieldAmount => 'தொகை';

  @override
  String get fieldDescription => 'விளக்கம்';

  @override
  String fieldOptional(String label) {
    return '$label (விருப்பத்தேர்வு)';
  }

  @override
  String validationRequiredField(String label) {
    return '$label தேவை.';
  }

  @override
  String get emptyNothingHere => 'இங்கு இன்னும் எதுவும் இல்லை';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count படிக்காதவை',
      zero: 'படிக்காதவை இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get rowsPerPage => 'ஒரு பக்கத்துக்கு வரிசைகள்';

  @override
  String pageOf(int page, int pages) {
    return 'பக்கம் $page / $pages';
  }

  @override
  String footerCopyright(String year, String company) {
    return '© $year $company. அனைத்து உரிமைகளும் பாதுகாக்கப்பட்டவை.';
  }

  @override
  String footerTagline(String brand) {
    return '$brand · நீங்கள் கவனியுங்கள். நாங்கள் நிர்வகிக்கிறோம்.';
  }

  @override
  String get noValue => '—';

  @override
  String get shellLoadingClinic => 'உங்கள் கிளினிக் ஏற்றப்படுகிறது…';

  @override
  String get shellNoAccessTitle => 'அணுகல் இல்லை';

  @override
  String get shellNoAccessMessage =>
      'உங்கள் பங்குக்கு இன்னும் பகுதிகள் எதுவும் இல்லை.';

  @override
  String get shellReadOnlyBanner =>
      'உங்கள் சந்தா கட்டணம் நிலுவையில் உள்ளது. புதுப்பிக்கும் வரை தகவல்களைப் பார்க்கலாம், ஆனால் மாற்றங்கள் செய்ய முடியாது.';

  @override
  String get shellWritesDisabledBanner =>
      'இந்த கிளினிக்கில் தற்போது மாற்றங்கள் முடக்கப்பட்டுள்ளன.';

  @override
  String get shellClinicWorkspace => 'கிளினிக் பணியிடம்';

  @override
  String get shellAccount => 'கணக்கு';

  @override
  String get shellClinicProfile => 'கிளினிக் சுயவிவரம்';

  @override
  String get navApplications => 'விண்ணப்பங்கள்';

  @override
  String get navTenants => 'கிளினிக் கணக்குகள்';

  @override
  String get navPlans => 'திட்டங்கள்';

  @override
  String get navSubscriptions => 'சந்தாக்கள்';

  @override
  String get navCountries => 'நாடுகள்';

  @override
  String get navAdministrators => 'நிர்வாகிகள்';

  @override
  String get navAuditLog => 'தணிக்கைப் பதிவு';

  @override
  String get platformAdminTitle => 'தள நிர்வாகம்';

  @override
  String get platformNoRole => 'பங்கு இல்லை';

  @override
  String get platformNoAccessMessage =>
      'உங்கள் தளப் பங்குக்கு எந்தப் பகுதியும் இல்லை.';

  @override
  String get platformSupportAdminLong => 'தள ஆதரவு நிர்வாகி';

  @override
  String get platformOverviewTitle => 'தள மேலோட்டம்';

  @override
  String platformOverviewSubtitle(String time) {
    return 'எண்ணிக்கைகள் நேரடித் தரவிலிருந்து எடுக்கப்படுகின்றன. புதுப்பிக்கப்பட்டது: $time.';
  }

  @override
  String get platformStatsClinics => 'கிளினிக்குகள்';

  @override
  String get platformStatRegisteredClinics => 'பதிவுசெய்த கிளினிக்குகள்';

  @override
  String get platformStatActiveClinics => 'செயலில் உள்ள கிளினிக்குகள்';

  @override
  String get platformStatsApplications => 'விண்ணப்பங்கள்';

  @override
  String get platformStatPendingReview => 'பரிசீலனைக்குக் காத்திருக்கிறது';

  @override
  String get platformStatInfoRequested => 'தகவல் கோரப்பட்டது';

  @override
  String get platformStatsSubscriptions => 'சந்தாக்கள்';

  @override
  String get platformStatTrials => 'சோதனைக் காலங்கள்';

  @override
  String get platformPlanDistribution => 'சந்தா திட்டப் பகிர்வு';

  @override
  String get platformNoPlansYet => 'இன்னும் திட்டங்கள் இல்லை.';

  @override
  String platformSubscriptionsCount(String count) {
    return '$count சந்தாக்கள்';
  }

  @override
  String get platformMrrTitle => 'மாதாந்திர தொடர் வருவாய்';

  @override
  String get platformMrrUnavailable =>
      'இன்னும் கிடைக்கவில்லை: ஆன்லைன் பில்லிங் இயக்கப்படவில்லை, எனவே நம்பகமான வருவாய்த் தரவு இல்லை.';

  @override
  String get platformRecentApplications => 'சமீபத்திய கிளினிக் விண்ணப்பங்கள்';

  @override
  String get platformViewAll => 'அனைத்தையும் பார்';

  @override
  String get platformNoApplicationsYet => 'இன்னும் விண்ணப்பங்கள் இல்லை.';

  @override
  String get platformRecentlyApproved =>
      'சமீபத்தில் அங்கீகரிக்கப்பட்ட கிளினிக்குகள்';

  @override
  String get platformNoApprovedYet =>
      'இன்னும் அங்கீகரிக்கப்பட்ட கிளினிக்குகள் இல்லை.';

  @override
  String get platformRecentActivity => 'சமீபத்திய தளச் செயல்பாடு';

  @override
  String get platformNoActivityYet => 'இன்னும் செயல்பாடு இல்லை.';

  @override
  String get platformActorSystem => 'அமைப்பு';

  @override
  String get adminsTitle => 'தள நிர்வாகிகள்';

  @override
  String adminsSubtitle(String brand) {
    return '$brand தளத்தை நிர்வகிக்கக்கூடியவர்கள். ஆதரவு நிர்வாகிகள் பார்க்க மட்டும் முடியும்; தலைமை நிர்வாகிகள் மாற்றங்கள் செய்யலாம்.';
  }

  @override
  String get adminsAdd => 'நிர்வாகியைச் சேர்';

  @override
  String get adminsAddTitle => 'தள நிர்வாகியைச் சேர்';

  @override
  String get adminsGrantRole => 'பங்கை வழங்கு';

  @override
  String get adminsAddNote =>
      'அந்த நபர் ஏற்கனவே பதிவுசெய்து தனது மின்னஞ்சல் முகவரியைச் சரிபார்த்திருக்க வேண்டும்.';

  @override
  String get fieldEmailAddress => 'மின்னஞ்சல் முகவரி';

  @override
  String get fieldRole => 'பங்கு';

  @override
  String get adminsRoleGranted => 'பங்கு வழங்கப்பட்டது';

  @override
  String adminsRemoveTitle(String name) {
    return '$name அவர்களை நிர்வாகிப் பங்கிலிருந்து நீக்கு';
  }

  @override
  String get adminsRemoveRole => 'பங்கை நீக்கு';

  @override
  String get adminsRemoveNote =>
      'அவர்களின் கணக்கு தொடரும், ஆனால் அனைத்து தள அணுகலும் உடனடியாக நீக்கப்படும்.';

  @override
  String get adminsRoleRemoved => 'பங்கு நீக்கப்பட்டது';

  @override
  String get applicationsTitle => 'கிளினிக் விண்ணப்பங்கள்';

  @override
  String applicationsSubtitle(String brand) {
    return '$brand-இல் சேர விரும்பும் கிளினிக்குகளைப் பரிசீலிக்கவும்.';
  }

  @override
  String get applicationsSearchHint =>
      'கிளினிக் பெயர் அல்லது விண்ணப்ப ID-ஐத் தேடு';

  @override
  String get applicationsEmptyTitle => 'விண்ணப்பங்கள் எதுவும் இல்லை';

  @override
  String get applicationsEmptyMessage =>
      'ஒரு கிளினிக் தனது பதிவைச் சமர்ப்பிக்கும்போது விண்ணப்பங்கள் இங்கு தோன்றும்.';

  @override
  String applicationHeaderSubtitle(String id, String date) {
    return 'விண்ணப்பம் $id · சமர்ப்பித்த தேதி $date';
  }

  @override
  String get applicationStartReview => 'பரிசீலனையைத் தொடங்கு';

  @override
  String get applicationReviewStarted => 'பரிசீலனை தொடங்கியது.';

  @override
  String get applicationRequestInfo => 'தகவல் கோரு';

  @override
  String get applicationRequestInfoTitle => 'கூடுதல் தகவல் கோரு';

  @override
  String get applicationRequestInfoMessage =>
      'விண்ணப்பதாரர் இந்தச் செய்தியைப் பார்த்து பதிலளிக்கலாம்.';

  @override
  String get applicationSendRequest => 'கோரிக்கையை அனுப்பு';

  @override
  String get fieldMessage => 'செய்தி';

  @override
  String get applicationInfoRequested => 'தகவல் கோரப்பட்டது.';

  @override
  String get applicationReject => 'நிராகரி';

  @override
  String get applicationRejectTitle => 'விண்ணப்பத்தை நிராகரி';

  @override
  String get applicationRejectMessage =>
      'விண்ணப்பதாரர் காரணத்தைப் பார்ப்பார். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get applicationRejected => 'விண்ணப்பம் நிராகரிக்கப்பட்டது.';

  @override
  String get applicationApproveEllipsis => 'அங்கீகரி…';

  @override
  String applicationInfoRequestedBanner(String message) {
    return 'கோரப்பட்ட தகவல்: $message';
  }

  @override
  String applicationDecisionNote(String note) {
    return 'முடிவுக் குறிப்பு: $note';
  }

  @override
  String get applicationTenantSection => 'கிளினிக் கணக்கு';

  @override
  String applicationOpenTenant(String id) {
    return 'கிளினிக் கணக்கு $id-ஐத் திற';
  }

  @override
  String get applicationClinicSection => 'கிளினிக்';

  @override
  String get fieldRegistrationNumber => 'பதிவு எண்';

  @override
  String get fieldEmail => 'மின்னஞ்சல்';

  @override
  String get fieldWebsite => 'இணையதளம்';

  @override
  String get fieldAddress => 'முகவரி';

  @override
  String get fieldAddressLine1 => 'வரி 1';

  @override
  String get fieldAddressLine2 => 'வரி 2';

  @override
  String get fieldCity => 'நகரம்';

  @override
  String get fieldState => 'மாநிலம்';

  @override
  String get fieldCountry => 'நாடு';

  @override
  String get fieldPostalCode => 'PIN / அஞ்சல் குறியீடு';

  @override
  String get applicationApplicantSection => 'விண்ணப்பதாரர் / உரிமையாளர்';

  @override
  String get fieldFullName => 'முழுப் பெயர்';

  @override
  String get fieldDesignation => 'பதவி';

  @override
  String get applicationSignedInApplicant => 'உள்நுழைந்த விண்ணப்பதாரர்';

  @override
  String get applicationExpectedUsage => 'எதிர்பார்க்கும் பயன்பாடு';

  @override
  String get applicationPatientsPerMonth => 'மாதத்துக்கு நோயாளிகள்';

  @override
  String get applicationPreferredPlan => 'விருப்பத் திட்டம்';

  @override
  String get applicationStatusHistory => 'நிலை வரலாறு';

  @override
  String get applicationInternalNotes =>
      'உள் குறிப்புகள் (விண்ணப்பதாரருக்குத் தெரியாது)';

  @override
  String get applicationAddNoteTitle => 'உள் குறிப்பைச் சேர்';

  @override
  String get applicationAddNoteMessage =>
      'தளப் பணியாளர்கள் மட்டுமே இதைப் பார்க்க முடியும்.';

  @override
  String get applicationAddNote => 'குறிப்பைச் சேர்';

  @override
  String get fieldNote => 'குறிப்பு';

  @override
  String get applicationNoteAdded => 'குறிப்பு சேர்க்கப்பட்டது.';

  @override
  String get applicationNoNotes => 'குறிப்புகள் இல்லை.';

  @override
  String get applicationApprovedActive =>
      'விண்ணப்பம் அங்கீகரிக்கப்பட்டது. கிளினிக் செயலில் உள்ளது.';

  @override
  String get applicationApprovedProvisioningFailed =>
      'அங்கீகரிக்கப்பட்டது, ஆனால் அமைப்பு முடியவில்லை. கிளினிக் கணக்கைத் திறந்து அமைப்பை மீண்டும் முயற்சிக்கவும்.';

  @override
  String get applicationApproveTitle => 'இந்த கிளினிக்கை அங்கீகரிக்கவா?';

  @override
  String get fieldOwner => 'உரிமையாளர்';

  @override
  String get fieldOwnerEmail => 'உரிமையாளர் மின்னஞ்சல்';

  @override
  String get fieldOwnerPhone => 'உரிமையாளர் தொலைபேசி';

  @override
  String get applicationRequestedPlan => 'கோரப்பட்ட திட்டம்';

  @override
  String get valueNone => 'இல்லை';

  @override
  String get applicationApproveInfo =>
      'அங்கீகரிப்பது புதிய கிளினிக் கணக்கை உருவாக்கி, விண்ணப்பதாரரை அதன் உரிமையாளராக்கும். அமைப்பு முடிந்ததும் கிளினிக் செயலில் வரும். இது தணிக்கைப் பதிவில் சேமிக்கப்படும்.';

  @override
  String get applicationPlansLoadFailed =>
      'திட்டங்களை ஏற்ற முடியவில்லை. சந்தா இல்லாமலும் அங்கீகரிக்கலாம்.';

  @override
  String get applicationInitialPlan => 'தொடக்க சந்தா திட்டம் (விருப்பத்தேர்வு)';

  @override
  String get applicationNoSubscriptionYet => 'இன்னும் சந்தா இல்லை';

  @override
  String get applicationStartTrial => 'சோதனைக் காலத்துடன் தொடங்கு';

  @override
  String get fieldNoteOptional => 'குறிப்பு (விருப்பத்தேர்வு)';

  @override
  String get applicationApproveCreate => 'அங்கீகரித்து கிளினிக்கை உருவாக்கு';

  @override
  String get validationRequiredShort => 'தேவை.';

  @override
  String get validationWholeNumber => 'முழு எண்ணை உள்ளிடவும்.';

  @override
  String validationWholeNumberMax(int max) {
    return '$max வரையிலான முழு எண்ணை உள்ளிடவும்.';
  }

  @override
  String get validationEnterAmount => 'தொகையை உள்ளிடவும்.';

  @override
  String get weekdayMonday => 'திங்கள்';

  @override
  String get weekdayTuesday => 'செவ்வாய்';

  @override
  String get weekdayWednesday => 'புதன்';

  @override
  String get weekdayThursday => 'வியாழன்';

  @override
  String get weekdayFriday => 'வெள்ளி';

  @override
  String get weekdaySaturday => 'சனி';

  @override
  String get weekdaySunday => 'ஞாயிறு';

  @override
  String hoursOpens(String time) {
    return 'திறப்பு $time';
  }

  @override
  String hoursCloses(String time) {
    return 'மூடல் $time';
  }

  @override
  String get hoursAddBreak => 'இடைவேளை சேர்';

  @override
  String get hoursClosed => 'மூடப்பட்டுள்ளது';

  @override
  String get hoursOvernight =>
      'நள்ளிரவுக்குப் பிறகு மூடப்படும் (இரவு முழுவதும்).';

  @override
  String get hoursBreak => 'இடைவேளை';

  @override
  String get hoursTo => 'முதல்';

  @override
  String get hoursRemoveBreak => 'இடைவேளையை அகற்று';

  @override
  String get teamGender => 'பாலினம்';

  @override
  String get teamGenderUndisclosed => 'சொல்ல விரும்பவில்லை';

  @override
  String get teamGenderHelper =>
      'சுயவிவரப் படத்தை அமைக்கிறது. \"மற்றவை\", \"சொல்ல விரும்பவில்லை\" ஆகியவற்றுக்குப் பங்கின் சின்னம் காட்டப்படும்.';

  @override
  String get roleDescClinicOwner => 'கிளினிக் கணக்கின் உரிமையாளர்';

  @override
  String get roleDescClinicAdmin =>
      'கிளினிக், குழு மற்றும் அமைப்புகளை நிர்வகிக்கிறார்';

  @override
  String get roleDescDoctor => 'ஆலோசனைகள் மற்றும் மருந்துச் சீட்டுகள்';

  @override
  String get roleDescReceptionist => 'வரவேற்பு, சந்திப்புகள் மற்றும் வரிசை';

  @override
  String get roleDescNurse => 'உயிர்க் குறிகள் மற்றும் நோயாளி பராமரிப்பு';

  @override
  String get roleDescAccountant =>
      'விலைப்பட்டியல்கள், கட்டணங்கள் மற்றும் செலவுகள்';

  @override
  String get roleDescLabTechnician => 'ஆய்வக ஆர்டர்கள் மற்றும் முடிவுகள்';

  @override
  String get roleDescPharmacist => 'மருந்துகள் மற்றும் வழங்கல்';

  @override
  String get inviteCreatedTitle => 'அழைப்பு உருவாக்கப்பட்டது';

  @override
  String get inviteNotSentWarning =>
      'மின்னஞ்சல் அல்லது SMS எதுவும் அனுப்பப்படவில்லை: அனுப்பும் வசதி அமைக்கப்படவில்லை. இந்த இணைப்பை நகலெடுத்து அழைக்கப்பட்டவருக்கு அனுப்பவும். இது ஒருமுறை மட்டுமே காட்டப்படும், ஒருவருக்கு மட்டுமே செயல்படும்.';

  @override
  String inviteInvitee(String email) {
    return 'அழைக்கப்பட்டவர்: $email';
  }

  @override
  String inviteExpires(String date) {
    return 'காலாவதி: $date';
  }

  @override
  String get inviteSameEmail =>
      'அவர்கள் இதே மின்னஞ்சல் முகவரியுடன் உள்நுழைய (அல்லது பதிவு செய்ய) வேண்டும்.';

  @override
  String get inviteLinkCopied => 'இணைப்பு நகலெடுக்கப்பட்டது.';

  @override
  String get inviteCopyLink => 'இணைப்பை நகலெடு';

  @override
  String get navOpenMenu => 'வழிசெலுத்தல் மெனுவைத் திற';

  @override
  String get navExpand => 'வழிசெலுத்தலை விரிவாக்கு';

  @override
  String get navCollapse => 'வழிசெலுத்தலைச் சுருக்கு';

  @override
  String get navMain => 'முதன்மை வழிசெலுத்தல்';

  @override
  String brandSemanticLabel(String brand) {
    return '$brand. நீங்கள் கவனியுங்கள். நாங்கள் நிர்வகிக்கிறோம்.';
  }

  @override
  String get dateRangeLabel => 'தேதி வரம்பு';

  @override
  String get dateAnyTime => 'எந்த நேரமும்';

  @override
  String get dateYesterday => 'நேற்று';

  @override
  String get dateLast7Days => 'கடந்த 7 நாட்கள்';

  @override
  String get dateLast30Days => 'கடந்த 30 நாட்கள்';

  @override
  String get dateThisMonth => 'இந்த மாதம்';

  @override
  String get dateLastMonth => 'கடந்த மாதம்';

  @override
  String get dateLast12Months => 'கடந்த 12 மாதங்கள்';

  @override
  String get dateCustomRange => 'தனிப்பயன் வரம்பு…';

  @override
  String get dateClear => 'தேதிகளை அழி';

  @override
  String get pageFirst => 'முதல் பக்கம்';

  @override
  String get pagePrevious => 'முந்தைய பக்கம்';

  @override
  String get pageNext => 'அடுத்த பக்கம்';

  @override
  String pageNumber(int page) {
    return 'பக்கம் $page';
  }

  @override
  String get listNounRecords => 'பதிவுகள்';

  @override
  String get listNounRecord => 'பதிவு';

  @override
  String listShowingRange(int from, int to, String noun) {
    return '$from–$to $noun காட்டப்படுகின்றன';
  }

  @override
  String listShowingRangeOf(int from, int to, int total, String noun) {
    return 'மொத்தம் $total $noun இல் $from–$to காட்டப்படுகின்றன';
  }

  @override
  String listShowingFirst(int count, String noun) {
    return 'முதல் $count $noun காட்டப்படுகின்றன';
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
    return 'பொருந்தும் $noun எதுவும் இல்லை';
  }

  @override
  String get listNoMatchingMessage =>
      'இந்த வடிகட்டிகளுக்குப் பொருந்துவது எதுவும் இல்லை. தேதி வரம்பை விரிவாக்குங்கள் அல்லது வடிகட்டிகளை அழியுங்கள்.';

  @override
  String get listNotCombined => 'அருகிலுள்ள வடிகட்டியுடன் இணைக்க முடியாது';

  @override
  String get listDateOf => 'தேதி வகை';

  @override
  String get listLoadMore => 'மேலும் ஏற்று';

  @override
  String get listCouldNotLoad => 'இந்தப் பட்டியலை ஏற்ற முடியவில்லை';

  @override
  String get commonNotPermitted => 'அனுமதி இல்லை';

  @override
  String get commonCouldNotLoadPage => 'இந்தப் பக்கத்தை ஏற்ற முடியவில்லை';

  @override
  String get commonPleaseTryAgain => 'மீண்டும் முயற்சிக்கவும்.';

  @override
  String get commonSomethingWentWrong =>
      'ஏதோ தவறு ஏற்பட்டது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get commonUnlimited => 'வரம்பற்றது';

  @override
  String get commonAll => 'அனைத்தும்';

  @override
  String get relativeToday => 'இன்று';

  @override
  String get relativeTomorrow => 'நாளை';

  @override
  String get relativeYesterday => 'நேற்று';

  @override
  String relativeInDays(int days) {
    return '$days நாட்களில்';
  }

  @override
  String relativeDaysAgo(int days) {
    return '$days நாட்களுக்கு முன்';
  }

  @override
  String get appFrameMyClinic => 'என் கிளினிக்';

  @override
  String get appFrameApplications => 'விண்ணப்பங்கள்';

  @override
  String get actionContinue => 'தொடர்';

  @override
  String dialogDateFieldLabel(String label) {
    return '$label (YYYY-MM-DD)';
  }

  @override
  String dialogMoneyFieldLabel(String label, String currency) {
    return '$label ($currency)';
  }

  @override
  String get dialogDateFormatError => 'YYYY-MM-DD வடிவத்தைப் பயன்படுத்தவும்.';

  @override
  String get dialogAmountFormatError => '1250.50 போன்ற தொகையை உள்ளிடவும்.';

  @override
  String get fieldGender => 'பாலினம்';

  @override
  String get patientsSubtitle =>
      'உங்கள் கிளினிக்கில் பதிவுசெய்யப்பட்ட அனைவரும். தொடர்பு விவரங்கள் மறைக்கப்பட்டுள்ளன; முழுமையாகப் பார்க்க பதிவைத் திறக்கவும்.';

  @override
  String get patientsSearchHint =>
      'பெயர், MRN, தொலைபேசி அல்லது மின்னஞ்சல் மூலம் தேடவும்';

  @override
  String get patientsEmptyTitle => 'நோயாளிகள் எவரும் இல்லை';

  @override
  String get patientsEmptyMessage =>
      'ஒரு நோயாளியைப் பதிவு செய்யவும், அல்லது தேடலையும் வடிகட்டிகளையும் மாற்றவும்.';

  @override
  String get patientRegister => 'நோயாளியைப் பதிவு செய்';

  @override
  String get patientsNoun => 'நோயாளிகள்';

  @override
  String get patientsNounOne => 'நோயாளி';

  @override
  String get patientColAgeSex => 'வயது / பாலினம்';

  @override
  String get patientDateOfBirth => 'பிறந்த தேதி';

  @override
  String get patientDobEstimated => 'மதிப்பீடு';

  @override
  String get patientRegistered => 'பதிவு செய்தது';

  @override
  String get patientAppLinked => 'செயலியுடன் இணைக்கப்பட்டது';

  @override
  String get patientGenderUndisclosed => 'தெரிவிக்கப்படவில்லை';

  @override
  String patientAgeMonths(int months) {
    return '$months மாதம்';
  }

  @override
  String patientAgeYearsApprox(int age) {
    return '~$age வயது';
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
      'பதிவுக்கு நோயாளியின் ஒப்புதல் தேவை. அவரிடம் கேட்டு, அவர் ஒப்புக்கொண்டால் மட்டும் பெட்டியைத் தேர்வுசெய்யவும்.';

  @override
  String get patientMaybeAlreadySaved =>
      'இந்தப் பதிவு ஏற்கனவே சேமிக்கப்பட்டிருக்கலாம். மீண்டும் பதிவு செய்வதற்கு முன் நோயாளிகள் பட்டியலைச் சரிபார்க்கவும்.';

  @override
  String get patientEditTitle => 'நோயாளி விவரங்களைத் திருத்து';

  @override
  String get patientEditSubtitle =>
      'அடையாளம், MRN மற்றும் கிளையை இங்கே மாற்ற முடியாது.';

  @override
  String get patientRegisterSubtitle =>
      'கிளினிக் ID மற்றும் MRN தானாக ஒதுக்கப்படும்.';

  @override
  String get patientPersonalDetails => 'தனிப்பட்ட விவரங்கள்';

  @override
  String get patientChooseBranch => 'ஒரு கிளையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get patientPreferredName => 'விரும்பும் பெயர்';

  @override
  String get patientAgeOnly => 'வயது மட்டும்';

  @override
  String get patientAgeInYears => 'வயது (ஆண்டுகளில்)';

  @override
  String get patientAgeHelper =>
      'மதிப்பிடப்பட்ட பிறந்த தேதியாகச் சேமிக்கப்படும்.';

  @override
  String get patientAgeInvalid => 'வயதை முழு ஆண்டுகளில் உள்ளிடவும் (0-125).';

  @override
  String get patientDobFieldLabel => 'பிறந்த தேதி (YYYY-MM-DD)';

  @override
  String get patientDobInvalid =>
      'YYYY-MM-DD வடிவத்தைப் பயன்படுத்தவும், அல்லது \"வயது மட்டும்\" என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get patientChooseOne => 'ஒன்றைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get patientBloodGroup => 'இரத்த வகை';

  @override
  String get patientBloodUnknown => 'தெரியவில்லை';

  @override
  String get patientOccupation => 'தொழில்';

  @override
  String get patientContact => 'தொடர்பு';

  @override
  String get patientPhoneOrEmail =>
      'தொலைபேசி எண் அல்லது மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String get patientAlternatePhone => 'மாற்றுத் தொலைபேசி';

  @override
  String get patientPreferredLanguage => 'விரும்பும் மொழி (எ.கா. en, ta)';

  @override
  String get patientPreferredContact => 'விரும்பும் தொடர்பு முறை';

  @override
  String get patientContactSms => 'குறுஞ்செய்தி (SMS)';

  @override
  String get patientContactWhatsapp => 'WhatsApp';

  @override
  String get patientAddressOptional => 'முகவரி (விருப்பத்தேர்வு)';

  @override
  String get patientAddressLine1 => 'முகவரி வரி 1';

  @override
  String get patientAddressLine2 => 'முகவரி வரி 2';

  @override
  String get patientCity => 'நகரம்';

  @override
  String get patientState => 'மாநிலம்';

  @override
  String get patientPostalCode => 'PIN / அஞ்சல் குறியீடு';

  @override
  String get patientAddress => 'முகவரி';

  @override
  String get patientPin => 'PIN';

  @override
  String patientValidationMinChars(String label, int min) {
    return '$label குறைந்தது $min எழுத்துகள் இருக்க வேண்டும்.';
  }

  @override
  String get patientGuardianSection => 'பாதுகாவலர் (சிறார்களுக்கு)';

  @override
  String get patientGuardianInfo =>
      'சிறாருக்குப் பாதுகாவலர் தேவை. ஆவணத்தைப் பார்த்த பிறகு நீங்கள் அளிக்கும் உறுதிமொழியே சரிபார்ப்பு; உறவுமுறைப் பெயர் மட்டும் எதையும் நிரூபிக்காது.';

  @override
  String get patientGuardianName => 'பாதுகாவலர் பெயர்';

  @override
  String get patientRelationship => 'உறவுமுறை';

  @override
  String get patientGuardianPhone => 'பாதுகாவலர் தொலைபேசி';

  @override
  String get patientDocumentSeen => 'பார்த்த ஆவணம்';

  @override
  String get patientCheckGovernmentId => 'அரசு அடையாள அட்டை பார்க்கப்பட்டது';

  @override
  String get patientCheckBirthCertificate =>
      'பிறப்புச் சான்றிதழ் பார்க்கப்பட்டது';

  @override
  String get patientCheckCourtOrder => 'நீதிமன்ற உத்தரவு பார்க்கப்பட்டது';

  @override
  String get patientCheckOtherDocument => 'வேறு ஆவணம் பார்க்கப்பட்டது';

  @override
  String get patientCheckKnownInPerson => 'நேரில் அறிந்த நோயாளி';

  @override
  String get patientRestrictedNotes => 'கட்டுப்படுத்தப்பட்ட குறிப்புகள்';

  @override
  String get patientRestrictedNotesLabel =>
      'மருத்துவப் பணியாளர்களுக்கு மட்டும் தெரியும் குறிப்புகள்';

  @override
  String get patientConsentSection => 'ஒப்புதல்';

  @override
  String get patientConsentHow => 'எவ்வாறு வழங்கப்பட்டது?';

  @override
  String get patientMethodInPersonSigned => 'நேரில் கையொப்பமிட்டது';

  @override
  String get patientMethodInPersonVerbal => 'நேரில் வாய்மொழியாக';

  @override
  String get patientMethodDigitalForm => 'டிஜிட்டல் படிவம்';

  @override
  String get patientMethodPhoneRecorded => 'தொலைபேசியில் பதிவுசெய்யப்பட்டது';

  @override
  String get patientConsentReference =>
      'படிவம் / குறிப்பு எண் (விருப்பத்தேர்வு)';

  @override
  String get patientConsentByGuardian =>
      'சரிபார்க்கப்பட்ட பாதுகாவலர் இந்த ஒப்புதலை வழங்கியுள்ளார்';

  @override
  String get patientConsentByPatient => 'நோயாளி இந்த ஒப்புதலை வழங்கியுள்ளார்';

  @override
  String get patientConsentLeaveUnticked =>
      'அவர் தெளிவாக ஒப்புக்கொள்ளாவிட்டால் தேர்வுசெய்ய வேண்டாம்.';

  @override
  String get patientConsentDefaultText =>
      'எனக்குச் சிகிச்சை அளிக்க, இந்தக் கிளினிக் எனது தனிப்பட்ட மற்றும் மருத்துவத் தகவல்களைச் சேகரிக்கவும், சேமிக்கவும், பயன்படுத்தவும் ஒப்புக்கொள்கிறேன்.';

  @override
  String get patientDuplicateTitle => 'நகல் நோயாளிகளாக இருக்கலாம்';

  @override
  String get patientDuplicateInfo =>
      'பதிவுகள் ஒருபோதும் தானாக இணைக்கப்படாது. இவர்களைச் சரிபார்க்கவும்; இவர் வேறு நபர் என்றால், காரணத்தைக் குறிப்பிட்டுத் தொடரவும்.';

  @override
  String patientDuplicateMatch(
    String birth,
    String phone,
    String level,
    String reasons,
  ) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'அதிகப் பொருத்தம்',
      'medium': 'நடுத்தரப் பொருத்தம்',
      'low': 'குறைந்த பொருத்தம்',
      'other': 'பொருந்தக்கூடும்',
    });
    return '$birth · $phone · $_temp0 ($reasons)';
  }

  @override
  String get patientMatchNameBirth => 'பெயர் மற்றும் பிறந்த தேதி';

  @override
  String get patientMatchPhoneAddress => 'தொலைபேசி மற்றும் முகவரி';

  @override
  String get patientDuplicateWhy => 'இவர் ஏன் வேறு நபர்?';

  @override
  String get patientGoBack => 'பின்செல்';

  @override
  String get patientDifferentPerson => 'வேறு நபர், தொடர்';

  @override
  String get listSeparator => ', ';

  @override
  String get patientAgeEstimated => 'வயது மதிப்பிடப்பட்டது';

  @override
  String patientAboutYearsEstimated(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'சுமார் $age வயது (மதிப்பிடப்பட்ட பிறந்த தேதி)',
      one: 'சுமார் 1 வயது (மதிப்பிடப்பட்ட பிறந்த தேதி)',
    );
    return '$_temp0';
  }

  @override
  String get teamSearchByName => 'பெயரால் தேடு';

  @override
  String get teamSpeciality => 'சிறப்புப் பிரிவு';

  @override
  String get teamRole => 'பங்கு';

  @override
  String get teamDesignation => 'பதவி';

  @override
  String get teamDepartment => 'துறை';

  @override
  String get teamDateOfBirth => 'பிறந்த தேதி';

  @override
  String get teamDateOfBirthIso => 'பிறந்த தேதி (YYYY-MM-DD)';

  @override
  String get teamNoBranchYet => 'இன்னும் கிளை இல்லை';

  @override
  String get teamLogin => 'உள்நுழைவு';

  @override
  String get teamAccountNone => 'இல்லை';

  @override
  String get teamInviteToSignIn => 'உள்நுழைய அழை';

  @override
  String get teamInvitationPendingNote =>
      'ஒரு அழைப்பு நிலுவையில் உள்ளது. அதை \"அழைப்புகள்\" பகுதியில் நிர்வகிக்கவும்.';

  @override
  String get teamNoActiveBranches =>
      'இன்னும் செயலில் உள்ள கிளைகள் இல்லை. கிளைகளைப் பின்னர் ஒதுக்கலாம்.';

  @override
  String get doctorsSubtitleAll =>
      'நீங்கள் பார்க்கக்கூடிய அனைத்து மருத்துவர்களும்.';

  @override
  String get doctorsSubtitleBranch =>
      'தேர்ந்தெடுத்த கிளைக்கு ஒதுக்கப்பட்ட மருத்துவர்கள்.';

  @override
  String get doctorsEmptyTitle => 'மருத்துவர்கள் யாரும் இல்லை';

  @override
  String get doctorsEmptyMessage =>
      'மருத்துவர் சுயவிவரத்தைச் சேர்த்து, பிறகு ஒரு கிளைக்கு ஒதுக்கவும்.';

  @override
  String get doctorAdd => 'மருத்துவரைச் சேர்';

  @override
  String get doctorHasLogin => 'உள்நுழைவு உள்ளது';

  @override
  String get doctorProfileTitle => 'மருத்துவர் சுயவிவரம்';

  @override
  String get doctorDeactivateTitle => 'மருத்துவரைச் செயலிழக்கச் செய்யவா?';

  @override
  String get doctorDeactivateMessage =>
      'சுயவிவரமும் ஒதுக்கீட்டு வரலாறும் வைக்கப்படும். இதனால் ஒரு மருத்துவர் இடம் காலியாகும்.';

  @override
  String get doctorDeactivated => 'மருத்துவர் செயலிழக்கப்பட்டார்.';

  @override
  String get doctorActivated => 'மருத்துவர் செயல்படுத்தப்பட்டார்.';

  @override
  String doctorRegShort(String number) {
    return 'பதிவு எண் $number';
  }

  @override
  String get doctorProfessionalProfile => 'தொழில்முறை சுயவிவரம்';

  @override
  String get doctorQualifications => 'கல்வித் தகுதிகள்';

  @override
  String get doctorRegistrationNumber => 'பதிவு எண்';

  @override
  String get doctorRegistrationCouncil => 'பதிவு கவுன்சில்';

  @override
  String get doctorExperience => 'அனுபவம்';

  @override
  String doctorYears(int count) {
    return '$count ஆண்டுகள்';
  }

  @override
  String get doctorLanguages => 'மொழிகள்';

  @override
  String get doctorConsultationFee => 'ஆலோசனைக் கட்டணம்';

  @override
  String get doctorAssignToBranch => 'கிளைக்கு ஒதுக்கு';

  @override
  String get doctorNotAssigned => 'எந்தக் கிளைக்கும் ஒதுக்கப்படவில்லை.';

  @override
  String doctorBranchSince(String date) {
    return '$date முதல்';
  }

  @override
  String doctorBranchSinceFee(String date, String fee) {
    return '$date முதல் · கட்டணம் $fee';
  }

  @override
  String get doctorRemoveFromBranch => 'கிளையிலிருந்து நீக்கு';

  @override
  String get doctorRemoveFromBranchTitle => 'கிளையிலிருந்து நீக்கவா?';

  @override
  String get doctorRemoveFromBranchMessage =>
      'ஒதுக்கீடு முடிக்கப்பட்டு வரலாற்றில் வைக்கப்படும்.';

  @override
  String get doctorAssignmentEnded => 'ஒதுக்கீடு முடிந்தது.';

  @override
  String get doctorAssigned => 'மருத்துவர் ஒதுக்கப்பட்டார்.';

  @override
  String doctorBranchFeeOptional(String currency) {
    return 'கிளை ஆலோசனைக் கட்டணம் $currency-இல் (விருப்பத்தேர்வு)';
  }

  @override
  String get doctorAssign => 'ஒதுக்கு';

  @override
  String get doctorEditTitle => 'மருத்துவரைத் திருத்து';

  @override
  String get doctorFormSubtitle =>
      'ஒரு மருத்துவருக்கு ஒரே சுயவிவரம்; அவர் பல கிளைகளில் பணியாற்றலாம். உள்நுழைவு பின்னர் அழைப்பின் மூலம் உருவாக்கப்படும்.';

  @override
  String get doctorNewPlaceholder => 'புதிய மருத்துவர்';

  @override
  String get doctorQualificationsInput =>
      'கல்வித் தகுதிகள் (காற்புள்ளியால் பிரிக்கவும்)';

  @override
  String get doctorSubSpeciality => 'துணைச் சிறப்புப் பிரிவு';

  @override
  String get doctorYearsOfExperience => 'அனுபவ ஆண்டுகள்';

  @override
  String get doctorLanguagesInput => 'மொழிகள் (காற்புள்ளியால் பிரிக்கவும்)';

  @override
  String doctorDefaultFee(String currency) {
    return 'இயல்புநிலை ஆலோசனைக் கட்டணம் ($currency)';
  }

  @override
  String get doctorBiography => 'சுயவிவரக் குறிப்பு';

  @override
  String get doctorMedicalRegistration => 'மருத்துவப் பதிவு';

  @override
  String get doctorRegistrationCouncilState => 'பதிவு கவுன்சில் / மாநிலம்';

  @override
  String get staffSubtitleAll => 'உங்கள் கிளினிக்கில் பணியாற்றுபவர்கள்.';

  @override
  String get staffSubtitleBranch => 'தேர்ந்தெடுத்த கிளையின் பணியாளர்கள்.';

  @override
  String get staffEmptyTitle => 'இன்னும் பணியாளர்கள் இல்லை';

  @override
  String get staffEmptyMessage =>
      'ஒரு பணியாளரைச் சேர்த்து, உள்நுழைய அழைக்கவும்.';

  @override
  String get staffAdd => 'பணியாளரைச் சேர்';

  @override
  String get staffAccessConfirmMessage =>
      'அவரது EazyClinic கணக்கு அப்படியே இருக்கும்; இந்த கிளினிக்கிற்கான அணுகல் மட்டுமே மாறும்.';

  @override
  String get staffProfileTitle => 'பணியாளர் சுயவிவரம்';

  @override
  String get staffSendInvitation => 'அழைப்பு அனுப்பு';

  @override
  String get staffActivated => 'பணியாளர் செயல்படுத்தப்பட்டார்.';

  @override
  String get staffSuspend => 'இடைநிறுத்து';

  @override
  String get staffSuspended => 'பணியாளர் இடைநிறுத்தப்பட்டார்.';

  @override
  String get staffSuspendTitle => 'அணுகலை இடைநிறுத்தவா?';

  @override
  String get staffDeactivated => 'பணியாளர் செயலிழக்கப்பட்டார்.';

  @override
  String get staffDeactivateTitle => 'இவரைச் செயலிழக்கச் செய்யவா?';

  @override
  String staffInvitationPendingUntil(String date) {
    return 'அழைப்பு $date வரை நிலுவையில் உள்ளது. \"அழைப்புகள்\" பக்கத்தில் மீண்டும் அனுப்பலாம் அல்லது ரத்து செய்யலாம்.';
  }

  @override
  String get staffInvitationExpired =>
      'அழைப்பு காலாவதியாகிவிட்டது. \"அழைப்புகள்\" பக்கத்தில் மீண்டும் அனுப்பவும்.';

  @override
  String get staffJoined => 'சேர்ந்த தேதி';

  @override
  String get staffNotActivatedYet => 'இன்னும் செயல்படுத்தப்படவில்லை';

  @override
  String get staffAccessSection => 'அணுகல்';

  @override
  String get staffEditTitle => 'பணியாளரைத் திருத்து';

  @override
  String get staffAddTitle => 'பணியாளரைச் சேர்';

  @override
  String get staffFormSubtitle =>
      'இந்த மின்னஞ்சல் முகவரிக்கான அழைப்பை ஏற்ற பிறகே அவர்களுக்கு அணுகல் கிடைக்கும்.';

  @override
  String get staffChooseBranch =>
      'குறைந்தது ஒரு கிளையை அல்லது அனைத்து கிளைகளையும் தேர்ந்தெடுக்கவும்.';

  @override
  String get staffNewPlaceholder => 'புதிய பணியாளர்';

  @override
  String get staffJoiningDateIso => 'சேரும் தேதி (YYYY-MM-DD)';

  @override
  String get staffRoleAndBranches => 'பங்கு மற்றும் கிளைகள்';

  @override
  String get staffAllBranchesAccess => 'அனைத்து கிளைகளுக்கும் அணுகல்';

  @override
  String get staffRoleChangedElsewhere =>
      'அழைக்கப்பட்ட அல்லது செயலில் உள்ளவரின் பங்கும் கிளைகளும் \"பங்குகள் & அணுகல்\" பகுதியில் மாற்றப்படும்.';

  @override
  String get staffInviteNow => 'அழைப்பை இப்போதே உருவாக்கு';

  @override
  String get staffInviteNowHelp =>
      'உங்கள் திட்டத்தில் ஒரு பணியாளர் இடத்தைப் பயன்படுத்தும்.';

  @override
  String get invitationsSubtitle =>
      'உங்கள் கிளினிக்கில் சேர உதவும் ஒருமுறை மட்டும் பயன்படுத்தக்கூடிய இணைப்புகள். மின்னஞ்சல்/SMS மூலம் அனுப்பும் வசதி அமைக்கப்படவில்லை: இணைப்புகளை நீங்களே பகிரவும்.';

  @override
  String get invitationsEmptyTitle => 'அழைப்புகள் இல்லை';

  @override
  String get invitationsEmptyMessage =>
      'பணியாளர்களையோ மருத்துவர்களையோ அழைக்கும்போது அழைப்புகள் இங்கே தோன்றும்.';

  @override
  String get invitationKindStaff => 'பணியாளர்';

  @override
  String get invitationKindDoctor => 'மருத்துவர்';

  @override
  String invitationRowMeta(String kind, String role, String date) {
    return '$kind · $role · காலாவதி $date';
  }

  @override
  String get invitationResend => 'மீண்டும் அனுப்பு';

  @override
  String get invitationRevoke => 'ரத்து செய்';

  @override
  String get invitationRevokeTitle => 'அழைப்பை ரத்து செய்யவா?';

  @override
  String get invitationRevokeMessage =>
      'இணைப்பு உடனடியாகச் செயல்படுவது நின்றுவிடும்.';

  @override
  String get invitationRevoked => 'அழைப்பு ரத்து செய்யப்பட்டது.';

  @override
  String get finFindPatient => 'நோயாளியைத் தேடு';

  @override
  String get finChangePatient => 'நோயாளியை மாற்று';

  @override
  String get finPatientSearchLabel => 'பெயர், நோயாளி எண் அல்லது தொலைபேசி';

  @override
  String get finNoPatientsFound => 'நோயாளிகள் யாரும் கிடைக்கவில்லை.';

  @override
  String get finHistory => 'வரலாறு';

  @override
  String get finApprove => 'அங்கீகரி';

  @override
  String get finReject => 'நிராகரி';

  @override
  String get finCategory => 'வகை';

  @override
  String get finPayment => 'கட்டணம்';

  @override
  String get finClinic => 'கிளினிக்';

  @override
  String get finCurrency => 'நாணயம்';

  @override
  String get finFilterByStatus => 'நிலையின்படி வடிகட்டு';

  @override
  String get finDownloadPdf => 'PDF பதிவிறக்கு';

  @override
  String get finPdfDownloaded => 'PDF பதிவிறக்கப்பட்டது';

  @override
  String get finQuantity => 'அளவு';

  @override
  String get finService => 'சேவை';

  @override
  String get finUnitPrice => 'அலகு விலை';

  @override
  String get finReference => 'குறிப்பு எண்';

  @override
  String get paymentMethodCash => 'ரொக்கம்';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'அட்டை';

  @override
  String get paymentMethodBankTransfer => 'வங்கிப் பரிமாற்றம்';

  @override
  String get paymentMethodCheque => 'காசோலை';

  @override
  String get paymentMethodOnline => 'ஆன்லைன்';

  @override
  String get invoicesSubtitle =>
      'நோயாளிகளுக்கு வழங்கப்பட்ட பில்கள். தொகைகளை சர்வர் கணக்கிடுகிறது.';

  @override
  String get invoicesSearchHint => 'விலைப்பட்டியல் எண் (INV-000001)';

  @override
  String get invoicesEmptyTitle => 'விலைப்பட்டியல்கள் இல்லை';

  @override
  String get invoicesEmptyMessage =>
      'பில்லிங்கைத் தொடங்க ஒரு விலைப்பட்டியலை உருவாக்கவும்.';

  @override
  String get invoiceNew => 'புதிய விலைப்பட்டியல்';

  @override
  String invoiceDueOn(String date) {
    return 'செலுத்த வேண்டியது $date';
  }

  @override
  String invoiceDueAmount(String amount) {
    return 'நிலுவை $amount';
  }

  @override
  String get invoiceNewSubtitle =>
      'நோயாளியைத் தேர்ந்தெடுக்கவும், பிறகு அடுத்த திரையில் சேவைகளைச் சேர்க்கவும்.';

  @override
  String get invoiceLinkedToAppointment =>
      'இந்த விலைப்பட்டியல் நீங்கள் வந்த சந்திப்புடன் இணைக்கப்படும்.';

  @override
  String get invoiceCreateDraft => 'வரைவை உருவாக்கு';

  @override
  String get invoiceUpdated => 'விலைப்பட்டியல் புதுப்பிக்கப்பட்டது.';

  @override
  String invoiceTitleNumber(String number) {
    return 'விலைப்பட்டியல் $number';
  }

  @override
  String get invoiceDraftTitle => 'வரைவு விலைப்பட்டியல்';

  @override
  String get invoicePatientAccount => 'நோயாளி கணக்கு';

  @override
  String invoiceOverdueSince(String date, String amount) {
    return '$date முதல் காலக்கெடு கடந்துவிட்டது. $amount நிலுவையில் உள்ளது.';
  }

  @override
  String get invoiceDateLabel => 'விலைப்பட்டியல் தேதி';

  @override
  String get invoiceDueDateLabel => 'செலுத்த வேண்டிய தேதி';

  @override
  String get invoiceLines => 'வரிகள்';

  @override
  String get invoiceAddService => 'சேவையைச் சேர்';

  @override
  String get invoiceCustomItem => 'தனிப்பயன் உருப்படி';

  @override
  String get invoiceNoLines =>
      'இன்னும் வரிகள் இல்லை. பட்டியலிலிருந்து ஒரு சேவையைச் சேர்க்கவும்.';

  @override
  String invoiceLineQuantity(String quantity, String price) {
    return '$quantity × $price';
  }

  @override
  String invoiceLineDiscount(String amount) {
    return 'தள்ளுபடி $amount';
  }

  @override
  String invoiceLineTax(String amount, String rule) {
    return 'வரி $amount ($rule)';
  }

  @override
  String get invoiceRemoveLine => 'வரியை அகற்று';

  @override
  String get invoiceTotals => 'மொத்தங்கள்';

  @override
  String get invoiceDiscount => 'தள்ளுபடி';

  @override
  String get invoiceSubtotal => 'உப மொத்தம்';

  @override
  String get invoiceDiscounts => 'தள்ளுபடிகள்';

  @override
  String get invoiceTax => 'வரி';

  @override
  String get invoiceGrandTotal => 'மொத்தத் தொகை';

  @override
  String get invoiceDebitNotes => 'டெபிட் குறிப்புகள்';

  @override
  String get invoiceCreditNotes => 'கிரெடிட் குறிப்புகள்';

  @override
  String get invoiceFromAdvanceCredit => 'முன்பணக் கடனிலிருந்து';

  @override
  String get invoiceAdjustments => 'சரிசெய்தல்கள்';

  @override
  String get invoiceCreditNote => 'கிரெடிட் குறிப்பு';

  @override
  String get invoiceDebitNote => 'டெபிட் குறிப்பு';

  @override
  String get invoiceFinalize => 'விலைப்பட்டியலை இறுதிசெய்';

  @override
  String get invoiceFinalizeConfirmTitle => 'விலைப்பட்டியலை இறுதிசெய்யவா?';

  @override
  String get invoiceFinalizeConfirmBody =>
      'விலைகளும் வரியும் நிலைநிறுத்தப்படும். பின்னர் மாற்றங்களுக்கு கிரெடிட் அல்லது டெபிட் குறிப்பு தேவை.';

  @override
  String get invoiceFinalizeAction => 'இறுதிசெய்';

  @override
  String get invoiceFinalized => 'விலைப்பட்டியல் இறுதிசெய்யப்பட்டது.';

  @override
  String get invoiceCreditDebitNote => 'கிரெடிட் / டெபிட் குறிப்பு';

  @override
  String get invoiceCancel => 'விலைப்பட்டியலை ரத்து செய்';

  @override
  String get invoiceCancelMessage =>
      'ரத்து செய்யப்பட்ட விலைப்பட்டியல் உங்கள் காரணத்துடன் பதிவில் இருக்கும்.';

  @override
  String get invoiceCancelled => 'விலைப்பட்டியல் ரத்து செய்யப்பட்டது.';

  @override
  String get invoiceCatalogueEmpty =>
      'சேவைப் பட்டியல் காலியாக உள்ளது. முதலில் சேவைகளைச் சேர்க்கவும் அல்லது தனிப்பயன் உருப்படியைப் பயன்படுத்தவும்.';

  @override
  String get invoiceAddServiceNote =>
      'தற்போதைய பட்டியல் விலையையும் வரியையும் சர்வர் பயன்படுத்தும்.';

  @override
  String get invoiceCustomItemNote =>
      'பட்டியலில் இல்லாத ஒருமுறைக் கட்டணத்திற்கு.';

  @override
  String get invoiceDiscountTitle => 'விலைப்பட்டியல் தள்ளுபடி';

  @override
  String get invoiceDiscountNote =>
      'உங்கள் பங்குக்கு கிளினிக் நிர்ணயித்த தள்ளுபடி வரம்பு உள்ளது. தள்ளுபடியை நீக்க மதிப்பை காலியாக விடவும்.';

  @override
  String get invoiceDiscountValue =>
      'மதிப்பு (சதவீதம், அல்லது நிலையானதற்கு ரூபாய்)';

  @override
  String get invoiceDiscountApplied => 'தள்ளுபடி பயன்படுத்தப்பட்டது.';

  @override
  String get discountTypePercent => 'சதவீதம்';

  @override
  String get discountTypeFixed => 'நிலையான தொகை';

  @override
  String get invoiceAdjustTitle => 'கிரெடிட் அல்லது டெபிட் குறிப்பு';

  @override
  String get invoiceAdjustNote =>
      'கிரெடிட் குறிப்பு நிலுவைத் தொகையைக் குறைக்கும் (பூஜ்ஜியத்திற்குக் கீழ் அல்ல). ஏற்கனவே செலுத்திய பணம் பணத்திருப்பம் மூலம் திருப்பித் தரப்படும்.';

  @override
  String get noteTypeCredit => 'கிரெடிட்';

  @override
  String get noteTypeDebit => 'டெபிட்';

  @override
  String get invoiceNoteRecorded => 'குறிப்பு பதிவுசெய்யப்பட்டது.';

  @override
  String get invoiceField => 'விலைப்பட்டியல்';

  @override
  String get paymentCollect => 'கட்டணத்தைப் பெறு';

  @override
  String paymentCollectNote(String amount) {
    return 'நீங்கள் உண்மையில் பெற்ற பணத்தை மட்டும் பதிவுசெய்யவும். $amount நிலுவையில் உள்ளது.';
  }

  @override
  String get paymentRecord => 'கட்டணத்தைப் பதிவுசெய்';

  @override
  String get paymentAmountReceived => 'பெற்ற தொகை';

  @override
  String get paymentMethod => 'முறை';

  @override
  String get paymentReferenceHint =>
      'பரிவர்த்தனை குறிப்பு எண் (UPI / அட்டை / வங்கி / காசோலை)';

  @override
  String get paymentReference => 'பரிவர்த்தனை குறிப்பு எண்';

  @override
  String get paymentRecorded => 'கட்டணம் பதிவுசெய்யப்பட்டது.';

  @override
  String get paymentRecordAdvance => 'முன்பணத்தைப் பதிவுசெய்';

  @override
  String get paymentAdvanceNote =>
      'இந்தத் தொகை இந்த நோயாளிக்கான கடனாக வைக்கப்பட்டு, பின்னர் விலைப்பட்டியல்களுக்குப் பயன்படுத்தலாம்.';

  @override
  String get paymentAdvanceRecorded => 'முன்பணம் பதிவுசெய்யப்பட்டது.';

  @override
  String get paymentsSubtitle => 'கிளினிக்கில் பெறப்பட்ட பணம்.';

  @override
  String get paymentsSearchHint => 'கீழே உள்ள வடிகட்டியால் தேடவும்';

  @override
  String get paymentsEmptyTitle => 'இன்னும் கட்டணங்கள் இல்லை';

  @override
  String get paymentsEmptyMessage =>
      'விலைப்பட்டியலுக்கு எதிராக அல்லது முன்பணமாகப் பெறப்பட்டதும் கட்டணங்கள் இங்கே தோன்றும்.';

  @override
  String paymentTitle(String number) {
    return 'கட்டணம் $number';
  }

  @override
  String get paymentViewReceipt => 'ரசீதைப் பார்';

  @override
  String get paymentReceived => 'பெறப்பட்டது';

  @override
  String get paymentReceivedBy => 'பெற்றவர்';

  @override
  String get paymentAppliedToInvoices =>
      'விலைப்பட்டியல்களுக்குப் பயன்படுத்தப்பட்டது';

  @override
  String get paymentAdvanceCredit => 'முன்பணம் (கடன்)';

  @override
  String get paymentAppliedTo => 'பயன்படுத்தப்பட்டது';

  @override
  String get paymentKeptAsAdvance => 'முழுவதும் முன்பணக் கடனாக வைக்கப்பட்டது.';

  @override
  String get refundRequest => 'பணத்திருப்பம் கோரு';

  @override
  String get refundRequestNote =>
      'பணத்திருப்பத்திற்கு அனுமதி தேவை, பணம் உண்மையில் திருப்பிச் செலுத்தப்பட்டால் மட்டுமே பதிவாகும்.';

  @override
  String get refundInvoiceAgainst => 'பணத்திருப்பத்திற்கான விலைப்பட்டியல்';

  @override
  String get refundAmount => 'திருப்பித் தர வேண்டிய தொகை';

  @override
  String get refundRequested => 'பணத்திருப்பம் கோரப்பட்டது.';

  @override
  String receiptTitle(String number) {
    return 'ரசீது $number';
  }

  @override
  String get receiptSubtitle =>
      'இந்த ரசீதின் நகலை எப்போது வேண்டுமானாலும் மீண்டும் திறக்கலாம்.';

  @override
  String get receiptNumber => 'ரசீது எண்';

  @override
  String receiptBalanceAfter(String amount) {
    return 'இந்தக் கட்டணத்திற்குப் பின் நிலுவை: $amount';
  }

  @override
  String get receiptAdvanceKept => 'கடனாக வைக்கப்பட்ட முன்பணம்';

  @override
  String receiptPatientOutstanding(String amount) {
    return 'இந்த நோயாளிக்கு தற்போதைய மொத்த நிலுவை: $amount';
  }

  @override
  String get patientAccountSubtitle =>
      'விலைப்பட்டியல்கள், நிலுவைத் தொகை மற்றும் முன்பணக் கடன்.';

  @override
  String get patientNothingOwed => 'நிலுவை எதுவும் இல்லை.';

  @override
  String get patientAdvanceCredit => 'முன்பணக் கடன்';

  @override
  String get patientAvailableCredit => 'கிடைக்கும் கடன்';

  @override
  String get patientApplyCreditToInvoice =>
      'கடனை ஒரு விலைப்பட்டியலுக்குப் பயன்படுத்து';

  @override
  String get patientNoCreditHistory => 'கடன் வரலாறு இல்லை.';

  @override
  String patientLedgerBalance(String amount) {
    return 'இருப்பு $amount';
  }

  @override
  String get creditAdvanceIn => 'முன்பணம் வரவு';

  @override
  String get creditApplied => 'பயன்படுத்தப்பட்டது';

  @override
  String get creditRefundOut => 'பணத்திருப்பம் செலுத்தப்பட்டது';

  @override
  String get patientNoOutstandingInvoice =>
      'எந்த விலைப்பட்டியலிலும் நிலுவைத் தொகை இல்லை.';

  @override
  String patientInvoiceDueChoice(String number, String amount) {
    return '$number — $amount நிலுவை';
  }

  @override
  String get patientApplyCredit => 'கடனைப் பயன்படுத்து';

  @override
  String get patientApplyCreditNote =>
      'பழைய கடன் முதலில் பயன்படுத்தப்படும்; மீதமுள்ள தொகைக்கு மட்டுமே சர்வர் அனுமதிக்கும்.';

  @override
  String get patientCreditApplied => 'கடன் பயன்படுத்தப்பட்டது.';

  @override
  String get tenantsTitle => 'கிளினிக் கணக்குகள்';

  @override
  String tenantsSubtitle(String brand) {
    return '$brand-இல் அங்கீகரிக்கப்பட்ட கிளினிக்குகள்.';
  }

  @override
  String get tenantsSearchHint => 'கிளினிக் பெயரைத் தேடு';

  @override
  String get tenantsEmptyTitle => 'கிளினிக் கணக்குகள் எதுவும் இல்லை';

  @override
  String get tenantsEmptyMessage =>
      'கிளினிக் விண்ணப்பம் அங்கீகரிக்கப்படும்போது கிளினிக் கணக்குகள் உருவாகின்றன.';

  @override
  String tenantHeaderSubtitle(String id, String slug) {
    return 'கிளினிக் கணக்கு $id · /$slug';
  }

  @override
  String get tenantRetryProvisioning => 'அமைப்பை மீண்டும் முயற்சி செய்';

  @override
  String get tenantProvisioningRetried =>
      'அமைப்பு மீண்டும் முயற்சிக்கப்பட்டது.';

  @override
  String get tenantSuspend => 'இடைநிறுத்து';

  @override
  String get tenantSuspendTitle => 'கிளினிக்கை இடைநிறுத்து';

  @override
  String get tenantSuspendMessage =>
      'கிளினிக் உடனடியாக அணுகலை இழக்கும். அதன் தரவு பாதுகாக்கப்படும்.';

  @override
  String get tenantSuspended => 'கிளினிக் இடைநிறுத்தப்பட்டது.';

  @override
  String get tenantReactivate => 'மீண்டும் செயல்படுத்து';

  @override
  String get tenantReactivateTitle => 'கிளினிக்கை மீண்டும் செயல்படுத்து';

  @override
  String get tenantReactivateMessage =>
      'செல்லுபடியான சந்தா தேவை. சர்வர் சரிபார்ப்புகள் வெற்றி பெற்றால் மட்டுமே அணுகல் மீட்டமைக்கப்படும்.';

  @override
  String get tenantReactivated => 'கிளினிக் மீண்டும் செயல்படுத்தப்பட்டது.';

  @override
  String get tenantClose => 'கிளினிக்கை மூடு';

  @override
  String get tenantCloseMessage =>
      'மூடுவது இறுதியானது: சந்தா ரத்து செய்யப்படும், கிளினிக்கை மீண்டும் திறக்க முடியாது. மருத்துவ அல்லது நிதித் தரவு எதுவும் நீக்கப்படாது.';

  @override
  String get tenantClosePermanently => 'கிளினிக்கை நிரந்தரமாக மூடு';

  @override
  String get tenantClosed => 'கிளினிக் மூடப்பட்டது.';

  @override
  String tenantProvisioningFailed(String error) {
    return 'அமைப்பு தோல்வியடைந்தது ($error). கிளினிக் இன்னும் செயலில் இல்லை. காரணம் சரிசெய்யப்பட்டதும் மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String tenantLastStatusReason(String reason) {
    return 'கடைசி நிலைக் காரணம்: $reason';
  }

  @override
  String get tenantOverview => 'மேலோட்டம்';

  @override
  String get fieldTenantId => 'கிளினிக் கணக்கு ID';

  @override
  String get fieldSlug => 'குறுமுகவரி';

  @override
  String get fieldCreated => 'உருவாக்கப்பட்டது';

  @override
  String get fieldApproved => 'அங்கீகரிக்கப்பட்டது';

  @override
  String get fieldApprovedBy => 'அங்கீகரித்தவர்';

  @override
  String get fieldOwnerAccountId => 'உரிமையாளர் கணக்கு ID';

  @override
  String get tenantApplicationSection => 'விண்ணப்பம்';

  @override
  String tenantApplicationLink(String id, String status) {
    return '$id ($status)';
  }

  @override
  String get tenantSubscriptionSection => 'சந்தா';

  @override
  String get tenantAssignSubscription => 'சந்தாவை ஒதுக்கு';

  @override
  String get tenantNoSubscription => 'சந்தா இல்லை.';

  @override
  String get fieldPlan => 'திட்டம்';

  @override
  String planNameVersion(String name, String version) {
    return '$name (v$version)';
  }

  @override
  String get fieldPrice => 'விலை';

  @override
  String pricePerInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price / மாதம்',
      'yearly': '$price / ஆண்டு',
      'other': '$price / $interval',
    });
    return '$_temp0';
  }

  @override
  String get fieldEnds => 'முடிவடையும் தேதி';

  @override
  String get tenantOpenSubscription => 'சந்தாவைத் திற';

  @override
  String get tenantProvisioningSection => 'அமைப்பு';

  @override
  String get fieldJobStatus => 'பணி நிலை';

  @override
  String get fieldAttempts => 'முயற்சிகள்';

  @override
  String get fieldLastError => 'கடைசிப் பிழை';

  @override
  String get tenantAuditHistory => 'தணிக்கை வரலாறு';

  @override
  String get tenantNoEntries => 'பதிவுகள் இல்லை.';

  @override
  String get tenantSubscriptionAssigned => 'சந்தா ஒதுக்கப்பட்டது.';

  @override
  String get tenantStartAsTrial => 'சோதனைக் காலமாகத் தொடங்கு';

  @override
  String get actionAssign => 'ஒதுக்கு';

  @override
  String get auditTitle => 'தணிக்கைப் பதிவு';

  @override
  String get auditSubtitle =>
      'யார், என்ன, எப்போது, ஏன் செய்தார்கள் என்பதற்கான சேர்க்க மட்டுமே கூடிய பதிவு. பதிவுகளைத் திருத்தவோ நீக்கவோ முடியாது.';

  @override
  String get auditNounMany => 'பதிவுகள்';

  @override
  String get auditNounOne => 'பதிவு';

  @override
  String get fieldCategory => 'வகை';

  @override
  String get auditAllCategories => 'அனைத்து வகைகளும்';

  @override
  String get fieldAction => 'செயல்';

  @override
  String get auditActionHint => 'எ.கா. tenant.suspended';

  @override
  String get fieldActorUid => 'செயல்பட்டவர் UID';

  @override
  String get auditEmptyTitle => 'தணிக்கைப் பதிவுகள் இல்லை';

  @override
  String get auditEmptyMessage =>
      'தளச் செயல்கள் நிகழும்போது இங்கு பட்டியலிடப்படும்.';

  @override
  String get fieldWhen => 'எப்போது';

  @override
  String get fieldTarget => 'இலக்கு';

  @override
  String get fieldClinic => 'கிளினிக்';

  @override
  String get auditPlatform => 'தளம்';

  @override
  String get fieldActor => 'செயல்பட்டவர்';

  @override
  String get auditActorSystem => 'அமைப்பு';

  @override
  String get auditNothingRecorded => 'எதுவும் பதிவாகவில்லை.';

  @override
  String get auditEntry => 'பதிவு';

  @override
  String get fieldOutcome => 'முடிவு';

  @override
  String get fieldTargetId => 'இலக்கு ID';

  @override
  String get auditPlatformLevel => 'தள அளவில்';

  @override
  String get fieldActorRole => 'செயல்பட்டவர் பங்கு';

  @override
  String get fieldRequestId => 'கோரிக்கை ID';

  @override
  String get fieldEntryId => 'பதிவு ID';

  @override
  String get auditBefore => 'முன்பு';

  @override
  String get auditAfter => 'பின்பு';

  @override
  String get auditCatAppointmentType => 'சந்திப்பு வகை';

  @override
  String get auditCatBranch => 'கிளை';

  @override
  String get auditCatClinic => 'கிளினிக்';

  @override
  String get auditCatClinicApplication => 'கிளினிக் விண்ணப்பம்';

  @override
  String get auditCatComplianceCredential => 'இணக்கச் சான்று';

  @override
  String get auditCatComplianceEvidence => 'இணக்க ஆதாரம்';

  @override
  String get auditCatComplianceItem => 'இணக்க உருப்படி';

  @override
  String get auditCatComplianceProfile => 'இணக்கச் சுயவிவரம்';

  @override
  String get auditCatCountry => 'நாடு';

  @override
  String get auditCatDoctor => 'மருத்துவர்';

  @override
  String get auditCatDoctorAvailability => 'மருத்துவர் கிடைக்கும் நேரம்';

  @override
  String get auditCatInvitation => 'அழைப்பு';

  @override
  String get auditCatMember => 'உறுப்பினர்';

  @override
  String get auditCatPaymentEligibility => 'கட்டணத் தகுதி';

  @override
  String get auditCatPlatformUser => 'தளப் பயனர்';

  @override
  String get auditCatRole => 'பங்கு';

  @override
  String get auditCatScheduleException => 'அட்டவணை விதிவிலக்கு';

  @override
  String get auditCatStaff => 'பணியாளர்';

  @override
  String get auditCatSubscription => 'சந்தா';

  @override
  String get auditCatSubscriptionPlan => 'சந்தா திட்டம்';

  @override
  String get auditCatTaxPolicy => 'வரிக் கொள்கை';

  @override
  String get auditCatTenant => 'கிளினிக் கணக்கு';

  @override
  String minutesShort(Object minutes) {
    return '$minutes நிமி';
  }

  @override
  String validationWholeNumberRange(int min, int max) {
    return '$min முதல் $max வரை ஒரு முழு எண்ணை உள்ளிடவும்.';
  }

  @override
  String apptTypeAudienceSpecialitiesOnly(String specialities) {
    return '$specialities மட்டும்';
  }

  @override
  String apptTypeAudienceDoctorsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மருத்துவர்கள் மட்டும்',
      one: '1 மருத்துவர் மட்டும்',
    );
    return '$_temp0';
  }

  @override
  String get apptTypeChooseSpeciality =>
      'குறைந்தது ஒரு சிறப்புப் பிரிவைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get apptTypeChooseDoctor =>
      'குறைந்தது ஒரு மருத்துவரைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get apptTypeNewTitle => 'புதிய சந்திப்பு வகை';

  @override
  String get apptTypeEditTitle => 'சந்திப்பு வகையைத் திருத்து';

  @override
  String get apptTypeDurationLabel => 'கால அளவு (நிமிடங்கள்)';

  @override
  String get apptTypeBufferLabel => 'பின் இடைவெளி (நிமிடங்கள்)';

  @override
  String get apptTypeFeeLabel => 'இயல்புநிலைக் கட்டணம் (பைசா, விருப்பத்தேர்வு)';

  @override
  String get apptTypeAvailableFor => 'யாருக்குக் கிடைக்கும்';

  @override
  String get apptTypeAudienceTheseSpecialities => 'இந்தச் சிறப்புப் பிரிவுகள்';

  @override
  String get apptTypeAudienceTheseDoctors => 'இந்த மருத்துவர்கள்';

  @override
  String get apptTypeNoSpecialities =>
      'எந்த மருத்துவருக்கும் இன்னும் சிறப்புப் பிரிவு இல்லை.';

  @override
  String get apptTypeAudienceNote =>
      'முன்பதிவு செய்யும்போது மற்ற மருத்துவர்களுக்கு இந்த வகை தெரியாது. ஏற்கெனவே உள்ள முன்பதிவுகள் மாறாது.';

  @override
  String get apptTypesSubtitle =>
      'கால அளவும் இடைவெளியும் கொண்ட வருகை வகைகள். நேர இடைவெளிகள் இவற்றிலிருந்து உருவாகின்றன.';

  @override
  String get apptTypesEmptyTitle => 'இன்னும் சந்திப்பு வகைகள் இல்லை';

  @override
  String get apptTypesEmptyMessage =>
      'முன்பதிவுக்கு முன் \"பொது ஆலோசனை\" போன்ற ஒரு வகையைச் சேர்க்கவும்.';

  @override
  String get apptTypesNew => 'புதிய வகை';

  @override
  String get apptTypeCreated => 'சந்திப்பு வகை உருவாக்கப்பட்டது.';

  @override
  String get apptTypeUpdated => 'சந்திப்பு வகை புதுப்பிக்கப்பட்டது.';

  @override
  String get apptTypeActivated => 'சந்திப்பு வகை செயல்படுத்தப்பட்டது.';

  @override
  String get apptTypeDeactivated => 'சந்திப்பு வகை செயலிழக்கப்பட்டது.';

  @override
  String apptTypeDurationWithBuffer(Object minutes, Object buffer) {
    return '$minutes நிமி + $buffer நிமி இடைவெளி';
  }

  @override
  String get schedTitle => 'மருத்துவர் கிடைக்கும் நேரம்';

  @override
  String get schedSubtitle =>
      'கிளை வாரியான வார நேரங்கள், விடுப்பு, விடுமுறைகள் மற்றும் சிறப்பு நாட்கள்.';

  @override
  String get schedSaved => 'அட்டவணை சேமிக்கப்பட்டது.';

  @override
  String get schedSavedShort => 'சேமிக்கப்பட்டது.';

  @override
  String get schedChooseBranchFirst =>
      'முதலில் ஒரு கிளையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get schedChooseBranch => 'ஒரு கிளையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get schedBranchHolidayTitle => 'கிளை விடுமுறை அல்லது மூடல்';

  @override
  String get schedDoctorLeaveTitle =>
      'மருத்துவர் விடுப்பு அல்லது சிறப்பு நேரம்';

  @override
  String get schedExceptionNote =>
      'இந்தக் காலத்தில் உள்ள சந்திப்புகள் ரத்து செய்யப்படாது: நீங்களே மறுதிட்டமிட அல்லது ரத்து செய்ய அவை பட்டியலிடப்படும்.';

  @override
  String get schedFirstDay => 'முதல் நாள்';

  @override
  String get schedLastDayOptional => 'கடைசி நாள் (விருப்பத்தேர்வு)';

  @override
  String get schedOnlyFrom =>
      'இந்த நேரத்திலிருந்து மட்டும் (HH:MM, விருப்பத்தேர்வு)';

  @override
  String get schedOnlyUntil =>
      'இந்த நேரம் வரை மட்டும் (HH:MM, விருப்பத்தேர்வு)';

  @override
  String get schedSpecialDayHours =>
      'சிறப்பு நாளுக்கான பணி நேரம் (09:00-13:00)';

  @override
  String schedAffectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சந்திப்புகளுக்குக் கவனம் தேவை',
      one: '1 சந்திப்புக்குக் கவனம் தேவை',
    );
    return '$_temp0';
  }

  @override
  String get schedAffectedMessage =>
      'அவை இன்னும் முன்பதிவில் உள்ளன. ஒவ்வொன்றையும் திறந்து மறுதிட்டமிடவும் அல்லது ரத்து செய்யவும்.';

  @override
  String get schedLoadingDoctors => 'மருத்துவர்கள் ஏற்றப்படுகின்றனர்…';

  @override
  String get schedDoctorsLoadFailed => 'மருத்துவர்களை ஏற்ற முடியவில்லை.';

  @override
  String get schedNoDoctorsYet => 'இன்னும் மருத்துவர்கள் இல்லை.';

  @override
  String get schedNoDoctorsAtBranch =>
      'இந்தக் கிளையில் இன்னும் மருத்துவர்கள் இல்லை.';

  @override
  String get schedChooseDoctorTitle => 'ஒரு மருத்துவரைத் தேர்ந்தெடுக்கவும்';

  @override
  String get schedChooseDoctorMessage =>
      'அட்டவணையைப் பார்க்க அல்லது திருத்த ஒரு கிளையையும் மருத்துவரையும் தேர்ந்தெடுக்கவும்.';

  @override
  String get schedWeeklyTitle => 'வார அட்டவணைகள்';

  @override
  String get schedNew => 'புதிய அட்டவணை';

  @override
  String get schedNone =>
      'இன்னும் அட்டவணை இல்லை: இந்த மருத்துவரிடம் முன்பதிவு செய்ய முடியாது.';

  @override
  String schedFrom(String branch, String from) {
    return '$branch · $from முதல்';
  }

  @override
  String schedFromTo(String branch, String from, String to) {
    return '$branch · $from முதல் $to வரை';
  }

  @override
  String schedDayHours(String day, String hours) {
    return '$day: $hours';
  }

  @override
  String get schedClosed => 'மூடப்பட்டுள்ளது';

  @override
  String schedSessionsWithBreaks(String sessions, String breaks) {
    return '$sessions (இடைவேளை $breaks)';
  }

  @override
  String schedDefaults(
    Object duration,
    Object buffer,
    Object perSlot,
    String timezone,
  ) {
    return 'இயல்புநிலை $duration நிமி, இடைவெளி $buffer நிமி, ஒரு நேர இடைவெளிக்கு $perSlot · $timezone';
  }

  @override
  String get schedEndTitle => 'இந்த அட்டவணையை முடிக்கவா?';

  @override
  String get schedEndMessage =>
      'இந்தத் தேதிகளுக்கு இனி மருத்துவரிடம் முன்பதிவு செய்ய முடியாது. அட்டவணை வரலாறாகச் சேமிக்கப்படும்.';

  @override
  String get schedEndAction => 'அட்டவணையை முடி';

  @override
  String get schedEnded => 'அட்டவணை முடிக்கப்பட்டது.';

  @override
  String get schedLeaveTitle => 'விடுப்பு மற்றும் சிறப்பு நாட்கள்';

  @override
  String get schedAddLeave => 'விடுப்பைச் சேர்';

  @override
  String get schedHolidaysTitle => 'கிளை விடுமுறைகள் மற்றும் மூடல்கள்';

  @override
  String get schedAddHoliday => 'விடுமுறையைச் சேர்';

  @override
  String get schedNothingUpcoming => 'வரவிருப்பது எதுவும் இல்லை.';

  @override
  String schedExceptionDay(String type, String date) {
    return '$type: $date';
  }

  @override
  String schedExceptionDays(String type, String start, String end) {
    return '$type: $start முதல் $end வரை';
  }

  @override
  String schedExceptionHours(String text, String hours) {
    return '$text ($hours)';
  }

  @override
  String get schedDeclaredByDoctor => 'மருத்துவரால் அறிவிக்கப்பட்டது';

  @override
  String get schedCancelEntryTitle => 'இந்தப் பதிவை ரத்து செய்யவா?';

  @override
  String get schedCancelEntryMessage =>
      'இந்தத் தேதிகளுக்கு மருத்துவரிடம் மீண்டும் முன்பதிவு செய்யலாம்.';

  @override
  String get schedCancelEntryAction => 'பதிவை ரத்து செய்';

  @override
  String get schedEntryCancelled => 'பதிவு ரத்து செய்யப்பட்டது.';

  @override
  String get schedRangesInvalid =>
      '09:00-13:00, 17:00-20:00 என்ற வடிவில் எழுதவும்';

  @override
  String get schedNewWeekly => 'புதிய வார அட்டவணை';

  @override
  String get schedEditWeekly => 'வார அட்டவணையைத் திருத்து';

  @override
  String get schedWeeklyHelp =>
      'ஒவ்வொரு நாளையும் நேர வரம்புகளாக எழுதவும், எ.கா. 09:00-13:00, 17:00-20:00. மருத்துவர் பணிபுரியாத நாளைக் காலியாக விடவும். நேரங்கள் கிளையின் நேர மண்டலத்தில் உள்ளன.';

  @override
  String get schedSessions => 'அமர்வுகள்';

  @override
  String get schedBreaks => 'இடைவேளைகள்';

  @override
  String get schedSlotMin => 'நேர இடைவெளி (நிமி)';

  @override
  String get schedBufferMin => 'இடைவெளி (நிமி)';

  @override
  String get schedPerSlot => 'ஒரு நேர இடைவெளிக்கு';

  @override
  String get schedEffectiveFrom => 'நடைமுறைக்கு வரும் நாள் (YYYY-MM-DD)';

  @override
  String get schedUntilOptional => 'வரை (விருப்பத்தேர்வு)';

  @override
  String get schedSaveSchedule => 'அட்டவணையைச் சேமி';

  @override
  String get schedExceptionClinicHoliday => 'கிளினிக் விடுமுறை';

  @override
  String get schedExceptionBranchClosure => 'கிளை மூடல்';

  @override
  String get schedExceptionEmergency => 'அவசரகால கிடைக்காமை';

  @override
  String get schedExceptionDoctorLeave => 'மருத்துவர் விடுப்பு';

  @override
  String get schedExceptionPersonalLeave => 'தனிப்பட்ட விடுப்பு';

  @override
  String get schedExceptionSickLeave => 'மருத்துவ விடுப்பு';

  @override
  String get schedExceptionSpecialDay => 'சிறப்புப் பணி நாள்';

  @override
  String get queueDoctorSubtitle =>
      'ஒரு மருத்துவரின் இன்றைய நோயாளிகள்: அழை, தவிர், முடி.';

  @override
  String get queueLive => 'நேரலை';

  @override
  String get queueLiveTooltip =>
      'இந்தப் பக்கம் சில விநாடிகளுக்கு ஒருமுறை தானாகப் புதுப்பிக்கப்படும்.';

  @override
  String get queueRefreshNow => 'இப்போது புதுப்பி';

  @override
  String get queueChooseDoctorMessage =>
      'நீங்கள் நடத்த விரும்பும் வரிசையின் கிளையையும் மருத்துவரையும் தேர்ந்தெடுக்கவும்.';

  @override
  String get queueNoShow => 'வரவில்லை';

  @override
  String get queueNowServing => 'இப்போது கவனிக்கப்படுபவர்';

  @override
  String get queueNext => 'அடுத்தவர்';

  @override
  String get queueCallNext => 'அடுத்தவரை அழை';

  @override
  String get queueNextCalled => 'அடுத்த நோயாளி அழைக்கப்பட்டார்.';

  @override
  String queueUpdatedAt(String time) {
    return '$time இல் புதுப்பிக்கப்பட்டது';
  }

  @override
  String get queueEmptyTitle => 'இன்னும் யாரும் வருகை பதிவு செய்யவில்லை';

  @override
  String get queueEmptyMessage =>
      'வருகை பதிவுக்குப் பிறகு அல்லது நேரடி வருகையாக நோயாளிகள் இங்கே தோன்றுவர்.';

  @override
  String queuePosition(Object position) {
    return 'இடம் $position';
  }

  @override
  String get queuePriority => 'முன்னுரிமை';

  @override
  String get queueReasonRecorded => 'இது வரிசை வரலாற்றில் பதிவு செய்யப்படும்.';

  @override
  String get queueActionCall => 'அழை';

  @override
  String get queueActionSkip => 'தவிர்';

  @override
  String get queueActionRecall => 'மீண்டும் அழை';

  @override
  String get queueActionStart => 'தொடங்கு';

  @override
  String get queueActionRestore => 'மீட்டமை';

  @override
  String get queueActionComplete => 'முடி';

  @override
  String get queuePatientCalled => 'நோயாளி அழைக்கப்பட்டார்.';

  @override
  String get queuePatientSkipped => 'நோயாளி தவிர்க்கப்பட்டார்.';

  @override
  String get queuePrioritySet => 'முன்னுரிமை அமைக்கப்பட்டது.';

  @override
  String get queuePatientRecalled => 'நோயாளி மீண்டும் அழைக்கப்பட்டார்.';

  @override
  String get queueConsultationStarted => 'ஆலோசனை தொடங்கியது.';

  @override
  String get queuePatientRestored =>
      'நோயாளி மீண்டும் வரிசையில் சேர்க்கப்பட்டார்.';

  @override
  String get queueConsultationCompleted => 'ஆலோசனை முடிந்தது.';

  @override
  String get queueRemoved => 'வரிசையிலிருந்து அகற்றப்பட்டது.';

  @override
  String get queueGivePriorityTitle => 'முன்னுரிமை வழங்கவா?';

  @override
  String get queueGivePriorityMessage =>
      'அவசர நிலைகளுக்கு மட்டும். காரணம் பதிவு செய்யப்படும்.';

  @override
  String get queueGivePriority => 'முன்னுரிமை வழங்கு';

  @override
  String get queueRemoveTitle => 'வரிசையிலிருந்து அகற்றவா?';

  @override
  String get queueOpenQueue => 'வரிசையைத் திற';

  @override
  String get boardSubtitle =>
      'கிளையிலுள்ள ஒவ்வொரு மருத்துவரின் இன்றைய சந்திப்புகள், நடக்கும்போதே.';

  @override
  String get boardLiveTooltip =>
      'இந்தப் பலகை சில விநாடிகளுக்கு ஒருமுறை தானாகப் புதுப்பிக்கப்படும்.';

  @override
  String get boardChooseBranchTitle => 'ஒரு கிளையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get boardChooseBranchMessage =>
      'இன்றைய மருத்துவர்களையும் அவர்களின் நோயாளிகளையும் பார்க்க இங்கே அல்லது மேல் பட்டையில் ஒரு கிளையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String boardTodayDate(String date) {
    return 'இன்று, $date';
  }

  @override
  String get boardYetToArrive => 'இன்னும் வரவில்லை';

  @override
  String boardTotalSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String get boardTruncated =>
      'இந்தக் கிளையில் இன்று பலகையில் காட்டப்படுவதை விட அதிக சந்திப்புகள் உள்ளன. முழுப் பட்டியலுக்கு சந்திப்புகள் பக்கத்தைப் பயன்படுத்தவும்.';

  @override
  String get boardNoDoctorsTitle => 'இந்தக் கிளையில் மருத்துவர்கள் இல்லை';

  @override
  String get boardNoDoctorsMessage =>
      'அவர்களின் சந்திப்புகளை இங்கே பார்க்க கிளைக்கு மருத்துவர்களை ஒதுக்கவும்.';

  @override
  String boardDoctorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count மருத்துவர்கள் · ஒவ்வொருவரையும் பார்க்கப் பக்கவாட்டில் உருட்டவும்',
      one: '1 மருத்துவர்',
    );
    return '$_temp0';
  }

  @override
  String get boardPreviousDoctors => 'முந்தைய மருத்துவர்கள்';

  @override
  String get boardMoreDoctors => 'மேலும் மருத்துவர்கள்';

  @override
  String boardDoctorSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்று $count சந்திப்புகள்',
      one: 'இன்று 1 சந்திப்பு',
    );
    return '$name, $_temp0';
  }

  @override
  String apptBookedCount(int count) {
    return '$count முன்பதிவு';
  }

  @override
  String boardWaitingCount(int count) {
    return '$count காத்திருப்பு';
  }

  @override
  String boardDoneCount(int count) {
    return '$count முடிந்தது';
  }

  @override
  String get boardNoAppointmentsToday => 'இன்று சந்திப்புகள் இல்லை.';

  @override
  String boardWaitingPosition(Object position) {
    return 'காத்திருக்கிறார் · #$position';
  }

  @override
  String get boardLeftQueue => 'வரிசையிலிருந்து விலகினார்';

  @override
  String get apptSubtitle =>
      'முன்பதிவுகளின் நாட்காட்டியும் பட்டியலும். நேர இடைவெளிகளும் மோதல்களும் சர்வரிலிருந்து வருகின்றன.';

  @override
  String get apptWalkIn => 'நேரடி வருகை';

  @override
  String get apptViewDay => 'நாள்';

  @override
  String get apptViewWeek => 'வாரம்';

  @override
  String get apptViewMonth => 'மாதம்';

  @override
  String get apptViewList => 'பட்டியல்';

  @override
  String apptRangeLabel(String from, String to) {
    return '$from → $to';
  }

  @override
  String get apptSearchLabel => 'தேடு: நோயாளி, MRN, குறிப்பு எண்';

  @override
  String get apptAttentionNote =>
      'விடுப்பு அல்லது விடுமுறையுடன் மோதும் வரவிருக்கும் முன்பதிவுகள் காட்டப்படுகின்றன. ஒவ்வொன்றையும் மறுதிட்டமிடவும் அல்லது ரத்து செய்யவும்.';

  @override
  String apptRangeTruncated(int count) {
    return 'முதல் $count முன்பதிவுகள் காட்டப்படுகின்றன. மீதமுள்ளவற்றைப் பார்க்க வரம்பைக் குறைக்கவும் அல்லது மருத்துவர் வாரியாக வடிகட்டவும்.';
  }

  @override
  String get apptNoAvailabilityInfo => 'கிடைக்கும் நேரத் தகவல் இல்லை.';

  @override
  String get apptNotAvailable => 'கிடைக்கவில்லை';

  @override
  String get apptNotAvailableDot => 'கிடைக்கவில்லை.';

  @override
  String apptWorking(String ranges) {
    return 'பணி நேரம்: $ranges';
  }

  @override
  String apptBreaksLine(String ranges) {
    return 'இடைவேளைகள்: $ranges';
  }

  @override
  String apptBlockedLine(String ranges) {
    return 'தடுக்கப்பட்டது: $ranges';
  }

  @override
  String get apptNoOpenSlots => 'காலியான நேர இடைவெளிகள் இல்லை.';

  @override
  String get apptNoAppointmentsTitle => 'சந்திப்புகள் இல்லை';

  @override
  String get apptNoAppointmentsMessage =>
      'இந்தக் காலத்துக்கும் வடிகட்டிகளுக்கும் எந்த முன்பதிவும் இல்லை.';

  @override
  String apptToken(String token) {
    return 'டோக்கன் $token';
  }

  @override
  String get apptNeedsAttentionTooltip =>
      'கவனம் தேவை: மருத்துவர் கிடைக்கவில்லை';

  @override
  String get apptOverlapTooltip =>
      'இந்த மருத்துவரின் மற்றொரு சந்திப்புடன் மோதுகிறது';

  @override
  String apptWeekRowStatus(String line, String status) {
    return '$line ($status)';
  }

  @override
  String apptPickerSelected(String name, String mrn) {
    return 'நோயாளி: $name · $mrn';
  }

  @override
  String get apptFindPatient => 'நோயாளியைத் தேடு (பெயர், MRN, தொலைபேசி)';

  @override
  String get apptChangePatient => 'நோயாளியை மாற்று';

  @override
  String get apptSearching => 'தேடப்படுகிறது…';

  @override
  String get apptSearchFailed => 'தேடல் தோல்வியடைந்தது.';

  @override
  String get apptNoPatientFound => 'நோயாளி யாரும் கிடைக்கவில்லை.';

  @override
  String get apptRegisterNewPatient => 'புதிய நோயாளியைப் பதிவு செய்';

  @override
  String get apptNoFreeTimesToday =>
      'இன்று காலியான நேரம் எதுவும் இல்லை, எனவே நாளை காட்டப்படுகிறது. வேறு நாளைத் தேர்ந்தெடுக்கத் தேதியை மாற்றவும்.';

  @override
  String get apptWalkInAdded => 'நேரடி வருகை சேர்க்கப்பட்டது';

  @override
  String get apptTokenLabel => 'டோக்கன்';

  @override
  String apptSeenAround(String time, String doctor) {
    return 'சுமார் $time மணிக்கு $doctor பார்ப்பார்';
  }

  @override
  String get apptWalkInTitle => 'நேரடி வருகை நோயாளி';

  @override
  String get apptWalkInSubtitle =>
      'நோயாளியை அடுத்த காலியான நேரத்தில் இன்றைய வரிசையில் சேர்க்கும். நிரம்பிய நாளில் கூடுதல் முன்பதிவு செய்ய முடியாது.';

  @override
  String get apptBookSubtitle =>
      'யார், யாருடன், எப்போது என்பதைத் தேர்ந்தெடுக்கவும். கிடைக்கும் நேரங்கள் சர்வரிலிருந்து வருகின்றன.';

  @override
  String get apptStepPatient => '1. நோயாளி';

  @override
  String get apptStepBranchDoctorType => '2. கிளை, மருத்துவர் மற்றும் வகை';

  @override
  String get apptStepDateTime => '3. தேதி மற்றும் நேரம்';

  @override
  String get apptStepReview => '3. சரிபார்';

  @override
  String get apptStepReviewConfirm => '4. சரிபார்த்து உறுதிப்படுத்து';

  @override
  String get apptLoadingBranches => 'கிளைகள் ஏற்றப்படுகின்றன…';

  @override
  String get apptBranchesLoadFailed => 'கிளைகளை ஏற்ற முடியவில்லை.';

  @override
  String get apptNoActiveBranches => 'இன்னும் செயலில் உள்ள கிளைகள் இல்லை.';

  @override
  String get apptAddBranch => 'கிளையைச் சேர்';

  @override
  String get apptAddDoctor => 'மருத்துவரைச் சேர்';

  @override
  String get apptTypeField => 'சந்திப்பு வகை';

  @override
  String get apptLoadingTypes => 'சந்திப்பு வகைகள் ஏற்றப்படுகின்றன…';

  @override
  String get apptTypesLoadFailed => 'சந்திப்பு வகைகளை ஏற்ற முடியவில்லை.';

  @override
  String get apptNoTypesYet => 'இன்னும் சந்திப்பு வகைகள் இல்லை.';

  @override
  String get apptCreateType => 'சந்திப்பு வகையை உருவாக்கு';

  @override
  String apptTypeWithDuration(String name, Object minutes) {
    return '$name ($minutes நிமி)';
  }

  @override
  String get apptChooseAllToSeeTimes =>
      'நேரங்களைப் பார்க்க நோயாளி, கிளை, மருத்துவர், வகை மற்றும் தேதியைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get apptNoFreeTimesOnDate => 'இந்தத் தேதியில் காலியான நேரம் இல்லை.';

  @override
  String apptReviewWalkIn(String patient) {
    return '$patient இன்றைய வரிசையில் சேர்க்கப்படுவார்.';
  }

  @override
  String apptReviewBooking(String patient, String date, String time) {
    return '$patient, $date அன்று $time மணிக்கு.';
  }

  @override
  String get apptCompleteSteps => 'மேலே உள்ள படிகளை முடிக்கவும்.';

  @override
  String get apptAddWalkIn => 'நேரடி வருகையைச் சேர்';

  @override
  String get apptConfirmBooking => 'முன்பதிவை உறுதிப்படுத்து';

  @override
  String get apptCancelTitle => 'சந்திப்பை ரத்து செய்யவா?';

  @override
  String get apptCancelCheckedInMessage =>
      'நோயாளி வருகை பதிவு செய்துள்ளார். ரத்து செய்தால் அவர் வரிசையிலிருந்து அகற்றப்படுவார்.';

  @override
  String get apptCancelMessage =>
      'நேர இடைவெளி மீண்டும் காலியாகும். முன்பதிவு பதிவில் இருக்கும்.';

  @override
  String get apptCancelAction => 'சந்திப்பை ரத்து செய்';

  @override
  String get apptCancelled => 'சந்திப்பு ரத்து செய்யப்பட்டது.';

  @override
  String get apptCreateInvoice => 'விலைப்பட்டியலை உருவாக்கு';

  @override
  String get apptConfirmed => 'சந்திப்பு உறுதிசெய்யப்பட்டது.';

  @override
  String get apptCheckIn => 'வருகை பதிவு';

  @override
  String get apptCheckedIn => 'நோயாளியின் வருகை பதிவு செய்யப்பட்டது.';

  @override
  String get apptReschedule => 'மறுதிட்டமிடு';

  @override
  String get apptMarkNoShow => 'வரவில்லை எனக் குறி';

  @override
  String get apptMarkNoShowTitle => 'வரவில்லை எனக் குறிக்கவா?';

  @override
  String get apptNoShowMessage =>
      'நோயாளி வரவில்லை. நேர இடைவெளி விடுவிக்கப்படும்.';

  @override
  String get apptMarkedNoShow => 'வரவில்லை எனக் குறிக்கப்பட்டது.';

  @override
  String get apptCompleted => 'சந்திப்பு முடிந்தது.';

  @override
  String get apptDoctorUnavailable =>
      'இந்த நேரத்தில் மருத்துவர் கிடைக்கமாட்டார். சந்திப்பை மறுதிட்டமிடவும் அல்லது ரத்து செய்யவும்.';

  @override
  String get apptSectionAppointment => 'சந்திப்பு';

  @override
  String get apptReference => 'குறிப்பு எண்';

  @override
  String get apptWhen => 'எப்போது';

  @override
  String get apptBookedVia => 'முன்பதிவு வழி';

  @override
  String get apptRescheduledTo => 'மறுதிட்டமிடப்பட்ட சந்திப்பு';

  @override
  String get apptRescheduledFrom => 'இதிலிருந்து மறுதிட்டமிடப்பட்டது';

  @override
  String get apptRescheduledNote => 'மறுதிட்டமிடப்பட்டது';

  @override
  String get apptHistory => 'வரலாறு';

  @override
  String get apptNoHistory => 'இன்னும் வரலாறு இல்லை.';

  @override
  String get apptRescheduleTitle => 'சந்திப்பை மறுதிட்டமிடு';

  @override
  String apptRescheduleNow(String date, String time, String doctor) {
    return 'தற்போது: $date $time, $doctor உடன். பழைய முன்பதிவு வரலாறாகச் சேமிக்கப்படும்.';
  }

  @override
  String get apptDoctorNoTypes =>
      'இந்த மருத்துவர் எந்தச் சந்திப்பு வகையையும் வழங்கவில்லை.';

  @override
  String apptTypeNotOffered(String type, String doctor) {
    return '$type வகையை $doctor வழங்குவதில்லை. புதிய முன்பதிவுக்கு வேறு வகையைத் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String get apptCurrentType => 'தற்போதைய வகை';

  @override
  String get apptLoadingTimes => 'நேரங்கள் ஏற்றப்படுகின்றன…';

  @override
  String get apptTimesLoadFailed => 'நேரங்களை ஏற்ற முடியவில்லை.';

  @override
  String get apptPatientTabIntro =>
      'இந்தக் கிளினிக்கில் உள்ள வருகைகளும் முன்பதிவுகளும், புதியவை முதலில். மருத்துவக் குறிப்புகள் இங்கே காட்டப்படாது.';

  @override
  String get apptBook => 'முன்பதிவு செய்';

  @override
  String get apptPatientNoBookings =>
      'இந்த நோயாளிக்கு இன்னும் முன்பதிவுகள் இல்லை.';

  @override
  String get apptSourceWalkIn => 'நேரடி வருகை';

  @override
  String get apptSourcePatientApp => 'நோயாளி செயலி';

  @override
  String get apptSourceClinicAdmin => 'கிளினிக் நிர்வாகி';

  @override
  String get apptSourceDoctor => 'மருத்துவர்';

  @override
  String get apptSourceReception => 'வரவேற்பு';

  @override
  String get apptSourceQueue => 'வரிசை';

  @override
  String get apptSourcePatient => 'நோயாளி';

  @override
  String get apptSourceClinic => 'கிளினிக்';

  @override
  String get apptSourceSystem => 'அமைப்பு';

  @override
  String get accessTabMembers => 'உறுப்பினர்கள்';

  @override
  String get accessTabRoles => 'பங்குகள்';

  @override
  String get accessTabMatrix => 'அனுமதி அட்டவணை';

  @override
  String get accessRolesSubtitle =>
      'ஒவ்வொரு பங்கும் நிலையான அனுமதிகளுடன் தொடங்கும். உரிமையாளர் ஒவ்வொரு பங்குக்கும் அனுமதிகளைச் சேர்க்கலாம் அல்லது நீக்கலாம்; உரிமையாளர் பங்கை மாற்ற முடியாது.';

  @override
  String get accessCustomised => 'தனிப்பயனாக்கப்பட்டது';

  @override
  String get accessYouCanAssign => 'நீங்கள் ஒதுக்கலாம்';

  @override
  String get accessEditPermissions => 'அனுமதிகளைத் திருத்து';

  @override
  String get accessRoleReset => 'பங்கு நிலையான அனுமதிகளுக்குத் திருப்பப்பட்டது';

  @override
  String get accessPermissionsSaved => 'அனுமதிகள் சேமிக்கப்பட்டன';

  @override
  String get accessReasonMin =>
      'காரணத்தைக் குறிப்பிடவும் (குறைந்தது 5 எழுத்துகள்).';

  @override
  String accessPermissionsOf(String role) {
    return '$role பங்கின் அனுமதிகள்';
  }

  @override
  String get accessDialogNote =>
      'மாற்றங்கள் இந்தப் பங்கு உள்ள அனைவருக்கும் உடனே பொருந்தும், பதிவு செய்யப்படும். மருத்துவப் பதிவுகளை மருத்துவர் மட்டுமே எழுத முடியும்.';

  @override
  String get accessOwnerOnly => 'உரிமையாளர் மட்டும்';

  @override
  String get accessAddedForClinic => 'இந்த கிளினிக்கிற்குச் சேர்க்கப்பட்டது';

  @override
  String get accessRemovedForClinic => 'இந்த கிளினிக்கிற்கு நீக்கப்பட்டது';

  @override
  String get accessReasonLabel => 'மாற்றத்துக்கான காரணம்';

  @override
  String get accessUseStandard => 'நிலையான அனுமதிகளைப் பயன்படுத்து';

  @override
  String get accessMatrixSubtitle =>
      'ஒவ்வொரு பங்கும் என்ன செய்யலாம். ஒவ்வொரு கோரிக்கையிலும் சர்வர் இதைச் செயல்படுத்துகிறது.';

  @override
  String get accessPermission => 'அனுமதி';

  @override
  String get accessAllowed => 'அனுமதிக்கப்பட்டது';

  @override
  String get accessNotAllowed => 'அனுமதிக்கப்படவில்லை';

  @override
  String get accessMembersSubtitle =>
      'இந்த கிளினிக்கிற்கு அணுகல் உள்ளவர்கள். அவர்களின் Firebase கணக்கு தனியானது: இங்கே அணுகலை நீக்கினாலும் அது ஒருபோதும் நீக்கப்படாது.';

  @override
  String get accessMembersEmptyTitle => 'உறுப்பினர்கள் இல்லை';

  @override
  String get accessMembersEmptyMessage =>
      'அழைப்புகள் ஏற்கப்பட்டதும் உறுப்பினர்கள் இங்கே தோன்றுவார்கள்.';

  @override
  String accessYou(String name) {
    return '$name (நீங்கள்)';
  }

  @override
  String accessBranchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கிளைகள்',
      one: '1 கிளை',
    );
    return '$_temp0';
  }

  @override
  String accessMemberMeta(String role, String branches) {
    return '$role · $branches';
  }

  @override
  String get accessChangeRole => 'பங்கை மாற்று';

  @override
  String get accessRoleUpdated => 'பங்கு புதுப்பிக்கப்பட்டது.';

  @override
  String get accessBranchAccess => 'கிளை அணுகல்';

  @override
  String get accessBranchAccessUpdated => 'கிளை அணுகல் புதுப்பிக்கப்பட்டது.';

  @override
  String get accessNewRole => 'புதிய பங்கு';

  @override
  String get refundsSubtitle =>
      'கோரிக்கைகள், அங்கீகாரங்கள் மற்றும் திருப்பிச் செலுத்தல்கள். பணத்திருப்பம் அசல் கட்டணத்தை ஒருபோதும் மாற்றாது.';

  @override
  String get refundsEmptyTitle => 'பணத்திருப்பங்கள் இல்லை';

  @override
  String get refundsEmptyMessage =>
      'பணத்திருப்பங்கள் ஒரு கட்டணத்திலிருந்து கோரப்படுகின்றன.';

  @override
  String get refundAdvance => 'முன்பணம்';

  @override
  String refundTitle(String amount) {
    return 'பணத்திருப்பம் $amount';
  }

  @override
  String get refundAdvanceCredit => 'முன்பணக் கடன்';

  @override
  String get refundOriginalPayment => 'அசல் கட்டணம்';

  @override
  String get refundRequestedAt => 'கோரப்பட்டது';

  @override
  String get refundPaidBackBy => 'திருப்பிச் செலுத்திய முறை';

  @override
  String get refundAttempts => 'முயற்சிகள்';

  @override
  String get refundFailure => 'தோல்விக் காரணம்';

  @override
  String get refundApproved => 'பணத்திருப்பம் அங்கீகரிக்கப்பட்டது.';

  @override
  String get refundAbandon => 'பணத்திருப்பத்தைக் கைவிடு';

  @override
  String get refundRejectTitle => 'பணத்திருப்பத்தை நிராகரி';

  @override
  String get refundRejectMessage => 'நோயாளியின் கட்டணம் அப்படியே இருக்கும்.';

  @override
  String get refundRejected => 'பணத்திருப்பம் நிராகரிக்கப்பட்டது.';

  @override
  String get refundRetryPayout => 'மீண்டும் திருப்பிச் செலுத்து';

  @override
  String get refundRecordPayout => 'திருப்பிச் செலுத்தலைப் பதிவுசெய்';

  @override
  String get refundRecordPayoutNote =>
      'பணம் உண்மையில் எவ்வாறு திருப்பிச் செலுத்தப்பட்டது என்பதைப் பதிவுசெய்யவும்.';

  @override
  String get refundOutcome => 'முடிவு';

  @override
  String get refundFailureReason => 'தோல்விக் காரணம் (தோல்வியடைந்தால்)';

  @override
  String get refundUpdated => 'பணத்திருப்பம் புதுப்பிக்கப்பட்டது.';

  @override
  String get expensesSubtitle =>
      'அங்கீகாரத்துடன் கிளினிக் மற்றும் கிளைச் செலவுகள்.';

  @override
  String get expensesEmptyTitle => 'செலவுகள் இல்லை';

  @override
  String get expensesEmptyMessage =>
      'கிளினிக் செலவுகளைக் கண்காணிக்க ஒரு செலவைச் சேர்க்கவும்.';

  @override
  String get expenseNew => 'புதிய செலவு';

  @override
  String get expenseCategories => 'வகைகள்';

  @override
  String get expenseNoVendor => 'விற்பனையாளர் இல்லை';

  @override
  String get expenseAddCategoryFirst =>
      'முதலில் ஒரு செலவு வகையைச் சேர்க்கவும்.';

  @override
  String get expenseEdit => 'செலவைத் திருத்து';

  @override
  String get expenseVendor => 'விற்பனையாளர் / பெறுநர்';

  @override
  String get expensePaymentMethod => 'கட்டண முறை';

  @override
  String get expenseReceiptRef => 'ரசீது / பில் குறிப்பு எண்';

  @override
  String get expenseSavedDraft => 'செலவு வரைவாகச் சேமிக்கப்பட்டது.';

  @override
  String get expenseUpdated => 'செலவு புதுப்பிக்கப்பட்டது.';

  @override
  String get expenseClinicWide => 'கிளினிக் முழுவதும்';

  @override
  String get expenseReceiptReference => 'ரசீது குறிப்பு எண்';

  @override
  String expensePaidBy(String date, String method) {
    return '$date, $method மூலம்';
  }

  @override
  String get expenseSubmitForApproval => 'அங்கீகாரத்திற்குச் சமர்ப்பி';

  @override
  String get expenseSubmitted => 'செலவு சமர்ப்பிக்கப்பட்டது.';

  @override
  String get expenseApproved => 'செலவு அங்கீகரிக்கப்பட்டது.';

  @override
  String get expenseRejectTitle => 'செலவை நிராகரி';

  @override
  String get expenseRejectMessage =>
      'சமர்ப்பித்தவர் உங்கள் காரணத்தைப் பார்ப்பார்.';

  @override
  String get expenseRejected => 'செலவு நிராகரிக்கப்பட்டது.';

  @override
  String get expenseRecord => 'பதிவுசெய்';

  @override
  String get expenseCategoriesTitle => 'செலவு வகைகள்';

  @override
  String get expenseCategoriesSubtitle =>
      'வாடகை, பொருட்கள், மின்சாரம்-தண்ணீர் போன்றவை, உங்கள் கிளினிக் பெயரிட்டபடி.';

  @override
  String get expenseAddCategory => 'வகையைச் சேர்';

  @override
  String get expenseCategoryAdded => 'வகை சேர்க்கப்பட்டது.';

  @override
  String get expenseNoCategories => 'வகைகள் இல்லை';

  @override
  String get expenseNoCategoriesMessage =>
      'உங்கள் கிளினிக் பயன்படுத்தும் வகைகளைச் சேர்க்கவும்.';

  @override
  String financeAsOf(String date) {
    return '$date நிலவரப்படி. வசூல் என்பது பெறப்பட்ட பணம், லாபம் அல்ல.';
  }

  @override
  String get financePartialData => 'பகுதித் தரவு: காலத்தைக் குறைக்கவும்';

  @override
  String get financeCollected => 'வசூலானது';

  @override
  String get financeNetCollected => 'நிகர வசூல்';

  @override
  String get financeLast7Days => 'கடந்த 7 நாட்கள்';

  @override
  String get financeThisMonth => 'இந்த மாதம்';

  @override
  String get financeInvoiced => 'விலைப்பட்டியலிடப்பட்டது';

  @override
  String get financeExpensesApproved => 'அங்கீகரிக்கப்பட்ட செலவுகள்';

  @override
  String get financeExpensesPaid => 'செலுத்தப்பட்ட செலவுகள்';

  @override
  String financeOutstandingInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நிலுவை ($count விலைப்பட்டியல்கள்)',
      one: 'நிலுவை (1 விலைப்பட்டியல்)',
    );
    return '$_temp0';
  }

  @override
  String financeOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'காலக்கெடு கடந்தது ($count விலைப்பட்டியல்கள்)',
      one: 'காலக்கெடு கடந்தது (1 விலைப்பட்டியல்)',
    );
    return '$_temp0';
  }

  @override
  String get financePaymentMethodsMonth => 'இந்த மாதக் கட்டண முறைகள்';

  @override
  String get financeNoPaymentsMonth => 'இந்த மாதம் கட்டணங்கள் இல்லை.';

  @override
  String get financeBranchWiseMonth => 'இந்த மாதம் கிளைவாரியாக';

  @override
  String get financeNoActivityMonth => 'இந்த மாதம் எந்தச் செயல்பாடும் இல்லை.';

  @override
  String financeBranchLine(String invoiced, String refunded) {
    return 'விலைப்பட்டியல் $invoiced · திருப்பியளிப்பு $refunded';
  }

  @override
  String get financeDoctorRevenue =>
      'மருத்துவர்வாரியாக ஆலோசனை வருவாய் (பில் செய்யப்பட்டது)';

  @override
  String get financeNoConsultationLines =>
      'இந்த மாதம் ஆலோசனைக் கட்டணங்கள் எதுவும் பில் செய்யப்படவில்லை.';

  @override
  String financeConsultationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஆலோசனைகள்',
      one: '1 ஆலோசனை',
    );
    return '$_temp0';
  }

  @override
  String get financeOpenReports => 'அறிக்கைகளைத் திற';

  @override
  String get financeServicesTitle => 'சேவைகள் மற்றும் கட்டணங்கள்';

  @override
  String get financeServicesSubtitle =>
      'பில்லிங்கில் பயன்படுத்தப்படும் விலைகளும் வரியும். விலையை மாற்றுவது இறுதிசெய்யப்பட்ட விலைப்பட்டியலை ஒருபோதும் மாற்றாது.';

  @override
  String get financeSearchServices => 'சேவைகளைத் தேடு';

  @override
  String get financeNoServices => 'இன்னும் சேவைகள் இல்லை';

  @override
  String get financeNoServicesMessage =>
      'பில்லிங்கைத் தொடங்க ஆலோசனைக் கட்டணங்களையும் பிற கட்டணங்களையும் சேர்க்கவும்.';

  @override
  String get financeNewService => 'புதிய சேவை';

  @override
  String get financeEditService => 'சேவையைத் திருத்து';

  @override
  String get financeTaxRules => 'வரி விதிகள்';

  @override
  String financeServiceVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get financePriceHistory => 'விலை வரலாறு';

  @override
  String financePriceVersion(String version, String amount) {
    return 'பதிப்பு $version · $amount';
  }

  @override
  String get financeServiceAdded => 'சேவை சேர்க்கப்பட்டது.';

  @override
  String get financeServiceUpdated => 'சேவை புதுப்பிக்கப்பட்டது.';

  @override
  String get financeNoTaxExempt => 'வரி இல்லை (விலக்கு)';

  @override
  String get financeCurrentRule => 'தற்போதைய விதி';

  @override
  String get financeTaxConfigNote =>
      'வரி விகிதங்கள் உங்கள் கிளினிக்கின் அமைப்பு. உங்கள் கணக்காளரிடம் உறுதிசெய்யவும்.';

  @override
  String get financeDefaultPrice => 'இயல்பு விலை';

  @override
  String get financeAmountInvalid =>
      'ஒரு தொகையை உள்ளிடவும், எ.கா. 500 அல்லது 1250.50.';

  @override
  String get financeTaxRule => 'வரி விதி';

  @override
  String get financeLoadingTaxRules => 'வரி விதிகள் ஏற்றப்படுகின்றன…';

  @override
  String get financeTaxRulesFailed =>
      'வரி விதிகளை ஏற்ற முடியவில்லை; சேவையை வரி இல்லாமல் சேமிக்கலாம்.';

  @override
  String get serviceCategoryConsultation => 'ஆலோசனை';

  @override
  String get serviceCategoryFollowUp => 'தொடர் ஆலோசனை';

  @override
  String get serviceCategoryRegistration => 'பதிவு';

  @override
  String get serviceCategoryProcedure => 'சிகிச்சை முறை';

  @override
  String get serviceCategoryDiagnostic => 'நோயறிதல்';

  @override
  String get serviceCategoryLaboratory => 'ஆய்வகம்';

  @override
  String get serviceCategoryCustom => 'தனிப்பயன்';

  @override
  String get financeTaxRulesSubtitle =>
      'இந்தத் தயாரிப்பில் வரி விகிதங்கள் எதுவும் முன்னமைக்கப்படவில்லை. உங்கள் கிளினிக் வசூலிக்கும் கூறுகளை உள்ளிட்டு, உங்கள் கணக்காளர் அல்லது வரி ஆலோசகரிடம் உறுதிசெய்யவும்.';

  @override
  String get financeNewTaxRule => 'புதிய வரி விதி';

  @override
  String get financeTaxRuleName => 'பெயர் (உதாரணமாக GST 18%)';

  @override
  String get financeFirstComponentName => 'முதல் கூறின் பெயர்';

  @override
  String get financeFirstComponentRate => 'முதல் கூறின் விகிதம் (%)';

  @override
  String get financeSecondComponentName =>
      'இரண்டாம் கூறின் பெயர் (விருப்பத்தேர்வு)';

  @override
  String get financeSecondComponentRate => 'இரண்டாம் கூறின் விகிதம் (%)';

  @override
  String get financePricesAre => 'விலைகள்';

  @override
  String get taxModeExclusive => 'வரி தவிர்த்து';

  @override
  String get taxModeInclusive => 'வரி உட்பட';

  @override
  String get financeRatesInvalid => '9 அல்லது 2.5 போன்ற விகிதங்களை உள்ளிடவும்.';

  @override
  String get financeTaxRuleAdded => 'வரி விதி சேர்க்கப்பட்டது.';

  @override
  String get financeNoTaxRules => 'வரி விதிகள் இல்லை';

  @override
  String get financeNoTaxRulesMessage =>
      'நீங்கள் ஒரு விதியைச் சேர்க்கும் வரை சேவைகள் வரி இல்லாமல் பில் செய்யப்படும்.';

  @override
  String get financePriceIncludesTax => 'விலையில் வரி அடங்கும்';

  @override
  String get financeTaxAddedToPrice => 'விலையுடன் வரி சேர்க்கப்படும்';

  @override
  String get financeReportCollections => 'வசூல்கள்';

  @override
  String get financeReportBranchWise => 'கிளைவாரியாக';

  @override
  String get financeReportDoctorWise => 'மருத்துவர்வாரியாக';

  @override
  String get financeReportsSubtitle =>
      'நீங்கள் தேர்ந்தெடுக்கும் காலத்திற்கு சர்வர் தொகுத்தது.';

  @override
  String get financeFromDate => 'இருந்து (YYYY-MM-DD)';

  @override
  String get financeToDate => 'வரை (YYYY-MM-DD)';

  @override
  String get financeDatesInvalid =>
      '2026-06-01 போன்ற தேதிகளைப் பயன்படுத்தவும்.';

  @override
  String get financeTooManyRecords =>
      'இந்தக் காலத்திற்கு மிக அதிகமான பதிவுகள். முழுமையான எண்களுக்கு தேதிகளைக் குறைக்கவும்.';

  @override
  String get financeByMethod => 'முறைவாரியாக';

  @override
  String get financeByStatus => 'நிலைவாரியாக';

  @override
  String get financeByCategory => 'வகைவாரியாக';

  @override
  String get financeAgeing => 'நிலுவைக் காலம்';

  @override
  String get financeNoRecords => 'இந்தக் காலத்தில் பதிவுகள் இல்லை.';

  @override
  String get reportColPeriod => 'காலம்';

  @override
  String get reportColInvoiceNumber => 'விலைப்பட்டியல் எண்';

  @override
  String get reportColPatientName => 'நோயாளியின் பெயர்';

  @override
  String get reportColPatientMrn => 'நோயாளி MRN';

  @override
  String get reportColDaysOverdue => 'கடந்த நாட்கள்';

  @override
  String get reportColInvoices => 'விலைப்பட்டியல்கள்';

  @override
  String get reportColCurrent => 'நடப்பு';

  @override
  String get reportColDays1to30 => '1–30 நாட்கள்';

  @override
  String get reportColDays31to60 => '31–60 நாட்கள்';

  @override
  String get reportColDays61to90 => '61–90 நாட்கள்';

  @override
  String get reportColOver90 => '90 நாட்களுக்கு மேல்';

  @override
  String get reportColApprovedAndPaid => 'அங்கீகரிக்கப்பட்டு செலுத்தப்பட்டது';

  @override
  String get reportColRevenue => 'வருவாய்';

  @override
  String get reportColConsultations => 'ஆலோசனைகள்';

  @override
  String get reportColAmountPaid => 'செலுத்திய தொகை';

  @override
  String get reportColTotal => 'மொத்தம்';

  @override
  String get reportColBranchName => 'கிளை';

  @override
  String get reportColDoctor => 'மருத்துவர்';

  @override
  String commonRequiredMinChars(String label, int min) {
    return '$label தேவை (குறைந்தது $min எழுத்துகள்).';
  }

  @override
  String get complianceStatusEvidenceNeeded => 'ஆதாரம் தேவை';

  @override
  String get complianceStatusEvidenceApproved => 'ஆதாரம் அங்கீகரிக்கப்பட்டது';

  @override
  String get complianceReadinessUnconfirmed =>
      'உங்கள் கிளினிக்குக்கு எந்தப் பதிவேடுகள் பொருந்தும் என்பதை ஒரு மதிப்பாய்வாளர் உறுதிப்படுத்தக் காத்திருக்கிறது.';

  @override
  String get complianceReadinessAwaitingLegal =>
      'பொருந்தும் பதிவேடுகள் இன்னும் சட்ட ஆலோசகரால் சரிபார்க்கப்படவில்லை.';

  @override
  String get complianceReadinessIncomplete =>
      'சில தேவைகளுக்கு இன்னும் ஆதாரம் அல்லது மதிப்பாய்வு தேவை.';

  @override
  String get complianceReadinessAllApproved =>
      'தேவையான அனைத்து ஆதாரங்களும் ஒரு மதிப்பாய்வாளரால் அங்கீகரிக்கப்பட்டுள்ளன. இது சான்றிதழோ சட்ட ஆலோசனையோ அல்ல.';

  @override
  String get complianceReadinessNoCountry =>
      'உங்கள் கிளினிக்குக்கு இன்னும் சட்டப்பூர்வ நாடு அமைக்கப்படவில்லை. ஆதரவுக் குழுவைத் தொடர்புகொள்ளுங்கள்.';

  @override
  String get complianceValid => 'செல்லுபடியாகும்';

  @override
  String get complianceExpiringSoon => 'விரைவில் காலாவதியாகும்';

  @override
  String get complianceNoEndDate => 'முடிவுத் தேதி பதிவு செய்யப்படவில்லை';

  @override
  String get complianceVerifiedByReviewer =>
      'மதிப்பாய்வாளரால் சரிபார்க்கப்பட்டது';

  @override
  String get complianceRejectedByReviewer =>
      'மதிப்பாய்வாளரால் நிராகரிக்கப்பட்டது';

  @override
  String get complianceNotVerified => 'சரிபார்க்கப்படவில்லை';

  @override
  String get complianceKindLicense => 'உரிமம்';

  @override
  String get complianceKindRegistration => 'பதிவு';

  @override
  String get complianceKindCertificate => 'சான்றிதழ்';

  @override
  String get complianceKindPolicy => 'கொள்கை';

  @override
  String get complianceKindAssessment => 'மதிப்பீடு';

  @override
  String get complianceKindAgreement => 'ஒப்பந்தம்';

  @override
  String get complianceKindOther => 'மற்றவை';

  @override
  String get complianceKindFacilityLicense => 'நிறுவன உரிமம்';

  @override
  String get complianceKindFacilityRegistration => 'நிறுவனப் பதிவு';

  @override
  String get complianceKindPractitionerRegistration => 'மருத்துவர் பதிவு';

  @override
  String get complianceKindPractitionerLicense => 'மருத்துவர் உரிமம்';

  @override
  String get complianceSubjectFacility => 'நிறுவனம்';

  @override
  String get complianceSubjectPractitioner => 'மருத்துவர்';

  @override
  String get complianceSubjectPlatform => 'தளம்';

  @override
  String get complianceCategoryStatutory => 'சட்டப்பூர்வம்';

  @override
  String get complianceCategoryContractual => 'ஒப்பந்த அடிப்படை';

  @override
  String get complianceCategoryPlatformControl => 'தளக் கட்டுப்பாடு';

  @override
  String get complianceCategoryOptionalIntegration => 'விருப்ப ஒருங்கிணைப்பு';

  @override
  String get complianceSubtitle =>
      'உங்கள் கிளினிக்குக்குப் பொருந்தும் பதிவேடுகளுக்கான ஆதாரங்கள். தள மதிப்பாய்வாளர் ஆதாரங்களை அங்கீகரிக்கிறார்.';

  @override
  String get complianceNoRegistersForCountry =>
      'உங்கள் நாட்டுக்கு இன்னும் பதிவேடுகள் இல்லை';

  @override
  String get complianceRegistersAppearHere =>
      'உங்கள் நாட்டுக்குப் பதிவேடுகள் சேர்க்கப்பட்டதும் இங்கே தோன்றும்.';

  @override
  String complianceVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get complianceValidatedByCounsel =>
      'சட்ட ஆலோசகரால் சரிபார்க்கப்பட்டது';

  @override
  String get complianceNotValidatedByCounsel =>
      'சட்ட ஆலோசகரால் சரிபார்க்கப்படவில்லை';

  @override
  String get complianceAppliesToClinic => 'உங்கள் கிளினிக்குக்குப் பொருந்தும்';

  @override
  String get complianceDoesNotApply => 'பொருந்தாது';

  @override
  String get complianceApplicabilityNotConfirmed =>
      'பொருந்துதல் உறுதிசெய்யப்படவில்லை';

  @override
  String get complianceRecordedNotApply =>
      'இந்தப் பதிவேடு பொருந்தாது என ஒரு மதிப்பாய்வாளர் பதிவு செய்துள்ளார்.';

  @override
  String get complianceMustConfirmApplies =>
      'ஆதாரம் சேர்க்கும் முன், இந்தப் பதிவேடு பொருந்தும் என ஒரு மதிப்பாய்வாளர் உறுதிப்படுத்த வேண்டும்.';

  @override
  String get complianceNeededBeforeGoLive => 'நேரலைக்கு முன் தேவை';

  @override
  String complianceExpiredOn(String date) {
    return '$date அன்று காலாவதியானது';
  }

  @override
  String complianceApprovalValidUntil(String date) {
    return 'அங்கீகாரம் $date வரை செல்லுபடியாகும்';
  }

  @override
  String complianceValidUntil(String date) {
    return '$date வரை செல்லுபடியாகும்';
  }

  @override
  String get complianceRequirementChanged =>
      'அங்கீகரிக்கப்பட்ட பிறகு இந்தத் தேவை மாறியுள்ளது. புதிய ஆதாரம் தேவை.';

  @override
  String complianceReviewerNote(String note) {
    return 'மதிப்பாய்வாளர் குறிப்பு: $note';
  }

  @override
  String get complianceUploadEvidence => 'ஆதாரத்தைப் பதிவேற்று';

  @override
  String get complianceUploadNewEvidence => 'புதிய ஆதாரத்தைப் பதிவேற்று';

  @override
  String get complianceDownloadFile => 'கோப்பைப் பதிவிறக்கு';

  @override
  String get complianceFileDownloaded => 'கோப்பு பதிவிறக்கப்பட்டது.';

  @override
  String get complianceEvidenceSubmitted =>
      'ஆதாரம் மதிப்பாய்வுக்குச் சமர்ப்பிக்கப்பட்டது.';

  @override
  String get complianceEnterExpiryDate => 'காலாவதித் தேதியை உள்ளிடவும்.';

  @override
  String get complianceDateFormatHint =>
      '2027-03-31 என்ற வடிவத்தைப் பயன்படுத்தவும்.';

  @override
  String get complianceDocumentType => 'ஆவண வகை';

  @override
  String get complianceFieldTitle => 'தலைப்பு';

  @override
  String get complianceEnterTitle => 'ஒரு தலைப்பை உள்ளிடவும்.';

  @override
  String get complianceDocumentNumberOptional => 'ஆவண எண் (விருப்பத்தேர்வு)';

  @override
  String get complianceValidUntilField => 'செல்லுபடி இறுதி நாள் (YYYY-MM-DD)';

  @override
  String get complianceValidUntilOptionalField =>
      'செல்லுபடி இறுதி நாள் (விருப்பத்தேர்வு, YYYY-MM-DD)';

  @override
  String get complianceChooseFile => 'கோப்பைத் தேர்ந்தெடு';

  @override
  String get complianceChangeFile => 'கோப்பை மாற்று';

  @override
  String get complianceFileTypesHint => 'PDF, PNG அல்லது JPEG, அதிகபட்சம் 3 MB';

  @override
  String get complianceChooseAFile => 'ஒரு கோப்பைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get complianceCredentialsAndLicences =>
      'தகுதிச் சான்றுகள் மற்றும் உரிமங்கள்';

  @override
  String complianceValidCount(String count) {
    return 'செல்லுபடியானவை: $count';
  }

  @override
  String complianceExpiringSoonCount(String count) {
    return 'விரைவில் காலாவதியாகும்: $count';
  }

  @override
  String complianceExpiredCount(String count) {
    return 'காலாவதியானவை: $count';
  }

  @override
  String complianceNotVerifiedCount(String count) {
    return 'சரிபார்க்கப்படாதவை: $count';
  }

  @override
  String get complianceAddCredential => 'தகுதிச் சான்றைச் சேர்';

  @override
  String get complianceCredentialSaved => 'தகுதிச் சான்று சேமிக்கப்பட்டது.';

  @override
  String get complianceNoCredentialsYet =>
      'இன்னும் தகுதிச் சான்றுகள் பதிவு செய்யப்படவில்லை.';

  @override
  String get complianceNoCredentials =>
      'தகுதிச் சான்றுகள் பதிவு செய்யப்படவில்லை.';

  @override
  String complianceCredentialLine(String authority, String number) {
    return '$authority · எண் $number';
  }

  @override
  String complianceCredentialLineValid(
    String authority,
    String number,
    String date,
  ) {
    return '$authority · எண் $number · $date வரை செல்லுபடியாகும்';
  }

  @override
  String get complianceAttachDocument => 'ஆவணத்தை இணை';

  @override
  String get complianceDocumentSubmitted =>
      'ஆவணம் மதிப்பாய்வுக்குச் சமர்ப்பிக்கப்பட்டது.';

  @override
  String get complianceArchive => 'காப்பகப்படுத்து';

  @override
  String get complianceArchiveCredentialTitle =>
      'இந்தத் தகுதிச் சான்றைக் காப்பகப்படுத்தவா?';

  @override
  String get complianceArchiveCredentialMessage =>
      'இனி இது கண்காணிக்கப்படாது, காலாவதி எச்சரிக்கைகளும் வராது.';

  @override
  String get complianceCredentialArchived =>
      'தகுதிச் சான்று காப்பகப்படுத்தப்பட்டது.';

  @override
  String get complianceEnterName => 'ஒரு பெயரை உள்ளிடவும்.';

  @override
  String get complianceEnterAuthorityCode =>
      'அதிகார அமைப்புக் குறியீட்டை உள்ளிடவும்.';

  @override
  String get complianceEnterAuthorityName =>
      'அதிகார அமைப்பின் பெயரை உள்ளிடவும்.';

  @override
  String get complianceEnterNumber => 'எண்ணை உள்ளிடவும்.';

  @override
  String get complianceAppliesTo => 'பொருந்துவது';

  @override
  String get complianceFacilityName => 'நிறுவனத்தின் பெயர்';

  @override
  String get compliancePractitionerName => 'மருத்துவரின் பெயர்';

  @override
  String get complianceAuthorityCodeField =>
      'அதிகார அமைப்புக் குறியீடு (எ.கா. DHA, NMC)';

  @override
  String get complianceIssuingAuthority => 'வழங்கிய அதிகார அமைப்பு';

  @override
  String get complianceLicenceNumber => 'உரிமம் அல்லது பதிவு எண்';

  @override
  String get complianceRegistersTitle => 'இணக்கப் பதிவேடுகள்';

  @override
  String get complianceRegistersSubtitle =>
      'நாடு, அதிகார வரம்பு மற்றும் அதிகார அமைப்புப் பதிவேடுகள், அவற்றுக்குக் கிளினிக்குகள் சமர்ப்பிக்கும் ஆதாரங்கள்.';

  @override
  String get complianceSeedBaseline => 'அடிப்படைப் பதிவேடுகளைச் சேர்';

  @override
  String get complianceSeedDone =>
      'அடிப்படைப் பதிவேடுகள் சரிபார்க்கப்பட்டன. ஏற்கெனவே உள்ள பதிவேடுகள் மாற்றப்படவில்லை.';

  @override
  String get complianceEvidenceWaiting =>
      'மதிப்பாய்வுக்குக் காத்திருக்கும் ஆதாரங்கள்';

  @override
  String get complianceNothingWaiting =>
      'மதிப்பாய்வுக்கு எதுவும் காத்திருக்கவில்லை.';

  @override
  String get complianceCredentialDocument => 'தகுதிச் சான்று ஆவணம்';

  @override
  String complianceQueueSubtitle(String clinic, String when) {
    return 'கிளினிக் $clinic · $when அன்று சமர்ப்பிக்கப்பட்டது';
  }

  @override
  String get complianceReview => 'மதிப்பாய்வு செய்';

  @override
  String get complianceRegisters => 'பதிவேடுகள்';

  @override
  String get complianceNoRegistersYet => 'இன்னும் பதிவேடுகள் இல்லை';

  @override
  String get complianceSeedToStart =>
      'தொடங்க அடிப்படைப் பதிவேடுகளைச் சேர்க்கவும்.';

  @override
  String complianceRequirementsCount(int count, String authority) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$authority · $count தேவைகள்',
      one: '$authority · 1 தேவை',
    );
    return '$_temp0';
  }

  @override
  String get complianceClinicTitle => 'கிளினிக் இணக்கம்';

  @override
  String get complianceApplicabilityMessage =>
      'இந்தப் பதிவேடு இந்தக் கிளினிக்குக்குப் பொருந்துமா என்பதை இது தீர்மானிக்கிறது. உங்கள் காரணத்துடன் பதிவு செய்யப்படும்.';

  @override
  String get complianceApplicabilityUpdated =>
      'பொருந்துதல் புதுப்பிக்கப்பட்டது.';

  @override
  String get complianceApplies => 'பொருந்தும்';

  @override
  String get complianceNotConfirmed => 'உறுதிசெய்யப்படவில்லை';

  @override
  String get complianceConfirmApplies => 'பொருந்தும் என உறுதிப்படுத்து';

  @override
  String get complianceConfirmAppliesTitle =>
      'இந்தப் பதிவேடு பொருந்தும் என உறுதிப்படுத்தவா?';

  @override
  String get complianceMarkNotApplicable => 'பொருந்தாது எனக் குறி';

  @override
  String get complianceMarkRegisterNaTitle =>
      'இந்தப் பதிவேட்டைப் பொருந்தாது எனக் குறிக்கவா?';

  @override
  String get complianceResetUnknown => 'தெரியாதது என மீட்டமை';

  @override
  String get complianceResetTitle => 'பொருந்துதலை மீட்டமைக்கவா?';

  @override
  String get complianceRejectEvidenceTitle => 'இந்த ஆதாரத்தை நிராகரிக்கவா?';

  @override
  String get complianceRejectEvidenceMessage =>
      'கிளினிக் உங்கள் காரணத்தைப் பார்க்கும், புதிய ஆதாரத்தைப் பதிவேற்றலாம்.';

  @override
  String get complianceReject => 'நிராகரி';

  @override
  String get complianceApproveEvidenceTitle => 'இந்த ஆதாரத்தை அங்கீகரிக்கவா?';

  @override
  String get complianceApproveEvidenceMessage =>
      'ஆவணத்தைச் சரிபார்த்த பின்னரே அங்கீகரிக்கவும். ஆவணம் காலாவதியாகும்போது அங்கீகாரமும் காலாவதியாகும்.';

  @override
  String get complianceApprove => 'அங்கீகரி';

  @override
  String get complianceEvidenceApproved => 'ஆதாரம் அங்கீகரிக்கப்பட்டது.';

  @override
  String get complianceEvidenceRejected => 'ஆதாரம் நிராகரிக்கப்பட்டது.';

  @override
  String get complianceRecordedWithReason =>
      'இது உங்கள் காரணத்துடன் பதிவு செய்யப்படும்.';

  @override
  String get complianceRequirementUpdated => 'தேவை புதுப்பிக்கப்பட்டது.';

  @override
  String get complianceMarkRequirementNaTitle =>
      'இந்தத் தேவையைப் பொருந்தாது எனக் குறிக்கவா?';

  @override
  String get complianceAskEvidenceAgain => 'மீண்டும் ஆதாரம் கேள்';

  @override
  String get complianceReopenTitle => 'இந்தத் தேவையை மீண்டும் திறக்கவா?';

  @override
  String get complianceCredentials => 'தகுதிச் சான்றுகள்';

  @override
  String get complianceVerify => 'சரிபார்';

  @override
  String get complianceCredentialVerified =>
      'தகுதிச் சான்று சரிபார்க்கப்பட்டது.';

  @override
  String get complianceRejectCredentialTitle =>
      'இந்தத் தகுதிச் சான்றை நிராகரிக்கவா?';

  @override
  String get complianceRejectCredentialMessage =>
      'கிளினிக் உங்கள் காரணத்தைப் பார்க்கும்.';

  @override
  String get complianceCredentialRejected =>
      'தகுதிச் சான்று நிராகரிக்கப்பட்டது.';

  @override
  String get planNoTrial => 'சோதனைக் காலம் இல்லை';

  @override
  String planTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள்',
      one: '1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String planDoctorsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மருத்துவர்கள்',
      one: '1 மருத்துவர்',
    );
    return '$_temp0';
  }

  @override
  String planBranchesLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கிளைகள்',
      one: '1 கிளை',
    );
    return '$_temp0';
  }

  @override
  String planStaffLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பணியாளர்கள்',
      one: '1 பணியாளர்',
    );
    return '$_temp0';
  }

  @override
  String planPatientsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நோயாளிகள்',
      one: '1 நோயாளி',
    );
    return '$_temp0';
  }

  @override
  String get planUnlimitedDoctors => 'வரம்பற்ற மருத்துவர்கள்';

  @override
  String get planUnlimitedBranches => 'வரம்பற்ற கிளைகள்';

  @override
  String get planUnlimitedStaff => 'வரம்பற்ற பணியாளர்கள்';

  @override
  String get planUnlimitedPatients => 'வரம்பற்ற நோயாளிகள்';

  @override
  String get planUnlimited => 'வரம்பற்றது';

  @override
  String get planLimitMaxBranches => 'அதிகபட்ச கிளைகள்';

  @override
  String get planLimitMaxDoctors => 'அதிகபட்ச மருத்துவர்கள்';

  @override
  String get planLimitMaxStaff => 'அதிகபட்ச பணியாளர்கள்';

  @override
  String get planLimitMaxPatients => 'அதிகபட்ச நோயாளிகள்';

  @override
  String get planFeatureAppointments => 'சந்திப்புகள்';

  @override
  String get planFeaturePatientManagement => 'நோயாளி மேலாண்மை';

  @override
  String get planFeatureDoctorWorkspace => 'மருத்துவர் பணியிடம்';

  @override
  String get planFeaturePrescriptions => 'மருந்துச் சீட்டுகள்';

  @override
  String get planFeatureBilling => 'பில்லிங்';

  @override
  String get planFeatureReports => 'அறிக்கைகள்';

  @override
  String get planFeatureLaboratory => 'ஆய்வகம்';

  @override
  String get planFeaturePatientMobileApp => 'நோயாளி மொபைல் செயலி';

  @override
  String get planFeatureMultipleBranches => 'பல கிளைகள்';

  @override
  String get planFeatureAdvancedAnalytics => 'மேம்பட்ட பகுப்பாய்வு';

  @override
  String planPerInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'மாதத்துக்கு',
      'yearly': 'ஆண்டுக்கு',
      'other': 'ஒவ்வொரு $interval',
    });
    return '$_temp0';
  }

  @override
  String planPriceEveryInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'மாதத்துக்கு $price',
      'yearly': 'ஆண்டுக்கு $price',
      'other': 'ஒவ்வொரு $interval-க்கும் $price',
    });
    return '$_temp0';
  }

  @override
  String planPricePerLabel(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'மாதாந்திர விலை',
      'yearly': 'ஆண்டு விலை',
      'other': '$interval விலை',
    });
    return '$_temp0';
  }

  @override
  String countOfTotal(int count, int total) {
    return '$total-இல் $count';
  }

  @override
  String get plansTitle => 'சந்தா திட்டங்கள்';

  @override
  String get plansSubtitle =>
      'திட்டப் பட்டியல்: விலை, பயன்பாட்டு வரம்புகள், சேர்க்கப்பட்ட வசதிகள். வரம்புகள் சர்வரால் செயல்படுத்தப்படுகின்றன.';

  @override
  String get plansNounMany => 'திட்டங்கள்';

  @override
  String get plansNounOne => 'திட்டம்';

  @override
  String get plansInCatalogue => 'பட்டியலில் உள்ள திட்டங்கள்';

  @override
  String get plansActive => 'செயலில் உள்ள திட்டங்கள்';

  @override
  String get plansInactive => 'செயலற்ற திட்டங்கள்';

  @override
  String get plansLiveSubscriptions => 'நடப்பு சந்தாக்கள்';

  @override
  String get fieldBilling => 'பில்லிங்';

  @override
  String get plansAllIntervals => 'அனைத்து காலங்களும்';

  @override
  String get plansEmptyTitle => 'இன்னும் திட்டங்கள் இல்லை';

  @override
  String get plansEmptyMessage =>
      'ஒரு திட்டத்தை உருவாக்கி, கிளினிக் கணக்குகளுக்கு ஒதுக்க அதைச் செயல்படுத்தவும்.';

  @override
  String get planNew => 'புதிய திட்டம்';

  @override
  String planRowSemantic(String name, String status) {
    return 'திட்டம் $name, $status';
  }

  @override
  String get fieldTrial => 'சோதனைக் காலம்';

  @override
  String get fieldLimits => 'வரம்புகள்';

  @override
  String get fieldFeatures => 'வசதிகள்';

  @override
  String get fieldClinics => 'கிளினிக்குகள்';

  @override
  String get fieldUpdated => 'புதுப்பிக்கப்பட்டது';

  @override
  String planVersionLabel(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get planPricingSection => 'விலை மற்றும் பில்லிங்';

  @override
  String get fieldBillingInterval => 'பில்லிங் காலம்';

  @override
  String get fieldCurrency => 'நாணயம்';

  @override
  String get fieldTrialPeriod => 'சோதனைக் காலம்';

  @override
  String get planUsageLimits => 'பயன்பாட்டு வரம்புகள்';

  @override
  String planIncludedCount(int count) {
    return 'சேர்க்கப்பட்டவை ($count)';
  }

  @override
  String get planNoFeatures => 'எந்த வசதியும் சேர்க்கப்படவில்லை.';

  @override
  String planNotIncludedCount(int count) {
    return 'சேர்க்கப்படாதவை ($count)';
  }

  @override
  String get planRecordSection => 'பதிவு';

  @override
  String get fieldPlanId => 'திட்ட ID';

  @override
  String get fieldVersion => 'பதிப்பு';

  @override
  String get fieldLastUpdated => 'கடைசியாகப் புதுப்பிக்கப்பட்டது';

  @override
  String planIdSubtitle(String id) {
    return 'திட்டம் $id';
  }

  @override
  String get planDeactivateTitle => 'திட்டத்தைச் செயலிழக்கச் செய்யவா?';

  @override
  String get planDeactivateMessage =>
      'புதிய சந்தாக்கள் இனி இந்தத் திட்டத்தைப் பயன்படுத்த முடியாது. நடப்பு சந்தாக்கள் உள்ள திட்டங்களைச் செயலிழக்கச் செய்ய முடியாது.';

  @override
  String get planDeactivated => 'திட்டம் செயலிழக்கப்பட்டது.';

  @override
  String get planActivated => 'திட்டம் செயல்படுத்தப்பட்டது.';

  @override
  String get planClinicsOnPlan => 'இந்தத் திட்டத்தில் உள்ள கிளினிக்குகள்';

  @override
  String get planFeaturesIncluded => 'சேர்க்கப்பட்ட வசதிகள்';

  @override
  String get planNoLiveSubscriptions =>
      'எந்த நடப்பு சந்தாவும் இந்தத் திட்டத்தைப் பயன்படுத்தவில்லை.';

  @override
  String planClinicSemantic(String name) {
    return 'கிளினிக் $name';
  }

  @override
  String get fieldSubscription => 'சந்தா';

  @override
  String get planIncluded => 'சேர்க்கப்பட்டது';

  @override
  String get planNotIncluded => 'சேர்க்கப்படவில்லை';

  @override
  String get planWholeNumber => 'முழு எண்ணை உள்ளிடவும் (0 அல்லது அதற்கு மேல்).';

  @override
  String get planPriceInvalid => 'ரூபாயில் தொகையை உள்ளிடவும், எ.கா. 999.00.';

  @override
  String get formFixFields =>
      'சில புலங்களைச் சரிசெய்ய வேண்டும். மேலே உள்ள படிவத்தைச் சரிபார்க்கவும்.';

  @override
  String get planSaveFailed =>
      'திட்டத்தைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கும் முன் திட்டப் பட்டியலைச் சரிபார்க்கவும்.';

  @override
  String get planEdit => 'திட்டத்தைத் திருத்து';

  @override
  String get planEditSubtitle =>
      'சேமிப்பது புதிய திட்டப் பதிப்பை உருவாக்கும். ஏற்கனவே உள்ள சந்தாக்கள் ஒதுக்கப்பட்ட நிபந்தனைகளிலேயே தொடரும்.';

  @override
  String get planNewSubtitle =>
      'புதிய திட்டங்கள் செயலற்ற நிலையில் தொடங்கும். ஒதுக்கத் தயாரானதும் திட்டத்தைச் செயல்படுத்தவும்.';

  @override
  String get planDetailsSection => 'திட்ட விவரங்கள்';

  @override
  String get planName => 'திட்டப் பெயர்';

  @override
  String get planNameInvalid => 'பெயரை உள்ளிடவும் (2–80 எழுத்துகள்).';

  @override
  String get planDescriptionHelper =>
      'திட்டங்களை ஒதுக்கும்போது தள நிர்வாகிகளுக்குக் காட்டப்படும்.';

  @override
  String planPriceField(String currency) {
    return 'விலை ($currency)';
  }

  @override
  String get planTrialDaysField => 'சோதனைக் காலம் (நாட்கள்)';

  @override
  String get planTrialHelper => 'சோதனைக் காலம் இல்லையெனில் 0.';

  @override
  String get planLimitsHelp => 'வரம்பற்றதாக இருக்க புலத்தைக் காலியாக விடவும்.';

  @override
  String get planCreate => 'திட்டத்தை உருவாக்கு';

  @override
  String get labFlagLow => 'குறைவு';

  @override
  String get labFlagHigh => 'அதிகம்';

  @override
  String get labFlagAbnormal => 'இயல்பற்றது';

  @override
  String get labFlagCriticalLow => 'அபாயகரமாகக் குறைவு';

  @override
  String get labFlagCriticalHigh => 'அபாயகரமாக அதிகம்';

  @override
  String get labFlagCritical => 'அபாயகரம்';

  @override
  String get labFlagUnitMismatch => 'அலகு வரம்பிலிருந்து வேறுபடுகிறது';

  @override
  String get labFlagNoRange => 'குறிப்பு வரம்பு இல்லை';

  @override
  String get labFlagNormal => 'இயல்பு';

  @override
  String get labTileOrdersToday => 'இன்றைய ஆர்டர்கள்';

  @override
  String get labTileOpenOrders => 'நிலுவையிலுள்ள ஆர்டர்கள்';

  @override
  String get labTileSamplesToCollect => 'சேகரிக்க வேண்டிய மாதிரிகள்';

  @override
  String get labTileInProcessing => 'செயலாக்கத்தில்';

  @override
  String get labTileAwaitingVerification => 'சரிபார்ப்புக்குக் காத்திருக்கிறது';

  @override
  String get labTileReportsPublished => 'வெளியிடப்பட்ட அறிக்கைகள்';

  @override
  String get labTileRecollections => 'மீண்டும் மாதிரி தேவை';

  @override
  String get labTileSamplesRejected => 'நிராகரிக்கப்பட்ட மாதிரிகள்';

  @override
  String get labTileUrgentOpen => 'நிலுவையிலுள்ள அவசர ஆர்டர்கள்';

  @override
  String get labDashboardSubtitle =>
      'ஆய்வக ஆர்டர்கள் மற்றும் மாதிரிகளின் நேரடி எண்ணிக்கை.';

  @override
  String get labTruncated =>
      'மிக அதிகமான ஆர்டர்கள் பொருந்துகின்றன; எண்ணிக்கைகள் சமீபத்தியவற்றை மட்டுமே உள்ளடக்கும்.';

  @override
  String get labDefinitions => 'வரையறைகள்';

  @override
  String get labOrdersTitle => 'ஆய்வக ஆர்டர்கள்';

  @override
  String get labOrdersSubtitle =>
      'மருத்துவர்கள் மற்றும் ஆய்வக மேசையிலிருந்து வந்த கோரிக்கைகள்.';

  @override
  String get labOrderSearchHint => 'ஆர்டர் எண் (சரியாக)';

  @override
  String get labPriority => 'முன்னுரிமை';

  @override
  String get labOrdersEmptyTitle => 'ஆய்வக ஆர்டர்கள் இல்லை';

  @override
  String get labOrdersEmptyMessage =>
      'மருத்துவர் அல்லது மேசை பரிசோதனைகளைக் கோரும்போது ஆர்டர்கள் இங்கே தோன்றும்.';

  @override
  String get labNewOrder => 'புதிய ஆர்டர்';

  @override
  String get labPriorityRoutine => 'வழக்கமானது';

  @override
  String get labPriorityUrgent => 'அவசரம்';

  @override
  String get labPriorityEmergency => 'மிக அவசரம்';

  @override
  String get labAddTestsFirst =>
      'முதலில் பட்டியலில் பரிசோதனைகளைச் சேர்க்கவும்.';

  @override
  String labNewOrderFor(String patient) {
    return '$patient க்கான புதிய ஆர்டர்';
  }

  @override
  String get labCreateOrder => 'ஆர்டரை உருவாக்கு';

  @override
  String get labTest => 'பரிசோதனை';

  @override
  String get labOrderCreated => 'ஆர்டர் உருவாக்கப்பட்டது';

  @override
  String get labAccept => 'ஏற்றுக்கொள்';

  @override
  String get labRejectOrder => 'இந்த ஆர்டரை நிராகரி';

  @override
  String get labAddSample => 'மாதிரியைச் சேர்';

  @override
  String get labSampleAdded => 'மாதிரி சேர்க்கப்பட்டது';

  @override
  String get labVerifyResults => 'முடிவுகளைச் சரிபார்';

  @override
  String get labReturnForCorrection => 'திருத்தத்திற்குத் திருப்பி அனுப்பு';

  @override
  String get labReturned => 'திருப்பி அனுப்பப்பட்டது';

  @override
  String get labPublishReport => 'அறிக்கையை வெளியிடு';

  @override
  String get labReportPublished => 'அறிக்கை வெளியிடப்பட்டது';

  @override
  String get labSubmitForVerification => 'சரிபார்ப்புக்குச் சமர்ப்பி';

  @override
  String get labSubmittedForVerification =>
      'சரிபார்ப்புக்குச் சமர்ப்பிக்கப்பட்டது';

  @override
  String get labUploadExternal => 'வெளி அறிக்கையைப் பதிவேற்று';

  @override
  String get labCancelOrder => 'ஆர்டரை ரத்து செய்';

  @override
  String get labCancelThisOrder => 'இந்த ஆர்டரை ரத்து செய்';

  @override
  String get labOrderCancelled => 'ஆர்டர் ரத்து செய்யப்பட்டது';

  @override
  String get labOrder => 'ஆர்டர்';

  @override
  String get labRequestedBy => 'கோரியவர்';

  @override
  String get labDesk => 'ஆய்வக மேசை';

  @override
  String get labCreated => 'உருவாக்கப்பட்டது';

  @override
  String get labSource => 'மூலம்';

  @override
  String get labExternalLab => 'வெளி ஆய்வகம்';

  @override
  String get labInHouseLab => 'உள் ஆய்வகம்';

  @override
  String get labRejectedCancelled => 'நிராகரிக்கப்பட்டது / ரத்து';

  @override
  String get labTests => 'பரிசோதனைகள்';

  @override
  String get labFastingRequired => 'உண்ணாவிரதம் தேவை';

  @override
  String get labEnterResults => 'முடிவுகளை உள்ளிடு';

  @override
  String get labSamples => 'மாதிரிகள்';

  @override
  String get labNoSamples => 'இன்னும் மாதிரிகள் இல்லை.';

  @override
  String get labReportUploaded =>
      'அறிக்கை பதிவேற்றப்பட்டது. வெளியிடுவதற்கு முன் ஒரு சக ஊழியர் அதை மதிப்பாய்வு செய்ய வேண்டும்.';

  @override
  String get labResultsSavedDraft => 'முடிவுகள் வரைவாகச் சேமிக்கப்பட்டன';

  @override
  String labCollectSample(String number) {
    return 'மாதிரி $number சேகரி';
  }

  @override
  String get labRecordCollection => 'சேகரிப்பைப் பதிவுசெய்';

  @override
  String get labCollectNote =>
      'முதலில் நோயாளியின் அடையாளத்தைச் சரிபார்க்கவும்: அவர்களின் பெயரை உறுதிப்படுத்தச் சொல்லி, அவர்களின் அட்டையில் அச்சிடப்பட்ட நோயாளி எண்ணை உள்ளிடவும்.';

  @override
  String get labConfirmMrn => 'நோயாளி எண் (அடையாளத்தை உறுதிப்படுத்த)';

  @override
  String get labSampleLabel => 'மாதிரி லேபிள் / பார்கோடு';

  @override
  String get labSampleCollectedMsg => 'மாதிரி சேகரிக்கப்பட்டது';

  @override
  String labRejectSampleTitle(String number) {
    return 'மாதிரி $number நிராகரி';
  }

  @override
  String get labRejectSample => 'மாதிரியை நிராகரி';

  @override
  String get labSampleRejectedMsg =>
      'மாதிரி நிராகரிக்கப்பட்டது. மீண்டும் மாதிரி தேவை.';

  @override
  String labSampleLabelValue(String identifier) {
    return 'லேபிள் $identifier';
  }

  @override
  String labSampleCollectedAt(String date) {
    return 'சேகரிக்கப்பட்டது $date';
  }

  @override
  String get labCollect => 'சேகரி';

  @override
  String get labRecollectionRequested => 'மீண்டும் மாதிரி கோரப்பட்டது';

  @override
  String get labRequestRecollection => 'மீண்டும் மாதிரி கோரு';

  @override
  String labMustBeNumber(String name) {
    return '$name ஒரு எண்ணாக இருக்க வேண்டும்.';
  }

  @override
  String get labEnterOneValue => 'குறைந்தது ஒரு மதிப்பையாவது உள்ளிடவும்.';

  @override
  String labResultsTitle(String test) {
    return 'முடிவுகள்: $test';
  }

  @override
  String get labSaveDraft => 'வரைவைச் சேமி';

  @override
  String get labResults => 'முடிவுகள்';

  @override
  String get labAmend => 'திருத்து';

  @override
  String labAmendedRevision(String revision, String reason) {
    return 'திருத்தப்பட்டது: பதிப்பு $revision. $reason';
  }

  @override
  String get labNoRangeConfigured => 'குறிப்பு வரம்பு அமைக்கப்படவில்லை';

  @override
  String labRangeUpTo(String high) {
    return '$high வரை';
  }

  @override
  String labRangeFrom(String low) {
    return '$low முதல்';
  }

  @override
  String labReferenceRange(String range) {
    return 'குறிப்பு வரம்பு $range';
  }

  @override
  String labReferenceRangeWithSource(String range, String source) {
    return 'குறிப்பு வரம்பு $range ($source)';
  }

  @override
  String get labAmendWhy => 'இது ஏன் திருத்தப்படுகிறது?';

  @override
  String get labAmendNote =>
      'முந்தைய மதிப்புகள் வைக்கப்படும். அறிக்கை மீண்டும் வெளியிடப்படுவதற்கு முன் திருத்தப்பட்ட முடிவுகளை வேறொருவர் சரிபார்க்க வேண்டும்.';

  @override
  String get labAmendmentSaved =>
      'திருத்தம் சேமிக்கப்பட்டது. சரிபார்ப்பு தேவை.';

  @override
  String labReportVersion(String number, String version) {
    return '$number · பதிப்பு $version';
  }

  @override
  String get labNotReviewed => 'இந்த கிளினிக் இன்னும் மதிப்பாய்வு செய்யவில்லை';

  @override
  String labPublishedAt(String date) {
    return 'வெளியிடப்பட்டது $date';
  }

  @override
  String get labReportDownloaded => 'அறிக்கை பதிவிறக்கப்பட்டது';

  @override
  String get labTestsTitle => 'ஆய்வகச் சோதனைகள்';

  @override
  String get labTestsSubtitle =>
      'பட்டியல். குறிப்பு வரம்புகள் இந்த கிளினிக்கால் அமைக்கப்பட்டு, எப்போதும் அவற்றின் மூலத்துடன் இருக்கும்.';

  @override
  String get labTestSearchHint => 'பரிசோதனையின் பெயர்';

  @override
  String get labNoTests => 'இன்னும் பரிசோதனைகள் இல்லை';

  @override
  String get labNoTestsMessage =>
      'உங்கள் ஆய்வகம் வழங்கும் பரிசோதனைகளைச் சேர்க்கவும்.';

  @override
  String get labAddTest => 'பரிசோதனையைச் சேர்';

  @override
  String labTurnaroundHours(String hours) {
    return '$hours மணி';
  }

  @override
  String get labCategoryHematology => 'இரத்தவியல்';

  @override
  String get labCategoryBiochemistry => 'உயிர்வேதியியல்';

  @override
  String get labCategoryClinicalPathology => 'மருத்துவ நோயியல்';

  @override
  String get labCategoryMicrobiology => 'நுண்ணுயிரியல்';

  @override
  String get labCategorySerology => 'சீரம் ஆய்வியல்';

  @override
  String get labCategoryImmunology => 'நோயெதிர்ப்பியல்';

  @override
  String get labCategoryOther => 'மற்றவை';

  @override
  String get labSampleBlood => 'இரத்தம்';

  @override
  String get labSampleSerum => 'சீரம்';

  @override
  String get labSamplePlasma => 'பிளாஸ்மா';

  @override
  String get labSampleUrine => 'சிறுநீர்';

  @override
  String get labSampleStool => 'மலம்';

  @override
  String get labSampleSwab => 'ஸ்வாப்';

  @override
  String get labSampleSputum => 'சளி';

  @override
  String get labSampleTissue => 'திசு';

  @override
  String get labSampleCsf => 'CSF (மூளைத்தண்டுவட திரவம்)';

  @override
  String get labAddTestTitle => 'ஆய்வகப் பரிசோதனையைச் சேர்';

  @override
  String get labAddTestNote =>
      'இந்தப் படிவம் ஒரு அளவிடப்பட்ட மதிப்புடன் பரிசோதனையைச் சேர்க்கிறது. உங்கள் ஆய்வகம் அங்கீகரித்த எண்களுடன் மட்டுமே குறிப்பு வரம்பு புலங்களைப் பயன்படுத்தவும்.';

  @override
  String get labCode => 'குறியீடு';

  @override
  String get labSampleType => 'மாதிரி வகை';

  @override
  String get labTurnaround => 'முடிவு நேரம் (மணிநேரம்)';

  @override
  String labPrice(String currency) {
    return 'விலை ($currency)';
  }

  @override
  String get labMeasuredValueName => 'அளவிடப்படும் மதிப்பின் பெயர்';

  @override
  String get labUnit => 'அலகு';

  @override
  String get labReferenceLow => 'குறிப்பு கீழ் வரம்பு';

  @override
  String get labReferenceHigh => 'குறிப்பு மேல் வரம்பு';

  @override
  String get labReferenceSource => 'குறிப்பு மூலம்';

  @override
  String get labTurnaroundWhole => 'முடிவு நேரம் முழு எண்ணாக இருக்க வேண்டும்.';

  @override
  String get labTestAdded => 'பரிசோதனை சேர்க்கப்பட்டது';

  @override
  String get labExternalTitle => 'வெளி ஆய்வகங்கள்';

  @override
  String get labExternalSubtitle =>
      'இந்த கிளினிக் செய்யாத பரிசோதனைகளைச் செய்யும் ஆய்வகங்கள். அவற்றின் அறிக்கைகள் வெளி அறிக்கைகளாகக் குறிக்கப்படும்.';

  @override
  String get labAddLaboratory => 'ஆய்வகத்தைச் சேர்';

  @override
  String get labAddExternalTitle => 'வெளி ஆய்வகத்தைச் சேர்';

  @override
  String get labContactPerson => 'தொடர்பு நபர்';

  @override
  String get labLaboratoryAdded => 'ஆய்வகம் சேர்க்கப்பட்டது';

  @override
  String get labNoExternal => 'இன்னும் வெளி ஆய்வகங்கள் இல்லை.';

  @override
  String get addressSection => 'முகவரி';

  @override
  String get addressLine1 => 'முகவரி வரி 1';

  @override
  String get addressLine2 => 'முகவரி வரி 2';

  @override
  String get addressCity => 'நகரம்';

  @override
  String get addressState => 'மாநிலம்';

  @override
  String get addressPostalCode => 'PIN / அஞ்சல் குறியீடு';

  @override
  String get addressPinCode => 'PIN குறியீடு';

  @override
  String get branchesSubtitle =>
      'உங்கள் கிளினிக்கின் இடங்கள். வரம்புகள் உங்கள் சந்தாவைப் பொறுத்தது.';

  @override
  String get branchesSearchHint => 'பெயர் அல்லது குறியீட்டால் தேடு';

  @override
  String get branchesEmptyTitle => 'இன்னும் கிளைகள் இல்லை';

  @override
  String get branchesEmptyMessage =>
      'மருத்துவர்களையும் பணியாளர்களையும் ஒதுக்கத் தொடங்க உங்கள் முதல் கிளையை உருவாக்கவும்.';

  @override
  String get branchNew => 'புதிய கிளை';

  @override
  String branchCodeLine(String code, String id) {
    return 'குறியீடு $code · $id';
  }

  @override
  String get branchDeactivateTitle => 'கிளையைச் செயலிழக்கச் செய்யவா?';

  @override
  String get branchDeactivateMessage =>
      'கிளை அதன் வரலாற்றுடன் பதிவில் இருக்கும், ஆனால் இனி பயன்படுத்த முடியாது. ஒரு கிளினிக்கிற்குக் குறைந்தது ஒரு செயலில் உள்ள கிளை தேவை.';

  @override
  String get branchDeactivated => 'கிளை செயலிழக்கப்பட்டது.';

  @override
  String get branchActivated => 'கிளை செயல்படுத்தப்பட்டது.';

  @override
  String get branchTimeZone => 'நேர மண்டலம்';

  @override
  String get branchClinicDefault => 'கிளினிக் இயல்புநிலை';

  @override
  String get branchOperatingHours => 'செயல்படும் நேரம்';

  @override
  String get branchUsesClinicHours => 'கிளினிக் நேரத்தையே பயன்படுத்துகிறது.';

  @override
  String branchDoctorsCount(int count) {
    return 'மருத்துவர்கள் ($count)';
  }

  @override
  String get branchNoDoctors => 'மருத்துவர்கள் யாரும் ஒதுக்கப்படவில்லை.';

  @override
  String branchStaffCount(int count) {
    return 'பணியாளர்கள் ($count)';
  }

  @override
  String get branchNoStaff => 'பணியாளர்கள் யாரும் ஒதுக்கப்படவில்லை.';

  @override
  String get branchEditTitle => 'கிளையைத் திருத்து';

  @override
  String get branchName => 'கிளையின் பெயர்';

  @override
  String get branchCode => 'கிளைக் குறியீடு';

  @override
  String get branchCodeInvalid =>
      '2–12 எழுத்துகள், எண்கள் அல்லது இணைப்புக்குறிகளைப் பயன்படுத்தவும்.';

  @override
  String get branchOwnHours => 'இந்தக் கிளைக்குத் தனி நேரம் உள்ளது';

  @override
  String get branchOwnHoursHelp =>
      'இல்லையெனில் கிளினிக் நேரத்தைப் பின்பற்றும்.';

  @override
  String get branchCreate => 'கிளையை உருவாக்கு';

  @override
  String get branchTypeMain => 'முதன்மை';

  @override
  String get branchTypeSatellite => 'துணைக் கிளை';

  @override
  String get branchTypeClinic => 'கிளினிக்';

  @override
  String get branchTypeDiagnostic => 'பரிசோதனை மையம்';

  @override
  String get branchTypeOther => 'மற்றவை';

  @override
  String get clinicTypeGeneralMedicine => 'பொது மருத்துவம்';

  @override
  String get clinicTypePaediatrics => 'குழந்தை மருத்துவம்';

  @override
  String get clinicTypeDentistry => 'பல் மருத்துவம்';

  @override
  String get clinicTypeDermatology => 'தோல் மருத்துவம்';

  @override
  String get clinicTypeGynaecology => 'மகளிர் மருத்துவம்';

  @override
  String get clinicTypePhysiotherapy => 'இயன்முறை மருத்துவம்';

  @override
  String get clinicTypeMultiSpecialty => 'பல்துறை சிறப்பு';

  @override
  String get clinicTypeOther => 'மற்றவை';

  @override
  String get clinicProfileEditTitle => 'கிளினிக் சுயவிவரத்தைத் திருத்து';

  @override
  String get clinicProfileEditSubtitle =>
      'அடையாளம், உரிமை மற்றும் சரிபார்ப்பு நிலையை இங்கே திருத்த முடியாது.';

  @override
  String get clinicProfileLogoUpdated => 'லோகோ புதுப்பிக்கப்பட்டது.';

  @override
  String get clinicProfileLogo => 'லோகோ';

  @override
  String get clinicProfileUploadLogo => 'லோகோவைப் பதிவேற்று';

  @override
  String get clinicProfileChangeLogo => 'லோகோவை மாற்று';

  @override
  String get clinicProfileLogoHelp =>
      'PNG, JPEG அல்லது WebP, அதிகபட்சம் 512 KB.';

  @override
  String get clinicProfileClinic => 'கிளினிக்';

  @override
  String get clinicProfileName => 'கிளினிக் பெயர்';

  @override
  String get clinicProfileSpecialities =>
      'சிறப்புப் பிரிவுகள் (காற்புள்ளியால் பிரிக்கவும்)';

  @override
  String get clinicProfileWebsite => 'இணையதளம்';

  @override
  String get clinicProfileContact => 'தொடர்பு';

  @override
  String get clinicProfileAltEmail => 'மாற்று மின்னஞ்சல்';

  @override
  String get clinicProfileAltPhone => 'மாற்றுத் தொலைபேசி';

  @override
  String get settingsTimeZoneRequired =>
      'கிளினிக்கின் நேர மண்டலத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get settingsSaved => 'அமைப்புகள் சேமிக்கப்பட்டன.';

  @override
  String get settingsSubtitleEdit =>
      'பிராந்திய அமைப்புகள் மற்றும் செயல்படும் நேரம். கிளைகள் நேரத்தை மாற்றியமைக்கலாம்.';

  @override
  String get settingsSubtitleView =>
      'இந்த அமைப்புகளை நீங்கள் பார்க்கலாம்; கிளினிக் உரிமையாளர்களும் நிர்வாகிகளும் மட்டுமே மாற்ற முடியும்.';

  @override
  String get settingsChooseTimeZone =>
      'உங்கள் கிளினிக்கின் நேர மண்டலத்தைத் தேர்ந்தெடுக்கவும். அது ஒருபோதும் தானாக அனுமானிக்கப்படாது.';

  @override
  String get settingsRegional => 'பிராந்தியம்';

  @override
  String get settingsCurrency => 'நாணயம்';

  @override
  String get settingsCurrencyHelp =>
      'கிளினிக்கின் நாட்டைப் பொறுத்து அமைக்கப்படுகிறது.';

  @override
  String get settingsDefaultAppointment => 'இயல்புநிலை சந்திப்பு (நிமிடங்கள்)';

  @override
  String get settingsDefaultConsultation => 'இயல்புநிலை ஆலோசனை (நிமிடங்கள்)';

  @override
  String get settingsDoctorPolicy => 'மருத்துவர் கொள்கை';

  @override
  String get settingsRequireRegistration =>
      'ஒவ்வொரு மருத்துவருக்கும் மருத்துவப் பதிவு எண் கட்டாயம்';

  @override
  String get settingsWeeklyHours => 'வாராந்திர செயல்படும் நேரம்';

  @override
  String get settingsHolidays => 'விடுமுறைகள்';

  @override
  String get settingsAddHoliday => 'விடுமுறை சேர்';

  @override
  String get settingsNoHolidays => 'விடுமுறைகள் இல்லை.';

  @override
  String get settingsHolidayName => 'விடுமுறையின் பெயர்';

  @override
  String get settingsHolidayNameHint => 'எ.கா. குடியரசு தினம்';

  @override
  String get settingsRemoveHoliday => 'விடுமுறையை அகற்று';

  @override
  String get settingsSpecialDays => 'சிறப்புப் பணி நாட்கள்';

  @override
  String get settingsAddDay => 'நாள் சேர்';

  @override
  String get settingsNoSpecialDays =>
      'எதுவும் இல்லை. சிறப்பு நாட்கள் ஒருமுறை மட்டும் திறக்கப்படும் நாட்கள், எ.கா. ஞாயிறு முகாம் (இயல்பாக 10:00–13:00).';

  @override
  String get settingsRemoveSpecialDay => 'சிறப்பு நாளை அகற்று';

  @override
  String get settingsSave => 'அமைப்புகளைச் சேமி';

  @override
  String get languageNameEn => 'ஆங்கிலம்';

  @override
  String get languageNameHi => 'இந்தி';

  @override
  String get languageNameMr => 'மராத்தி';

  @override
  String get languageNameTa => 'தமிழ்';

  @override
  String get languageNameTe => 'தெலுங்கு';

  @override
  String get languageNameBn => 'வங்காளம்';

  @override
  String get languageNameGu => 'குஜராத்தி';

  @override
  String get languageNameKn => 'கன்னடம்';

  @override
  String get languageNameMl => 'மலையாளம்';

  @override
  String get languageNamePa => 'பஞ்சாபி';

  @override
  String get patientTabOverview => 'மேலோட்டம்';

  @override
  String get patientTabHistory => 'மருத்துவ வரலாறு';

  @override
  String get patientTabAllergies => 'ஒவ்வாமைகள்';

  @override
  String get patientTabMedications => 'மருந்துகள்';

  @override
  String get patientTabAlerts => 'எச்சரிக்கைகள்';

  @override
  String get patientTabConsent => 'ஒப்புதல்';

  @override
  String get patientTabDocuments => 'ஆவணங்கள்';

  @override
  String get patientTabIdentity => 'அடையாளம்';

  @override
  String get patientTabAudit => 'தணிக்கை';

  @override
  String patientHeaderSubtitle(String mrn, String birth, String sex) {
    return '$mrn · $birth · $sex';
  }

  @override
  String get patientBilling => 'கட்டணம்';

  @override
  String get patientArchive => 'காப்பகப்படுத்து';

  @override
  String get patientActivated => 'நோயாளி செயல்படுத்தப்பட்டார்.';

  @override
  String get patientDeactivated => 'நோயாளி செயலிழக்கச் செய்யப்பட்டார்.';

  @override
  String get patientDeactivateTitle => 'நோயாளியைச் செயலிழக்கச் செய்யவா?';

  @override
  String get patientDeactivateMessage =>
      'பதிவும் அதன் வரலாறும் வைத்திருக்கப்படும்.';

  @override
  String get patientArchived => 'நோயாளி காப்பகப்படுத்தப்பட்டார்.';

  @override
  String get patientArchiveTitle => 'நோயாளியைக் காப்பகப்படுத்தவா?';

  @override
  String get patientArchiveMessage =>
      'காப்பகப்படுத்தப்பட்ட பதிவுகள் வைத்திருக்கப்படும், ஆனால் மாற்றவோ மீண்டும் செயல்படுத்தவோ முடியாது.';

  @override
  String patientAlertLine(String title, String message) {
    return '$title: $message';
  }

  @override
  String get patientNoAllergyInfo =>
      'ஒவ்வாமைத் தகவல் எதுவும் பதிவு செய்யப்படவில்லை. இதனால் நோயாளிக்கு அறியப்பட்ட ஒவ்வாமை இல்லை என்று பொருளல்ல.';

  @override
  String patientAllergyBanner(String list) {
    return 'ஒவ்வாமைகள்: $list';
  }

  @override
  String patientAllergySevere(String allergen) {
    return '$allergen (தீவிரம்)';
  }

  @override
  String patientAllergyUnverified(String allergen) {
    return '$allergen (சரிபார்க்கப்படவில்லை)';
  }

  @override
  String patientAllergySevereUnverified(String allergen) {
    return '$allergen (தீவிரம்) (சரிபார்க்கப்படவில்லை)';
  }

  @override
  String get patientPersonalInformation => 'தனிப்பட்ட தகவல்';

  @override
  String get patientUnknownBranch => 'தெரியாத கிளை';

  @override
  String get patientClinicId => 'கிளினிக் ID';

  @override
  String get patientMobileApp => 'கைபேசி செயலி';

  @override
  String get patientNotLinked => 'இணைக்கப்படவில்லை';

  @override
  String get patientLastUpdated => 'கடைசியாகப் புதுப்பிக்கப்பட்டது';

  @override
  String get patientContactAndAddress => 'தொடர்பு மற்றும் முகவரி';

  @override
  String get patientLanguage => 'மொழி';

  @override
  String get patientPreferredContactShort => 'விரும்பும் தொடர்பு';

  @override
  String get patientGuardian => 'பாதுகாவலர்';

  @override
  String get patientVerification => 'சரிபார்ப்பு';

  @override
  String patientVerifiedByStaff(String method) {
    return 'பணியாளரால் சரிபார்க்கப்பட்டது ($method)';
  }

  @override
  String get patientNotVerified => 'சரிபார்க்கப்படவில்லை';

  @override
  String get patientEmergencyContacts => 'அவசரத் தொடர்புகள்';

  @override
  String get patientNoEmergencyContact =>
      'அவசரத் தொடர்பு எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String patientEmergencyContactName(String name, String relationship) {
    return '$name ($relationship)';
  }

  @override
  String patientEmergencyContactPreferred(String name, String relationship) {
    return '$name ($relationship) · முதன்மை';
  }

  @override
  String get patientAddContact => 'தொடர்பைச் சேர்';

  @override
  String get patientReplaceMainContact => 'முதன்மைத் தொடர்பை மாற்று';

  @override
  String get patientEmergencyContact => 'அவசரத் தொடர்பு';

  @override
  String get patientEmergencyContactSaved => 'அவசரத் தொடர்பு சேமிக்கப்பட்டது.';

  @override
  String patientSourceLabel(String source) {
    return 'மூலம்: $source';
  }

  @override
  String get patientVerifiedByClinician => 'மருத்துவரால் சரிபார்க்கப்பட்டது';

  @override
  String get patientRecordWhereFrom => 'இந்தத் தகவல் எங்கிருந்து வந்தது?';

  @override
  String get patientRecordUpdateNote =>
      'இதை மாற்றினால் மருத்துவர் சரிபார்ப்பு நீக்கப்படும். முந்தைய பதிப்பு வைத்திருக்கப்படும்.';

  @override
  String get patientUpdated => 'புதுப்பிக்கப்பட்டது.';

  @override
  String get patientRecordLoadError => 'இந்தத் தகவலை ஏற்ற முடியவில்லை';

  @override
  String get patientNothingRecorded => 'இன்னும் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get patientMarkVerified => 'சரிபார்க்கப்பட்டதாகக் குறி';

  @override
  String get patientMarkedVerified => 'சரிபார்க்கப்பட்டதாகக் குறிக்கப்பட்டது.';

  @override
  String get actionLoadMore => 'மேலும் ஏற்று';

  @override
  String get patientHistoryAdd => 'வரலாற்றுப் பதிவைச் சேர்';

  @override
  String get patientHistoryUpdate => 'வரலாற்றுப் பதிவைப் புதுப்பி';

  @override
  String get patientHistoryAdded => 'வரலாற்றுப் பதிவு சேர்க்கப்பட்டது.';

  @override
  String get patientHistoryNone =>
      'வரலாற்றுப் பதிவு எதுவும் இல்லை. இதனால் எதுவும் இல்லை என்று உறுதியாகாது.';

  @override
  String get patientHistoryIntro =>
      'நோய்நிலைகள், அறுவை சிகிச்சைகள், மருத்துவமனைத் தங்கல்கள், குடும்ப மற்றும் தடுப்பூசி வரலாறு.';

  @override
  String patientHistoryRelative(String category, String relative) {
    return '$category · $relative';
  }

  @override
  String patientHistorySince(String text, String date) {
    return '$text · $date முதல்';
  }

  @override
  String get patientFieldCategory => 'வகை';

  @override
  String get patientFieldConditionProcedure =>
      'நோய்நிலை / சிகிச்சை முறை / தடுப்பூசி';

  @override
  String get patientFieldRelative => 'உறவினர் (குடும்ப வரலாறு)';

  @override
  String get patientFieldOnsetDate => 'தொடங்கிய தேதி';

  @override
  String get patientFieldResolvedDate => 'குணமான தேதி';

  @override
  String get patientFieldEventDate => 'சிகிச்சை / தடுப்பூசி தேதி';

  @override
  String get patientFieldProvider =>
      'மருத்துவமனை / அறுவை மருத்துவர் / சேவையாளர்';

  @override
  String get patientAllergyAdd => 'ஒவ்வாமையைச் சேர்';

  @override
  String get patientAllergyUpdate => 'ஒவ்வாமையைப் புதுப்பி';

  @override
  String get patientAllergyAdded => 'ஒவ்வாமை சேர்க்கப்பட்டது.';

  @override
  String get patientAllergyNone =>
      'ஒவ்வாமை எதுவும் பதிவு செய்யப்படவில்லை. இதனால் எதுவும் இல்லை என்று உறுதியாகாது.';

  @override
  String get patientAllergyNote =>
      'புதிய ஒவ்வாமைகள் மருத்துவர் சரிபார்க்கும் வரை \"சரிபார்க்கப்படவில்லை\" என்றே இருக்கும்.';

  @override
  String get patientAllergyIntro =>
      'பதிவு இல்லாததால் அறியப்பட்ட ஒவ்வாமை இல்லை என்று பொருளல்ல.';

  @override
  String patientAllergySubtitle(String category, String severity) {
    return '$category · தீவிரம் $severity';
  }

  @override
  String get patientFieldAllergen => 'ஒவ்வாமைப் பொருள்';

  @override
  String get patientFieldReaction => 'எதிர்வினை';

  @override
  String get patientFieldSeverity => 'தீவிரம்';

  @override
  String get patientMedicationAdd => 'மருந்தைச் சேர்';

  @override
  String get patientMedicationUpdate => 'மருந்தைப் புதுப்பி';

  @override
  String get patientMedicationAdded => 'மருந்து சேர்க்கப்பட்டது.';

  @override
  String get patientMedicationNone =>
      'மருந்து எதுவும் பதிவு செய்யப்படவில்லை. இதனால் எதுவும் இல்லை என்று உறுதியாகாது.';

  @override
  String get patientMedicationNote =>
      'இது மருந்துகளின் வரலாறு, மருந்துச் சீட்டு அல்ல. மருந்து பரிந்துரை பின்னர் வரும்.';

  @override
  String get patientMedicationIntro =>
      'நோயாளி எடுத்துக்கொண்ட அல்லது எடுத்துக்கொள்ளும் மருந்துகள், தெரிவிக்கப்பட்டபடி அல்லது பதிவு செய்யப்பட்டபடி.';

  @override
  String get patientFieldMedicine => 'மருந்து';

  @override
  String get patientFieldGenericName => 'பொதுப் பெயர்';

  @override
  String get patientFieldStrength => 'அளவு வலிமை';

  @override
  String get patientFieldDosage => 'மருந்தளவு';

  @override
  String get patientFieldRoute => 'உட்கொள்ளும் வழி';

  @override
  String get patientFieldFrequency => 'அடிக்கடி';

  @override
  String get patientFieldStartDate => 'தொடக்கத் தேதி';

  @override
  String get patientFieldEndDate => 'முடிவுத் தேதி';

  @override
  String get patientFieldPrescriber => 'பரிந்துரைத்தவர்';

  @override
  String get patientAlertAdd => 'எச்சரிக்கையைச் சேர்';

  @override
  String get patientAlertUpdate => 'எச்சரிக்கையைப் புதுப்பி';

  @override
  String get patientAlertAdded => 'எச்சரிக்கை சேர்க்கப்பட்டது.';

  @override
  String get patientAlertNone =>
      'எச்சரிக்கை எதுவும் பதிவு செய்யப்படவில்லை. இதனால் எதுவும் இல்லை என்று உறுதியாகாது.';

  @override
  String get patientAlertNote =>
      'மருத்துவ மற்றும் ஒவ்வாமை எச்சரிக்கைகளை மருத்துவப் பணியாளர்கள் மட்டுமே உருவாக்க முடியும்.';

  @override
  String get patientAlertIntro =>
      'நோயாளி பதிவின் மேல் பகுதியில் காட்டப்படும் முக்கியத் தகவல்.';

  @override
  String get patientFieldTitle => 'தலைப்பு';

  @override
  String get patientFieldMessage => 'செய்தி';

  @override
  String get patientFieldPriority => 'முன்னுரிமை';

  @override
  String patientThreeParts(String a, String b, String c) {
    return '$a · $b · $c';
  }

  @override
  String get patientConsentIntro =>
      'ஒவ்வொரு ஒப்புதலும் குறிப்பிட்டது, யார் வழங்கினார் என்பதுடன் பதிவு செய்யப்படுகிறது, எப்போது வேண்டுமானாலும் திரும்பப் பெறலாம்.';

  @override
  String get patientRecordConsent => 'ஒப்புதலைப் பதிவு செய்';

  @override
  String get patientConsentRecorded => 'ஒப்புதல் பதிவு செய்யப்பட்டது.';

  @override
  String get patientConsentLoadError => 'ஒப்புதல்களை ஏற்ற முடியவில்லை';

  @override
  String get patientNoConsent => 'ஒப்புதல் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get patientNoConsentMessage => 'மௌனத்தை ஒப்புதலாகக் கருதுவதில்லை.';

  @override
  String patientConsentDecided(
    String when,
    String by,
    String method,
    String version,
  ) {
    return '$when அன்று முடிவு · $by · $method · உரை v$version';
  }

  @override
  String patientConsentRevokedAt(String when, String reason) {
    return '$when அன்று திரும்பப் பெறப்பட்டது: $reason';
  }

  @override
  String get patientRevokeConsentTitle => 'ஒப்புதலைத் திரும்பப் பெறவா?';

  @override
  String get patientRevokeConsentMessage =>
      'இந்த ஒப்புதலைச் சார்ந்த புதிய செயலாக்கம் நிறுத்தப்படும். அசல் பதிவு சான்றாக வைத்திருக்கப்படும்.';

  @override
  String get patientRevoke => 'திரும்பப் பெறு';

  @override
  String get patientConsentRevoked => 'ஒப்புதல் திரும்பப் பெறப்பட்டது.';

  @override
  String get patientPurpose => 'நோக்கம்';

  @override
  String get patientDescribePurpose => 'நோக்கத்தை விவரிக்கவும்';

  @override
  String get patientTheDecision => 'முடிவு';

  @override
  String get patientDecisionAgreed => 'ஒப்புக்கொண்டார்';

  @override
  String get patientDecisionDeclined => 'மறுத்தார்';

  @override
  String get patientMinorGuardianDecision =>
      'இந்த நோயாளி சிறார்: முடிவு சரிபார்க்கப்பட்ட பாதுகாவலரால் வழங்கப்பட்டதாகப் பதிவு செய்யப்படும்.';

  @override
  String get patientRecord => 'பதிவு செய்';

  @override
  String get patientConsentDataProcessing => 'தரவுச் செயலாக்கம்';

  @override
  String get patientConsentCommSms => 'SMS தொடர்பு';

  @override
  String get patientConsentCommEmail => 'மின்னஞ்சல் தொடர்பு';

  @override
  String get patientConsentCommWhatsapp => 'WhatsApp தொடர்பு';

  @override
  String get patientConsentFamilyAccess => 'குடும்ப அணுகல்';

  @override
  String get patientConsentRecordSharing => 'பதிவுப் பகிர்வு';

  @override
  String get patientConsentDocumentProcessing => 'ஆவணச் செயலாக்கம்';

  @override
  String get patientConsentAccountLinking => 'கணக்கு இணைப்பு';

  @override
  String get patientGrantorPatient => 'நோயாளி';

  @override
  String get patientGrantorGuardian => 'பாதுகாவலர்';

  @override
  String patientUploadTitle(String file) {
    return '$file பதிவேற்று';
  }

  @override
  String get patientUploadNote =>
      'நோயாளியின் ஆவண ஒப்புதல் தேவை. கோப்புகள் இந்தக் கிளினிக்கிற்கு மட்டும் தனிப்பட்ட முறையில் சேமிக்கப்படும்.';

  @override
  String get patientDocumentName => 'ஆவணத்தின் பெயர்';

  @override
  String get patientFieldSource => 'மூலம்';

  @override
  String get patientFieldAccess => 'அணுகல்';

  @override
  String get patientDocumentUploaded => 'ஆவணம் பதிவேற்றப்பட்டது.';

  @override
  String get patientDocumentsIntro =>
      'இந்தக் கிளினிக்கிற்கான அறிக்கைகள் மற்றும் பதிவுகள். ஒவ்வொரு முறையும் அணுகல் சரிபார்க்கப்பட்டுப் பதிவு செய்யப்படும்.';

  @override
  String get patientUploadDocument => 'ஆவணத்தைப் பதிவேற்று';

  @override
  String get patientDocumentsLoadError => 'ஆவணங்களை ஏற்ற முடியவில்லை';

  @override
  String get patientNoDocuments => 'ஆவணங்கள் இல்லை';

  @override
  String get patientNoDocumentsMessage =>
      'வெளி அறிக்கை அல்லது ஸ்கேன் செய்த பதிவைப் பதிவேற்றவும்.';

  @override
  String get patientFileSize => 'அளவு';

  @override
  String patientFileSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get patientUploaded => 'பதிவேற்றப்பட்டது';

  @override
  String get patientRemoveDocumentTitle => 'ஆவணத்தை அகற்றவா?';

  @override
  String get patientRemoveDocumentMessage =>
      'இது பட்டியலிலிருந்து மறைக்கப்படும். சேமித்த கோப்பு கிளினிக்கின் தக்கவைப்புக் கொள்கையின்படி வைத்திருக்கப்படும்.';

  @override
  String get patientDocumentRemoved => 'ஆவணம் அகற்றப்பட்டது.';

  @override
  String get patientRestricted => 'கட்டுப்படுத்தப்பட்டது';

  @override
  String get patientAccountLink => 'நோயாளி கணக்கு இணைப்பு';

  @override
  String get patientLinkedToAccount => 'நோயாளி கணக்குடன் இணைக்கப்பட்டது';

  @override
  String get patientLinkingInfo =>
      'இணைப்பதால் நோயாளி இந்தக் கிளினிக்கில் உள்ள தமது தகவல்களைச் செயலியில் பார்க்கலாம். இது இந்தப் பதிவை வேறு கிளினிக்குடன் ஒருபோதும் பகிராது; பொருந்தும் தொலைபேசி எண்ணோ மின்னஞ்சலோ எதையும் இணைக்காது.';

  @override
  String get patientIssueLinkCode => 'இணைப்புக் குறியீட்டை வழங்கு';

  @override
  String get patientIssueCode => 'குறியீட்டை வழங்கு';

  @override
  String get patientIssueCodeNote =>
      'முதலில் நோயாளியின் அடையாளத்தை நேரில் சரிபார்க்கவும். சரிபார்க்கப்பட்ட மின்னஞ்சலுடன் நோயாளி தமது செயலியில் குறியீட்டை உள்ளிடுவார். இது ஒருமுறை மட்டுமே செல்லும், 24 மணி நேரத்தில் காலாவதியாகும்.';

  @override
  String get patientHowIdentified => 'அவரை எவ்வாறு அடையாளம் கண்டீர்கள்?';

  @override
  String get patientConfirmIdentity => 'அடையாளச் சரிபார்ப்பை உறுதிப்படுத்து';

  @override
  String get patientConfirmIdentityMessage =>
      'இந்த நோயாளியை நேரில் அடையாளம் கண்டேன்; அவர் தமது கணக்கை இணைக்கக் கேட்டார்.';

  @override
  String get patientConfirmAndIssue => 'உறுதிசெய்து வழங்கு';

  @override
  String get patientUnlinkAccount => 'கணக்கு இணைப்பை நீக்கு';

  @override
  String get patientUnlinkTitle => 'நோயாளி கணக்கு இணைப்பை நீக்கவா?';

  @override
  String get patientUnlinkMessage =>
      'கிளினிக் இந்தப் பதிவை வைத்திருக்கும். நோயாளியைப் பின்னர் மீண்டும் இணைக்கலாம்.';

  @override
  String get patientUnlink => 'இணைப்பை நீக்கு';

  @override
  String get patientAccountUnlinked => 'கணக்கு இணைப்பு நீக்கப்பட்டது.';

  @override
  String get patientFamilyDependents => 'குடும்பம் மற்றும் சார்ந்தோர்';

  @override
  String get patientFamilyInfo =>
      'குடும்ப உறவுகள் நோயாளியின் சொந்தக் கணக்கைச் சேர்ந்தவை, நோயாளியே செயலியில் நிர்வகிப்பார். கிளினிக்குகள் உறவு விவரங்களைப் பார்ப்பதில்லை; உறவுமுறை இந்தப் பதிவுக்கு அணுகலை ஒருபோதும் தராது.';

  @override
  String get patientLinkCode => 'இணைப்புக் குறியீடு';

  @override
  String get patientLinkCodeWarning =>
      'ஒருமுறை மட்டுமே காட்டப்படும். நோயாளியிடம் நேரில் கொடுக்கவும்; செய்தியாக அனுப்ப வேண்டாம்.';

  @override
  String patientExpires(String when) {
    return '$when அன்று காலாவதியாகும்';
  }

  @override
  String get actionCopy => 'நகலெடு';

  @override
  String get patientAuditIntro =>
      'யார் எதை எப்போது செய்தார். பதிவுகளில் குறிப்புகள் மட்டுமே இருக்கும், மருத்துவ உள்ளடக்கம் ஒருபோதும் இல்லை.';

  @override
  String get patientAuditLoadError => 'தணிக்கை வரலாற்றை ஏற்ற முடியவில்லை';

  @override
  String get patientNoEntries => 'பதிவுகள் இல்லை';

  @override
  String get patientNothingRecordedYet =>
      'இன்னும் எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String patientTwoParts(String a, String b) {
    return '$a · $b';
  }

  @override
  String get patientOptCondition => 'நோய்நிலை';

  @override
  String get patientOptChronicCondition => 'நாள்பட்ட நோய்';

  @override
  String get patientOptPreviousIllness => 'முந்தைய நோய்';

  @override
  String get patientOptSurgery => 'அறுவை சிகிச்சை';

  @override
  String get patientOptHospitalization => 'மருத்துவமனையில் சேர்க்கை';

  @override
  String get patientOptFamilyHistory => 'குடும்ப வரலாறு';

  @override
  String get patientOptImmunization => 'தடுப்பூசி';

  @override
  String get patientOptLifestyle => 'வாழ்க்கை முறை';

  @override
  String get patientOptEnteredInError => 'தவறாகப் பதிவு செய்யப்பட்டது';

  @override
  String get patientOptDrug => 'மருந்து';

  @override
  String get patientOptFood => 'உணவு';

  @override
  String get patientOptEnvironmental => 'சுற்றுச்சூழல்';

  @override
  String get patientOptInsect => 'பூச்சி';

  @override
  String get patientOptLatex => 'லேடெக்ஸ்';

  @override
  String get patientOptOther => 'மற்றவை';

  @override
  String get patientOptMild => 'லேசானது';

  @override
  String get patientOptModerate => 'மிதமானது';

  @override
  String get patientOptSevere => 'தீவிரமானது';

  @override
  String get patientOptUnknown => 'தெரியவில்லை';

  @override
  String get patientOptCurrent => 'தற்போது';

  @override
  String get patientOptDiscontinued => 'நிறுத்தப்பட்டது';

  @override
  String get patientOptMedical => 'மருத்துவம்';

  @override
  String get patientOptAllergy => 'ஒவ்வாமை';

  @override
  String get patientOptSpecialAssistance => 'சிறப்பு உதவி';

  @override
  String get patientOptCommunication => 'தொடர்பாடல்';

  @override
  String get patientOptAdministrative => 'நிர்வாகம்';

  @override
  String get patientOptInfo => 'தகவல்';

  @override
  String get patientOptWarning => 'எச்சரிக்கை';

  @override
  String get patientOptCritical => 'மிக முக்கியம்';

  @override
  String get patientOptPatientReported => 'நோயாளி தெரிவித்தது';

  @override
  String get patientOptCaregiverReported => 'பராமரிப்பாளர் தெரிவித்தது';

  @override
  String get patientOptClinicRecorded => 'கிளினிக் பதிவு செய்தது';

  @override
  String get patientOptImported => 'இறக்குமதி செய்யப்பட்டது';

  @override
  String get patientOptPreviousReport => 'முந்தைய அறிக்கை';

  @override
  String get patientOptLabReport => 'ஆய்வக அறிக்கை';

  @override
  String get patientOptScannedRecord => 'ஸ்கேன் செய்த பதிவு';

  @override
  String get patientOptReferral => 'பரிந்துரைக் கடிதம்';

  @override
  String get patientOptPatientPrescription => 'நோயாளியின் மருந்துச் சீட்டு';

  @override
  String get patientOptPatientProvided => 'நோயாளி வழங்கியது';

  @override
  String get patientOptExternalClinic => 'வெளி கிளினிக்';

  @override
  String get patientOptClinicScanned => 'கிளினிக் ஸ்கேன் செய்தது';

  @override
  String get patientOptNormal => 'சாதாரணம்';

  @override
  String complianceRegistersCount(String count) {
    return 'பதிவேடுகள்: $count';
  }

  @override
  String complianceAwaitingLegalCount(String count) {
    return 'சட்ட சரிபார்ப்புக்குக் காத்திருப்பவை: $count';
  }

  @override
  String complianceEvidenceAwaitingCount(String count) {
    return 'மதிப்பாய்வுக்குக் காத்திருக்கும் ஆதாரங்கள்: $count';
  }

  @override
  String complianceConfirmedApplicabilitiesCount(String count) {
    return 'உறுதிசெய்யப்பட்ட பொருந்துதல்கள்: $count';
  }

  @override
  String complianceClinicSubtitle(String clinic, String country) {
    return 'கிளினிக் $clinic · நாடு $country';
  }

  @override
  String get complianceCountryNotAssigned => 'ஒதுக்கப்படவில்லை';

  @override
  String complianceJurisdictionChip(String country, String jurisdiction) {
    return '$country · $jurisdiction';
  }

  @override
  String complianceQueueTitle(String requirement, String register) {
    return '$requirement · $register';
  }

  @override
  String get subscriptionsTitle => 'சந்தாக்கள்';

  @override
  String get subscriptionsSubtitle =>
      'ஒவ்வொரு கிளினிக்கின் திட்டம், காலம் மற்றும் நிலை. நிர்வாகிகளால் நிர்வகிக்கப்படுகிறது; ஆன்லைன் கட்டணங்கள் இன்னும் இணைக்கப்படவில்லை.';

  @override
  String get subscriptionsNounMany => 'சந்தாக்கள்';

  @override
  String get subscriptionsNounOne => 'சந்தா';

  @override
  String get subscriptionsOnTrial => 'சோதனைக் காலத்தில்';

  @override
  String get fieldDateRange => 'தேதி வரம்பு';

  @override
  String get subscriptionsAllPlans => 'அனைத்து திட்டங்களும்';

  @override
  String get subscriptionsEmptyTitle => 'இன்னும் சந்தாக்கள் இல்லை';

  @override
  String get subscriptionsEmptyMessage =>
      'சந்தாவை உருவாக்க, அங்கீகரிக்கப்பட்ட கிளினிக்குக்கு ஒரு திட்டத்தை ஒதுக்கவும்.';

  @override
  String subscriptionRowSemantic(String clinic, String status) {
    return '$clinic சந்தா, $status';
  }

  @override
  String get fieldStarted => 'தொடங்கியது';

  @override
  String subscriptionLapsed(String when) {
    return 'காலாவதியானது $when';
  }

  @override
  String subscriptionRecorded(String status) {
    return 'பதிவான நிலை: $status';
  }

  @override
  String get subscriptionAuditNote => 'இது தணிக்கைப் பதிவில் சேமிக்கப்படும்.';

  @override
  String get subscriptionExtendTrial => 'சோதனைக் காலத்தை நீட்டி';

  @override
  String subscriptionExtendTrialBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'சோதனைக் காலத்தை $days நாட்கள் நீட்டி',
      one: 'சோதனைக் காலத்தை 1 நாள் நீட்டி',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionExtend => 'நீட்டி';

  @override
  String get subscriptionTrialExtended => 'சோதனைக் காலம் நீட்டிக்கப்பட்டது.';

  @override
  String get subscriptionRenew => 'புதுப்பி';

  @override
  String get subscriptionRenewed => 'சந்தா புதுப்பிக்கப்பட்டது.';

  @override
  String get subscriptionMarkPastDue => 'தவணை கடந்ததாகக் குறி';

  @override
  String get subscriptionMarkedPastDue => 'தவணை கடந்ததாகக் குறிக்கப்பட்டது.';

  @override
  String get subscriptionChangePlan => 'திட்டத்தை மாற்று';

  @override
  String get subscriptionPlanChanged => 'திட்டம் மாற்றப்பட்டது.';

  @override
  String get subscriptionSuspendTitle => 'சந்தாவை இடைநிறுத்து';

  @override
  String get subscriptionSuspended => 'சந்தா இடைநிறுத்தப்பட்டது.';

  @override
  String get subscriptionCancelTitle => 'சந்தாவை ரத்து செய்';

  @override
  String get subscriptionCancelled => 'சந்தா ரத்து செய்யப்பட்டது.';

  @override
  String subscriptionTreatedExpired(String status) {
    return 'பதிவான நிலை \"$status\", ஆனால் முடிவுத் தேதி கடந்துவிட்டதால் இது காலாவதியானதாகக் கருதப்படுகிறது. அணுகலை மீட்டெடுக்கப் புதுப்பிக்கவும்.';
  }

  @override
  String get subscriptionTermsSection =>
      'நிபந்தனைகள் (ஒதுக்கிய நேரத்தில் இருந்தபடி)';

  @override
  String get fieldTenant => 'கிளினிக் கணக்கு';

  @override
  String get fieldTrialEnds => 'சோதனைக் காலம் முடிவு';

  @override
  String get fieldCancellationReason => 'ரத்து செய்த காரணம்';

  @override
  String get fieldPreviousSubscription => 'முந்தைய சந்தா';

  @override
  String get subscriptionOverridesTitle => 'உரிமை மாற்றங்கள்';

  @override
  String get subscriptionSaveOverrides => 'உரிமை மாற்றங்களைச் சேமி';

  @override
  String get subscriptionOverridesSaved => 'மாற்றங்கள் சேமிக்கப்பட்டன.';

  @override
  String get subscriptionNoOverrides =>
      'எதுவும் இல்லை. திட்டத்தின் இயல்புநிலைகள் பொருந்தும்.';

  @override
  String get valueEnabled => 'இயக்கப்பட்டது';

  @override
  String get valueDisabled => 'முடக்கப்பட்டது';

  @override
  String get subscriptionHistory => 'வரலாறு';

  @override
  String get subscriptionDaysField => 'நாட்கள் (1–90)';

  @override
  String get subscriptionDaysInvalid => '1 முதல் 90 வரை உள்ளிடவும்.';

  @override
  String get subscriptionChooseNewPlan => 'புதிய திட்டத்தைத் தேர்ந்தெடு';

  @override
  String get subscriptionPlanDefault => 'திட்ட இயல்புநிலை';

  @override
  String get importPluralPatients => 'நோயாளிகள்';

  @override
  String get importPluralDoctors => 'மருத்துவர்கள்';

  @override
  String get importPluralStaff => 'பணியாளர்கள்';

  @override
  String get importPluralServices => 'சேவைகள்';

  @override
  String get importPluralAppointmentTypes => 'சந்திப்பு வகைகள்';

  @override
  String get importNounPatient => 'நோயாளி';

  @override
  String get importNounDoctor => 'மருத்துவர்';

  @override
  String get importNounStaff => 'பணியாளர்';

  @override
  String get importNounService => 'சேவை';

  @override
  String get importNounAppointmentType => 'சந்திப்பு வகை';

  @override
  String get importListStaff => 'பணியாளர்கள்';

  @override
  String get importListServices => 'சேவைகள் மற்றும் கட்டணங்கள்';

  @override
  String importCountPatients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நோயாளிகள்',
      one: '1 நோயாளி',
    );
    return '$_temp0';
  }

  @override
  String importCountDoctors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மருத்துவர்கள்',
      one: '1 மருத்துவர்',
    );
    return '$_temp0';
  }

  @override
  String importCountStaff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பணியாளர்கள்',
      one: '1 பணியாளர்',
    );
    return '$_temp0';
  }

  @override
  String importCountServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சேவைகள்',
      one: '1 சேவை',
    );
    return '$_temp0';
  }

  @override
  String importCountAppointmentTypes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சந்திப்பு வகைகள்',
      one: '1 சந்திப்பு வகை',
    );
    return '$_temp0';
  }

  @override
  String get importTemplateDownloaded => 'வார்ப்புரு பதிவிறக்கப்பட்டது.';

  @override
  String get importReportDownloaded => 'அறிக்கை பதிவிறக்கப்பட்டது.';

  @override
  String get importCouldNotSave => 'கோப்பைச் சேமிக்க முடியவில்லை.';

  @override
  String get importNothingHereTitle => 'இங்கே இறக்குமதி செய்ய எதுவும் இல்லை';

  @override
  String get importTypeMissing => 'இந்த இறக்குமதி வகை இல்லை.';

  @override
  String importTitle(String plural) {
    return '$plural இறக்குமதி';
  }

  @override
  String importSubtitle(String plural) {
    return 'ஒரு CSV கோப்பிலிருந்து பல $plural ஒரே நேரத்தில் சேர்க்கவும். ஒவ்வொரு வரிசையும் கைமுறையாகச் சேர்ப்பது போலவே சரிபார்க்கப்படும்.';
  }

  @override
  String importBackTo(String list) {
    return '$list பக்கத்துக்குத் திரும்பு';
  }

  @override
  String get importStep1 => '1. வார்ப்புருவைப் பதிவிறக்கவும்';

  @override
  String importTemplateHelp(String noun) {
    return 'ஒவ்வொரு $nounக்கும் ஒரு வரிசையை நிரப்பி, கோப்பை CSV ஆகச் சேமிக்கவும் (Excel இல்: File → Save As → \"CSV UTF-8\"). தலைப்பு வரிசையை நீக்க வேண்டாம். # இல் தொடங்கும் வரிசைகள் புறக்கணிக்கப்படும். தேதிகள் YYYY-MM-DD வடிவில்; ஒரே கலத்தில் பல மதிப்புகளை \";\" கொண்டு பிரிக்கவும்.';
  }

  @override
  String importSeats(String limit, String plural, String used) {
    return 'உங்கள் திட்டத்தில் $limit $plural அனுமதிக்கப்படுகிறது; $used பயன்பாட்டில் உள்ளன. வரம்பைத் தாண்டிய வரிசைகள் இறக்குமதி செய்யப்படாது.';
  }

  @override
  String get importDownloadTemplate => 'வார்ப்புருவைப் பதிவிறக்கு';

  @override
  String importColumnGuide(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நெடுவரிசை வழிகாட்டி ($count நெடுவரிசைகள்)',
      one: 'நெடுவரிசை வழிகாட்டி (1 நெடுவரிசை)',
    );
    return '$_temp0';
  }

  @override
  String get importColColumn => 'நெடுவரிசை';

  @override
  String get importColRequired => 'கட்டாயம்';

  @override
  String get importColWhatToEnter => 'என்ன உள்ளிட வேண்டும்';

  @override
  String importValues(String values) {
    return 'மதிப்புகள்: $values.';
  }

  @override
  String importBranchesYouCanUse(String list) {
    return 'நீங்கள் பயன்படுத்தக்கூடிய கிளைகள்: $list.';
  }

  @override
  String get importStep2 => '2. உங்கள் கோப்பைப் பதிவேற்றவும்';

  @override
  String get importChooseCsv => 'CSV கோப்பைத் தேர்ந்தெடு';

  @override
  String get importChooseAnother => 'வேறு கோப்பைத் தேர்ந்தெடு';

  @override
  String importFileLine(String name, String count) {
    return '$name · $count';
  }

  @override
  String get importCheckingRows => 'வரிசைகள் சரிபார்க்கப்படுகின்றன';

  @override
  String importProgress(String label, int done, int total) {
    return '$label: $total இல் $done';
  }

  @override
  String get importStep3 => '3. சரிபார்த்து இறக்குமதி செய்யவும்';

  @override
  String importReadyCount(int count) {
    return '$count இறக்குமதிக்குத் தயார்';
  }

  @override
  String importNeedFixingCount(int count) {
    return '$count திருத்தம் தேவை';
  }

  @override
  String get importFixingHelp =>
      'திருத்தம் தேவைப்படும் வரிசைகள் இறக்குமதி செய்யப்படாது. அவற்றைப் பதிவிறக்கி, பிழைகளைச் சரிசெய்து, பிறகு அந்தக் கோப்பை இறக்குமதி செய்யவும்.';

  @override
  String get importDownloadProblems =>
      'திருத்தம் தேவைப்படும் வரிசைகளைப் பதிவிறக்கு';

  @override
  String get importConsent =>
      'இந்தக் கோப்பில் உள்ள ஒவ்வொரு நோயாளியும் (அல்லது சிறாரின் பாதுகாவலர்) ஒப்புதல் நெடுவரிசைகளில் பதிவு செய்தபடி, கிளினிக் தங்கள் தரவைச் செயலாக்க ஒப்புக்கொண்டதை உறுதிசெய்கிறேன்.';

  @override
  String get importNothingToImport => 'இறக்குமதி செய்ய எதுவும் இல்லை';

  @override
  String importAction(String count) {
    return '$count இறக்குமதி செய்';
  }

  @override
  String get importColLine => 'வரி';

  @override
  String get importColProblem => 'பிரச்சினை';

  @override
  String importShowingFirst(int shown, int total) {
    return 'முதல் $shown காட்டப்படுகின்றன. பதிவிறக்கத்தில் அனைத்து $total உள்ளன.';
  }

  @override
  String get importImporting => 'இறக்குமதியாகிறது…';

  @override
  String get importFinished => 'இறக்குமதி முடிந்தது';

  @override
  String get importImportingRows => 'வரிசைகள் இறக்குமதியாகின்றன';

  @override
  String get importKeepOpen =>
      'இறக்குமதி முடியும் வரை இந்தப் பக்கத்தைத் திறந்தே வைத்திருக்கவும்.';

  @override
  String get importStopping => 'இந்தப் பகுதிக்குப் பிறகு நிறுத்தப்படும்…';

  @override
  String get importStop => 'நிறுத்து';

  @override
  String importSummaryImported(String count) {
    return '$count இறக்குமதி செய்யப்பட்டன.';
  }

  @override
  String importSummaryFailed(int count) {
    return '$count இறக்குமதி செய்ய முடியவில்லை.';
  }

  @override
  String importSummarySkipped(int count) {
    return '$count திருத்தம் தேவைப்பட்டதால் தவிர்க்கப்பட்டன.';
  }

  @override
  String importSummaryNotSent(int count) {
    return '$count அனுப்பப்படவில்லை (நிறுத்தப்பட்டது).';
  }

  @override
  String importFailureKept(String error) {
    return '$error இதுவரை இறக்குமதி செய்யப்பட்ட வரிசைகள் வைத்திருக்கப்படும்; கீழே உள்ள அறிக்கை அவற்றைப் பட்டியலிடுகிறது.';
  }

  @override
  String get importDownloadNotImported =>
      'இறக்குமதியாகாத வரிசைகளைப் பதிவிறக்கு';

  @override
  String importView(String plural) {
    return '$plural பார்';
  }

  @override
  String get importAnother => 'வேறு கோப்பை இறக்குமதி செய்';

  @override
  String get importRecent => 'சமீபத்திய இறக்குமதிகள்';

  @override
  String get importColStarted => 'தொடங்கியது';

  @override
  String get importColFile => 'கோப்பு';

  @override
  String get importColBy => 'செய்தவர்';

  @override
  String get importColImported => 'இறக்குமதியானவை';

  @override
  String get importColNotImported => 'இறக்குமதியாகாதவை';

  @override
  String get importStatusFinished => 'முடிந்தது';

  @override
  String get importStatusNotFinished => 'முடியவில்லை';

  @override
  String get importErrNotCsv =>
      '.csv கோப்பைத் தேர்ந்தெடுக்கவும். Excel இல் File → Save As → \"CSV UTF-8\" பயன்படுத்தவும்.';

  @override
  String get importErrTooLarge =>
      'கோப்பு 2 MB ஐ விடப் பெரியது. அதைச் சிறிய கோப்புகளாகப் பிரிக்கவும்.';

  @override
  String importErrUnreadable(String detail) {
    return 'கோப்பைப் படிக்க முடியவில்லை: $detail';
  }

  @override
  String importErrUnreadableLine(int line, String detail) {
    return 'கோப்பைப் படிக்க முடியவில்லை (வரி $line): $detail';
  }

  @override
  String get importErrNoRows =>
      'கோப்பில் இறக்குமதி செய்ய வரிசைகள் இல்லை. # இல் தொடங்கும் வரிசைகள் புறக்கணிக்கப்படும்.';

  @override
  String importErrTooManyRows(int rows, int max) {
    return 'கோப்பில் $rows வரிசைகள் உள்ளன; ஒரே நேரத்தில் அதிகபட்சம் $max இறக்குமதி செய்யலாம். அதைச் சிறிய கோப்புகளாகப் பிரிக்கவும்.';
  }

  @override
  String importDuplicate(String columns, int line) {
    return 'வரி $line இல் உள்ள அதே $columns.';
  }

  @override
  String commonAndJoin(String first, String second) {
    return '$first மற்றும் $second';
  }

  @override
  String get notifSubtitle => 'இந்த கிளினிக் தொடர்பாக உங்களுக்கான செய்திகள்.';

  @override
  String get notifMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get notifAllMarkedRead => 'அனைத்தும் படித்ததாகக் குறிக்கப்பட்டன';

  @override
  String get notifPreferences => 'விருப்பங்கள்';

  @override
  String notifUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'படிக்காதவை: $count',
    );
    return '$_temp0';
  }

  @override
  String notifUnreadCapped(int count) {
    return 'படிக்காதவை: $count+';
  }

  @override
  String get notifEmptyTitle => 'அறிவிப்புகள் இல்லை';

  @override
  String get notifEmptyMessage =>
      'சந்திப்புகள், அறிக்கைகள் மற்றும் கிளினிக் பற்றிய புதிய செய்திகள் இங்கே தோன்றும்.';

  @override
  String get notifDismiss => 'நிராகரி';

  @override
  String get notifDismissed => 'நிராகரிக்கப்பட்டது';

  @override
  String get notifPrefsSaved => 'விருப்பங்கள் சேமிக்கப்பட்டன';

  @override
  String get notifPrefsTitle => 'அறிவிப்பு விருப்பங்கள்';

  @override
  String get notifPrefsSubtitle =>
      'சேவைச் செய்திகள் எப்போதும் உங்கள் அறிவிப்பு மையத்தில் தோன்றும். அவற்றில் எவை புஷ், மின்னஞ்சல், SMS அல்லது WhatsApp மூலமும் வர வேண்டும் என்பதை நீங்கள் தேர்வு செய்யலாம்.';

  @override
  String get notifChannels => 'வழிகள்';

  @override
  String get notifPush => 'புஷ் அறிவிப்புகள்';

  @override
  String get notifChannelSetupNote =>
      'உங்கள் கிளினிக் இந்த வழியை அமைத்திருந்தால் மட்டுமே பயன்படுத்தப்படும்.';

  @override
  String get notifMessages => 'செய்திகள்';

  @override
  String get notifEssentialNote =>
      'சேவைச் செய்தி: செயலியில் எப்போதும் காட்டப்படும். இந்த சுவிட்ச் கூடுதல் வழிகளைக் கட்டுப்படுத்துகிறது.';

  @override
  String get notifOptionalNote =>
      'விருப்பத்தேர்வு. நீங்கள் இயக்கினால் மட்டுமே அனுப்பப்படும்.';

  @override
  String get notifAdminTitle => 'அறிவிப்பு நிர்வாகம்';

  @override
  String get notifAdminSubtitle =>
      'இந்த கிளினிக்கிற்கான அனுப்புதல் கண்காணிப்பு, வார்ப்புருக்கள் மற்றும் வழிகள்.';

  @override
  String get notifDeliveries => 'அனுப்புதல்கள்';

  @override
  String get notifTemplates => 'வார்ப்புருக்கள்';

  @override
  String get notifHealthFailed => 'தோல்வியடைந்தவை';

  @override
  String get notifHealthRetryBacklog => 'அனுப்பக் காத்திருக்கின்றன';

  @override
  String get notifHealthConfigRequired => 'அமைப்பு தேவை';

  @override
  String get notifHealthEventsWaiting => 'காத்திருக்கும் நிகழ்வுகள்';

  @override
  String get notifSentMeaning =>
      '\"அனுப்பப்பட்டது\" என்றால் சேவை வழங்குநர் செய்தியை ஏற்றுக்கொண்டார் என்று பொருள். அந்த நபர் அதைப் பெற்றார் என்பதை இது உறுதிப்படுத்தாது.';

  @override
  String get notifFilterByStatus => 'நிலையால் வடிகட்டு';

  @override
  String get notifDeliveriesEmptyTitle => 'அனுப்புதல்கள் இல்லை';

  @override
  String get notifDeliveriesEmptyMessage =>
      'அறிவிப்புகள் உருவாக்கப்படும்போது அனுப்புதல்கள் தோன்றும்.';

  @override
  String notifDeliveryMeta(String when, int count) {
    return '$when · முயற்சிகள் $count';
  }

  @override
  String get notifRetryTitle => 'இதை மீண்டும் அனுப்பவா?';

  @override
  String get notifRetryMessage =>
      'செய்தி அதே பெறுநருக்கு மீண்டும் அனுப்பப்படும். இது தணிக்கைப் பதிவில் சேர்க்கப்படும்.';

  @override
  String get notifRetry => 'மீண்டும் முயல்';

  @override
  String get notifRetryStarted => 'மீண்டும் முயற்சி தொடங்கியது';

  @override
  String get notifNewTemplate => 'புதிய வார்ப்புரு';

  @override
  String notifTemplateNote(
    String clinicNameToken,
    String doctorNameToken,
    String dateToken,
    String timeToken,
  ) {
    return 'நிகழ்வு அனுமதிக்கும் இடங்களில் $clinicNameToken, $doctorNameToken, $dateToken, $timeToken ஆகியவற்றைப் பயன்படுத்தவும். செய்தியில் மருத்துவ விவரங்களை ஒருபோதும் சேர்க்க வேண்டாம்.';
  }

  @override
  String get notifEvent => 'நிகழ்வு';

  @override
  String get notifChannel => 'வழி';

  @override
  String get notifLanguageCode => 'மொழி (2 எழுத்துகள்)';

  @override
  String get notifSubject => 'பொருள்';

  @override
  String get notifMessage => 'செய்தி';

  @override
  String get notifTemplateCreated => 'வார்ப்புரு உருவாக்கப்பட்டது';

  @override
  String notifTemplateBuiltIn(String version) {
    return 'உள்ளமைந்தது · பதிப்பு $version';
  }

  @override
  String notifTemplateClinic(String version) {
    return 'இந்த கிளினிக் · பதிப்பு $version';
  }

  @override
  String get notifPreview => 'முன்னோட்டம்';

  @override
  String get notifEditTemplate => 'வார்ப்புருவைத் திருத்து';

  @override
  String notifEditTemplateNote(int version) {
    return 'சேமித்தால் பதிப்பு $version உருவாகும். முந்தைய பதிப்புகள் வைக்கப்படும்.';
  }

  @override
  String get notifTemplateSaved => 'வார்ப்புரு சேமிக்கப்பட்டது';

  @override
  String get notifChannelPaused =>
      'இடைநிறுத்தப்பட்டது: வரிசையில் உள்ள செய்திகள் காத்திருக்கும்';

  @override
  String get notifChannelConfigured => 'அமைக்கப்பட்டது';

  @override
  String get notifChannelNotConfigured =>
      'அமைப்பு தேவை: இந்தச் சூழலுக்கு எந்த வழங்குநரும் அமைக்கப்படவில்லை';

  @override
  String get notifChannelResumed => 'வழி மீண்டும் தொடங்கப்பட்டது';

  @override
  String get notifChannelPausedDone => 'வழி இடைநிறுத்தப்பட்டது';

  @override
  String get notifResume => 'மீண்டும் தொடங்கு';

  @override
  String get notifPause => 'இடைநிறுத்து';

  @override
  String get notifChannelInApp => 'செயலியில்';

  @override
  String get notifChannelPush => 'புஷ்';

  @override
  String get notifChannelEmail => 'மின்னஞ்சல்';

  @override
  String get notifChannelSms => 'SMS';

  @override
  String get notifChannelWhatsapp => 'WhatsApp';

  @override
  String get notifEventAppointmentBooked => 'சந்திப்பு முன்பதிவு செய்யப்பட்டது';

  @override
  String get notifEventAppointmentConfirmed => 'சந்திப்பு உறுதிசெய்யப்பட்டது';

  @override
  String get notifEventAppointmentRescheduled =>
      'சந்திப்பு மறுதிட்டமிடப்பட்டது';

  @override
  String get notifEventAppointmentCancelled => 'சந்திப்பு ரத்து செய்யப்பட்டது';

  @override
  String get notifEventAppointmentReminder => 'சந்திப்பு நினைவூட்டல்';

  @override
  String get notifEventTokenGenerated => 'டோக்கன் உருவாக்கப்பட்டது';

  @override
  String get notifEventDoctorCalling => 'மருத்துவர் அழைக்கிறார்';

  @override
  String get notifEventQueueChanged => 'வரிசை மாறியது';

  @override
  String get notifEventSummaryAvailable => 'சுருக்கம் கிடைக்கிறது';

  @override
  String get notifEventPrescriptionAvailable => 'மருந்துச் சீட்டு கிடைக்கிறது';

  @override
  String get notifEventReportAvailable => 'அறிக்கை கிடைக்கிறது';

  @override
  String get notifEventFollowupReminder => 'தொடர் சந்திப்பு நினைவூட்டல்';

  @override
  String get notifEventInvoiceGenerated => 'விலைப்பட்டியல் உருவாக்கப்பட்டது';

  @override
  String get notifEventPaymentReceived => 'கட்டணம் பெறப்பட்டது';

  @override
  String get notifEventRefundStatus => 'பணத்திருப்ப நிலை';

  @override
  String get notifEventLabSampleRejected => 'ஆய்வக மாதிரி நிராகரிக்கப்பட்டது';

  @override
  String get notifEventSecurityEvent => 'பாதுகாப்பு நிகழ்வு';

  @override
  String get notifEventComplianceExpiry => 'இணக்கக் காலாவதி';

  @override
  String get notifEventClinicAnnouncement => 'கிளினிக் அறிவிப்பு';

  @override
  String get countryWarnNeverReviewed => 'இன்னும் பரிசீலிக்கப்படவில்லை';

  @override
  String get countryWarnNoReviewSources => 'பரிசீலனை ஆதாரங்கள் பதிவாகவில்லை';

  @override
  String get countryWarnNoTimezone => 'பரிந்துரைக்கப்பட்ட நேர மண்டலம் இல்லை';

  @override
  String get countryWarnNoCurrencies =>
      'ஆதரிக்கப்படும் நாணயங்கள் பட்டியலிடப்படவில்லை';

  @override
  String get countryWarnPostalPattern =>
      'அஞ்சல் குறியீடு தேவை, ஆனால் வடிவம் அமைக்கப்படவில்லை';

  @override
  String get countryWarnNoNativeName => 'சொந்த மொழிப் பெயர் இல்லை';

  @override
  String get countryWarnInvalidProfile =>
      'சேமிக்கப்பட்ட சுயவிவரம் செல்லாது; பதிவுசெய்தலில் மறைக்கப்பட்டுள்ளது';

  @override
  String get countriesTitle => 'நாடுகள்';

  @override
  String get countriesSubtitle =>
      'புதிய கிளினிக்குகள் எங்கே பதிவு செய்யலாம். கிளினிக்கின் சட்டப்பூர்வ நாடு அங்கீகாரத்தின்போது நிர்ணயிக்கப்படும்; தணிக்கை செய்யப்பட்ட மாற்றத்தின் மூலம் மட்டுமே திருத்த முடியும்.';

  @override
  String get countriesBackfillReport => 'நிரப்புதல் அறிக்கை';

  @override
  String get countriesSeed => 'இந்தியா, UAE சுயவிவரங்களைச் சேர்';

  @override
  String get countriesSeeded =>
      'அடிப்படைச் சுயவிவரங்கள் சரிபார்க்கப்பட்டன. ஏற்கனவே உள்ள சுயவிவரங்கள் மாற்றப்படவில்லை.';

  @override
  String get countriesEmptyTitle => 'இன்னும் நாடுகள் இல்லை';

  @override
  String get countriesEmptyMessage =>
      'பரிசீலிக்கப்பட்ட இந்தியா, UAE சுயவிவரங்களைச் சேர்க்கவும், அல்லது API மூலம் ஒரு நாட்டைச் சேர்க்கவும்.';

  @override
  String get countryUpdated => 'நாடு புதுப்பிக்கப்பட்டது.';

  @override
  String countryNameCode(String name, String code) {
    return '$name ($code)';
  }

  @override
  String get countryOnboardingOpen => 'பதிவு திறந்துள்ளது';

  @override
  String get countryOnboardingPaused => 'பதிவு இடைநிறுத்தப்பட்டது';

  @override
  String get countryInvalid => 'செல்லாதது';

  @override
  String countryVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String countryActiveClinics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செயலில் உள்ள கிளினிக்குகள்',
      one: '1 செயலில் உள்ள கிளினிக்',
    );
    return '$_temp0';
  }

  @override
  String get countryPauseOnboarding => 'பதிவை இடைநிறுத்து';

  @override
  String get countryOpenOnboarding => 'பதிவைத் திற';

  @override
  String get countryPauseOnboardingTitle => 'பதிவை இடைநிறுத்தவா?';

  @override
  String get countryOpenOnboardingTitle => 'பதிவைத் திறக்கவா?';

  @override
  String get countryPauseOnboardingMessage =>
      'புதிய கிளினிக்குகள் இந்த நாட்டைத் தேர்ந்தெடுக்க முடியாது. ஏற்கனவே உள்ள கிளினிக்குகள் பாதிக்கப்படாது.';

  @override
  String get countryOpenOnboardingMessage =>
      'புதிய கிளினிக்குகள் இந்த நாட்டைத் தேர்ந்தெடுக்கலாம். முதலில் பரிசீலனை தேதி மற்றும் ஆதாரங்கள் பதிவு செய்யப்பட வேண்டும்.';

  @override
  String get countryDisableBlocked =>
      'கிளினிக்குகள் இந்த நாட்டைப் பயன்படுத்தும்போது அனுமதியில்லை.';

  @override
  String get countryDisableHint => 'இந்த நாட்டை முடக்கு.';

  @override
  String get countryDisable => 'முடக்கு';

  @override
  String countryDisableTitle(String code) {
    return '$code-ஐ முடக்கவா?';
  }

  @override
  String get countryDisableMessage =>
      'இந்த நாட்டை இனி பயன்படுத்த முடியாது. எந்த கிளினிக்கும் இதைப் பயன்படுத்தவில்லை.';

  @override
  String get backfillTitle => 'நாடு நிரப்புதல் அறிக்கை';

  @override
  String get backfillSubtitle =>
      'சோதனை ஓட்டம்: சட்டப்பூர்வ நாடு இல்லாத கிளினிக்குகளை விண்ணப்பதாரர் உள்ளிட்ட தகவலைக் கொண்டு வகைப்படுத்துகிறது. கீழே ஒரு கிளினிக்குக்கு நாட்டை ஒதுக்கும் வரை எதுவும் மாறாது.';

  @override
  String get backfillBack => 'நாடுகளுக்குத் திரும்பு';

  @override
  String backfillAlreadyAssigned(String count) {
    return 'ஏற்கனவே ஒதுக்கப்பட்டவை: $count';
  }

  @override
  String backfillClass(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'உறுதிசெய்யப்பட்டது',
      'ambiguous': 'தெளிவற்றது',
      'unmapped': 'பொருத்தப்படாதது',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String backfillClassCount(String kind, String count) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'உறுதிசெய்யப்பட்டது: $count',
      'ambiguous': 'தெளிவற்றது: $count',
      'unmapped': 'பொருத்தப்படாதது: $count',
      'other': '$kind: $count',
    });
    return '$_temp0';
  }

  @override
  String get backfillNothingTitle => 'மாற்ற எதுவும் இல்லை';

  @override
  String get backfillNothingMessage =>
      'ஒவ்வொரு கிளினிக்குக்கும் ஏற்கனவே சட்டப்பூர்வ நாடு உள்ளது.';

  @override
  String backfillCandidate(String code) {
    return 'பரிந்துரை: $code';
  }

  @override
  String get backfillAssignCountry => 'நாட்டை ஒதுக்கு…';

  @override
  String get backfillCountryAssigned => 'நாடு ஒதுக்கப்பட்டது.';

  @override
  String backfillAssignTitle(String clinic) {
    return '$clinic-க்கு நாட்டை ஒதுக்கு';
  }

  @override
  String get backfillAssignInfo =>
      'இது கிளினிக்கின் சட்டப்பூர்வ நாட்டை அமைக்கும். இது தணிக்கை செய்யப்படும்; கிளினிக்கால் மாற்ற முடியாது.';

  @override
  String get backfillChooseCountry => 'ஒரு நாட்டைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get validationMin3Chars => 'குறைந்தது 3 எழுத்துகளை உள்ளிடவும்.';

  @override
  String get applyClinicTypeGeneralMedicine => 'பொது மருத்துவம்';

  @override
  String get applyClinicTypePaediatrics => 'குழந்தை மருத்துவம்';

  @override
  String get applyClinicTypeDentistry => 'பல் மருத்துவம்';

  @override
  String get applyClinicTypeDermatology => 'தோல் மருத்துவம்';

  @override
  String get applyClinicTypeGynaecology => 'மகளிர் மருத்துவம்';

  @override
  String get applyClinicTypePhysiotherapy => 'இயன்முறை மருத்துவம்';

  @override
  String get applyClinicTypeMultiSpecialty => 'பல்துறை சிறப்பு';

  @override
  String get applyClinicTypeOther => 'மற்றவை';

  @override
  String get applyThisField => 'இந்தப் புலம்';

  @override
  String get applyPostalCodeLower => 'அஞ்சல் குறியீடு';

  @override
  String applyEnterValidLabel(String label) {
    return 'சரியான $label-ஐ உள்ளிடவும்.';
  }

  @override
  String get applyUrlInvalid => 'முழு http(s) முகவரியை உள்ளிடவும்.';

  @override
  String get applyLoadingCountries => 'நாடுகள் ஏற்றப்படுகின்றன…';

  @override
  String get applyCountriesLoadFailed => 'நாடுகளை ஏற்ற முடியவில்லை.';

  @override
  String applyNoCountries(String brand) {
    return 'கிளினிக் பதிவு இன்னும் எந்த நாட்டிலும் திறக்கப்படவில்லை. $brand ஆதரவைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get applyTitle => 'உங்கள் கிளினிக்கைப் பதிவு செய்யுங்கள்';

  @override
  String get applySubtitle =>
      'உங்கள் கிளினிக்கைப் பற்றிச் சொல்லுங்கள். ஒவ்வொரு விண்ணப்பத்தையும் தள நிர்வாகி பரிசீலிப்பார். சமர்ப்பிப்பதால் இன்னும் எந்த கிளினிக்குக்கும் அணுகல் கிடைக்காது.';

  @override
  String get applyMyApplications => 'என் விண்ணப்பங்கள்';

  @override
  String get applyClinicName => 'கிளினிக் பெயர்';

  @override
  String get applyClinicType => 'கிளினிக் வகை / சிறப்புப் பிரிவு';

  @override
  String get applyRegistrationNumber => 'பதிவு எண் (இருந்தால்)';

  @override
  String get applyClinicEmail => 'கிளினிக் மின்னஞ்சல்';

  @override
  String get applyClinicPhone => 'கிளினிக் தொலைபேசி';

  @override
  String get applyWebsiteOptional => 'இணையதளம் (விருப்பத்தேர்வு)';

  @override
  String get applyDescriptionOptional => 'விளக்கம் (விருப்பத்தேர்வு)';

  @override
  String get applyAddressLine1 => 'முகவரி வரி 1';

  @override
  String get applyAddressLine2Optional => 'முகவரி வரி 2 (விருப்பத்தேர்வு)';

  @override
  String get fieldPostalCodeShort => 'அஞ்சல் குறியீடு';

  @override
  String get applyMobileNumber => 'மொபைல் எண்';

  @override
  String get applyDesignationOptional => 'தொழில்முறைப் பதவி (விருப்பத்தேர்வு)';

  @override
  String get applyNumberOfDoctors => 'மருத்துவர்களின் எண்ணிக்கை';

  @override
  String get applyNumberOfStaff => 'பணியாளர்களின் எண்ணிக்கை';

  @override
  String get applySubmit => 'விண்ணப்பத்தைச் சமர்ப்பி';

  @override
  String get reportKindQueues => 'வரிசைகள்';

  @override
  String get reportKindConsultations => 'ஆலோசனைகள்';

  @override
  String get reportNotEnoughData => 'போதுமான தரவு இல்லை';

  @override
  String get reportFromIso => 'முதல் (YYYY-MM-DD)';

  @override
  String get reportToIso => 'வரை (YYYY-MM-DD)';

  @override
  String reportDateFormatHint(String example) {
    return '$example போன்ற தேதிகளைப் பயன்படுத்தவும்.';
  }

  @override
  String get reportsSubtitle =>
      'நீங்கள் தேர்ந்தெடுக்கும் காலத்துக்கு கிளினிக்கின் சொந்தப் பதிவுகளிலிருந்து கணக்கிடப்பட்ட எண்ணிக்கைகள்.';

  @override
  String reportFreshness(String when, String from, String to, String timezone) {
    return 'கடைசியாகப் புதுப்பித்தது $when · காலம் $from முதல் $to வரை ($timezone)';
  }

  @override
  String reportLastUpdated(String when) {
    return 'கடைசியாகப் புதுப்பித்தது $when';
  }

  @override
  String get reportNoShowRate => 'வராதோர் விகிதம்';

  @override
  String get reportQueueTokens => 'வரிசை டோக்கன்கள்';

  @override
  String get reportNewRegistrations => 'புதிய பதிவுகள்';

  @override
  String get reportActivePatients => 'செயலில் உள்ள நோயாளிகள்';

  @override
  String get reportReportsPublished => 'வெளியிடப்பட்ட அறிக்கைகள்';

  @override
  String get reportGrossBilled => 'மொத்த விலைப்பட்டியல் தொகை';

  @override
  String get reportOutstandingOnInvoices =>
      'இந்த விலைப்பட்டியல்களில் நிலுவைத் தொகை';

  @override
  String get reportPerDay => 'நாள்தோறும் சந்திப்புகள்';

  @override
  String get reportOpen => 'அறிக்கையைத் திற';

  @override
  String get reportUnavailable =>
      'உங்கள் பங்கு அல்லது திட்டத்துக்குக் கிடைக்காது.';

  @override
  String get reportTruncated =>
      'பதிவுகள் அதிகம்: இந்த எண்ணிக்கைகள் முழுமையானவை அல்ல.';

  @override
  String reportPeriod(String from, String to) {
    return 'காலம் $from முதல் $to வரை';
  }

  @override
  String get reportAll => 'அனைத்து அறிக்கைகளும்';

  @override
  String get reportExportCsv => 'CSV ஏற்றுமதி';

  @override
  String get reportExportPdf => 'PDF ஏற்றுமதி';

  @override
  String get reportExportDownloadedExpiry =>
      'ஏற்றுமதி பதிவிறக்கப்பட்டது. கோப்பு இணைப்பு 6 மணி நேரத்தில் காலாவதியாகும்.';

  @override
  String get reportSummary => 'சுருக்கம்';

  @override
  String get reportTable => 'அட்டவணை';

  @override
  String get reportNoRows => 'இந்தக் காலத்தில் பதிவுகள் இல்லை.';

  @override
  String get reportHowCalculated =>
      'இந்த எண்ணிக்கைகள் எப்படிக் கணக்கிடப்படுகின்றன';

  @override
  String get reportRecentExports => 'உங்கள் சமீபத்திய ஏற்றுமதிகள்';

  @override
  String get reportNoExports => 'இன்னும் ஏற்றுமதிகள் இல்லை.';

  @override
  String reportExportRows(String when, int count) {
    return '$when · $count வரிசைகள்';
  }

  @override
  String get reportExportDownloaded => 'ஏற்றுமதி பதிவிறக்கப்பட்டது';

  @override
  String get dashGoodMorning => 'காலை வணக்கம்';

  @override
  String get dashGoodAfternoon => 'மதிய வணக்கம்';

  @override
  String get dashGoodEvening => 'மாலை வணக்கம்';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashNoShow => 'வரவில்லை';

  @override
  String get dashWalkIn => 'நேரடி வருகை';

  @override
  String dashCheckInAt(String time) {
    return 'வருகைப் பதிவு $time';
  }

  @override
  String dashWalkInToken(String token) {
    return 'நேரடி வருகை டோக்கன் $token';
  }

  @override
  String get dashOnDuty => 'பணியில்';

  @override
  String get dashOnLeave => 'விடுப்பில்';

  @override
  String get dashNoHoursSet => 'நேரம் அமைக்கப்படவில்லை';

  @override
  String get dashOffToday => 'இன்று விடுமுறை';

  @override
  String dashAway(String spans) {
    return 'இடைவேளை $spans';
  }

  @override
  String dashClosureKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'clinic_holiday': 'கிளினிக் விடுமுறை',
      'branch_closure': 'கிளை மூடப்பட்டுள்ளது',
      'emergency_unavailability': 'மூடப்பட்டுள்ளது (அவசரம்)',
      'sick_leave': 'மருத்துவ விடுப்பு',
      'personal_leave': 'தனிப்பட்ட விடுப்பு',
      'other': 'விடுப்பு',
    });
    return '$_temp0';
  }

  @override
  String dashDoctorOnLeave(String name, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'sick_leave': 'மருத்துவ விடுப்பில்',
      'personal_leave': 'தனிப்பட்ட விடுப்பில்',
      'other': 'விடுப்பில்',
    });
    return '$name $_temp0';
  }

  @override
  String dashDoctorUnavailable(String name) {
    return '$name கிடைக்கவில்லை';
  }

  @override
  String dashWithTime(String text, String from, String to) {
    return '$text $from–$to';
  }

  @override
  String dashUntil(String text, String date) {
    return '$text $date வரை';
  }

  @override
  String dashSpecialHours(String name, String spans) {
    return '$name: சிறப்பு நேரம் $spans';
  }

  @override
  String dashChangedHours(String name, String spans) {
    return '$name: மாற்றப்பட்ட நேரம் $spans';
  }

  @override
  String dashFullyBookedSuffix(String text) {
    return '$text · முழுமையாக முன்பதிவு';
  }

  @override
  String get dashFullyBooked => 'முழுமையாக முன்பதிவு';

  @override
  String get dashADoctor => 'ஒரு மருத்துவர்';

  @override
  String get dashHoliday => 'விடுமுறை';

  @override
  String get dashLeaveDay => 'விடுப்பு';

  @override
  String get dashClosed => 'மூடப்பட்டது';

  @override
  String get dashVerifyTitle => 'கிளினிக் சுயவிவரம் சரிபார்க்கப்படவில்லை.';

  @override
  String get dashVerifyText =>
      'உங்கள் சுயவிவரத்தில் உள்ள விவரங்களைச் சரிபார்க்கவும்.';

  @override
  String get dashVerifyAction => 'சரிபார்';

  @override
  String dashHoursTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மருத்துவர்களுக்கு முன்பதிவு செய்ய முடியாது',
      one: '1 மருத்துவருக்கு முன்பதிவு செய்ய முடியாது',
    );
    return '$_temp0';
  }

  @override
  String get dashHoursText => '— வாராந்திர அட்டவணை இல்லை.';

  @override
  String get dashHoursAction => 'நேரம் அமை';

  @override
  String dashClashTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முன்பதிவுகள் முரண்படுகின்றன',
      one: '1 முன்பதிவு முரண்படுகிறது',
    );
    return '$_temp0';
  }

  @override
  String get dashClashText => 'விடுப்பு அல்லது விடுமுறையுடன்.';

  @override
  String get dashReview => 'மறுபார்வை';

  @override
  String dashDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரைவு விலைப்பட்டியல்கள்',
      one: '1 வரைவு விலைப்பட்டியல்',
    );
    return '$_temp0';
  }

  @override
  String dashDraftsTitleCapped(int count) {
    return '$count+ வரைவு விலைப்பட்டியல்கள்';
  }

  @override
  String get dashDraftsText => 'இறுதி செய்யப்படவில்லை.';

  @override
  String get dashLoading => 'ஏற்றப்படுகிறது';

  @override
  String get dashLoadError => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get dashNoActiveBranch => 'செயலில் உள்ள கிளை இல்லை';

  @override
  String get dashNoActiveBranchMessage =>
      'சந்திப்புகள், மருத்துவர்கள் மற்றும் முன்பதிவுகளை இங்கே பார்க்க ஒரு கிளையைச் சேர்க்கவும் அல்லது செயல்படுத்தவும்.';

  @override
  String get dashAddBranch => 'கிளையைச் சேர்';

  @override
  String get dashWalkInButton => 'நேரடி வருகை';

  @override
  String get dashNeedsAttention => 'கவனம் தேவை';

  @override
  String get dashAppointmentsToday => 'இன்றைய சந்திப்புகள்';

  @override
  String dashAppointmentsBreakdown(int booked, int walkIns, int cancelled) {
    return '$booked முன்பதிவு · $walkIns நேரடி வருகை · $cancelled ரத்து';
  }

  @override
  String get dashNextPatient => 'அடுத்த நோயாளி';

  @override
  String get dashNoMoreToday => 'இன்று மேலும் இல்லை';

  @override
  String get dashWalkInsToday => 'இன்றைய நேரடி வருகைகள்';

  @override
  String get dashNoWalkInsYet => 'இன்னும் நேரடி வருகைகள் இல்லை';

  @override
  String dashTokenSeenAround(String token, String time) {
    return 'டோக்கன் $token · சுமார் $time மணிக்கு';
  }

  @override
  String dashSeenAround(String time) {
    return 'சுமார் $time மணிக்கு';
  }

  @override
  String get dashCollectedToday => 'இன்று வசூலானது';

  @override
  String dashPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கட்டணங்கள்',
      one: '1 கட்டணம்',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விலைப்பட்டியல்கள் வரைவில்',
      one: '1 விலைப்பட்டியல் வரைவில்',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraftCapped(int count) {
    return '$count+ விலைப்பட்டியல்கள் வரைவில்';
  }

  @override
  String get dashTodaysSchedule => 'இன்றைய அட்டவணை';

  @override
  String get dashOpenQueue => 'வரிசையைத் திற';

  @override
  String get dashNoAppointmentsToday => 'இன்று சந்திப்புகள் இல்லை';

  @override
  String get dashNoAppointmentsTodayMessage =>
      'இந்தக் கிளைக்கான முன்பதிவுகள் வரும்போது இங்கே தோன்றும்.';

  @override
  String dashShowingFirst(int count) {
    return 'முதல் $count காட்டப்படுகின்றன. முழு நாளுக்கு சந்திப்புகளைத் திறக்கவும்.';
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
  String get dashDoctorsToday => 'இன்றைய மருத்துவர்கள்';

  @override
  String get dashNoDoctorsAssigned =>
      'இந்தக் கிளைக்கு மருத்துவர்கள் யாரும் ஒதுக்கப்படவில்லை.';

  @override
  String get dashComingUp => 'வரவிருப்பவை';

  @override
  String get dashNothingComingUp =>
      'அடுத்த 7 நாட்களில் விடுப்பு, விடுமுறை அல்லது முழுமையாக முன்பதிவான நாட்கள் இல்லை.';

  @override
  String get dashBookingsThisWeek => 'இந்த வார முன்பதிவுகள்';

  @override
  String dashWeekTotal(String range, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சந்திப்புகள்',
      one: '1 சந்திப்பு',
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
      other: '$count சந்திப்புகள்',
      one: '1 சந்திப்பு',
    );
    return '$day: $_temp0';
  }

  @override
  String dashBarClosedSemantics(String day, String reason) {
    return '$day: $reason';
  }

  @override
  String dashBarFullyBooked(String text) {
    return '$text, முழுமையாக முன்பதிவு';
  }

  @override
  String dashBarToday(String text) {
    return '$text, இன்று';
  }

  @override
  String get dashPlanAndClinic => 'திட்டம் & கிளினிக்';

  @override
  String get dashPlan => 'திட்டம்';

  @override
  String get dashClinicLogo => 'கிளினிக் சின்னம்';

  @override
  String dashClinicIdLine(String id) {
    return 'கிளினிக் ID $id';
  }

  @override
  String get dashEditProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String dashUsageUnlimited(String used) {
    return '$used · வரம்பற்றது';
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
    return '$label: $text, வரம்பை எட்டியது';
  }

  @override
  String get myApplicationsTitle => 'என் கிளினிக் விண்ணப்பங்கள்';

  @override
  String get myApplicationsEmptyTitle => 'இன்னும் விண்ணப்பங்கள் இல்லை';

  @override
  String get myApplicationsEmptyMessage =>
      'தொடங்க உங்கள் கிளினிக்கைப் பதிவு செய்யுங்கள்.';

  @override
  String get myApplicationsRegister => 'கிளினிக்கைப் பதிவு செய்';

  @override
  String myApplicationsRowSubtitle(String date, String id) {
    return 'சமர்ப்பித்தது $date · $id';
  }

  @override
  String myApplicationIdSubtitle(String id) {
    return 'விண்ணப்பம் $id';
  }

  @override
  String get myApplicationWithdraw => 'திரும்பப் பெறு';

  @override
  String get myApplicationWithdrawTitle => 'விண்ணப்பத்தைத் திரும்பப் பெறவா?';

  @override
  String get myApplicationWithdrawMessage =>
      'பின்னர் புதிய விண்ணப்பத்தைச் சமர்ப்பிக்கலாம்.';

  @override
  String get myApplicationWithdrawn => 'விண்ணப்பம் திரும்பப் பெறப்பட்டது.';

  @override
  String get myApplicationApproved =>
      'உங்கள் கிளினிக் அங்கீகரிக்கப்பட்டது. இன்னும் தெரியவில்லை என்றால் வெளியேறி மீண்டும் உள்நுழையவும்.';

  @override
  String myApplicationNotApproved(String reason) {
    return 'அங்கீகரிக்கப்படவில்லை: $reason';
  }

  @override
  String get myApplicationNoReason => 'காரணம் குறிப்பிடப்படவில்லை';

  @override
  String myApplicationNeedInfo(String message) {
    return 'எங்களுக்குக் கூடுதல் தகவல் தேவை: $message';
  }

  @override
  String myApplicationWithTeam(String brand) {
    return 'உங்கள் விண்ணப்பம் $brand குழுவிடம் உள்ளது. முடிவை இங்கே பார்ப்பீர்கள்.';
  }

  @override
  String get myApplicationRespond => 'பதிலளி';

  @override
  String get myApplicationRespondTitle => 'கோரிக்கைக்குப் பதிலளி';

  @override
  String get myApplicationRespondMessage =>
      'உங்கள் பதில் பரிசீலிப்பவருக்கு அனுப்பப்படும்; உங்கள் விண்ணப்பம் மீண்டும் சமர்ப்பிக்கப்படும்.';

  @override
  String get myApplicationSendResponse => 'பதிலை அனுப்பு';

  @override
  String get myApplicationYourResponse => 'உங்கள் பதில்';

  @override
  String get myApplicationResponseSent => 'பதில் அனுப்பப்பட்டது.';

  @override
  String get fieldSubmitted => 'சமர்ப்பிக்கப்பட்டது';

  @override
  String get myApplicationProgress => 'முன்னேற்றம்';

  @override
  String get inviteJoinClinic => 'ஒரு கிளினிக்கில் சேரவும்';

  @override
  String get inviteLinkIncomplete =>
      'இந்த அழைப்பு இணைப்பு முழுமையாக இல்லை. மீண்டும் அனுப்புமாறு கிளினிக்கிடம் கேளுங்கள்.';

  @override
  String inviteSignedInAs(String email) {
    return 'நீங்கள் $email ஆக உள்நுழைந்துள்ளீர்கள். அழைப்பு அனுப்பப்பட்ட மின்னஞ்சல் முகவரிக்கு மட்டுமே செல்லுபடியாகும்.';
  }

  @override
  String get inviteYourAccount => 'உங்கள் கணக்கு';

  @override
  String get inviteAccept => 'அழைப்பை ஏற்கவும்';

  @override
  String get inviteUseDifferentAccount => 'வேறு கணக்கைப் பயன்படுத்து';

  @override
  String get clinicHomeTitle => 'உங்கள் கிளினிக்';

  @override
  String get clinicHomeSubtitle =>
      'கிளினிக் மேலாண்மைப் பகுதிகள் வெளியிடப்படும்போது இங்கே தோன்றும்.';

  @override
  String get clinicHomeReadOnly =>
      'உங்கள் சந்தா கட்டணம் நிலுவையில் உள்ளது. புதுப்பிக்கும் வரை ஏற்கனவே உள்ள தகவல்களைப் பார்க்கலாம், ஆனால் மாற்றங்கள் செய்ய முடியாது.';

  @override
  String get clinicHomeIncludedFeatures => 'சேர்க்கப்பட்ட வசதிகள்';

  @override
  String clinicHomeSuspended(String brand) {
    return 'உங்கள் கிளினிக் இடைநிறுத்தப்பட்டுள்ளது. $brand ஆதரவைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get clinicHomeClosed => 'உங்கள் கிளினிக் கணக்கு மூடப்பட்டுள்ளது.';

  @override
  String get clinicHomeProvisioning =>
      'உங்கள் கிளினிக் இன்னும் அமைக்கப்படுகிறது. சிறிது நேரம் கழித்துப் பார்க்கவும்.';

  @override
  String clinicHomeExpired(String brand) {
    return 'உங்கள் சந்தா காலாவதியாகிவிட்டது. புதுப்பிக்க $brand-ஐத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get clinicHomeCancelled => 'உங்கள் சந்தா ரத்து செய்யப்பட்டது.';

  @override
  String clinicHomeSubSuspended(String brand) {
    return 'உங்கள் சந்தா இடைநிறுத்தப்பட்டுள்ளது. $brand ஆதரவைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get clinicHomeNoSubscription =>
      'உங்கள் கிளினிக்குக்கு இன்னும் சந்தா இல்லை.';

  @override
  String clinicHomeRestricted(String brand) {
    return 'உங்கள் கிளினிக்கிற்கான அணுகல் கட்டுப்படுத்தப்பட்டுள்ளது. $brand ஆதரவைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get foundationDescription => 'கிளினிக் மேலாண்மை வலை';

  @override
  String foundationEnvironment(String name) {
    return 'சூழல்: $name';
  }

  @override
  String get foundationPhase0 => 'கட்டம் 0 அடித்தளம்';

  @override
  String get foundationOpenDesignSystem => 'வடிவமைப்பு அமைப்பைத் திற';

  @override
  String get actionRetry => 'மீண்டும் முயற்சி';

  @override
  String get authClinicAudience => 'உங்கள் கிளினிக்கை நிர்வகிக்க உள்நுழையவும்';

  @override
  String authClinicRegistrationNote(String brand) {
    return 'கணக்கை உருவாக்குவதால் கிளினிக்கை அணுக முடியாது. அணுகலை உங்கள் கிளினிக் அல்லது $brand வழங்கும்.';
  }

  @override
  String get authClinicDeniedHint =>
      'நீங்கள் உள்நுழைந்துள்ளீர்கள், ஆனால் உங்கள் கணக்குக்கு இன்னும் எந்த கிளினிக்கிலும் அணுகல் வழங்கப்படவில்லை. உங்களை அழைக்குமாறு உங்கள் கிளினிக் நிர்வாகியிடம் கேளுங்கள்.';

  @override
  String get statusFull => 'முழு அணுகல்';

  @override
  String get statusReadOnly => 'படிக்க மட்டும்';

  @override
  String get statusBlocked => 'தடுக்கப்பட்டது';

  @override
  String get validationPhoneRequired => 'தொலைபேசி எண் தேவை.';

  @override
  String get validationPhoneNotMobile =>
      'மொபைல் எண்ணை உள்ளிடவும்: லேண்ட்லைனுக்கு செய்திகளை அனுப்ப முடியாது.';

  @override
  String validationPhoneInvalid(String example) {
    return 'சரியான தொலைபேசி எண்ணை உள்ளிடவும். வேறு நாட்டு எண் என்றால், + மற்றும் நாட்டுக் குறியீட்டுடன் தொடங்கவும் (எ.கா. $example).';
  }

  @override
  String get validationEmailRequired => 'மின்னஞ்சல் தேவை.';

  @override
  String get apptNewDateLabel => 'புதிய தேதி';

  @override
  String get pendingAccessTitle =>
      'உங்களுக்காக கிளினிக் அணுகல் காத்திருக்கிறது';

  @override
  String get pendingAccessStaffHint =>
      'ஒரு கிளினிக் இந்த மின்னஞ்சலைத் தனது குழுவில் சேர்த்துள்ளது. அங்கு பணியைத் தொடங்க ஏற்கவும், அல்லது தெரியாவிட்டால் நிராகரிக்கவும்.';

  @override
  String get pendingAccessPatientHint =>
      'ஒரு கிளினிக் இந்த மின்னஞ்சலுடன் உங்களை நோயாளியாகப் பதிவு செய்துள்ளது. அந்தக் கிளினிக்கின் வருகைகள், மருந்துச்சீட்டுகள், அறிக்கைகளைப் பார்க்க ஏற்கவும்.';

  @override
  String get pendingAccessAccept => 'ஏற்கவும்';

  @override
  String get pendingAccessDecline => 'நிராகரிக்கவும்';

  @override
  String get pendingAccessDeclineTitle => 'இந்தக் கிளினிக்கை நிராகரிக்கவா?';

  @override
  String pendingAccessDeclineMessage(String clinic) {
    return '$clinic உங்கள் கணக்கை அணுக முடியாது. கிளினிக் பின்னர் மீண்டும் அழைக்கலாம்.';
  }

  @override
  String pendingAccessAccepted(String clinic) {
    return 'நீங்கள் இப்போது $clinic உடன் இணைந்துள்ளீர்கள்.';
  }

  @override
  String get pendingAccessDeclined => 'அழைப்பு நிராகரிக்கப்பட்டது.';

  @override
  String get pendingAccessActionFailed =>
      'அது வேலை செய்யவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get pendingAccessLoadFailed =>
      'கிளினிக் அழைப்புகளைச் சரிபார்க்க முடியவில்லை.';

  @override
  String get pendingAccessUnnamedClinic => 'ஒரு கிளினிக்';

  @override
  String get pendingAccessAsPatient => 'நோயாளியாக';

  @override
  String pendingAccessAsRole(String role) {
    return '$role ஆக';
  }

  @override
  String get firstTimeHere => 'முதல் முறையா?';

  @override
  String get setYourPassword => 'உங்கள் கடவுச்சொல்லை அமைக்கவும்';

  @override
  String get patientNoAccessTitle => 'உங்கள் கிளினிக் அணுகலை வழங்குகிறது';

  @override
  String get patientNoAccessMessage =>
      'நோயாளிகளுக்கான EazyClinic கணக்குகளை உங்கள் கிளினிக் உருவாக்குகிறது. உங்கள் மின்னஞ்சலைச் சேர்த்து ஆப் அணுகல் தருமாறு கிளினிக்கிடம் கேளுங்கள், பின்னர் அவர்கள் அனுப்பும் மின்னஞ்சல் மூலம் கடவுச்சொல்லை அமைக்கவும்.';

  @override
  String inviteDeliveryEmailSent(String email) {
    return 'கடவுச்சொல்லை அமைக்கும் இணைப்பை $email க்கு மின்னஞ்சல் செய்தோம். பின்னர் அவர்கள் இந்த மின்னஞ்சலுடன் உள்நுழைவார்கள்.';
  }

  @override
  String inviteDeliveryExistingLogin(String email) {
    return '$email க்கு ஏற்கனவே EazyClinic உள்நுழைவு உள்ளது, எனவே மின்னஞ்சல் அனுப்பப்படவில்லை. உள்நுழைந்ததும் இந்தக் கோரிக்கையைப் பார்த்து ஏற்க வேண்டும்.';
  }

  @override
  String inviteDeliveryNotSent(String email) {
    return 'மின்னஞ்சல் அனுப்பப்படவில்லை. கீழே உள்ள இணைப்பை நகலெடுத்து $email உடன் பகிரவும்.';
  }

  @override
  String inviteDeliveryFailed(String email) {
    return '$email க்கு மின்னஞ்சல் அனுப்ப முடியவில்லை. கீழே உள்ள இணைப்பை நகலெடுத்துப் பகிரவும், அல்லது பின்னர் மீண்டும் அனுப்பவும்.';
  }

  @override
  String get inviteLinkHelp =>
      'செயல்படுத்தும் இணைப்பு (ஒருமுறை, இந்த மின்னஞ்சலுக்கு மட்டும்):';

  @override
  String get giveAppAccess => 'ஆப் அணுகல் வழங்கு';

  @override
  String get giveAppAccessHelp =>
      'இந்த மின்னஞ்சலுக்கு உள்நுழைவை உருவாக்கி, கடவுச்சொல் அமைக்கும் இணைப்பை மின்னஞ்சல் செய்கிறது.';

  @override
  String get patientGiveAppAccessHelp =>
      'இந்த மின்னஞ்சலுடன் நோயாளி EazyClinic நோயாளர் ஆப்பைப் பயன்படுத்த அனுமதிக்கிறது. பெரியவர்களுக்கு மட்டும்.';

  @override
  String appAccessNotGiven(String reason) {
    return 'சேமிக்கப்பட்டது, ஆனால் ஆப் அணுகல் வழங்கப்படவில்லை: $reason';
  }

  @override
  String get appAccessSectionTitle => 'ஆப் அணுகல்';

  @override
  String get appAccessNone => 'இந்த நோயாளி இன்னும் ஆப்பைப் பயன்படுத்தவில்லை.';

  @override
  String get appAccessPending =>
      'நோயாளி கடவுச்சொல் அமைக்க அல்லது ஏற்கக் காத்திருக்கிறது.';

  @override
  String get appAccessLinked => 'நோயாளர் ஆப்புடன் இணைக்கப்பட்டுள்ளது.';

  @override
  String get appAccessExpired =>
      'செயல்படுத்தும் இணைப்பு காலாவதியானது. புதியதை உருவாக்க மீண்டும் அனுப்பவும்.';

  @override
  String get appAccessDeclined => 'நோயாளி இணைப்பை நிராகரித்தார்.';

  @override
  String get appAccessRevoked =>
      'பயன்படுத்தும் முன் ஆப் அணுகல் திரும்பப் பெறப்பட்டது.';

  @override
  String get appAccessResend => 'மீண்டும் அனுப்பு';

  @override
  String get appAccessRevoke => 'திரும்பப் பெறு';

  @override
  String get appAccessRevokeTitle => 'ஆப் அணுகலைத் திரும்பப் பெறவா?';

  @override
  String get appAccessRevokeMessage =>
      'செயல்படுத்தும் இணைப்பு வேலை செய்யாது. நோயாளி பதிவு மாறாது.';

  @override
  String get appAccessRevokedToast => 'ஆப் அணுகல் திரும்பப் பெறப்பட்டது.';

  @override
  String get appAccessNeedsEmail =>
      'ஆப் அணுகல் வழங்க மின்னஞ்சல் முகவரியைச் சேர்க்கவும்.';

  @override
  String get activateTitle => 'உங்கள் EazyClinic உள்நுழைவை அமைக்கவும்';

  @override
  String activateFor(String email, String clinic) {
    return '$email · $clinic';
  }

  @override
  String get activateChoosePassword =>
      'இந்த உள்நுழைவுக்கு ஒரு கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get activateSubmit => 'கடவுச்சொல்லை அமை';

  @override
  String get activateDoneTitle => 'கடவுச்சொல் அமைக்கப்பட்டது';

  @override
  String activateDone(String email) {
    return '$email உடன் உள்நுழையவும். முதல் முறை உங்கள் மின்னஞ்சல் முகவரியை உறுதிப்படுத்தக் கேட்போம்.';
  }

  @override
  String activateSignInExisting(String email) {
    return 'இந்த உள்நுழைவுக்கு ஏற்கனவே கடவுச்சொல் உள்ளது. தொடர $email உடன் உள்நுழையவும்.';
  }

  @override
  String get activateInvalid =>
      'இந்த இணைப்பு தவறானது அல்லது காலாவதியானது. உங்கள் கிளினிக்கிடம் புதியதைக் கேளுங்கள்.';

  @override
  String get activateWherePatient =>
      'EazyClinic நோயாளர் ஆப்பைத் திறந்து உள்நுழையவும்.';

  @override
  String get activateWhereDoctor =>
      'EazyClinic மருத்துவர் ஆப் அல்லது இணையத்தில் Doctor Workspace மூலம் உள்நுழையவும்.';

  @override
  String get activateGoToSignIn => 'உள்நுழைவுக்குச் செல்';

  @override
  String get navClinicPlan => 'திட்டம்';

  @override
  String get navPlanRequests => 'திட்ட கோரிக்கைகள்';

  @override
  String get planDirectionUpgrade => 'மேம்படுத்தல்';

  @override
  String get planDirectionDowngrade => 'குறைத்தல்';

  @override
  String get planDirectionChange => 'மாற்றம்';

  @override
  String get clinicPlanTitle => 'திட்டம்';

  @override
  String get clinicPlanSubtitle =>
      'உங்கள் திட்டத்தில் என்ன உள்ளது, எவ்வளவு பயன்படுத்துகிறீர்கள், நீங்கள் மாறக்கூடிய திட்டங்கள்.';

  @override
  String get clinicPlanRestricted =>
      'உங்கள் கிளினிக்கின் அணுகல் தற்போது வரம்பிடப்பட்டுள்ளது. இங்கே வேறு திட்டத்தைக் கோரலாம்.';

  @override
  String clinicPlanPending(String plan, String date) {
    return '$plan திட்டத்திற்கு மாறும் உங்கள் கோரிக்கை $date அன்று அனுப்பப்பட்டது. EazyClinic குழு அதை மதிப்பாய்வு செய்யும்.';
  }

  @override
  String get clinicPlanWithdraw => 'கோரிக்கையைத் திரும்பப் பெறு';

  @override
  String clinicPlanWithdrawConfirm(String plan) {
    return '$plan திட்டத்திற்கு மாறும் கோரிக்கையைத் திரும்பப் பெறவா?';
  }

  @override
  String get clinicPlanWithdrawn => 'கோரிக்கை திரும்பப் பெறப்பட்டது';

  @override
  String get clinicPlanCurrent => 'தற்போதைய திட்டம்';

  @override
  String get clinicPlanNone =>
      'தற்போது உங்கள் கிளினிக்கிற்கு திட்டம் இல்லை. கீழே ஒன்றைத் தேர்வுசெய்யுங்கள்; EazyClinic குழு அதை அமைக்கும்.';

  @override
  String get clinicPlanNoPlanName => 'திட்டம் இல்லை';

  @override
  String get clinicPlanUsage => 'பயன்பாடு';

  @override
  String get clinicPlanOthers => 'பிற திட்டங்கள்';

  @override
  String get clinicPlanNoOthers => 'தற்போது வேறு திட்டங்கள் இல்லை.';

  @override
  String get clinicPlanRequestUpgrade => 'மேம்படுத்தலைக் கோரு';

  @override
  String get clinicPlanRequestDowngrade => 'குறைப்பைக் கோரு';

  @override
  String get clinicPlanRequestChange => 'இந்தத் திட்டத்தைக் கோரு';

  @override
  String clinicPlanExceeds(String limits) {
    return 'இந்தத் திட்டம் அனுமதிப்பதை விட அதிகமாக ஏற்கனவே பயன்படுத்துகிறீர்கள்: $limits.';
  }

  @override
  String clinicPlanLoses(String features) {
    return 'இந்தத் திட்டத்தில் இல்லை: $features.';
  }

  @override
  String clinicPlanDialogTitle(String direction) {
    String _temp0 = intl.Intl.selectLogic(direction, {
      'upgrade': 'மேம்படுத்தலைக் கோருங்கள்',
      'downgrade': 'குறைப்பைக் கோருங்கள்',
      'other': 'திட்ட மாற்றத்தைக் கோருங்கள்',
    });
    return '$_temp0';
  }

  @override
  String clinicPlanDialogBody(String from, String to) {
    return 'உங்கள் கிளினிக்கை $from இலிருந்து $to க்கு மாற்ற EazyClinic குழுவிடம் கேட்போம். அவர்கள் ஒப்புதல் அளிக்கும் வரை எதுவும் மாறாது.';
  }

  @override
  String get clinicPlanPaymentNote =>
      'திட்ட மாற்றம் உங்கள் சந்தாவைப் புதுப்பிக்கவோ செலுத்தவோ செய்யாது. கட்டணம் குறித்து EazyClinic குழு உங்களைத் தொடர்புகொள்ளும்.';

  @override
  String get clinicPlanNoteLabel =>
      'EazyClinic குழுவுக்கு செய்தி (விருப்பத்தேர்வு)';

  @override
  String get clinicPlanSend => 'கோரிக்கையை அனுப்பு';

  @override
  String get clinicPlanSent => 'கோரிக்கை EazyClinic குழுவுக்கு அனுப்பப்பட்டது';

  @override
  String get clinicPlanHistory => 'கோரிக்கைகள்';

  @override
  String get clinicPlanHistoryEmpty =>
      'இதுவரை திட்ட மாற்றக் கோரிக்கைகள் இல்லை.';

  @override
  String clinicPlanFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String clinicPlanDecisionNote(String note) {
    return 'EazyClinic குழுவின் குறிப்பு: $note';
  }

  @override
  String get clinicPlanViewPlans => 'திட்டங்களைக் காண்க';

  @override
  String get planRequestsTitle => 'திட்ட மாற்றக் கோரிக்கைகள்';

  @override
  String get planRequestsSubtitle =>
      'வேறு திட்டத்திற்கு மாறக் கோரும் கிளினிக்குகள். ஒப்புதல் அளித்தால் திட்டம் உடனே மாறும்; கட்டணம் தனியாகக் கையாளப்படும்.';

  @override
  String get planRequestsNounMany => 'கோரிக்கைகள்';

  @override
  String get planRequestsNounOne => 'கோரிக்கை';

  @override
  String get planRequestsEmptyTitle => 'திட்ட மாற்றக் கோரிக்கைகள் இல்லை';

  @override
  String get planRequestsEmptyMessage =>
      'கிளினிக்குகள் தங்கள் திட்டப் பக்கத்திலிருந்து அனுப்பும் கோரிக்கைகள் இங்கே தோன்றும்.';

  @override
  String planRequestRowSemantic(String clinic, String status) {
    return '$clinic இடமிருந்து திட்ட மாற்றக் கோரிக்கை, $status';
  }

  @override
  String get planRequestChange => 'மாற்றம்';

  @override
  String get planRequestRequestedBy => 'கோரியவர்';

  @override
  String get planRequestSent => 'அனுப்பப்பட்டது';

  @override
  String planRequestDetailTitle(String clinic) {
    return '$clinic: திட்ட மாற்றம்';
  }

  @override
  String get planRequestApprove => 'ஒப்புதல் அளி';

  @override
  String get planRequestReject => 'நிராகரி';

  @override
  String get planRequestApproveTitle => 'திட்ட மாற்றத்திற்கு ஒப்புதல்';

  @override
  String planRequestApproveBody(String clinic, String plan) {
    return '$clinic இப்போது $plan க்கு மாறும். விலை, வரம்புகள், அம்சங்கள் திட்டத்திலிருந்து வரும்; சந்தாவின் நிலையும் தேதிகளும் மாறாது.';
  }

  @override
  String get planRequestNoteForClinic =>
      'கிளினிக்குக்கான குறிப்பு (விருப்பத்தேர்வு)';

  @override
  String get planRequestApproved => 'திட்டம் மாற்றப்பட்டது';

  @override
  String get planRequestRejectTitle => 'திட்ட மாற்றத்தை நிராகரி';

  @override
  String get planRequestRejectMessage =>
      'இந்தக் காரணத்தை கிளினிக் தனது திட்டப் பக்கத்தில் காணும்.';

  @override
  String get planRequestRejected => 'கோரிக்கை நிராகரிக்கப்பட்டது';

  @override
  String get planRequestPlanMoved =>
      'இந்தக் கோரிக்கை அனுப்பப்பட்ட பிறகு கிளினிக்கின் திட்டம் மாறியுள்ளது.';

  @override
  String planRequestExceedsWarn(String limits) {
    return 'கோரப்பட்ட திட்டம் அனுமதிப்பதை விட கிளினிக் அதிகம் பயன்படுத்துகிறது ($limits). ஒப்புதல் எதையும் நீக்காது, ஆனால் வரம்புக்குள் வரும் வரை அந்த வகைப் புதிய பதிவுகள் மறுக்கப்படும்.';
  }

  @override
  String planRequestLosesWarn(String features) {
    return 'இந்த அம்சங்கள் கிளினிக்கிற்கு வேலை செய்வது நிற்கும்: $features.';
  }

  @override
  String get planRequestDetails => 'கோரிக்கை';

  @override
  String get planRequestCurrentNow => 'இப்போதைய திட்டம்';

  @override
  String get planRequestRequested => 'கோரப்பட்ட திட்டம்';

  @override
  String get planRequestSubscription => 'சந்தா';

  @override
  String get planRequestClinicNote => 'கிளினிக்கின் செய்தி';

  @override
  String get planRequestUsageNow =>
      'கோரப்பட்ட திட்டத்துடன் ஒப்பிட்டு இப்போதைய பயன்பாடு';

  @override
  String planRequestUsageOf(String used, String limit) {
    return '$limit இல் $used';
  }

  @override
  String get planRequestDecision => 'முடிவு';

  @override
  String get platformStatPlanRequests => 'காத்திருக்கும் திட்ட கோரிக்கைகள்';

  @override
  String platformPlanRequestsWaiting(String count) {
    return 'முடிவுக்காகக் காத்திருப்பவை: $count';
  }

  @override
  String get backAgainToExit => 'வெளியேற மீண்டும் பின் பொத்தானை அழுத்தவும்';

  @override
  String get platformNavSectionClinics => 'கிளினிக்குகள்';

  @override
  String get platformNavSectionPlans => 'திட்டங்கள் & கட்டணம்';

  @override
  String get platformNavSectionPlatform => 'தளம்';
}
