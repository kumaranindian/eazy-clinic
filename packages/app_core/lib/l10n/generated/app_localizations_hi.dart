// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'ईज़ीक्लिनिक';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get save => 'सहेजें';

  @override
  String get back => 'वापस';

  @override
  String get language => 'भाषा';

  @override
  String get country => 'देश';

  @override
  String get selectCountry => 'अपना देश चुनें';

  @override
  String get welcome => 'स्वागत है';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get languageSystem => 'डिवाइस की भाषा';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get searchHint => 'खोजें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get errorStateTitle => 'कुछ गलत हो गया';

  @override
  String get errorStateMessage =>
      'कृपया अपना कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get createAccount => 'खाता बनाएँ';

  @override
  String get createYourAccount => 'अपना खाता बनाएँ';

  @override
  String get newToApp => 'ईज़ीक्लिनिक में नए हैं?';

  @override
  String get alreadyHaveAccount => 'क्या आपके पास पहले से खाता है?';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get resetYourPassword => 'अपना पासवर्ड रीसेट करें';

  @override
  String get sendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get backToSignIn => 'साइन इन पर वापस जाएँ';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get acceptTerms =>
      'मैं सेवा की शर्तों को स्वीकार करता/करती हूँ और गोपनीयता नीति को मानता/मानती हूँ।';

  @override
  String get mustAcceptTerms =>
      'जारी रखने के लिए शर्तें स्वीकार करना आवश्यक है।';

  @override
  String get checkingSession => 'आपका सत्र जाँचा जा रहा है…';

  @override
  String get offlineTitle => 'आप ऑफ़लाइन लगते हैं';

  @override
  String get cannotSignInTitle => 'आपको साइन इन नहीं किया जा सका';

  @override
  String get offlineMessage => 'अपना इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get sessionVerifyFailed =>
      'हम आपका सत्र सत्यापित नहीं कर सके। कृपया फिर कोशिश करें।';

  @override
  String get accountSuspendedTitle => 'खाता निलंबित है';

  @override
  String get accountSuspendedMessage =>
      'यह खाता निलंबित कर दिया गया है। कृपया ईज़ीक्लिनिक सहायता या अपने क्लिनिक प्रशासक से संपर्क करें।';

  @override
  String get accountDisabledTitle => 'खाता अक्षम है';

  @override
  String get accountDisabledMessage =>
      'यह खाता अक्षम कर दिया गया है। कृपया ईज़ीक्लिनिक सहायता से संपर्क करें।';

  @override
  String get accessUnavailableTitle => 'पहुँच उपलब्ध नहीं है';

  @override
  String get verifyEmailTitle => 'अपना ईमेल सत्यापित करें';

  @override
  String get verificationSentGeneric => 'हमने आपको एक सत्यापन लिंक भेजा है।';

  @override
  String verificationSentTo(String email) {
    return 'हमने $email पर एक सत्यापन लिंक भेजा है।';
  }

  @override
  String get verifyEmailInstructions =>
      'उस ईमेल में दिया लिंक खोलें, फिर वापस आकर जारी रखें। ईमेल सत्यापित होने के बाद आपको पहुँच मिलेगी।';

  @override
  String get resendVerification => 'सत्यापन ईमेल फिर से भेजें';

  @override
  String get verificationResent => 'सत्यापन ईमेल भेज दिया गया।';

  @override
  String get emailNotVerifiedYet =>
      'आपका ईमेल अभी सत्यापित नहीं हुआ है। कृपया हमारे भेजे गए लिंक को खोलें, फिर दोबारा कोशिश करें।';

  @override
  String verificationEmailSentTo(String email) {
    return 'सत्यापन ईमेल $email पर भेज दिया गया।';
  }

  @override
  String resendVerificationIn(int seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get checkYourEmailTitle => 'अपना ईमेल देखें';

  @override
  String get resetLinkInfo =>
      'यदि इस ईमेल का कोई खाता है, तो पासवर्ड रीसेट लिंक भेज दिया गया है। अपना इनबॉक्स और स्पैम फ़ोल्डर देखें। लिंक कुछ समय बाद समाप्त हो जाता है।';

  @override
  String get verifiedMyEmail => 'मैंने अपना ईमेल सत्यापित कर लिया है';

  @override
  String get useDifferentEmail => 'दूसरा ईमेल उपयोग करें';

  @override
  String validationRequired(String field) {
    return '$field आवश्यक है।';
  }

  @override
  String get validationEmail => 'मान्य ईमेल पता दर्ज करें।';

  @override
  String get validationPhone => 'मान्य फ़ोन नंबर दर्ज करें।';

  @override
  String get validationPasswordLength =>
      'पासवर्ड कम से कम 8 अक्षरों का होना चाहिए।';

  @override
  String get validationPasswordMix =>
      'पासवर्ड में अक्षर और संख्याएँ होनी चाहिए।';

  @override
  String validationTooShort(String field, int min) {
    return '$field कम से कम $min अक्षरों का होना चाहिए।';
  }

  @override
  String validationTooLong(String field, int max) {
    return '$field अधिकतम $max अक्षरों का होना चाहिए।';
  }

  @override
  String get passwordRequired => 'पासवर्ड आवश्यक है।';

  @override
  String get confirmPasswordPrompt => 'कृपया अपने पासवर्ड की पुष्टि करें।';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get errorGeneric => 'कुछ गलत हो गया। कृपया फिर कोशिश करें।';

  @override
  String get errorNetwork =>
      'सर्वर तक नहीं पहुँच सके। अपना कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get authInvalidCredentials =>
      'ईमेल या पासवर्ड गलत है। कृपया फिर कोशिश करें।';

  @override
  String get authAccountDisabled =>
      'यह खाता अक्षम कर दिया गया है। कृपया सहायता से संपर्क करें।';

  @override
  String get authEmailInUse =>
      'इस ईमेल से खाता पहले से मौजूद हो सकता है। साइन इन करें या पासवर्ड रीसेट करें।';

  @override
  String get authWeakPassword =>
      'कृपया अधिक मज़बूत पासवर्ड चुनें (8+ अक्षर, अक्षर और संख्याओं के साथ)।';

  @override
  String get authInvalidEmail => 'कृपया मान्य ईमेल पता दर्ज करें।';

  @override
  String get authTooManyRequests =>
      'बहुत अधिक प्रयास। कृपया कुछ मिनट प्रतीक्षा करें और फिर कोशिश करें।';

  @override
  String get authRequiresRecentLogin =>
      'आपकी सुरक्षा के लिए, जारी रखने हेतु कृपया फिर से साइन इन करें।';

  @override
  String get navHome => 'होम';

  @override
  String get navAppointments => 'अपॉइंटमेंट';

  @override
  String get navPatients => 'मरीज़';

  @override
  String get navBilling => 'बिलिंग';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navToday => 'आज';

  @override
  String get navQueue => 'कतार';

  @override
  String get navFollowups => 'फ़ॉलो-अप';

  @override
  String get navNotifications => 'सूचनाएँ';

  @override
  String get navAccount => 'खाता';

  @override
  String get navRecords => 'रिकॉर्ड';

  @override
  String get navClinics => 'क्लिनिक';

  @override
  String get navOverview => 'अवलोकन';

  @override
  String get navBranches => 'शाखाएँ';

  @override
  String get navLaboratory => 'प्रयोगशाला';

  @override
  String get bookAppointment => 'अपॉइंटमेंट बुक करें';

  @override
  String get myAppointments => 'मेरे अपॉइंटमेंट';

  @override
  String get prescriptions => 'पर्चे';

  @override
  String get labReports => 'लैब रिपोर्ट';

  @override
  String get upcomingAppointment => 'आगामी अपॉइंटमेंट';

  @override
  String get noAppointments => 'अभी कोई अपॉइंटमेंट नहीं';

  @override
  String get statusBooked => 'बुक किया गया';

  @override
  String get statusConfirmed => 'पुष्टि हो गई';

  @override
  String get statusCheckedIn => 'चेक-इन हो गया';

  @override
  String get statusInConsultation => 'परामर्श में';

  @override
  String get statusCompleted => 'पूर्ण';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get statusNoShow => 'उपस्थित नहीं हुए';

  @override
  String get statusDraft => 'ड्राफ़्ट';

  @override
  String get statusFinalized => 'अंतिम';

  @override
  String get statusPaid => 'भुगतान किया';

  @override
  String get statusPartiallyPaid => 'आंशिक भुगतान';

  @override
  String get statusOutstanding => 'बकाया';

  @override
  String get statusRefunded => 'रिफ़ंड किया गया';

  @override
  String appointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपॉइंटमेंट',
      one: '1 अपॉइंटमेंट',
      zero: 'कोई अपॉइंटमेंट नहीं',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String get statusPending => 'लंबित';

  @override
  String get statusRescheduled => 'पुनर्निर्धारित';

  @override
  String get statusInProgress => 'जारी है';

  @override
  String get statusWaiting => 'प्रतीक्षा में';

  @override
  String get statusCalled => 'बुलाया गया';

  @override
  String get statusSkipped => 'छोड़ा गया';

  @override
  String get statusActive => 'सक्रिय';

  @override
  String get statusInactive => 'निष्क्रिय';

  @override
  String get statusSuspended => 'निलंबित';

  @override
  String get statusDeactivated => 'निष्क्रिय किया गया';

  @override
  String get statusInvited => 'आमंत्रित';

  @override
  String get statusAccepted => 'स्वीकार किया गया';

  @override
  String get statusRevoked => 'निरस्त';

  @override
  String get statusExpired => 'समाप्त';

  @override
  String get statusVerified => 'सत्यापित';

  @override
  String get statusUnverified => 'असत्यापित';

  @override
  String get statusVerificationPending => 'सत्यापन लंबित';

  @override
  String get statusUnderReview => 'समीक्षाधीन';

  @override
  String get statusApproved => 'अनुमोदित';

  @override
  String get statusRejected => 'अस्वीकृत';

  @override
  String get statusSubmitted => 'जमा किया गया';

  @override
  String get statusAdditionalInformationRequired => 'अतिरिक्त जानकारी आवश्यक';

  @override
  String get statusWithdrawn => 'वापस लिया गया';

  @override
  String get statusProvisioning => 'सेट अप हो रहा है';

  @override
  String get statusTrial => 'ट्रायल';

  @override
  String get statusPastDue => 'देय तिथि निकल गई';

  @override
  String get statusClosed => 'बंद';

  @override
  String get statusArchived => 'संग्रहीत';

  @override
  String get statusMerged => 'विलय किया गया';

  @override
  String get statusPublished => 'प्रकाशित';

  @override
  String get statusFailed => 'विफल';

  @override
  String get statusPermanentlyFailed => 'स्थायी रूप से विफल';

  @override
  String get statusProcessing => 'प्रक्रिया में';

  @override
  String get statusQueued => 'कतार में';

  @override
  String get statusSent => 'भेजा गया';

  @override
  String get statusDelivered => 'पहुँच गया';

  @override
  String get statusRetryScheduled => 'पुनः प्रयास निर्धारित';

  @override
  String get statusConfigurationRequired => 'सेटअप आवश्यक';

  @override
  String get statusIntent => 'शुरू किया गया';

  @override
  String get statusAuthorized => 'अधिकृत';

  @override
  String get statusCaptured => 'प्राप्त हुआ';

  @override
  String get statusPartiallyRefunded => 'आंशिक रिफ़ंड';

  @override
  String get statusDisputed => 'विवादित';

  @override
  String get statusOverdue => 'अतिदेय';

  @override
  String get statusRequested => 'अनुरोधित';

  @override
  String get statusSamplePending => 'नमूना लंबित';

  @override
  String get statusSampleCollected => 'नमूना लिया गया';

  @override
  String get statusRecollectionRequired => 'दोबारा नमूना आवश्यक';

  @override
  String get statusResultEntered => 'परिणाम दर्ज';

  @override
  String get statusOpen => 'खुला';

  @override
  String get statusResolved => 'हल हो गया';

  @override
  String get statusNotAssessed => 'मूल्यांकन नहीं हुआ';

  @override
  String get statusPendingEvidence => 'साक्ष्य लंबित';

  @override
  String get statusNotApplicable => 'लागू नहीं';

  @override
  String get statusMonthly => 'मासिक';

  @override
  String get statusYearly => 'वार्षिक';

  @override
  String get statusReady => 'तैयार';

  @override
  String get statusScheduled => 'निर्धारित';

  @override
  String get statusAmended => 'संशोधित';

  @override
  String get statusSuperseded => 'प्रतिस्थापित';

  @override
  String get statusDisabled => 'अक्षम';

  @override
  String get statusRemoved => 'हटाया गया';

  @override
  String get statusVoided => 'रद्द किया गया';

  @override
  String get statusLinked => 'जुड़ा हुआ';

  @override
  String get statusUnlinked => 'अलग किया गया';

  @override
  String get statusGranted => 'प्रदान किया गया';

  @override
  String get statusCollected => 'एकत्र किया गया';

  @override
  String get statusReceived => 'प्राप्त';

  @override
  String get statusIssued => 'जारी किया गया';

  @override
  String get roleSuperAdmin => 'सुपर एडमिन';

  @override
  String get rolePlatformSupportAdmin => 'सहायता एडमिन';

  @override
  String get roleClinicOwner => 'क्लिनिक मालिक';

  @override
  String get roleClinicAdmin => 'क्लिनिक एडमिन';

  @override
  String get roleDoctor => 'डॉक्टर';

  @override
  String get roleReceptionist => 'रिसेप्शनिस्ट';

  @override
  String get roleNurse => 'नर्स';

  @override
  String get roleAccountant => 'लेखाकार';

  @override
  String get roleLabTechnician => 'लैब तकनीशियन';

  @override
  String get rolePharmacist => 'फार्मासिस्ट';

  @override
  String get sexMale => 'पुरुष';

  @override
  String get sexFemale => 'महिला';

  @override
  String get sexOther => 'अन्य';

  @override
  String get sexUnknown => 'नहीं बताया';

  @override
  String ageSex(int age, String sex) {
    return '$age वर्ष · $sex';
  }

  @override
  String ageYears(int age) {
    return '$age वर्ष';
  }

  @override
  String get navLabOrders => 'लैब ऑर्डर';

  @override
  String get navLabTests => 'लैब जाँचें';

  @override
  String get navExternalLabs => 'बाहरी लैब';

  @override
  String get navInvoices => 'इनवॉइस';

  @override
  String get navPayments => 'भुगतान';

  @override
  String get navRefunds => 'रिफ़ंड';

  @override
  String get navExpenses => 'खर्च';

  @override
  String get navFinance => 'वित्त';

  @override
  String get navFinanceReports => 'वित्तीय रिपोर्ट';

  @override
  String get navDoctors => 'डॉक्टर';

  @override
  String get navStaff => 'स्टाफ़';

  @override
  String get navInvitations => 'आमंत्रण';

  @override
  String get navAvailability => 'उपलब्धता';

  @override
  String get navAppointmentTypes => 'अपॉइंटमेंट के प्रकार';

  @override
  String get navServicesCharges => 'सेवाएँ और शुल्क';

  @override
  String get navClinicSettings => 'क्लिनिक सेटिंग्स';

  @override
  String get navRolesAccess => 'भूमिकाएँ और पहुँच';

  @override
  String get navCompliance => 'अनुपालन';

  @override
  String get navNotificationAdmin => 'सूचना प्रबंधन';

  @override
  String get navSectionFrontDesk => 'फ्रंट डेस्क';

  @override
  String get navSectionLaboratory => 'प्रयोगशाला';

  @override
  String get navSectionBillingFinance => 'बिलिंग और वित्त';

  @override
  String get navSectionInsights => 'जानकारी';

  @override
  String get navSectionPracticeSetup => 'क्लिनिक सेटअप';

  @override
  String get navSectionAdministration => 'प्रशासन';

  @override
  String get crumbNew => 'नया';

  @override
  String get crumbEdit => 'संपादित करें';

  @override
  String get crumbImport => 'आयात';

  @override
  String get crumbDetails => 'विवरण';

  @override
  String get crumbDoctorQueue => 'डॉक्टर की कतार';

  @override
  String get breadcrumbLabel => 'ब्रेडक्रम्ब';

  @override
  String get actionEdit => 'संपादित करें';

  @override
  String get actionDelete => 'हटाएँ';

  @override
  String get actionClose => 'बंद करें';

  @override
  String get actionCreate => 'बनाएँ';

  @override
  String get actionAdd => 'जोड़ें';

  @override
  String get actionRemove => 'हटाएँ';

  @override
  String get actionSearch => 'खोजें';

  @override
  String get actionNext => 'अगला';

  @override
  String get actionPrevious => 'पिछला';

  @override
  String get actionToday => 'आज';

  @override
  String get actionRefresh => 'रीफ़्रेश करें';

  @override
  String get actionClearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get actionShowAll => 'सभी दिखाएँ';

  @override
  String get actionView => 'देखें';

  @override
  String get actionOpen => 'खोलें';

  @override
  String get actionDownload => 'डाउनलोड करें';

  @override
  String get actionUpload => 'अपलोड करें';

  @override
  String get actionExport => 'निर्यात करें';

  @override
  String get actionImportCsv => 'CSV आयात करें';

  @override
  String get actionSubmit => 'जमा करें';

  @override
  String get actionApply => 'लागू करें';

  @override
  String get actionDone => 'हो गया';

  @override
  String get actionYes => 'हाँ';

  @override
  String get actionNo => 'नहीं';

  @override
  String get actionActivate => 'सक्रिय करें';

  @override
  String get actionDeactivate => 'निष्क्रिय करें';

  @override
  String get actionSaveChanges => 'बदलाव सहेजें';

  @override
  String get filterAllStatuses => 'सभी स्थितियाँ';

  @override
  String get filterAllBranches => 'सभी शाखाएँ';

  @override
  String get filterAllDoctors => 'सभी डॉक्टर';

  @override
  String get fieldStatus => 'स्थिति';

  @override
  String get fieldBranch => 'शाखा';

  @override
  String get fieldDoctor => 'डॉक्टर';

  @override
  String get fieldPatient => 'मरीज़';

  @override
  String get fieldDate => 'तारीख';

  @override
  String get fieldTime => 'समय';

  @override
  String get fieldType => 'प्रकार';

  @override
  String get fieldName => 'नाम';

  @override
  String get fieldPhone => 'फ़ोन';

  @override
  String get fieldNotes => 'नोट्स';

  @override
  String get fieldReason => 'कारण';

  @override
  String get fieldAmount => 'राशि';

  @override
  String get fieldDescription => 'विवरण';

  @override
  String fieldOptional(String label) {
    return '$label (वैकल्पिक)';
  }

  @override
  String validationRequiredField(String label) {
    return '$label आवश्यक है।';
  }

  @override
  String get emptyNothingHere => 'यहाँ अभी कुछ नहीं है';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपठित',
      zero: 'कोई अपठित नहीं',
    );
    return '$_temp0';
  }

  @override
  String get rowsPerPage => 'प्रति पृष्ठ पंक्तियाँ';

  @override
  String pageOf(int page, int pages) {
    return 'पृष्ठ $page / $pages';
  }

  @override
  String footerCopyright(String year, String company) {
    return '© $year $company. सर्वाधिकार सुरक्षित।';
  }

  @override
  String footerTagline(String brand) {
    return '$brand · आप देखभाल करें। हम प्रबंधन करेंगे।';
  }

  @override
  String get noValue => '—';

  @override
  String get shellLoadingClinic => 'आपका क्लिनिक लोड हो रहा है…';

  @override
  String get shellNoAccessTitle => 'पहुँच नहीं है';

  @override
  String get shellNoAccessMessage =>
      'आपकी भूमिका के लिए अभी कोई अनुभाग नहीं है।';

  @override
  String get shellReadOnlyBanner =>
      'आपकी सदस्यता का भुगतान बकाया है। नवीनीकरण होने तक आप जानकारी देख सकते हैं, लेकिन बदलाव नहीं कर सकते।';

  @override
  String get shellWritesDisabledBanner =>
      'इस क्लिनिक के लिए अभी बदलाव बंद हैं।';

  @override
  String get shellClinicWorkspace => 'क्लिनिक वर्कस्पेस';

  @override
  String get shellAccount => 'खाता';

  @override
  String get shellClinicProfile => 'क्लिनिक प्रोफ़ाइल';

  @override
  String get navApplications => 'आवेदन';

  @override
  String get navTenants => 'टेनेंट';

  @override
  String get navPlans => 'प्लान';

  @override
  String get navSubscriptions => 'सदस्यताएँ';

  @override
  String get navCountries => 'देश';

  @override
  String get navAdministrators => 'एडमिनिस्ट्रेटर';

  @override
  String get navAuditLog => 'ऑडिट लॉग';

  @override
  String get platformAdminTitle => 'प्लेटफ़ॉर्म एडमिन';

  @override
  String get platformNoRole => 'कोई भूमिका नहीं';

  @override
  String get platformNoAccessMessage =>
      'आपकी प्लेटफ़ॉर्म भूमिका के लिए कोई अनुभाग नहीं है।';

  @override
  String get platformSupportAdminLong => 'प्लेटफ़ॉर्म सहायता एडमिन';

  @override
  String get platformOverviewTitle => 'प्लेटफ़ॉर्म अवलोकन';

  @override
  String platformOverviewSubtitle(String time) {
    return 'संख्याएँ लाइव डेटा से ली गई हैं। अपडेट: $time।';
  }

  @override
  String get platformStatsClinics => 'क्लिनिक';

  @override
  String get platformStatRegisteredClinics => 'पंजीकृत क्लिनिक';

  @override
  String get platformStatActiveClinics => 'सक्रिय क्लिनिक';

  @override
  String get platformStatsApplications => 'आवेदन';

  @override
  String get platformStatPendingReview => 'समीक्षा बाकी';

  @override
  String get platformStatInfoRequested => 'जानकारी माँगी गई';

  @override
  String get platformStatsSubscriptions => 'सदस्यताएँ';

  @override
  String get platformStatTrials => 'ट्रायल';

  @override
  String get platformPlanDistribution => 'सदस्यता प्लान का वितरण';

  @override
  String get platformNoPlansYet => 'अभी कोई प्लान नहीं है।';

  @override
  String platformSubscriptionsCount(String count) {
    return '$count सदस्यताएँ';
  }

  @override
  String get platformMrrTitle => 'मासिक आवर्ती राजस्व';

  @override
  String get platformMrrUnavailable =>
      'अभी उपलब्ध नहीं: ऑनलाइन बिलिंग चालू नहीं है, इसलिए राजस्व का भरोसेमंद डेटा नहीं है।';

  @override
  String get platformRecentApplications => 'हाल के क्लिनिक आवेदन';

  @override
  String get platformViewAll => 'सभी देखें';

  @override
  String get platformNoApplicationsYet => 'अभी कोई आवेदन नहीं है।';

  @override
  String get platformRecentlyApproved => 'हाल में स्वीकृत क्लिनिक';

  @override
  String get platformNoApprovedYet => 'अभी कोई स्वीकृत क्लिनिक नहीं है।';

  @override
  String get platformRecentActivity => 'प्लेटफ़ॉर्म पर हाल की गतिविधि';

  @override
  String get platformNoActivityYet => 'अभी कोई गतिविधि नहीं है।';

  @override
  String get platformActorSystem => 'सिस्टम';

  @override
  String get adminsTitle => 'प्लेटफ़ॉर्म एडमिनिस्ट्रेटर';

  @override
  String adminsSubtitle(String brand) {
    return 'वे लोग जो $brand प्लेटफ़ॉर्म चला सकते हैं। सहायता एडमिन केवल देख सकते हैं; सुपर एडमिन बदलाव कर सकते हैं।';
  }

  @override
  String get adminsAdd => 'एडमिनिस्ट्रेटर जोड़ें';

  @override
  String get adminsAddTitle => 'प्लेटफ़ॉर्म एडमिनिस्ट्रेटर जोड़ें';

  @override
  String get adminsGrantRole => 'भूमिका दें';

  @override
  String get adminsAddNote =>
      'व्यक्ति पहले से साइन अप कर चुका हो और अपना ईमेल पता सत्यापित कर चुका हो।';

  @override
  String get fieldEmailAddress => 'ईमेल पता';

  @override
  String get fieldRole => 'भूमिका';

  @override
  String get adminsRoleGranted => 'भूमिका दी गई';

  @override
  String adminsRemoveTitle(String name) {
    return '$name को एडमिनिस्ट्रेटर से हटाएँ';
  }

  @override
  String get adminsRemoveRole => 'भूमिका हटाएँ';

  @override
  String get adminsRemoveNote =>
      'उनका खाता बना रहेगा, लेकिन प्लेटफ़ॉर्म की सारी पहुँच तुरंत हट जाएगी।';

  @override
  String get adminsRoleRemoved => 'भूमिका हटाई गई';

  @override
  String get applicationsTitle => 'क्लिनिक आवेदन';

  @override
  String applicationsSubtitle(String brand) {
    return '$brand से जुड़ना चाहने वाले क्लिनिकों की समीक्षा करें।';
  }

  @override
  String get applicationsSearchHint => 'क्लिनिक का नाम या आवेदन ID खोजें';

  @override
  String get applicationsEmptyTitle => 'कोई आवेदन नहीं मिला';

  @override
  String get applicationsEmptyMessage =>
      'जब कोई क्लिनिक पंजीकरण जमा करता है, तो आवेदन यहाँ दिखते हैं।';

  @override
  String applicationHeaderSubtitle(String id, String date) {
    return 'आवेदन $id · जमा किया $date';
  }

  @override
  String get applicationStartReview => 'समीक्षा शुरू करें';

  @override
  String get applicationReviewStarted => 'समीक्षा शुरू हुई।';

  @override
  String get applicationRequestInfo => 'जानकारी माँगें';

  @override
  String get applicationRequestInfoTitle => 'अतिरिक्त जानकारी माँगें';

  @override
  String get applicationRequestInfoMessage =>
      'आवेदक यह संदेश देखेगा और जवाब दे सकता है।';

  @override
  String get applicationSendRequest => 'अनुरोध भेजें';

  @override
  String get fieldMessage => 'संदेश';

  @override
  String get applicationInfoRequested => 'जानकारी माँगी गई।';

  @override
  String get applicationReject => 'अस्वीकार करें';

  @override
  String get applicationRejectTitle => 'आवेदन अस्वीकार करें';

  @override
  String get applicationRejectMessage =>
      'आवेदक कारण देखेगा। इसे वापस नहीं किया जा सकता।';

  @override
  String get applicationRejected => 'आवेदन अस्वीकार किया गया।';

  @override
  String get applicationApproveEllipsis => 'स्वीकृत करें…';

  @override
  String applicationInfoRequestedBanner(String message) {
    return 'माँगी गई जानकारी: $message';
  }

  @override
  String applicationDecisionNote(String note) {
    return 'निर्णय नोट: $note';
  }

  @override
  String get applicationTenantSection => 'टेनेंट';

  @override
  String applicationOpenTenant(String id) {
    return 'टेनेंट $id खोलें';
  }

  @override
  String get applicationClinicSection => 'क्लिनिक';

  @override
  String get fieldRegistrationNumber => 'पंजीकरण संख्या';

  @override
  String get fieldEmail => 'ईमेल';

  @override
  String get fieldWebsite => 'वेबसाइट';

  @override
  String get fieldAddress => 'पता';

  @override
  String get fieldAddressLine1 => 'पंक्ति 1';

  @override
  String get fieldAddressLine2 => 'पंक्ति 2';

  @override
  String get fieldCity => 'शहर';

  @override
  String get fieldState => 'राज्य';

  @override
  String get fieldCountry => 'देश';

  @override
  String get fieldPostalCode => 'पिन / पोस्टल कोड';

  @override
  String get applicationApplicantSection => 'आवेदक / मालिक';

  @override
  String get fieldFullName => 'पूरा नाम';

  @override
  String get fieldDesignation => 'पद';

  @override
  String get applicationSignedInApplicant => 'साइन-इन आवेदक';

  @override
  String get applicationExpectedUsage => 'अपेक्षित उपयोग';

  @override
  String get applicationPatientsPerMonth => 'प्रति माह मरीज़';

  @override
  String get applicationPreferredPlan => 'पसंदीदा प्लान';

  @override
  String get applicationStatusHistory => 'स्थिति इतिहास';

  @override
  String get applicationInternalNotes => 'आंतरिक नोट्स (आवेदक को नहीं दिखते)';

  @override
  String get applicationAddNoteTitle => 'आंतरिक नोट जोड़ें';

  @override
  String get applicationAddNoteMessage =>
      'इसे केवल प्लेटफ़ॉर्म स्टाफ़ देख सकता है।';

  @override
  String get applicationAddNote => 'नोट जोड़ें';

  @override
  String get fieldNote => 'नोट';

  @override
  String get applicationNoteAdded => 'नोट जोड़ा गया।';

  @override
  String get applicationNoNotes => 'कोई नोट नहीं।';

  @override
  String get applicationApprovedActive =>
      'आवेदन स्वीकृत हुआ। क्लिनिक सक्रिय है।';

  @override
  String get applicationApprovedProvisioningFailed =>
      'स्वीकृत हुआ, लेकिन सेटअप पूरा नहीं हुआ। टेनेंट खोलें और सेटअप दोबारा चलाएँ।';

  @override
  String get applicationApproveTitle => 'क्या इस क्लिनिक को स्वीकृत करें?';

  @override
  String get fieldOwner => 'मालिक';

  @override
  String get fieldOwnerEmail => 'मालिक का ईमेल';

  @override
  String get fieldOwnerPhone => 'मालिक का फ़ोन';

  @override
  String get applicationRequestedPlan => 'माँगा गया प्लान';

  @override
  String get valueNone => 'कोई नहीं';

  @override
  String get applicationApproveInfo =>
      'स्वीकृत करने से एक नया क्लिनिक (टेनेंट) बनता है और आवेदक उसका मालिक बनता है। सेटअप पूरा होते ही क्लिनिक सक्रिय हो जाता है। यह ऑडिट लॉग में दर्ज होता है।';

  @override
  String get applicationPlansLoadFailed =>
      'प्लान लोड नहीं हो सके। आप बिना सदस्यता के स्वीकृत कर सकते हैं।';

  @override
  String get applicationInitialPlan => 'शुरुआती सदस्यता प्लान (वैकल्पिक)';

  @override
  String get applicationNoSubscriptionYet => 'अभी कोई सदस्यता नहीं';

  @override
  String get applicationStartTrial => 'ट्रायल से शुरू करें';

  @override
  String get fieldNoteOptional => 'नोट (वैकल्पिक)';

  @override
  String get applicationApproveCreate => 'स्वीकृत करें और क्लिनिक बनाएँ';

  @override
  String get validationRequiredShort => 'आवश्यक।';

  @override
  String get validationWholeNumber => 'पूर्ण संख्या दर्ज करें।';

  @override
  String validationWholeNumberMax(int max) {
    return '$max तक की पूर्ण संख्या दर्ज करें।';
  }

  @override
  String get validationEnterAmount => 'राशि दर्ज करें।';

  @override
  String get weekdayMonday => 'सोमवार';

  @override
  String get weekdayTuesday => 'मंगलवार';

  @override
  String get weekdayWednesday => 'बुधवार';

  @override
  String get weekdayThursday => 'गुरुवार';

  @override
  String get weekdayFriday => 'शुक्रवार';

  @override
  String get weekdaySaturday => 'शनिवार';

  @override
  String get weekdaySunday => 'रविवार';

  @override
  String hoursOpens(String time) {
    return 'खुलता है $time';
  }

  @override
  String hoursCloses(String time) {
    return 'बंद होता है $time';
  }

  @override
  String get hoursAddBreak => 'ब्रेक जोड़ें';

  @override
  String get hoursClosed => 'बंद';

  @override
  String get hoursOvernight => 'आधी रात के बाद बंद होता है (रात भर)।';

  @override
  String get hoursBreak => 'ब्रेक';

  @override
  String get hoursTo => 'से';

  @override
  String get hoursRemoveBreak => 'ब्रेक हटाएँ';

  @override
  String get teamGender => 'लिंग';

  @override
  String get teamGenderUndisclosed => 'बताना नहीं चाहते';

  @override
  String get teamGenderHelper =>
      'प्रोफ़ाइल चित्र तय करता है। \"अन्य\" और \"बताना नहीं चाहते\" पर भूमिका का चिह्न दिखता है।';

  @override
  String get roleDescClinicOwner => 'क्लिनिक खाते के मालिक';

  @override
  String get roleDescClinicAdmin => 'क्लिनिक, टीम और सेटिंग्स संभालते हैं';

  @override
  String get roleDescDoctor => 'परामर्श और पर्चे';

  @override
  String get roleDescReceptionist => 'फ्रंट डेस्क, अपॉइंटमेंट और कतार';

  @override
  String get roleDescNurse => 'वाइटल्स और मरीज़ की देखभाल';

  @override
  String get roleDescAccountant => 'इनवॉइस, भुगतान और खर्च';

  @override
  String get roleDescLabTechnician => 'लैब ऑर्डर और परिणाम';

  @override
  String get roleDescPharmacist => 'दवाइयाँ और वितरण';

  @override
  String get inviteCreatedTitle => 'आमंत्रण बनाया गया';

  @override
  String get inviteNotSentWarning =>
      'कोई ईमेल या SMS नहीं भेजा गया: डिलीवरी सेट नहीं है। यह लिंक कॉपी करके आमंत्रित व्यक्ति को भेजें। यह केवल एक बार दिखाया जाता है और केवल एक व्यक्ति के लिए काम करता है।';

  @override
  String inviteInvitee(String email) {
    return 'आमंत्रित: $email';
  }

  @override
  String inviteExpires(String date) {
    return 'समाप्ति: $date';
  }

  @override
  String get inviteSameEmail =>
      'उन्हें ठीक इसी ईमेल पते से साइन इन (या पंजीकरण) करना होगा।';

  @override
  String get inviteLinkCopied => 'लिंक कॉपी हो गया।';

  @override
  String get inviteCopyLink => 'लिंक कॉपी करें';

  @override
  String get navOpenMenu => 'नेविगेशन मेनू खोलें';

  @override
  String get navExpand => 'नेविगेशन फैलाएँ';

  @override
  String get navCollapse => 'नेविगेशन समेटें';

  @override
  String get navMain => 'मुख्य नेविगेशन';

  @override
  String brandSemanticLabel(String brand) {
    return '$brand. आप देखभाल करें। हम प्रबंधन करेंगे।';
  }

  @override
  String get dateRangeLabel => 'तारीख सीमा';

  @override
  String get dateAnyTime => 'कभी भी';

  @override
  String get dateYesterday => 'कल';

  @override
  String get dateLast7Days => 'पिछले 7 दिन';

  @override
  String get dateLast30Days => 'पिछले 30 दिन';

  @override
  String get dateThisMonth => 'इस महीने';

  @override
  String get dateLastMonth => 'पिछले महीने';

  @override
  String get dateLast12Months => 'पिछले 12 महीने';

  @override
  String get dateCustomRange => 'अपनी सीमा चुनें…';

  @override
  String get dateClear => 'तारीखें हटाएँ';

  @override
  String get pageFirst => 'पहला पृष्ठ';

  @override
  String get pagePrevious => 'पिछला पृष्ठ';

  @override
  String get pageNext => 'अगला पृष्ठ';

  @override
  String pageNumber(int page) {
    return 'पृष्ठ $page';
  }

  @override
  String get listNounRecords => 'रिकॉर्ड';

  @override
  String get listNounRecord => 'रिकॉर्ड';

  @override
  String listShowingRange(int from, int to, String noun) {
    return '$from–$to $noun दिखाए जा रहे हैं';
  }

  @override
  String listShowingRangeOf(int from, int to, int total, String noun) {
    return 'कुल $total $noun में से $from–$to दिखाए जा रहे हैं';
  }

  @override
  String listShowingFirst(int count, String noun) {
    return 'पहले $count $noun दिखाए जा रहे हैं';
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
    return 'कोई मेल खाते $noun नहीं';
  }

  @override
  String get listNoMatchingMessage =>
      'इन फ़िल्टर से कुछ मेल नहीं खाता। तारीख सीमा बढ़ाएँ या फ़िल्टर हटाएँ।';

  @override
  String get listNotCombined => 'साथ वाले फ़िल्टर के साथ नहीं चलता';

  @override
  String get listDateOf => 'किसकी तारीख';

  @override
  String get listLoadMore => 'और लोड करें';

  @override
  String get listCouldNotLoad => 'यह सूची लोड नहीं हो सकी';

  @override
  String get commonNotPermitted => 'अनुमति नहीं है';

  @override
  String get commonCouldNotLoadPage => 'यह पृष्ठ लोड नहीं हो सका';

  @override
  String get commonPleaseTryAgain => 'कृपया फिर से कोशिश करें।';

  @override
  String get commonSomethingWentWrong =>
      'कुछ गलत हो गया। कृपया फिर से कोशिश करें।';

  @override
  String get commonUnlimited => 'असीमित';

  @override
  String get commonAll => 'सभी';

  @override
  String get relativeToday => 'आज';

  @override
  String get relativeTomorrow => 'कल';

  @override
  String get relativeYesterday => 'कल';

  @override
  String relativeInDays(int days) {
    return '$days दिनों में';
  }

  @override
  String relativeDaysAgo(int days) {
    return '$days दिन पहले';
  }

  @override
  String get appFrameMyClinic => 'मेरा क्लिनिक';

  @override
  String get appFrameApplications => 'आवेदन';

  @override
  String get actionContinue => 'जारी रखें';

  @override
  String dialogDateFieldLabel(String label) {
    return '$label (YYYY-MM-DD)';
  }

  @override
  String dialogMoneyFieldLabel(String label, String currency) {
    return '$label ($currency)';
  }

  @override
  String get dialogDateFormatError => 'YYYY-MM-DD प्रारूप का उपयोग करें।';

  @override
  String get dialogAmountFormatError => '1250.50 जैसी राशि दर्ज करें।';

  @override
  String get fieldGender => 'लिंग';

  @override
  String get patientsSubtitle =>
      'आपके क्लिनिक में पंजीकृत सभी लोग। संपर्क विवरण छिपाए गए हैं; पूरा देखने के लिए रिकॉर्ड खोलें।';

  @override
  String get patientsSearchHint => 'नाम, MRN, फ़ोन या ईमेल से खोजें';

  @override
  String get patientsEmptyTitle => 'कोई मरीज़ नहीं मिला';

  @override
  String get patientsEmptyMessage =>
      'किसी मरीज़ का पंजीकरण करें, या खोज और फ़िल्टर बदलें।';

  @override
  String get patientRegister => 'मरीज़ का पंजीकरण करें';

  @override
  String get patientsNoun => 'मरीज़';

  @override
  String get patientsNounOne => 'मरीज़';

  @override
  String get patientColAgeSex => 'आयु / लिंग';

  @override
  String get patientDateOfBirth => 'जन्म तिथि';

  @override
  String get patientDobEstimated => 'अनुमानित';

  @override
  String get patientRegistered => 'पंजीकरण';

  @override
  String get patientAppLinked => 'ऐप से जुड़ा';

  @override
  String get patientGenderUndisclosed => 'नहीं बताया';

  @override
  String patientAgeMonths(int months) {
    return '$months माह';
  }

  @override
  String patientAgeYearsApprox(int age) {
    return '~$age वर्ष';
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
      'पंजीकरण के लिए मरीज़ की सहमति आवश्यक है। उनसे पूछें और केवल सहमति मिलने पर ही बॉक्स पर टिक करें।';

  @override
  String get patientMaybeAlreadySaved =>
      'यह पंजीकरण शायद पहले ही सहेजा जा चुका है। दोबारा पंजीकरण करने से पहले मरीज़ों की सूची जाँचें।';

  @override
  String get patientEditTitle => 'मरीज़ का विवरण संपादित करें';

  @override
  String get patientEditSubtitle =>
      'पहचान, MRN और शाखा यहाँ नहीं बदली जा सकती।';

  @override
  String get patientRegisterSubtitle =>
      'क्लिनिक ID और MRN अपने-आप दिए जाते हैं।';

  @override
  String get patientPersonalDetails => 'व्यक्तिगत विवरण';

  @override
  String get patientChooseBranch => 'एक शाखा चुनें।';

  @override
  String get patientPreferredName => 'पसंदीदा नाम';

  @override
  String get patientAgeOnly => 'केवल आयु';

  @override
  String get patientAgeInYears => 'आयु (वर्षों में)';

  @override
  String get patientAgeHelper => 'अनुमानित जन्म तिथि के रूप में सहेजा जाएगा।';

  @override
  String get patientAgeInvalid => 'आयु पूरे वर्षों में दर्ज करें (0-125)।';

  @override
  String get patientDobFieldLabel => 'जन्म तिथि (YYYY-MM-DD)';

  @override
  String get patientDobInvalid =>
      'YYYY-MM-DD प्रारूप का उपयोग करें, या \"केवल आयु\" चुनें।';

  @override
  String get patientChooseOne => 'एक चुनें।';

  @override
  String get patientBloodGroup => 'ब्लड ग्रुप';

  @override
  String get patientBloodUnknown => 'पता नहीं';

  @override
  String get patientOccupation => 'व्यवसाय';

  @override
  String get patientContact => 'संपर्क';

  @override
  String get patientPhoneOrEmail => 'फ़ोन नंबर या ईमेल पता दर्ज करें।';

  @override
  String get patientAlternatePhone => 'वैकल्पिक फ़ोन';

  @override
  String get patientPreferredLanguage => 'पसंदीदा भाषा (जैसे en, hi)';

  @override
  String get patientPreferredContact => 'संपर्क का पसंदीदा तरीका';

  @override
  String get patientContactSms => 'SMS';

  @override
  String get patientContactWhatsapp => 'WhatsApp';

  @override
  String get patientAddressOptional => 'पता (वैकल्पिक)';

  @override
  String get patientAddressLine1 => 'पता पंक्ति 1';

  @override
  String get patientAddressLine2 => 'पता पंक्ति 2';

  @override
  String get patientCity => 'शहर';

  @override
  String get patientState => 'राज्य';

  @override
  String get patientPostalCode => 'PIN / पोस्टल कोड';

  @override
  String get patientAddress => 'पता';

  @override
  String get patientPin => 'PIN';

  @override
  String patientValidationMinChars(String label, int min) {
    return '$label में कम से कम $min अक्षर होने चाहिए।';
  }

  @override
  String get patientGuardianSection => 'अभिभावक (नाबालिग के लिए)';

  @override
  String get patientGuardianInfo =>
      'नाबालिग के लिए अभिभावक आवश्यक है। सत्यापन का अर्थ है कि आपने कोई दस्तावेज़ देखकर पुष्टि की है; केवल रिश्ते का नाम कुछ साबित नहीं करता।';

  @override
  String get patientGuardianName => 'अभिभावक का नाम';

  @override
  String get patientRelationship => 'रिश्ता';

  @override
  String get patientGuardianPhone => 'अभिभावक का फ़ोन';

  @override
  String get patientDocumentSeen => 'देखा गया दस्तावेज़';

  @override
  String get patientCheckGovernmentId => 'सरकारी पहचान पत्र देखा';

  @override
  String get patientCheckBirthCertificate => 'जन्म प्रमाणपत्र देखा';

  @override
  String get patientCheckCourtOrder => 'अदालत का आदेश देखा';

  @override
  String get patientCheckOtherDocument => 'अन्य दस्तावेज़ देखा';

  @override
  String get patientCheckKnownInPerson => 'व्यक्तिगत रूप से परिचित मरीज़';

  @override
  String get patientRestrictedNotes => 'प्रतिबंधित नोट्स';

  @override
  String get patientRestrictedNotesLabel =>
      'केवल क्लिनिकल स्टाफ़ को दिखने वाले नोट्स';

  @override
  String get patientConsentSection => 'सहमति';

  @override
  String get patientConsentHow => 'यह कैसे दी गई?';

  @override
  String get patientMethodInPersonSigned => 'व्यक्तिगत रूप से हस्ताक्षरित';

  @override
  String get patientMethodInPersonVerbal => 'व्यक्तिगत रूप से मौखिक';

  @override
  String get patientMethodDigitalForm => 'डिजिटल फ़ॉर्म';

  @override
  String get patientMethodPhoneRecorded => 'फ़ोन पर रिकॉर्ड की गई';

  @override
  String get patientConsentReference => 'फ़ॉर्म / संदर्भ संख्या (वैकल्पिक)';

  @override
  String get patientConsentByGuardian => 'सत्यापित अभिभावक ने यह सहमति दी है';

  @override
  String get patientConsentByPatient => 'मरीज़ ने यह सहमति दी है';

  @override
  String get patientConsentLeaveUnticked =>
      'जब तक उन्होंने स्पष्ट रूप से सहमति न दी हो, टिक न करें।';

  @override
  String get patientConsentDefaultText =>
      'मैं सहमत हूँ कि यह क्लिनिक मेरी देखभाल के लिए मेरी व्यक्तिगत और चिकित्सा जानकारी एकत्र, संग्रहीत और उपयोग कर सकता है।';

  @override
  String get patientDuplicateTitle => 'संभावित दोहराए गए मरीज़';

  @override
  String get patientDuplicateInfo =>
      'रिकॉर्ड कभी अपने-आप मर्ज नहीं होते। इन लोगों को जाँचें; अगर यह कोई अलग व्यक्ति है, तो कारण बताकर आगे बढ़ें।';

  @override
  String patientDuplicateMatch(
    String birth,
    String phone,
    String level,
    String reasons,
  ) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'उच्च मिलान',
      'medium': 'मध्यम मिलान',
      'low': 'कम मिलान',
      'other': 'संभावित मिलान',
    });
    return '$birth · $phone · $_temp0 ($reasons)';
  }

  @override
  String get patientMatchNameBirth => 'नाम और जन्म तिथि';

  @override
  String get patientMatchPhoneAddress => 'फ़ोन और पता';

  @override
  String get patientDuplicateWhy => 'यह अलग व्यक्ति क्यों है?';

  @override
  String get patientGoBack => 'वापस जाएँ';

  @override
  String get patientDifferentPerson => 'अलग व्यक्ति, आगे बढ़ें';

  @override
  String get listSeparator => ', ';

  @override
  String get patientAgeEstimated => 'आयु अनुमानित';

  @override
  String patientAboutYearsEstimated(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'लगभग $age वर्ष (अनुमानित जन्म तिथि)',
      one: 'लगभग 1 वर्ष (अनुमानित जन्म तिथि)',
    );
    return '$_temp0';
  }

  @override
  String get teamSearchByName => 'नाम से खोजें';

  @override
  String get teamSpeciality => 'विशेषज्ञता';

  @override
  String get teamRole => 'भूमिका';

  @override
  String get teamDesignation => 'पद';

  @override
  String get teamDepartment => 'विभाग';

  @override
  String get teamDateOfBirth => 'जन्म तिथि';

  @override
  String get teamDateOfBirthIso => 'जन्म तिथि (YYYY-MM-DD)';

  @override
  String get teamNoBranchYet => 'अभी कोई शाखा नहीं';

  @override
  String get teamLogin => 'लॉगिन';

  @override
  String get teamAccountNone => 'कोई नहीं';

  @override
  String get teamInviteToSignIn => 'साइन इन के लिए आमंत्रित करें';

  @override
  String get teamInvitationPendingNote =>
      'एक आमंत्रण लंबित है। इसे \"आमंत्रण\" में प्रबंधित करें।';

  @override
  String get teamNoActiveBranches =>
      'अभी कोई सक्रिय शाखा नहीं है। आप शाखाएँ बाद में दे सकते हैं।';

  @override
  String get doctorsSubtitleAll => 'वे सभी डॉक्टर जिन्हें आप देख सकते हैं।';

  @override
  String get doctorsSubtitleBranch => 'चुनी गई शाखा के डॉक्टर।';

  @override
  String get doctorsEmptyTitle => 'कोई डॉक्टर नहीं मिला';

  @override
  String get doctorsEmptyMessage =>
      'डॉक्टर की प्रोफ़ाइल जोड़ें, फिर उन्हें किसी शाखा में असाइन करें।';

  @override
  String get doctorAdd => 'डॉक्टर जोड़ें';

  @override
  String get doctorHasLogin => 'लॉगिन है';

  @override
  String get doctorProfileTitle => 'डॉक्टर प्रोफ़ाइल';

  @override
  String get doctorDeactivateTitle => 'डॉक्टर को निष्क्रिय करें?';

  @override
  String get doctorDeactivateMessage =>
      'प्रोफ़ाइल और असाइनमेंट का इतिहास बना रहता है। इससे डॉक्टर की एक सीट खाली हो जाती है।';

  @override
  String get doctorDeactivated => 'डॉक्टर निष्क्रिय किए गए।';

  @override
  String get doctorActivated => 'डॉक्टर सक्रिय किए गए।';

  @override
  String doctorRegShort(String number) {
    return 'पंजी. $number';
  }

  @override
  String get doctorProfessionalProfile => 'पेशेवर प्रोफ़ाइल';

  @override
  String get doctorQualifications => 'योग्यताएँ';

  @override
  String get doctorRegistrationNumber => 'पंजीकरण संख्या';

  @override
  String get doctorRegistrationCouncil => 'पंजीकरण परिषद';

  @override
  String get doctorExperience => 'अनुभव';

  @override
  String doctorYears(int count) {
    return '$count वर्ष';
  }

  @override
  String get doctorLanguages => 'भाषाएँ';

  @override
  String get doctorConsultationFee => 'परामर्श शुल्क';

  @override
  String get doctorAssignToBranch => 'शाखा में असाइन करें';

  @override
  String get doctorNotAssigned => 'किसी शाखा में असाइन नहीं।';

  @override
  String doctorBranchSince(String date) {
    return '$date से';
  }

  @override
  String doctorBranchSinceFee(String date, String fee) {
    return '$date से · शुल्क $fee';
  }

  @override
  String get doctorRemoveFromBranch => 'शाखा से हटाएँ';

  @override
  String get doctorRemoveFromBranchTitle => 'शाखा से हटाएँ?';

  @override
  String get doctorRemoveFromBranchMessage =>
      'असाइनमेंट समाप्त होकर इतिहास में रखा जाता है।';

  @override
  String get doctorAssignmentEnded => 'असाइनमेंट समाप्त हुआ।';

  @override
  String get doctorAssigned => 'डॉक्टर असाइन किए गए।';

  @override
  String doctorBranchFeeOptional(String currency) {
    return 'शाखा परामर्श शुल्क $currency में (वैकल्पिक)';
  }

  @override
  String get doctorAssign => 'असाइन करें';

  @override
  String get doctorEditTitle => 'डॉक्टर संपादित करें';

  @override
  String get doctorFormSubtitle =>
      'एक डॉक्टर की एक ही प्रोफ़ाइल होती है और वे कई शाखाओं में काम कर सकते हैं। लॉगिन बाद में आमंत्रण के ज़रिए बनता है।';

  @override
  String get doctorNewPlaceholder => 'नए डॉक्टर';

  @override
  String get doctorQualificationsInput => 'योग्यताएँ (अल्पविराम से अलग करें)';

  @override
  String get doctorSubSpeciality => 'उप-विशेषज्ञता';

  @override
  String get doctorYearsOfExperience => 'अनुभव के वर्ष';

  @override
  String get doctorLanguagesInput => 'भाषाएँ (अल्पविराम से अलग करें)';

  @override
  String doctorDefaultFee(String currency) {
    return 'डिफ़ॉल्ट परामर्श शुल्क ($currency)';
  }

  @override
  String get doctorBiography => 'परिचय';

  @override
  String get doctorMedicalRegistration => 'चिकित्सा पंजीकरण';

  @override
  String get doctorRegistrationCouncilState => 'पंजीकरण परिषद / राज्य';

  @override
  String get staffSubtitleAll => 'आपके क्लिनिक में काम करने वाले लोग।';

  @override
  String get staffSubtitleBranch => 'चुनी गई शाखा का स्टाफ़।';

  @override
  String get staffEmptyTitle => 'अभी कोई स्टाफ़ नहीं';

  @override
  String get staffEmptyMessage =>
      'स्टाफ़ सदस्य जोड़ें और उन्हें साइन इन के लिए आमंत्रित करें।';

  @override
  String get staffAdd => 'स्टाफ़ जोड़ें';

  @override
  String get staffAccessConfirmMessage =>
      'व्यक्ति का EazyClinic खाता बना रहता है; केवल इस क्लिनिक तक उनकी पहुँच बदलती है।';

  @override
  String get staffProfileTitle => 'स्टाफ़ प्रोफ़ाइल';

  @override
  String get staffSendInvitation => 'आमंत्रण भेजें';

  @override
  String get staffActivated => 'स्टाफ़ सदस्य सक्रिय किया गया।';

  @override
  String get staffSuspend => 'निलंबित करें';

  @override
  String get staffSuspended => 'स्टाफ़ सदस्य निलंबित किया गया।';

  @override
  String get staffSuspendTitle => 'पहुँच निलंबित करें?';

  @override
  String get staffDeactivated => 'स्टाफ़ सदस्य निष्क्रिय किया गया।';

  @override
  String get staffDeactivateTitle => 'इस व्यक्ति को निष्क्रिय करें?';

  @override
  String staffInvitationPendingUntil(String date) {
    return 'आमंत्रण $date तक लंबित है। इसे \"आमंत्रण\" पेज से दोबारा भेजें या निरस्त करें।';
  }

  @override
  String get staffInvitationExpired =>
      'आमंत्रण की अवधि समाप्त हो गई है। इसे \"आमंत्रण\" पेज से दोबारा भेजें।';

  @override
  String get staffJoined => 'जुड़ने की तिथि';

  @override
  String get staffNotActivatedYet => 'अभी सक्रिय नहीं';

  @override
  String get staffAccessSection => 'पहुँच';

  @override
  String get staffEditTitle => 'स्टाफ़ सदस्य संपादित करें';

  @override
  String get staffAddTitle => 'स्टाफ़ सदस्य जोड़ें';

  @override
  String get staffFormSubtitle =>
      'इस ईमेल पते पर भेजा आमंत्रण स्वीकार करने के बाद ही उन्हें पहुँच मिलती है।';

  @override
  String get staffChooseBranch => 'कम से कम एक शाखा या सभी शाखाएँ चुनें।';

  @override
  String get staffNewPlaceholder => 'नया स्टाफ़ सदस्य';

  @override
  String get staffJoiningDateIso => 'जुड़ने की तिथि (YYYY-MM-DD)';

  @override
  String get staffRoleAndBranches => 'भूमिका और शाखाएँ';

  @override
  String get staffAllBranchesAccess => 'सभी शाखाओं तक पहुँच';

  @override
  String get staffRoleChangedElsewhere =>
      'आमंत्रित या सक्रिय व्यक्ति की भूमिका और शाखाएँ \"भूमिकाएँ और पहुँच\" में बदली जाती हैं।';

  @override
  String get staffInviteNow => 'आमंत्रण अभी बनाएँ';

  @override
  String get staffInviteNowHelp =>
      'आपके प्लान की एक स्टाफ़ सीट इस्तेमाल होती है।';

  @override
  String get invitationsSubtitle =>
      'एक बार इस्तेमाल होने वाले लिंक जिनसे लोग आपके क्लिनिक से जुड़ते हैं। ईमेल/SMS से भेजना सेट नहीं है: लिंक खुद साझा करें।';

  @override
  String get invitationsEmptyTitle => 'कोई आमंत्रण नहीं';

  @override
  String get invitationsEmptyMessage =>
      'जब आप स्टाफ़ या डॉक्टरों को आमंत्रित करते हैं, तो आमंत्रण यहाँ दिखते हैं।';

  @override
  String get invitationKindStaff => 'स्टाफ़';

  @override
  String get invitationKindDoctor => 'डॉक्टर';

  @override
  String invitationRowMeta(String kind, String role, String date) {
    return '$kind · $role · समाप्ति $date';
  }

  @override
  String get invitationResend => 'दोबारा भेजें';

  @override
  String get invitationRevoke => 'निरस्त करें';

  @override
  String get invitationRevokeTitle => 'आमंत्रण निरस्त करें?';

  @override
  String get invitationRevokeMessage => 'लिंक तुरंत काम करना बंद कर देगा।';

  @override
  String get invitationRevoked => 'आमंत्रण निरस्त किया गया।';

  @override
  String get finFindPatient => 'मरीज़ खोजें';

  @override
  String get finChangePatient => 'मरीज़ बदलें';

  @override
  String get finPatientSearchLabel => 'नाम, मरीज़ संख्या या फ़ोन';

  @override
  String get finNoPatientsFound => 'कोई मरीज़ नहीं मिला।';

  @override
  String get finHistory => 'इतिहास';

  @override
  String get finApprove => 'स्वीकृत करें';

  @override
  String get finReject => 'अस्वीकार करें';

  @override
  String get finCategory => 'श्रेणी';

  @override
  String get finPayment => 'भुगतान';

  @override
  String get finClinic => 'क्लिनिक';

  @override
  String get finCurrency => 'मुद्रा';

  @override
  String get finFilterByStatus => 'स्थिति के अनुसार फ़िल्टर करें';

  @override
  String get finDownloadPdf => 'PDF डाउनलोड करें';

  @override
  String get finPdfDownloaded => 'PDF डाउनलोड हो गया';

  @override
  String get finQuantity => 'मात्रा';

  @override
  String get finService => 'सेवा';

  @override
  String get finUnitPrice => 'इकाई मूल्य';

  @override
  String get finReference => 'संदर्भ';

  @override
  String get paymentMethodCash => 'नकद';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'कार्ड';

  @override
  String get paymentMethodBankTransfer => 'बैंक ट्रांसफ़र';

  @override
  String get paymentMethodCheque => 'चेक';

  @override
  String get paymentMethodOnline => 'ऑनलाइन';

  @override
  String get invoicesSubtitle =>
      'मरीज़ों के लिए बनाए गए बिल। राशि की गणना सर्वर करता है।';

  @override
  String get invoicesSearchHint => 'इनवॉइस नंबर (INV-000001)';

  @override
  String get invoicesEmptyTitle => 'कोई इनवॉइस नहीं';

  @override
  String get invoicesEmptyMessage => 'बिलिंग शुरू करने के लिए एक इनवॉइस बनाएँ।';

  @override
  String get invoiceNew => 'नया इनवॉइस';

  @override
  String invoiceDueOn(String date) {
    return 'देय $date';
  }

  @override
  String invoiceDueAmount(String amount) {
    return 'देय $amount';
  }

  @override
  String get invoiceNewSubtitle =>
      'मरीज़ चुनें, फिर अगली स्क्रीन पर सेवाएँ जोड़ें।';

  @override
  String get invoiceLinkedToAppointment =>
      'यह इनवॉइस उस अपॉइंटमेंट से जुड़ेगा जहाँ से आप आए हैं।';

  @override
  String get invoiceCreateDraft => 'ड्राफ़्ट बनाएँ';

  @override
  String get invoiceUpdated => 'इनवॉइस अपडेट हो गया।';

  @override
  String invoiceTitleNumber(String number) {
    return 'इनवॉइस $number';
  }

  @override
  String get invoiceDraftTitle => 'ड्राफ़्ट इनवॉइस';

  @override
  String get invoicePatientAccount => 'मरीज़ का खाता';

  @override
  String invoiceOverdueSince(String date, String amount) {
    return '$date से अतिदेय। $amount बकाया है।';
  }

  @override
  String get invoiceDateLabel => 'इनवॉइस की तारीख';

  @override
  String get invoiceDueDateLabel => 'देय तिथि';

  @override
  String get invoiceLines => 'पंक्तियाँ';

  @override
  String get invoiceAddService => 'सेवा जोड़ें';

  @override
  String get invoiceCustomItem => 'कस्टम आइटम';

  @override
  String get invoiceNoLines =>
      'अभी कोई पंक्ति नहीं है। कैटलॉग से कोई सेवा जोड़ें।';

  @override
  String invoiceLineQuantity(String quantity, String price) {
    return '$quantity × $price';
  }

  @override
  String invoiceLineDiscount(String amount) {
    return 'छूट $amount';
  }

  @override
  String invoiceLineTax(String amount, String rule) {
    return 'कर $amount ($rule)';
  }

  @override
  String get invoiceRemoveLine => 'पंक्ति हटाएँ';

  @override
  String get invoiceTotals => 'कुल योग';

  @override
  String get invoiceDiscount => 'छूट';

  @override
  String get invoiceSubtotal => 'उप-योग';

  @override
  String get invoiceDiscounts => 'छूट';

  @override
  String get invoiceTax => 'कर';

  @override
  String get invoiceGrandTotal => 'कुल राशि';

  @override
  String get invoiceDebitNotes => 'डेबिट नोट';

  @override
  String get invoiceCreditNotes => 'क्रेडिट नोट';

  @override
  String get invoiceFromAdvanceCredit => 'अग्रिम क्रेडिट से';

  @override
  String get invoiceAdjustments => 'समायोजन';

  @override
  String get invoiceCreditNote => 'क्रेडिट नोट';

  @override
  String get invoiceDebitNote => 'डेबिट नोट';

  @override
  String get invoiceFinalize => 'इनवॉइस को अंतिम रूप दें';

  @override
  String get invoiceFinalizeConfirmTitle => 'इनवॉइस को अंतिम रूप दें?';

  @override
  String get invoiceFinalizeConfirmBody =>
      'कीमतें और कर तय हो जाएँगे। बाद में बदलाव के लिए क्रेडिट या डेबिट नोट चाहिए।';

  @override
  String get invoiceFinalizeAction => 'अंतिम रूप दें';

  @override
  String get invoiceFinalized => 'इनवॉइस को अंतिम रूप दे दिया गया।';

  @override
  String get invoiceCreditDebitNote => 'क्रेडिट / डेबिट नोट';

  @override
  String get invoiceCancel => 'इनवॉइस रद्द करें';

  @override
  String get invoiceCancelMessage =>
      'रद्द किया गया इनवॉइस आपके कारण के साथ रिकॉर्ड में रहता है।';

  @override
  String get invoiceCancelled => 'इनवॉइस रद्द कर दिया गया।';

  @override
  String get invoiceCatalogueEmpty =>
      'सेवा कैटलॉग खाली है। पहले सेवाएँ जोड़ें या कस्टम आइटम का उपयोग करें।';

  @override
  String get invoiceAddServiceNote =>
      'सर्वर कैटलॉग का मौजूदा मूल्य और कर लागू करता है।';

  @override
  String get invoiceCustomItemNote =>
      'ऐसे एक बार के शुल्क के लिए जो कैटलॉग में नहीं है।';

  @override
  String get invoiceDiscountTitle => 'इनवॉइस छूट';

  @override
  String get invoiceDiscountNote =>
      'आपकी भूमिका के लिए क्लिनिक ने छूट की सीमा तय की है। छूट हटाने के लिए मान खाली छोड़ दें।';

  @override
  String get invoiceDiscountValue => 'मान (प्रतिशत, या निश्चित के लिए रुपये)';

  @override
  String get invoiceDiscountApplied => 'छूट लागू हो गई।';

  @override
  String get discountTypePercent => 'प्रतिशत';

  @override
  String get discountTypeFixed => 'निश्चित राशि';

  @override
  String get invoiceAdjustTitle => 'क्रेडिट या डेबिट नोट';

  @override
  String get invoiceAdjustNote =>
      'क्रेडिट नोट बकाया राशि घटाता है (शून्य से कम कभी नहीं)। पहले से चुकाया गया पैसा रिफ़ंड से लौटाया जाता है।';

  @override
  String get noteTypeCredit => 'क्रेडिट';

  @override
  String get noteTypeDebit => 'डेबिट';

  @override
  String get invoiceNoteRecorded => 'नोट दर्ज हो गया।';

  @override
  String get invoiceField => 'इनवॉइस';

  @override
  String get paymentCollect => 'भुगतान लें';

  @override
  String paymentCollectNote(String amount) {
    return 'केवल वही राशि दर्ज करें जो आपको वास्तव में मिली है। $amount बकाया है।';
  }

  @override
  String get paymentRecord => 'भुगतान दर्ज करें';

  @override
  String get paymentAmountReceived => 'प्राप्त राशि';

  @override
  String get paymentMethod => 'तरीका';

  @override
  String get paymentReferenceHint =>
      'लेन-देन संदर्भ (UPI / कार्ड / बैंक / चेक)';

  @override
  String get paymentReference => 'लेन-देन संदर्भ';

  @override
  String get paymentRecorded => 'भुगतान दर्ज हो गया।';

  @override
  String get paymentRecordAdvance => 'अग्रिम दर्ज करें';

  @override
  String get paymentAdvanceNote =>
      'यह राशि इस मरीज़ के क्रेडिट के रूप में रखी जाती है और बाद में इनवॉइस पर लगाई जा सकती है।';

  @override
  String get paymentAdvanceRecorded => 'अग्रिम दर्ज हो गया।';

  @override
  String get paymentsSubtitle => 'क्लिनिक में प्राप्त राशि।';

  @override
  String get paymentsSearchHint => 'नीचे दिए फ़िल्टर से खोजें';

  @override
  String get paymentsEmptyTitle => 'अभी कोई भुगतान नहीं';

  @override
  String get paymentsEmptyMessage =>
      'इनवॉइस के बदले या अग्रिम के रूप में लिए जाने पर भुगतान यहाँ दिखेंगे।';

  @override
  String paymentTitle(String number) {
    return 'भुगतान $number';
  }

  @override
  String get paymentViewReceipt => 'रसीद देखें';

  @override
  String get paymentReceived => 'प्राप्त';

  @override
  String get paymentReceivedBy => 'प्राप्तकर्ता';

  @override
  String get paymentAppliedToInvoices => 'इनवॉइस पर लगाया गया';

  @override
  String get paymentAdvanceCredit => 'अग्रिम (क्रेडिट)';

  @override
  String get paymentAppliedTo => 'किस पर लगाया गया';

  @override
  String get paymentKeptAsAdvance =>
      'पूरी राशि अग्रिम क्रेडिट के रूप में रखी गई।';

  @override
  String get refundRequest => 'रिफ़ंड का अनुरोध करें';

  @override
  String get refundRequestNote =>
      'रिफ़ंड के लिए स्वीकृति ज़रूरी है, और यह तभी दर्ज होता है जब पैसा वास्तव में लौटाया जाए।';

  @override
  String get refundInvoiceAgainst => 'किस इनवॉइस के बदले रिफ़ंड';

  @override
  String get refundAmount => 'रिफ़ंड की राशि';

  @override
  String get refundRequested => 'रिफ़ंड का अनुरोध हो गया।';

  @override
  String receiptTitle(String number) {
    return 'रसीद $number';
  }

  @override
  String get receiptSubtitle =>
      'इस रसीद की कॉपी कभी भी फिर से खोली जा सकती है।';

  @override
  String get receiptNumber => 'रसीद नंबर';

  @override
  String receiptBalanceAfter(String amount) {
    return 'इस भुगतान के बाद शेष: $amount';
  }

  @override
  String get receiptAdvanceKept => 'क्रेडिट के रूप में रखा गया अग्रिम';

  @override
  String receiptPatientOutstanding(String amount) {
    return 'इस मरीज़ का अब कुल बकाया: $amount';
  }

  @override
  String get patientAccountSubtitle => 'इनवॉइस, बकाया राशि और अग्रिम क्रेडिट।';

  @override
  String get patientNothingOwed => 'कुछ भी बकाया नहीं है।';

  @override
  String get patientAdvanceCredit => 'अग्रिम क्रेडिट';

  @override
  String get patientAvailableCredit => 'उपलब्ध क्रेडिट';

  @override
  String get patientApplyCreditToInvoice => 'क्रेडिट को किसी इनवॉइस पर लगाएँ';

  @override
  String get patientNoCreditHistory => 'कोई क्रेडिट इतिहास नहीं।';

  @override
  String patientLedgerBalance(String amount) {
    return 'शेष $amount';
  }

  @override
  String get creditAdvanceIn => 'अग्रिम जमा';

  @override
  String get creditApplied => 'लगाया गया';

  @override
  String get creditRefundOut => 'रिफ़ंड भुगतान';

  @override
  String get patientNoOutstandingInvoice => 'किसी भी इनवॉइस पर बकाया नहीं है।';

  @override
  String patientInvoiceDueChoice(String number, String amount) {
    return '$number — $amount देय';
  }

  @override
  String get patientApplyCredit => 'क्रेडिट लगाएँ';

  @override
  String get patientApplyCreditNote =>
      'सबसे पुराना क्रेडिट पहले लगाया जाता है; सर्वर राशि को बचे हुए बकाया तक सीमित रखता है।';

  @override
  String get patientCreditApplied => 'क्रेडिट लगा दिया गया।';

  @override
  String get tenantsTitle => 'टेनेंट';

  @override
  String tenantsSubtitle(String brand) {
    return '$brand पर स्वीकृत क्लिनिक।';
  }

  @override
  String get tenantsSearchHint => 'क्लिनिक का नाम खोजें';

  @override
  String get tenantsEmptyTitle => 'कोई टेनेंट नहीं मिला';

  @override
  String get tenantsEmptyMessage =>
      'क्लिनिक आवेदन स्वीकृत होने पर टेनेंट बनते हैं।';

  @override
  String tenantHeaderSubtitle(String id, String slug) {
    return 'टेनेंट $id · /$slug';
  }

  @override
  String get tenantRetryProvisioning => 'सेटअप दोबारा चलाएँ';

  @override
  String get tenantProvisioningRetried => 'सेटअप दोबारा चलाया गया।';

  @override
  String get tenantSuspend => 'निलंबित करें';

  @override
  String get tenantSuspendTitle => 'क्लिनिक निलंबित करें';

  @override
  String get tenantSuspendMessage =>
      'क्लिनिक की पहुँच तुरंत बंद हो जाएगी। उसका डेटा सुरक्षित रहेगा।';

  @override
  String get tenantSuspended => 'क्लिनिक निलंबित किया गया।';

  @override
  String get tenantReactivate => 'फिर से सक्रिय करें';

  @override
  String get tenantReactivateTitle => 'क्लिनिक फिर से सक्रिय करें';

  @override
  String get tenantReactivateMessage =>
      'वैध सदस्यता आवश्यक है। सर्वर जाँच सफल होने पर ही पहुँच बहाल होगी।';

  @override
  String get tenantReactivated => 'क्लिनिक फिर से सक्रिय किया गया।';

  @override
  String get tenantClose => 'क्लिनिक बंद करें';

  @override
  String get tenantCloseMessage =>
      'बंद करना अंतिम है: सदस्यता रद्द हो जाएगी और क्लिनिक दोबारा नहीं खुल सकेगा। कोई क्लिनिकल या वित्तीय डेटा नहीं हटाया जाता।';

  @override
  String get tenantClosePermanently => 'क्लिनिक हमेशा के लिए बंद करें';

  @override
  String get tenantClosed => 'क्लिनिक बंद किया गया।';

  @override
  String tenantProvisioningFailed(String error) {
    return 'सेटअप विफल रहा ($error)। क्लिनिक अभी सक्रिय नहीं है। कारण ठीक होने पर दोबारा प्रयास करें।';
  }

  @override
  String tenantLastStatusReason(String reason) {
    return 'पिछली स्थिति का कारण: $reason';
  }

  @override
  String get tenantOverview => 'अवलोकन';

  @override
  String get fieldTenantId => 'टेनेंट ID';

  @override
  String get fieldSlug => 'स्लग';

  @override
  String get fieldCreated => 'बनाया गया';

  @override
  String get fieldApproved => 'स्वीकृत';

  @override
  String get fieldApprovedBy => 'स्वीकृत करने वाले';

  @override
  String get fieldOwnerAccountId => 'मालिक का खाता ID';

  @override
  String get tenantApplicationSection => 'आवेदन';

  @override
  String tenantApplicationLink(String id, String status) {
    return '$id ($status)';
  }

  @override
  String get tenantSubscriptionSection => 'सदस्यता';

  @override
  String get tenantAssignSubscription => 'सदस्यता असाइन करें';

  @override
  String get tenantNoSubscription => 'कोई सदस्यता नहीं।';

  @override
  String get fieldPlan => 'प्लान';

  @override
  String planNameVersion(String name, String version) {
    return '$name (v$version)';
  }

  @override
  String get fieldPrice => 'कीमत';

  @override
  String pricePerInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price / माह',
      'yearly': '$price / वर्ष',
      'other': '$price / $interval',
    });
    return '$_temp0';
  }

  @override
  String get fieldEnds => 'समाप्ति';

  @override
  String get tenantOpenSubscription => 'सदस्यता खोलें';

  @override
  String get tenantProvisioningSection => 'सेटअप';

  @override
  String get fieldJobStatus => 'जॉब की स्थिति';

  @override
  String get fieldAttempts => 'प्रयास';

  @override
  String get fieldLastError => 'आख़िरी त्रुटि';

  @override
  String get tenantAuditHistory => 'ऑडिट इतिहास';

  @override
  String get tenantNoEntries => 'कोई प्रविष्टि नहीं।';

  @override
  String get tenantSubscriptionAssigned => 'सदस्यता असाइन की गई।';

  @override
  String get tenantStartAsTrial => 'ट्रायल के रूप में शुरू करें';

  @override
  String get actionAssign => 'असाइन करें';

  @override
  String get auditTitle => 'ऑडिट लॉग';

  @override
  String get auditSubtitle =>
      'किसने क्या, कब और क्यों किया, इसका केवल-जोड़ने-योग्य रिकॉर्ड। प्रविष्टियाँ बदली या हटाई नहीं जा सकतीं।';

  @override
  String get auditNounMany => 'प्रविष्टियाँ';

  @override
  String get auditNounOne => 'प्रविष्टि';

  @override
  String get fieldCategory => 'श्रेणी';

  @override
  String get auditAllCategories => 'सभी श्रेणियाँ';

  @override
  String get fieldAction => 'कार्रवाई';

  @override
  String get auditActionHint => 'जैसे tenant.suspended';

  @override
  String get fieldActorUid => 'कर्ता UID';

  @override
  String get auditEmptyTitle => 'कोई ऑडिट प्रविष्टि नहीं';

  @override
  String get auditEmptyMessage =>
      'प्लेटफ़ॉर्म की कार्रवाइयाँ होते ही यहाँ दिखेंगी।';

  @override
  String get fieldWhen => 'कब';

  @override
  String get fieldTarget => 'लक्ष्य';

  @override
  String get fieldClinic => 'क्लिनिक';

  @override
  String get auditPlatform => 'प्लेटफ़ॉर्म';

  @override
  String get fieldActor => 'कर्ता';

  @override
  String get auditActorSystem => 'सिस्टम';

  @override
  String get auditNothingRecorded => 'कुछ दर्ज नहीं है।';

  @override
  String get auditEntry => 'प्रविष्टि';

  @override
  String get fieldOutcome => 'परिणाम';

  @override
  String get fieldTargetId => 'लक्ष्य ID';

  @override
  String get auditPlatformLevel => 'प्लेटफ़ॉर्म स्तर';

  @override
  String get fieldActorRole => 'कर्ता की भूमिका';

  @override
  String get fieldRequestId => 'अनुरोध ID';

  @override
  String get fieldEntryId => 'प्रविष्टि ID';

  @override
  String get auditBefore => 'पहले';

  @override
  String get auditAfter => 'बाद में';

  @override
  String get auditCatAppointmentType => 'अपॉइंटमेंट का प्रकार';

  @override
  String get auditCatBranch => 'शाखा';

  @override
  String get auditCatClinic => 'क्लिनिक';

  @override
  String get auditCatClinicApplication => 'क्लिनिक आवेदन';

  @override
  String get auditCatComplianceCredential => 'अनुपालन प्रमाण-पत्र';

  @override
  String get auditCatComplianceEvidence => 'अनुपालन साक्ष्य';

  @override
  String get auditCatComplianceItem => 'अनुपालन मद';

  @override
  String get auditCatComplianceProfile => 'अनुपालन प्रोफ़ाइल';

  @override
  String get auditCatCountry => 'देश';

  @override
  String get auditCatDoctor => 'डॉक्टर';

  @override
  String get auditCatDoctorAvailability => 'डॉक्टर की उपलब्धता';

  @override
  String get auditCatInvitation => 'आमंत्रण';

  @override
  String get auditCatMember => 'सदस्य';

  @override
  String get auditCatPaymentEligibility => 'भुगतान पात्रता';

  @override
  String get auditCatPlatformUser => 'प्लेटफ़ॉर्म उपयोगकर्ता';

  @override
  String get auditCatRole => 'भूमिका';

  @override
  String get auditCatScheduleException => 'शेड्यूल अपवाद';

  @override
  String get auditCatStaff => 'स्टाफ़';

  @override
  String get auditCatSubscription => 'सदस्यता';

  @override
  String get auditCatSubscriptionPlan => 'सदस्यता प्लान';

  @override
  String get auditCatTaxPolicy => 'कर नीति';

  @override
  String get auditCatTenant => 'टेनेंट';

  @override
  String minutesShort(Object minutes) {
    return '$minutes मिनट';
  }

  @override
  String validationWholeNumberRange(int min, int max) {
    return '$min से $max तक की पूर्ण संख्या दर्ज करें।';
  }

  @override
  String apptTypeAudienceSpecialitiesOnly(String specialities) {
    return 'केवल $specialities';
  }

  @override
  String apptTypeAudienceDoctorsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'केवल $count डॉक्टर',
      one: 'केवल 1 डॉक्टर',
    );
    return '$_temp0';
  }

  @override
  String get apptTypeChooseSpeciality => 'कम से कम एक विशेषज्ञता चुनें।';

  @override
  String get apptTypeChooseDoctor => 'कम से कम एक डॉक्टर चुनें।';

  @override
  String get apptTypeNewTitle => 'नया अपॉइंटमेंट प्रकार';

  @override
  String get apptTypeEditTitle => 'अपॉइंटमेंट प्रकार संपादित करें';

  @override
  String get apptTypeDurationLabel => 'अवधि (मिनट)';

  @override
  String get apptTypeBufferLabel => 'बाद का अंतराल (मिनट)';

  @override
  String get apptTypeFeeLabel => 'डिफ़ॉल्ट शुल्क (पैसे, वैकल्पिक)';

  @override
  String get apptTypeAvailableFor => 'किसके लिए उपलब्ध';

  @override
  String get apptTypeAudienceTheseSpecialities => 'ये विशेषज्ञताएँ';

  @override
  String get apptTypeAudienceTheseDoctors => 'ये डॉक्टर';

  @override
  String get apptTypeNoSpecialities =>
      'अभी किसी डॉक्टर की विशेषज्ञता दर्ज नहीं है।';

  @override
  String get apptTypeAudienceNote =>
      'बुकिंग करते समय अन्य डॉक्टरों को यह प्रकार नहीं दिखेगा। मौजूदा बुकिंग नहीं बदलेंगी।';

  @override
  String get apptTypesSubtitle =>
      'अवधि और अंतराल सहित विज़िट के प्रकार। स्लॉट इन्हीं से बनते हैं।';

  @override
  String get apptTypesEmptyTitle => 'अभी कोई अपॉइंटमेंट प्रकार नहीं';

  @override
  String get apptTypesEmptyMessage =>
      'बुकिंग से पहले \"सामान्य परामर्श\" जैसा कोई प्रकार जोड़ें।';

  @override
  String get apptTypesNew => 'नया प्रकार';

  @override
  String get apptTypeCreated => 'अपॉइंटमेंट प्रकार बनाया गया।';

  @override
  String get apptTypeUpdated => 'अपॉइंटमेंट प्रकार अपडेट किया गया।';

  @override
  String get apptTypeActivated => 'अपॉइंटमेंट प्रकार सक्रिय किया गया।';

  @override
  String get apptTypeDeactivated => 'अपॉइंटमेंट प्रकार निष्क्रिय किया गया।';

  @override
  String apptTypeDurationWithBuffer(Object minutes, Object buffer) {
    return '$minutes मिनट + $buffer मिनट अंतराल';
  }

  @override
  String get schedTitle => 'डॉक्टर की उपलब्धता';

  @override
  String get schedSubtitle =>
      'शाखा के अनुसार साप्ताहिक समय, अवकाश, छुट्टियाँ और विशेष दिन।';

  @override
  String get schedSaved => 'शेड्यूल सहेजा गया।';

  @override
  String get schedSavedShort => 'सहेजा गया।';

  @override
  String get schedChooseBranchFirst => 'पहले एक शाखा चुनें।';

  @override
  String get schedChooseBranch => 'एक शाखा चुनें।';

  @override
  String get schedBranchHolidayTitle => 'शाखा की छुट्टी या बंदी';

  @override
  String get schedDoctorLeaveTitle => 'डॉक्टर का अवकाश या विशेष समय';

  @override
  String get schedExceptionNote =>
      'इस अवधि की मौजूदा अपॉइंटमेंट रद्द नहीं होतीं: उनकी सूची दिखाई जाती है ताकि आप स्वयं उन्हें पुनर्निर्धारित या रद्द कर सकें।';

  @override
  String get schedFirstDay => 'पहला दिन';

  @override
  String get schedLastDayOptional => 'अंतिम दिन (वैकल्पिक)';

  @override
  String get schedOnlyFrom => 'केवल इस समय से (HH:MM, वैकल्पिक)';

  @override
  String get schedOnlyUntil => 'केवल इस समय तक (HH:MM, वैकल्पिक)';

  @override
  String get schedSpecialDayHours => 'विशेष दिन के कार्य घंटे (09:00-13:00)';

  @override
  String schedAffectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपॉइंटमेंट पर ध्यान देना ज़रूरी है',
      one: '1 अपॉइंटमेंट पर ध्यान देना ज़रूरी है',
    );
    return '$_temp0';
  }

  @override
  String get schedAffectedMessage =>
      'वे अभी भी बुक हैं। हर एक को खोलकर पुनर्निर्धारित या रद्द करें।';

  @override
  String get schedLoadingDoctors => 'डॉक्टर लोड हो रहे हैं…';

  @override
  String get schedDoctorsLoadFailed => 'डॉक्टर लोड नहीं हो सके।';

  @override
  String get schedNoDoctorsYet => 'अभी कोई डॉक्टर नहीं।';

  @override
  String get schedNoDoctorsAtBranch => 'इस शाखा में अभी कोई डॉक्टर नहीं।';

  @override
  String get schedChooseDoctorTitle => 'एक डॉक्टर चुनें';

  @override
  String get schedChooseDoctorMessage =>
      'शेड्यूल देखने या बदलने के लिए शाखा और डॉक्टर चुनें।';

  @override
  String get schedWeeklyTitle => 'साप्ताहिक शेड्यूल';

  @override
  String get schedNew => 'नया शेड्यूल';

  @override
  String get schedNone =>
      'अभी कोई शेड्यूल नहीं: इस डॉक्टर के साथ बुकिंग नहीं हो सकती।';

  @override
  String schedFrom(String branch, String from) {
    return '$branch · $from से';
  }

  @override
  String schedFromTo(String branch, String from, String to) {
    return '$branch · $from से $to तक';
  }

  @override
  String schedDayHours(String day, String hours) {
    return '$day: $hours';
  }

  @override
  String get schedClosed => 'बंद';

  @override
  String schedSessionsWithBreaks(String sessions, String breaks) {
    return '$sessions (ब्रेक $breaks)';
  }

  @override
  String schedDefaults(
    Object duration,
    Object buffer,
    Object perSlot,
    String timezone,
  ) {
    return 'डिफ़ॉल्ट $duration मिनट, अंतराल $buffer मिनट, प्रति स्लॉट $perSlot · $timezone';
  }

  @override
  String get schedEndTitle => 'यह शेड्यूल समाप्त करें?';

  @override
  String get schedEndMessage =>
      'इन तारीखों के लिए अब डॉक्टर के साथ बुकिंग नहीं हो सकेगी। शेड्यूल इतिहास में रखा जाएगा।';

  @override
  String get schedEndAction => 'शेड्यूल समाप्त करें';

  @override
  String get schedEnded => 'शेड्यूल समाप्त किया गया।';

  @override
  String get schedLeaveTitle => 'अवकाश और विशेष दिन';

  @override
  String get schedAddLeave => 'अवकाश जोड़ें';

  @override
  String get schedHolidaysTitle => 'शाखा की छुट्टियाँ और बंदी';

  @override
  String get schedAddHoliday => 'छुट्टी जोड़ें';

  @override
  String get schedNothingUpcoming => 'आगे कुछ नहीं है।';

  @override
  String schedExceptionDay(String type, String date) {
    return '$type: $date';
  }

  @override
  String schedExceptionDays(String type, String start, String end) {
    return '$type: $start से $end तक';
  }

  @override
  String schedExceptionHours(String text, String hours) {
    return '$text ($hours)';
  }

  @override
  String get schedDeclaredByDoctor => 'डॉक्टर द्वारा घोषित';

  @override
  String get schedCancelEntryTitle => 'यह प्रविष्टि रद्द करें?';

  @override
  String get schedCancelEntryMessage =>
      'इन तारीखों के लिए डॉक्टर के साथ फिर से बुकिंग हो सकेगी।';

  @override
  String get schedCancelEntryAction => 'प्रविष्टि रद्द करें';

  @override
  String get schedEntryCancelled => 'प्रविष्टि रद्द की गई।';

  @override
  String get schedRangesInvalid => '09:00-13:00, 17:00-20:00 के रूप में लिखें';

  @override
  String get schedNewWeekly => 'नया साप्ताहिक शेड्यूल';

  @override
  String get schedEditWeekly => 'साप्ताहिक शेड्यूल संपादित करें';

  @override
  String get schedWeeklyHelp =>
      'हर दिन को समय-सीमाओं के रूप में लिखें, जैसे 09:00-13:00, 17:00-20:00। जिस दिन डॉक्टर काम नहीं करते, उसे खाली छोड़ें। समय शाखा के टाइम ज़ोन में हैं।';

  @override
  String get schedSessions => 'सत्र';

  @override
  String get schedBreaks => 'ब्रेक';

  @override
  String get schedSlotMin => 'स्लॉट (मिनट)';

  @override
  String get schedBufferMin => 'अंतराल (मिनट)';

  @override
  String get schedPerSlot => 'प्रति स्लॉट';

  @override
  String get schedEffectiveFrom => 'लागू होने की तारीख (YYYY-MM-DD)';

  @override
  String get schedUntilOptional => 'तक (वैकल्पिक)';

  @override
  String get schedSaveSchedule => 'शेड्यूल सहेजें';

  @override
  String get schedExceptionClinicHoliday => 'क्लिनिक की छुट्टी';

  @override
  String get schedExceptionBranchClosure => 'शाखा बंद';

  @override
  String get schedExceptionEmergency => 'आपात अनुपलब्धता';

  @override
  String get schedExceptionDoctorLeave => 'डॉक्टर का अवकाश';

  @override
  String get schedExceptionPersonalLeave => 'व्यक्तिगत अवकाश';

  @override
  String get schedExceptionSickLeave => 'बीमारी की छुट्टी';

  @override
  String get schedExceptionSpecialDay => 'विशेष कार्य दिवस';

  @override
  String get queueDoctorSubtitle =>
      'एक डॉक्टर के आज के मरीज़: बुलाएँ, छोड़ें और पूरा करें।';

  @override
  String get queueLive => 'लाइव';

  @override
  String get queueLiveTooltip =>
      'यह पेज हर कुछ सेकंड में अपने-आप रीफ़्रेश होता है।';

  @override
  String get queueRefreshNow => 'अभी रीफ़्रेश करें';

  @override
  String get queueChooseDoctorMessage =>
      'जिसकी कतार चलानी है, वह शाखा और डॉक्टर चुनें।';

  @override
  String get queueNoShow => 'नहीं आए';

  @override
  String get queueNowServing => 'अभी बारी';

  @override
  String get queueNext => 'अगला';

  @override
  String get queueCallNext => 'अगले को बुलाएँ';

  @override
  String get queueNextCalled => 'अगले मरीज़ को बुलाया गया।';

  @override
  String queueUpdatedAt(String time) {
    return '$time पर अपडेट किया गया';
  }

  @override
  String get queueEmptyTitle => 'अभी किसी का चेक-इन नहीं हुआ';

  @override
  String get queueEmptyMessage =>
      'चेक-इन के बाद या वॉक-इन के रूप में मरीज़ यहाँ दिखते हैं।';

  @override
  String queuePosition(Object position) {
    return 'क्रम $position';
  }

  @override
  String get queuePriority => 'प्राथमिकता';

  @override
  String get queueReasonRecorded => 'यह कतार के इतिहास में दर्ज होता है।';

  @override
  String get queueActionCall => 'बुलाएँ';

  @override
  String get queueActionSkip => 'छोड़ें';

  @override
  String get queueActionRecall => 'फिर से बुलाएँ';

  @override
  String get queueActionStart => 'शुरू करें';

  @override
  String get queueActionRestore => 'वापस जोड़ें';

  @override
  String get queueActionComplete => 'पूरा करें';

  @override
  String get queuePatientCalled => 'मरीज़ को बुलाया गया।';

  @override
  String get queuePatientSkipped => 'मरीज़ को छोड़ा गया।';

  @override
  String get queuePrioritySet => 'प्राथमिकता दी गई।';

  @override
  String get queuePatientRecalled => 'मरीज़ को फिर से बुलाया गया।';

  @override
  String get queueConsultationStarted => 'परामर्श शुरू हुआ।';

  @override
  String get queuePatientRestored => 'मरीज़ फिर से कतार में है।';

  @override
  String get queueConsultationCompleted => 'परामर्श पूरा हुआ।';

  @override
  String get queueRemoved => 'कतार से हटाया गया।';

  @override
  String get queueGivePriorityTitle => 'प्राथमिकता दें?';

  @override
  String get queueGivePriorityMessage =>
      'केवल ज़रूरी मामलों के लिए। कारण दर्ज किया जाता है।';

  @override
  String get queueGivePriority => 'प्राथमिकता दें';

  @override
  String get queueRemoveTitle => 'कतार से हटाएँ?';

  @override
  String get queueOpenQueue => 'कतार खोलें';

  @override
  String get boardSubtitle =>
      'शाखा के हर डॉक्टर की आज की अपॉइंटमेंट, जैसे-जैसे होती हैं।';

  @override
  String get boardLiveTooltip =>
      'यह बोर्ड हर कुछ सेकंड में अपने-आप रीफ़्रेश होता है।';

  @override
  String get boardChooseBranchTitle => 'एक शाखा चुनें';

  @override
  String get boardChooseBranchMessage =>
      'आज के डॉक्टर और उनके मरीज़ देखने के लिए यहाँ या हेडर में शाखा चुनें।';

  @override
  String boardTodayDate(String date) {
    return 'आज, $date';
  }

  @override
  String get boardYetToArrive => 'अभी आने बाकी';

  @override
  String boardTotalSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String get boardTruncated =>
      'इस शाखा में आज बोर्ड पर दिखाई गई संख्या से ज़्यादा अपॉइंटमेंट हैं। पूरी सूची के लिए अपॉइंटमेंट पेज देखें।';

  @override
  String get boardNoDoctorsTitle => 'इस शाखा में कोई डॉक्टर नहीं';

  @override
  String get boardNoDoctorsMessage =>
      'उनकी अपॉइंटमेंट यहाँ देखने के लिए शाखा में डॉक्टर जोड़ें।';

  @override
  String boardDoctorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डॉक्टर · हर एक को देखने के लिए बगल में स्क्रॉल करें',
      one: '1 डॉक्टर',
    );
    return '$_temp0';
  }

  @override
  String get boardPreviousDoctors => 'पिछले डॉक्टर';

  @override
  String get boardMoreDoctors => 'और डॉक्टर';

  @override
  String boardDoctorSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count अपॉइंटमेंट',
      one: 'आज 1 अपॉइंटमेंट',
    );
    return '$name, $_temp0';
  }

  @override
  String apptBookedCount(int count) {
    return '$count बुक';
  }

  @override
  String boardWaitingCount(int count) {
    return '$count प्रतीक्षा में';
  }

  @override
  String boardDoneCount(int count) {
    return '$count पूरे';
  }

  @override
  String get boardNoAppointmentsToday => 'आज कोई अपॉइंटमेंट नहीं।';

  @override
  String boardWaitingPosition(Object position) {
    return 'प्रतीक्षा में · #$position';
  }

  @override
  String get boardLeftQueue => 'कतार छोड़ दी';

  @override
  String get apptSubtitle =>
      'बुकिंग का कैलेंडर और सूची। स्लॉट और टकराव सर्वर से आते हैं।';

  @override
  String get apptWalkIn => 'वॉक-इन';

  @override
  String get apptViewDay => 'दिन';

  @override
  String get apptViewWeek => 'सप्ताह';

  @override
  String get apptViewMonth => 'महीना';

  @override
  String get apptViewList => 'सूची';

  @override
  String apptRangeLabel(String from, String to) {
    return '$from → $to';
  }

  @override
  String get apptSearchLabel => 'मरीज़, MRN या संदर्भ खोजें';

  @override
  String get apptAttentionNote =>
      'अवकाश या छुट्टी से टकराने वाली आगामी बुकिंग दिखाई जा रही हैं। हर एक को पुनर्निर्धारित या रद्द करें।';

  @override
  String apptRangeTruncated(int count) {
    return 'पहली $count बुकिंग दिखाई जा रही हैं। बाकी देखने के लिए अवधि छोटी करें या डॉक्टर से फ़िल्टर करें।';
  }

  @override
  String get apptNoAvailabilityInfo => 'उपलब्धता की जानकारी नहीं है।';

  @override
  String get apptNotAvailable => 'उपलब्ध नहीं';

  @override
  String get apptNotAvailableDot => 'उपलब्ध नहीं।';

  @override
  String apptWorking(String ranges) {
    return 'कार्य समय: $ranges';
  }

  @override
  String apptBreaksLine(String ranges) {
    return 'ब्रेक: $ranges';
  }

  @override
  String apptBlockedLine(String ranges) {
    return 'अवरुद्ध: $ranges';
  }

  @override
  String get apptNoOpenSlots => 'कोई खाली स्लॉट नहीं।';

  @override
  String get apptNoAppointmentsTitle => 'कोई अपॉइंटमेंट नहीं';

  @override
  String get apptNoAppointmentsMessage =>
      'इस अवधि और फ़िल्टर के लिए कोई बुकिंग नहीं है।';

  @override
  String apptToken(String token) {
    return 'टोकन $token';
  }

  @override
  String get apptNeedsAttentionTooltip => 'ध्यान दें: डॉक्टर उपलब्ध नहीं हैं';

  @override
  String get apptOverlapTooltip => 'इस डॉक्टर की दूसरी अपॉइंटमेंट से टकराती है';

  @override
  String apptWeekRowStatus(String line, String status) {
    return '$line ($status)';
  }

  @override
  String apptPickerSelected(String name, String mrn) {
    return 'मरीज़: $name · $mrn';
  }

  @override
  String get apptFindPatient => 'मरीज़ खोजें (नाम, MRN या फ़ोन)';

  @override
  String get apptChangePatient => 'मरीज़ बदलें';

  @override
  String get apptSearching => 'खोज रहे हैं…';

  @override
  String get apptSearchFailed => 'खोज विफल रही।';

  @override
  String get apptNoPatientFound => 'कोई मरीज़ नहीं मिला।';

  @override
  String get apptRegisterNewPatient => 'नए मरीज़ का पंजीकरण करें';

  @override
  String get apptNoFreeTimesToday =>
      'आज कोई खाली समय नहीं बचा, इसलिए कल दिखाया गया है। दूसरा दिन चुनने के लिए तारीख बदलें।';

  @override
  String get apptWalkInAdded => 'वॉक-इन जोड़ा गया';

  @override
  String get apptTokenLabel => 'टोकन';

  @override
  String apptSeenAround(String time, String doctor) {
    return 'लगभग $time बजे $doctor देखेंगे';
  }

  @override
  String get apptWalkInTitle => 'वॉक-इन मरीज़';

  @override
  String get apptWalkInSubtitle =>
      'मरीज़ को अगले खाली स्लॉट में आज की कतार में जोड़ता है। भरे हुए दिन में अतिरिक्त बुकिंग नहीं हो सकती।';

  @override
  String get apptBookSubtitle =>
      'कौन, किसके साथ और कब, चुनें। उपलब्ध समय सर्वर से आते हैं।';

  @override
  String get apptStepPatient => '1. मरीज़';

  @override
  String get apptStepBranchDoctorType => '2. शाखा, डॉक्टर और प्रकार';

  @override
  String get apptStepDateTime => '3. तारीख और समय';

  @override
  String get apptStepReview => '3. समीक्षा';

  @override
  String get apptStepReviewConfirm => '4. समीक्षा और पुष्टि';

  @override
  String get apptLoadingBranches => 'शाखाएँ लोड हो रही हैं…';

  @override
  String get apptBranchesLoadFailed => 'शाखाएँ लोड नहीं हो सकीं।';

  @override
  String get apptNoActiveBranches => 'अभी कोई सक्रिय शाखा नहीं।';

  @override
  String get apptAddBranch => 'शाखा जोड़ें';

  @override
  String get apptAddDoctor => 'डॉक्टर जोड़ें';

  @override
  String get apptTypeField => 'अपॉइंटमेंट का प्रकार';

  @override
  String get apptLoadingTypes => 'अपॉइंटमेंट प्रकार लोड हो रहे हैं…';

  @override
  String get apptTypesLoadFailed => 'अपॉइंटमेंट प्रकार लोड नहीं हो सके।';

  @override
  String get apptNoTypesYet => 'अभी कोई अपॉइंटमेंट प्रकार नहीं।';

  @override
  String get apptCreateType => 'अपॉइंटमेंट प्रकार बनाएँ';

  @override
  String apptTypeWithDuration(String name, Object minutes) {
    return '$name ($minutes मिनट)';
  }

  @override
  String get apptChooseAllToSeeTimes =>
      'समय देखने के लिए मरीज़, शाखा, डॉक्टर, प्रकार और तारीख चुनें।';

  @override
  String get apptNoFreeTimesOnDate => 'इस तारीख को कोई खाली समय नहीं।';

  @override
  String apptReviewWalkIn(String patient) {
    return '$patient को आज की कतार में जोड़ा जाएगा।';
  }

  @override
  String apptReviewBooking(String patient, String date, String time) {
    return '$patient, $date को $time बजे।';
  }

  @override
  String get apptCompleteSteps => 'ऊपर दिए चरण पूरे करें।';

  @override
  String get apptAddWalkIn => 'वॉक-इन जोड़ें';

  @override
  String get apptConfirmBooking => 'बुकिंग की पुष्टि करें';

  @override
  String get apptCancelTitle => 'अपॉइंटमेंट रद्द करें?';

  @override
  String get apptCancelCheckedInMessage =>
      'मरीज़ चेक-इन कर चुके हैं। रद्द करने पर वे कतार से हट जाएँगे।';

  @override
  String get apptCancelMessage =>
      'स्लॉट फिर से खाली हो जाएगा। बुकिंग रिकॉर्ड में रहेगी।';

  @override
  String get apptCancelAction => 'अपॉइंटमेंट रद्द करें';

  @override
  String get apptCancelled => 'अपॉइंटमेंट रद्द की गई।';

  @override
  String get apptCreateInvoice => 'इनवॉइस बनाएँ';

  @override
  String get apptConfirmed => 'अपॉइंटमेंट की पुष्टि हुई।';

  @override
  String get apptCheckIn => 'चेक-इन करें';

  @override
  String get apptCheckedIn => 'मरीज़ का चेक-इन हुआ।';

  @override
  String get apptReschedule => 'पुनर्निर्धारित करें';

  @override
  String get apptMarkNoShow => 'नहीं आए के रूप में चिह्नित करें';

  @override
  String get apptMarkNoShowTitle => 'नहीं आए के रूप में चिह्नित करें?';

  @override
  String get apptNoShowMessage => 'मरीज़ नहीं आए। स्लॉट खाली कर दिया जाएगा।';

  @override
  String get apptMarkedNoShow => 'नहीं आए के रूप में चिह्नित किया गया।';

  @override
  String get apptCompleted => 'अपॉइंटमेंट पूरी हुई।';

  @override
  String get apptDoctorUnavailable =>
      'इस समय डॉक्टर उपलब्ध नहीं हैं। अपॉइंटमेंट पुनर्निर्धारित या रद्द करें।';

  @override
  String get apptSectionAppointment => 'अपॉइंटमेंट';

  @override
  String get apptReference => 'संदर्भ';

  @override
  String get apptWhen => 'कब';

  @override
  String get apptBookedVia => 'बुकिंग का माध्यम';

  @override
  String get apptRescheduledTo => 'इस पर पुनर्निर्धारित';

  @override
  String get apptRescheduledFrom => 'इससे पुनर्निर्धारित';

  @override
  String get apptRescheduledNote => 'पुनर्निर्धारित';

  @override
  String get apptHistory => 'इतिहास';

  @override
  String get apptNoHistory => 'अभी कोई इतिहास नहीं।';

  @override
  String get apptRescheduleTitle => 'अपॉइंटमेंट पुनर्निर्धारित करें';

  @override
  String apptRescheduleNow(String date, String time, String doctor) {
    return 'अभी: $date $time, $doctor के साथ। पुरानी बुकिंग इतिहास में रखी जाएगी।';
  }

  @override
  String get apptDoctorNoTypes => 'यह डॉक्टर कोई अपॉइंटमेंट प्रकार नहीं देते।';

  @override
  String apptTypeNotOffered(String type, String doctor) {
    return '$doctor $type उपलब्ध नहीं कराते। नई बुकिंग के लिए दूसरा प्रकार चुनें।';
  }

  @override
  String get apptCurrentType => 'मौजूदा प्रकार';

  @override
  String get apptLoadingTimes => 'समय लोड हो रहे हैं…';

  @override
  String get apptTimesLoadFailed => 'समय लोड नहीं हो सके।';

  @override
  String get apptPatientTabIntro =>
      'इस क्लिनिक की विज़िट और बुकिंग, नई सबसे पहले। यहाँ कोई क्लिनिकल नोट नहीं दिखाए जाते।';

  @override
  String get apptBook => 'बुक करें';

  @override
  String get apptPatientNoBookings => 'इस मरीज़ की अभी कोई बुकिंग नहीं है।';

  @override
  String get apptSourceWalkIn => 'वॉक-इन';

  @override
  String get apptSourcePatientApp => 'मरीज़ ऐप';

  @override
  String get apptSourceClinicAdmin => 'क्लिनिक एडमिन';

  @override
  String get apptSourceDoctor => 'डॉक्टर';

  @override
  String get apptSourceReception => 'रिसेप्शन';

  @override
  String get apptSourceQueue => 'कतार';

  @override
  String get apptSourcePatient => 'मरीज़';

  @override
  String get apptSourceClinic => 'क्लिनिक';

  @override
  String get apptSourceSystem => 'सिस्टम';

  @override
  String get accessTabMembers => 'सदस्य';

  @override
  String get accessTabRoles => 'भूमिकाएँ';

  @override
  String get accessTabMatrix => 'अनुमति तालिका';

  @override
  String get accessRolesSubtitle =>
      'हर भूमिका मानक अनुमतियों से शुरू होती है। मालिक हर भूमिका की अनुमतियाँ जोड़ या हटा सकते हैं; मालिक की भूमिका स्वयं नहीं बदली जा सकती।';

  @override
  String get accessCustomised => 'अनुकूलित';

  @override
  String get accessYouCanAssign => 'आप असाइन कर सकते हैं';

  @override
  String get accessEditPermissions => 'अनुमतियाँ संपादित करें';

  @override
  String get accessRoleReset => 'भूमिका मानक अनुमतियों पर लौटा दी गई';

  @override
  String get accessPermissionsSaved => 'अनुमतियाँ सहेजी गईं';

  @override
  String get accessReasonMin => 'कारण बताएँ (कम से कम 5 अक्षर)।';

  @override
  String accessPermissionsOf(String role) {
    return '$role की अनुमतियाँ';
  }

  @override
  String get accessDialogNote =>
      'बदलाव इस भूमिका वाले सभी लोगों पर एक साथ लागू होते हैं और दर्ज किए जाते हैं। क्लिनिकल रिकॉर्ड अब भी केवल डॉक्टर ही लिख सकते हैं।';

  @override
  String get accessOwnerOnly => 'केवल मालिक';

  @override
  String get accessAddedForClinic => 'इस क्लिनिक के लिए जोड़ा गया';

  @override
  String get accessRemovedForClinic => 'इस क्लिनिक के लिए हटाया गया';

  @override
  String get accessReasonLabel => 'बदलाव का कारण';

  @override
  String get accessUseStandard => 'मानक अनुमतियाँ इस्तेमाल करें';

  @override
  String get accessMatrixSubtitle =>
      'हर भूमिका क्या कर सकती है। हर अनुरोध पर सर्वर इसे लागू करता है।';

  @override
  String get accessPermission => 'अनुमति';

  @override
  String get accessAllowed => 'अनुमति है';

  @override
  String get accessNotAllowed => 'अनुमति नहीं';

  @override
  String get accessMembersSubtitle =>
      'इस क्लिनिक तक पहुँच वाले लोग। उनका Firebase खाता अलग है: यहाँ पहुँच हटाने से वह कभी नहीं हटता।';

  @override
  String get accessMembersEmptyTitle => 'कोई सदस्य नहीं';

  @override
  String get accessMembersEmptyMessage =>
      'आमंत्रण स्वीकार होने पर सदस्य यहाँ दिखते हैं।';

  @override
  String accessYou(String name) {
    return '$name (आप)';
  }

  @override
  String accessBranchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शाखाएँ',
      one: '1 शाखा',
    );
    return '$_temp0';
  }

  @override
  String accessMemberMeta(String role, String branches) {
    return '$role · $branches';
  }

  @override
  String get accessChangeRole => 'भूमिका बदलें';

  @override
  String get accessRoleUpdated => 'भूमिका अपडेट की गई।';

  @override
  String get accessBranchAccess => 'शाखा पहुँच';

  @override
  String get accessBranchAccessUpdated => 'शाखा पहुँच अपडेट की गई।';

  @override
  String get accessNewRole => 'नई भूमिका';

  @override
  String get refundsSubtitle =>
      'अनुरोध, स्वीकृतियाँ और भुगतान वापसी। रिफ़ंड कभी भी मूल भुगतान को नहीं बदलता।';

  @override
  String get refundsEmptyTitle => 'कोई रिफ़ंड नहीं';

  @override
  String get refundsEmptyMessage =>
      'रिफ़ंड का अनुरोध किसी भुगतान से किया जाता है।';

  @override
  String get refundAdvance => 'अग्रिम';

  @override
  String refundTitle(String amount) {
    return 'रिफ़ंड $amount';
  }

  @override
  String get refundAdvanceCredit => 'अग्रिम क्रेडिट';

  @override
  String get refundOriginalPayment => 'मूल भुगतान';

  @override
  String get refundRequestedAt => 'अनुरोध किया गया';

  @override
  String get refundPaidBackBy => 'वापसी का तरीका';

  @override
  String get refundAttempts => 'प्रयास';

  @override
  String get refundFailure => 'विफलता';

  @override
  String get refundApproved => 'रिफ़ंड स्वीकृत हो गया।';

  @override
  String get refundAbandon => 'रिफ़ंड छोड़ें';

  @override
  String get refundRejectTitle => 'रिफ़ंड अस्वीकार करें';

  @override
  String get refundRejectMessage => 'मरीज़ का भुगतान जैसा है वैसा ही रहेगा।';

  @override
  String get refundRejected => 'रिफ़ंड अस्वीकार हो गया।';

  @override
  String get refundRetryPayout => 'वापसी फिर से करें';

  @override
  String get refundRecordPayout => 'वापसी दर्ज करें';

  @override
  String get refundRecordPayoutNote =>
      'दर्ज करें कि पैसा वास्तव में कैसे लौटाया गया।';

  @override
  String get refundOutcome => 'परिणाम';

  @override
  String get refundFailureReason => 'विफलता का कारण (यदि विफल हुआ)';

  @override
  String get refundUpdated => 'रिफ़ंड अपडेट हो गया।';

  @override
  String get expensesSubtitle => 'स्वीकृति के साथ क्लिनिक और शाखा का खर्च।';

  @override
  String get expensesEmptyTitle => 'कोई खर्च नहीं';

  @override
  String get expensesEmptyMessage =>
      'क्लिनिक के खर्च पर नज़र रखने के लिए खर्च जोड़ें।';

  @override
  String get expenseNew => 'नया खर्च';

  @override
  String get expenseCategories => 'श्रेणियाँ';

  @override
  String get expenseNoVendor => 'कोई विक्रेता नहीं';

  @override
  String get expenseAddCategoryFirst => 'पहले खर्च की एक श्रेणी जोड़ें।';

  @override
  String get expenseEdit => 'खर्च संपादित करें';

  @override
  String get expenseVendor => 'विक्रेता / प्राप्तकर्ता';

  @override
  String get expensePaymentMethod => 'भुगतान का तरीका';

  @override
  String get expenseReceiptRef => 'रसीद / बिल संदर्भ';

  @override
  String get expenseSavedDraft => 'खर्च ड्राफ़्ट के रूप में सहेजा गया।';

  @override
  String get expenseUpdated => 'खर्च अपडेट हो गया।';

  @override
  String get expenseClinicWide => 'पूरे क्लिनिक के लिए';

  @override
  String get expenseReceiptReference => 'रसीद संदर्भ';

  @override
  String expensePaidBy(String date, String method) {
    return '$date, $method से';
  }

  @override
  String get expenseSubmitForApproval => 'स्वीकृति के लिए भेजें';

  @override
  String get expenseSubmitted => 'खर्च भेज दिया गया।';

  @override
  String get expenseApproved => 'खर्च स्वीकृत हो गया।';

  @override
  String get expenseRejectTitle => 'खर्च अस्वीकार करें';

  @override
  String get expenseRejectMessage => 'भेजने वाले को आपका कारण दिखेगा।';

  @override
  String get expenseRejected => 'खर्च अस्वीकार हो गया।';

  @override
  String get expenseRecord => 'दर्ज करें';

  @override
  String get expenseCategoriesTitle => 'खर्च की श्रेणियाँ';

  @override
  String get expenseCategoriesSubtitle =>
      'किराया, सामग्री, बिजली-पानी आदि, जैसे आपका क्लिनिक इन्हें नाम देता है।';

  @override
  String get expenseAddCategory => 'श्रेणी जोड़ें';

  @override
  String get expenseCategoryAdded => 'श्रेणी जोड़ दी गई।';

  @override
  String get expenseNoCategories => 'कोई श्रेणी नहीं';

  @override
  String get expenseNoCategoriesMessage =>
      'आपका क्लिनिक जिन श्रेणियों का उपयोग करता है, उन्हें जोड़ें।';

  @override
  String financeAsOf(String date) {
    return '$date तक। वसूली का मतलब प्राप्त राशि है, लाभ नहीं।';
  }

  @override
  String get financePartialData => 'आंशिक डेटा: अवधि छोटी करें';

  @override
  String get financeCollected => 'वसूली';

  @override
  String get financeNetCollected => 'शुद्ध वसूली';

  @override
  String get financeLast7Days => 'पिछले 7 दिन';

  @override
  String get financeThisMonth => 'इस महीने';

  @override
  String get financeInvoiced => 'इनवॉइस की गई राशि';

  @override
  String get financeExpensesApproved => 'स्वीकृत खर्च';

  @override
  String get financeExpensesPaid => 'भुगतान किए गए खर्च';

  @override
  String financeOutstandingInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बकाया ($count इनवॉइस)',
      one: 'बकाया (1 इनवॉइस)',
    );
    return '$_temp0';
  }

  @override
  String financeOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अतिदेय ($count इनवॉइस)',
      one: 'अतिदेय (1 इनवॉइस)',
    );
    return '$_temp0';
  }

  @override
  String get financePaymentMethodsMonth => 'इस महीने के भुगतान के तरीके';

  @override
  String get financeNoPaymentsMonth => 'इस महीने कोई भुगतान नहीं।';

  @override
  String get financeBranchWiseMonth => 'इस महीने शाखा-वार';

  @override
  String get financeNoActivityMonth => 'इस महीने कोई गतिविधि नहीं।';

  @override
  String financeBranchLine(String invoiced, String refunded) {
    return 'इनवॉइस $invoiced · रिफ़ंड $refunded';
  }

  @override
  String get financeDoctorRevenue => 'डॉक्टर-वार परामर्श राजस्व (बिल किया गया)';

  @override
  String get financeNoConsultationLines => 'इस महीने कोई परामर्श बिल नहीं हुआ।';

  @override
  String financeConsultationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count परामर्श',
      one: '1 परामर्श',
    );
    return '$_temp0';
  }

  @override
  String get financeOpenReports => 'रिपोर्ट खोलें';

  @override
  String get financeServicesTitle => 'सेवाएँ और शुल्क';

  @override
  String get financeServicesSubtitle =>
      'बिलिंग में उपयोग होने वाले मूल्य और कर। मूल्य बदलने से अंतिम रूप दिया गया इनवॉइस कभी नहीं बदलता।';

  @override
  String get financeSearchServices => 'सेवाएँ खोजें';

  @override
  String get financeNoServices => 'अभी कोई सेवा नहीं';

  @override
  String get financeNoServicesMessage =>
      'बिलिंग शुरू करने के लिए परामर्श शुल्क और अन्य शुल्क जोड़ें।';

  @override
  String get financeNewService => 'नई सेवा';

  @override
  String get financeEditService => 'सेवा संपादित करें';

  @override
  String get financeTaxRules => 'कर नियम';

  @override
  String financeServiceVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get financePriceHistory => 'मूल्य इतिहास';

  @override
  String financePriceVersion(String version, String amount) {
    return 'संस्करण $version · $amount';
  }

  @override
  String get financeServiceAdded => 'सेवा जोड़ दी गई।';

  @override
  String get financeServiceUpdated => 'सेवा अपडेट हो गई।';

  @override
  String get financeNoTaxExempt => 'कोई कर नहीं (छूट)';

  @override
  String get financeCurrentRule => 'मौजूदा नियम';

  @override
  String get financeTaxConfigNote =>
      'कर दरें आपके क्लिनिक की सेटिंग हैं। अपने लेखाकार से इनकी पुष्टि करवाएँ।';

  @override
  String get financeDefaultPrice => 'डिफ़ॉल्ट मूल्य';

  @override
  String get financeAmountInvalid => 'राशि दर्ज करें, जैसे 500 या 1250.50।';

  @override
  String get financeTaxRule => 'कर नियम';

  @override
  String get financeLoadingTaxRules => 'कर नियम लोड हो रहे हैं…';

  @override
  String get financeTaxRulesFailed =>
      'कर नियम लोड नहीं हो सके; सेवा को बिना कर के सहेजा जा सकता है।';

  @override
  String get serviceCategoryConsultation => 'परामर्श';

  @override
  String get serviceCategoryFollowUp => 'फ़ॉलो-अप परामर्श';

  @override
  String get serviceCategoryRegistration => 'पंजीकरण';

  @override
  String get serviceCategoryProcedure => 'प्रक्रिया';

  @override
  String get serviceCategoryDiagnostic => 'जाँच';

  @override
  String get serviceCategoryLaboratory => 'प्रयोगशाला';

  @override
  String get serviceCategoryCustom => 'कस्टम';

  @override
  String get financeTaxRulesSubtitle =>
      'उत्पाद में कोई कर दर पहले से नहीं है। आपका क्लिनिक जो घटक लेता है उन्हें दर्ज करें और अपने लेखाकार या कर सलाहकार से पुष्टि करवाएँ।';

  @override
  String get financeNewTaxRule => 'नया कर नियम';

  @override
  String get financeTaxRuleName => 'नाम (उदाहरण: GST 18%)';

  @override
  String get financeFirstComponentName => 'पहले घटक का नाम';

  @override
  String get financeFirstComponentRate => 'पहले घटक की दर (%)';

  @override
  String get financeSecondComponentName => 'दूसरे घटक का नाम (वैकल्पिक)';

  @override
  String get financeSecondComponentRate => 'दूसरे घटक की दर (%)';

  @override
  String get financePricesAre => 'मूल्य';

  @override
  String get taxModeExclusive => 'कर रहित';

  @override
  String get taxModeInclusive => 'कर सहित';

  @override
  String get financeRatesInvalid => '9 या 2.5 जैसी दरें दर्ज करें।';

  @override
  String get financeTaxRuleAdded => 'कर नियम जोड़ दिया गया।';

  @override
  String get financeNoTaxRules => 'कोई कर नियम नहीं';

  @override
  String get financeNoTaxRulesMessage =>
      'जब तक आप नियम नहीं जोड़ते, सेवाओं पर बिना कर के बिल बनेगा।';

  @override
  String get financePriceIncludesTax => 'मूल्य में कर शामिल है';

  @override
  String get financeTaxAddedToPrice => 'मूल्य में कर जोड़ा जाता है';

  @override
  String get financeReportCollections => 'वसूली';

  @override
  String get financeReportBranchWise => 'शाखा-वार';

  @override
  String get financeReportDoctorWise => 'डॉक्टर-वार';

  @override
  String get financeReportsSubtitle =>
      'आपकी चुनी हुई अवधि के लिए सर्वर द्वारा संकलित।';

  @override
  String get financeFromDate => 'से (YYYY-MM-DD)';

  @override
  String get financeToDate => 'तक (YYYY-MM-DD)';

  @override
  String get financeDatesInvalid => '2026-06-01 जैसी तारीख़ें लिखें।';

  @override
  String get financeTooManyRecords =>
      'इस अवधि के लिए बहुत अधिक रिकॉर्ड हैं। पूरे आँकड़ों के लिए तारीख़ें कम करें।';

  @override
  String get financeByMethod => 'तरीके के अनुसार';

  @override
  String get financeByStatus => 'स्थिति के अनुसार';

  @override
  String get financeByCategory => 'श्रेणी के अनुसार';

  @override
  String get financeAgeing => 'बकाया की अवधि';

  @override
  String get financeNoRecords => 'इस अवधि में कोई रिकॉर्ड नहीं।';

  @override
  String get reportColPeriod => 'अवधि';

  @override
  String get reportColInvoiceNumber => 'इनवॉइस नंबर';

  @override
  String get reportColPatientName => 'मरीज़ का नाम';

  @override
  String get reportColPatientMrn => 'मरीज़ MRN';

  @override
  String get reportColDaysOverdue => 'अतिदेय दिन';

  @override
  String get reportColInvoices => 'इनवॉइस';

  @override
  String get reportColCurrent => 'चालू';

  @override
  String get reportColDays1to30 => '1–30 दिन';

  @override
  String get reportColDays31to60 => '31–60 दिन';

  @override
  String get reportColDays61to90 => '61–90 दिन';

  @override
  String get reportColOver90 => '90 दिन से अधिक';

  @override
  String get reportColApprovedAndPaid => 'स्वीकृत और भुगतान किया गया';

  @override
  String get reportColRevenue => 'राजस्व';

  @override
  String get reportColConsultations => 'परामर्श';

  @override
  String get reportColAmountPaid => 'भुगतान की गई राशि';

  @override
  String get reportColTotal => 'कुल';

  @override
  String get reportColBranchName => 'शाखा';

  @override
  String get reportColDoctor => 'डॉक्टर';

  @override
  String commonRequiredMinChars(String label, int min) {
    return '$label आवश्यक है (कम से कम $min अक्षर)।';
  }

  @override
  String get complianceStatusEvidenceNeeded => 'साक्ष्य आवश्यक';

  @override
  String get complianceStatusEvidenceApproved => 'साक्ष्य अनुमोदित';

  @override
  String get complianceReadinessUnconfirmed =>
      'समीक्षक द्वारा यह पुष्टि करने की प्रतीक्षा है कि आपके क्लिनिक पर कौन-से रजिस्टर लागू होते हैं।';

  @override
  String get complianceReadinessAwaitingLegal =>
      'लागू होने वाले रजिस्टरों की अभी तक कानूनी सलाहकार ने पुष्टि नहीं की है।';

  @override
  String get complianceReadinessIncomplete =>
      'कुछ आवश्यकताओं के लिए अभी भी साक्ष्य या समीक्षा चाहिए।';

  @override
  String get complianceReadinessAllApproved =>
      'सभी आवश्यक साक्ष्य समीक्षक द्वारा अनुमोदित हो चुके हैं। यह कोई प्रमाणन या कानूनी सलाह नहीं है।';

  @override
  String get complianceReadinessNoCountry =>
      'आपके क्लिनिक का अभी कोई कानूनी देश तय नहीं है। सहायता टीम से संपर्क करें।';

  @override
  String get complianceValid => 'मान्य';

  @override
  String get complianceExpiringSoon => 'जल्द समाप्त होगा';

  @override
  String get complianceNoEndDate => 'समाप्ति तिथि दर्ज नहीं';

  @override
  String get complianceVerifiedByReviewer => 'समीक्षक द्वारा सत्यापित';

  @override
  String get complianceRejectedByReviewer => 'समीक्षक द्वारा अस्वीकृत';

  @override
  String get complianceNotVerified => 'सत्यापित नहीं';

  @override
  String get complianceKindLicense => 'लाइसेंस';

  @override
  String get complianceKindRegistration => 'पंजीकरण';

  @override
  String get complianceKindCertificate => 'प्रमाणपत्र';

  @override
  String get complianceKindPolicy => 'नीति';

  @override
  String get complianceKindAssessment => 'मूल्यांकन';

  @override
  String get complianceKindAgreement => 'अनुबंध';

  @override
  String get complianceKindOther => 'अन्य';

  @override
  String get complianceKindFacilityLicense => 'संस्थान लाइसेंस';

  @override
  String get complianceKindFacilityRegistration => 'संस्थान पंजीकरण';

  @override
  String get complianceKindPractitionerRegistration => 'चिकित्सक पंजीकरण';

  @override
  String get complianceKindPractitionerLicense => 'चिकित्सक लाइसेंस';

  @override
  String get complianceSubjectFacility => 'संस्थान';

  @override
  String get complianceSubjectPractitioner => 'चिकित्सक';

  @override
  String get complianceSubjectPlatform => 'प्लेटफ़ॉर्म';

  @override
  String get complianceCategoryStatutory => 'वैधानिक';

  @override
  String get complianceCategoryContractual => 'अनुबंधात्मक';

  @override
  String get complianceCategoryPlatformControl => 'प्लेटफ़ॉर्म नियंत्रण';

  @override
  String get complianceCategoryOptionalIntegration => 'वैकल्पिक एकीकरण';

  @override
  String get complianceSubtitle =>
      'आपके क्लिनिक पर लागू रजिस्टरों के लिए साक्ष्य। प्लेटफ़ॉर्म समीक्षक साक्ष्य अनुमोदित करता है।';

  @override
  String get complianceNoRegistersForCountry =>
      'आपके देश के लिए अभी कोई रजिस्टर नहीं';

  @override
  String get complianceRegistersAppearHere =>
      'आपके देश के रजिस्टर उपलब्ध होते ही यहाँ दिखेंगे।';

  @override
  String complianceVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get complianceValidatedByCounsel => 'कानूनी सलाहकार द्वारा पुष्टि';

  @override
  String get complianceNotValidatedByCounsel =>
      'कानूनी सलाहकार द्वारा पुष्टि नहीं';

  @override
  String get complianceAppliesToClinic => 'आपके क्लिनिक पर लागू';

  @override
  String get complianceDoesNotApply => 'लागू नहीं';

  @override
  String get complianceApplicabilityNotConfirmed => 'लागू होना पुष्ट नहीं';

  @override
  String get complianceRecordedNotApply =>
      'समीक्षक ने दर्ज किया है कि यह रजिस्टर लागू नहीं होता।';

  @override
  String get complianceMustConfirmApplies =>
      'साक्ष्य जोड़ने से पहले समीक्षक को पुष्टि करनी होगी कि यह रजिस्टर लागू होता है।';

  @override
  String get complianceNeededBeforeGoLive => 'लाइव होने से पहले आवश्यक';

  @override
  String complianceExpiredOn(String date) {
    return '$date को समाप्त हुआ';
  }

  @override
  String complianceApprovalValidUntil(String date) {
    return 'अनुमोदन $date तक मान्य';
  }

  @override
  String complianceValidUntil(String date) {
    return '$date तक मान्य';
  }

  @override
  String get complianceRequirementChanged =>
      'अनुमोदन के बाद यह आवश्यकता बदल गई है। नया साक्ष्य चाहिए।';

  @override
  String complianceReviewerNote(String note) {
    return 'समीक्षक की टिप्पणी: $note';
  }

  @override
  String get complianceUploadEvidence => 'साक्ष्य अपलोड करें';

  @override
  String get complianceUploadNewEvidence => 'नया साक्ष्य अपलोड करें';

  @override
  String get complianceDownloadFile => 'फ़ाइल डाउनलोड करें';

  @override
  String get complianceFileDownloaded => 'फ़ाइल डाउनलोड हो गई।';

  @override
  String get complianceEvidenceSubmitted =>
      'साक्ष्य समीक्षा के लिए जमा किया गया।';

  @override
  String get complianceEnterExpiryDate => 'समाप्ति तिथि दर्ज करें।';

  @override
  String get complianceDateFormatHint => '2027-03-31 प्रारूप का उपयोग करें।';

  @override
  String get complianceDocumentType => 'दस्तावेज़ का प्रकार';

  @override
  String get complianceFieldTitle => 'शीर्षक';

  @override
  String get complianceEnterTitle => 'शीर्षक दर्ज करें।';

  @override
  String get complianceDocumentNumberOptional => 'दस्तावेज़ संख्या (वैकल्पिक)';

  @override
  String get complianceValidUntilField => 'मान्यता तिथि तक (YYYY-MM-DD)';

  @override
  String get complianceValidUntilOptionalField =>
      'मान्यता तिथि तक (वैकल्पिक, YYYY-MM-DD)';

  @override
  String get complianceChooseFile => 'फ़ाइल चुनें';

  @override
  String get complianceChangeFile => 'फ़ाइल बदलें';

  @override
  String get complianceFileTypesHint => 'PDF, PNG या JPEG, अधिकतम 3 MB';

  @override
  String get complianceChooseAFile => 'एक फ़ाइल चुनें।';

  @override
  String get complianceCredentialsAndLicences => 'प्रमाण-पत्र और लाइसेंस';

  @override
  String complianceValidCount(String count) {
    return 'मान्य: $count';
  }

  @override
  String complianceExpiringSoonCount(String count) {
    return 'जल्द समाप्त: $count';
  }

  @override
  String complianceExpiredCount(String count) {
    return 'समाप्त: $count';
  }

  @override
  String complianceNotVerifiedCount(String count) {
    return 'असत्यापित: $count';
  }

  @override
  String get complianceAddCredential => 'प्रमाण-पत्र जोड़ें';

  @override
  String get complianceCredentialSaved => 'प्रमाण-पत्र सहेजा गया।';

  @override
  String get complianceNoCredentialsYet => 'अभी तक कोई प्रमाण-पत्र दर्ज नहीं।';

  @override
  String get complianceNoCredentials => 'कोई प्रमाण-पत्र दर्ज नहीं।';

  @override
  String complianceCredentialLine(String authority, String number) {
    return '$authority · संख्या $number';
  }

  @override
  String complianceCredentialLineValid(
    String authority,
    String number,
    String date,
  ) {
    return '$authority · संख्या $number · $date तक मान्य';
  }

  @override
  String get complianceAttachDocument => 'दस्तावेज़ संलग्न करें';

  @override
  String get complianceDocumentSubmitted =>
      'दस्तावेज़ समीक्षा के लिए जमा किया गया।';

  @override
  String get complianceArchive => 'संग्रहीत करें';

  @override
  String get complianceArchiveCredentialTitle =>
      'यह प्रमाण-पत्र संग्रहीत करें?';

  @override
  String get complianceArchiveCredentialMessage =>
      'इसके बाद इसे ट्रैक नहीं किया जाएगा और समाप्ति अलर्ट नहीं आएँगे।';

  @override
  String get complianceCredentialArchived => 'प्रमाण-पत्र संग्रहीत किया गया।';

  @override
  String get complianceEnterName => 'नाम दर्ज करें।';

  @override
  String get complianceEnterAuthorityCode => 'प्राधिकरण कोड दर्ज करें।';

  @override
  String get complianceEnterAuthorityName => 'प्राधिकरण का नाम दर्ज करें।';

  @override
  String get complianceEnterNumber => 'संख्या दर्ज करें।';

  @override
  String get complianceAppliesTo => 'किस पर लागू';

  @override
  String get complianceFacilityName => 'संस्थान का नाम';

  @override
  String get compliancePractitionerName => 'चिकित्सक का नाम';

  @override
  String get complianceAuthorityCodeField => 'प्राधिकरण कोड (जैसे DHA, NMC)';

  @override
  String get complianceIssuingAuthority => 'जारी करने वाला प्राधिकरण';

  @override
  String get complianceLicenceNumber => 'लाइसेंस या पंजीकरण संख्या';

  @override
  String get complianceRegistersTitle => 'अनुपालन रजिस्टर';

  @override
  String get complianceRegistersSubtitle =>
      'देश, क्षेत्राधिकार और प्राधिकरण रजिस्टर, और उनके लिए क्लिनिक द्वारा जमा किए गए साक्ष्य।';

  @override
  String get complianceSeedBaseline => 'बुनियादी रजिस्टर जोड़ें';

  @override
  String get complianceSeedDone =>
      'बुनियादी रजिस्टर जाँचे गए। मौजूदा रजिस्टर नहीं बदले गए।';

  @override
  String get complianceEvidenceWaiting => 'समीक्षा की प्रतीक्षा में साक्ष्य';

  @override
  String get complianceNothingWaiting =>
      'समीक्षा के लिए कुछ भी प्रतीक्षा में नहीं है।';

  @override
  String get complianceCredentialDocument => 'प्रमाण-पत्र दस्तावेज़';

  @override
  String complianceQueueSubtitle(String clinic, String when) {
    return 'क्लिनिक $clinic · $when को जमा किया गया';
  }

  @override
  String get complianceReview => 'समीक्षा करें';

  @override
  String get complianceRegisters => 'रजिस्टर';

  @override
  String get complianceNoRegistersYet => 'अभी कोई रजिस्टर नहीं';

  @override
  String get complianceSeedToStart =>
      'शुरू करने के लिए बुनियादी रजिस्टर जोड़ें।';

  @override
  String complianceRequirementsCount(int count, String authority) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$authority · $count आवश्यकताएँ',
      one: '$authority · 1 आवश्यकता',
    );
    return '$_temp0';
  }

  @override
  String get complianceClinicTitle => 'क्लिनिक अनुपालन';

  @override
  String get complianceApplicabilityMessage =>
      'इससे तय होता है कि यह रजिस्टर इस क्लिनिक पर लागू होता है या नहीं। यह आपके कारण के साथ दर्ज किया जाता है।';

  @override
  String get complianceApplicabilityUpdated =>
      'लागू होने की स्थिति अपडेट की गई।';

  @override
  String get complianceApplies => 'लागू';

  @override
  String get complianceNotConfirmed => 'पुष्ट नहीं';

  @override
  String get complianceConfirmApplies => 'लागू होने की पुष्टि करें';

  @override
  String get complianceConfirmAppliesTitle =>
      'पुष्टि करें कि यह रजिस्टर लागू होता है?';

  @override
  String get complianceMarkNotApplicable => 'लागू नहीं के रूप में चिह्नित करें';

  @override
  String get complianceMarkRegisterNaTitle =>
      'इस रजिस्टर को लागू नहीं के रूप में चिह्नित करें?';

  @override
  String get complianceResetUnknown => 'अज्ञात पर रीसेट करें';

  @override
  String get complianceResetTitle => 'लागू होने की स्थिति रीसेट करें?';

  @override
  String get complianceRejectEvidenceTitle => 'यह साक्ष्य अस्वीकार करें?';

  @override
  String get complianceRejectEvidenceMessage =>
      'क्लिनिक आपका कारण देखेगा और नया साक्ष्य अपलोड कर सकता है।';

  @override
  String get complianceReject => 'अस्वीकार करें';

  @override
  String get complianceApproveEvidenceTitle => 'यह साक्ष्य अनुमोदित करें?';

  @override
  String get complianceApproveEvidenceMessage =>
      'दस्तावेज़ जाँचने के बाद ही अनुमोदित करें। दस्तावेज़ के साथ ही अनुमोदन समाप्त हो जाता है।';

  @override
  String get complianceApprove => 'अनुमोदित करें';

  @override
  String get complianceEvidenceApproved => 'साक्ष्य अनुमोदित किया गया।';

  @override
  String get complianceEvidenceRejected => 'साक्ष्य अस्वीकार किया गया।';

  @override
  String get complianceRecordedWithReason =>
      'यह आपके कारण के साथ दर्ज किया जाता है।';

  @override
  String get complianceRequirementUpdated => 'आवश्यकता अपडेट की गई।';

  @override
  String get complianceMarkRequirementNaTitle =>
      'इस आवश्यकता को लागू नहीं के रूप में चिह्नित करें?';

  @override
  String get complianceAskEvidenceAgain => 'फिर से साक्ष्य माँगें';

  @override
  String get complianceReopenTitle => 'यह आवश्यकता फिर से खोलें?';

  @override
  String get complianceCredentials => 'प्रमाण-पत्र';

  @override
  String get complianceVerify => 'सत्यापित करें';

  @override
  String get complianceCredentialVerified => 'प्रमाण-पत्र सत्यापित किया गया।';

  @override
  String get complianceRejectCredentialTitle => 'यह प्रमाण-पत्र अस्वीकार करें?';

  @override
  String get complianceRejectCredentialMessage => 'क्लिनिक आपका कारण देखेगा।';

  @override
  String get complianceCredentialRejected => 'प्रमाण-पत्र अस्वीकार किया गया।';

  @override
  String get planNoTrial => 'कोई ट्रायल नहीं';

  @override
  String planTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String planDoctorsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डॉक्टर',
      one: '1 डॉक्टर',
    );
    return '$_temp0';
  }

  @override
  String planBranchesLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शाखाएँ',
      one: '1 शाखा',
    );
    return '$_temp0';
  }

  @override
  String planStaffLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टाफ़',
      one: '1 स्टाफ़',
    );
    return '$_temp0';
  }

  @override
  String planPatientsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मरीज़',
      one: '1 मरीज़',
    );
    return '$_temp0';
  }

  @override
  String get planUnlimitedDoctors => 'असीमित डॉक्टर';

  @override
  String get planUnlimitedBranches => 'असीमित शाखाएँ';

  @override
  String get planUnlimitedStaff => 'असीमित स्टाफ़';

  @override
  String get planUnlimitedPatients => 'असीमित मरीज़';

  @override
  String get planUnlimited => 'असीमित';

  @override
  String get planLimitMaxBranches => 'अधिकतम शाखाएँ';

  @override
  String get planLimitMaxDoctors => 'अधिकतम डॉक्टर';

  @override
  String get planLimitMaxStaff => 'अधिकतम स्टाफ़';

  @override
  String get planLimitMaxPatients => 'अधिकतम मरीज़';

  @override
  String get planFeatureAppointments => 'अपॉइंटमेंट';

  @override
  String get planFeaturePatientManagement => 'मरीज़ प्रबंधन';

  @override
  String get planFeatureDoctorWorkspace => 'डॉक्टर वर्कस्पेस';

  @override
  String get planFeaturePrescriptions => 'पर्चे';

  @override
  String get planFeatureBilling => 'बिलिंग';

  @override
  String get planFeatureReports => 'रिपोर्ट';

  @override
  String get planFeatureLaboratory => 'प्रयोगशाला';

  @override
  String get planFeaturePatientMobileApp => 'मरीज़ मोबाइल ऐप';

  @override
  String get planFeatureMultipleBranches => 'कई शाखाएँ';

  @override
  String get planFeatureAdvancedAnalytics => 'उन्नत एनालिटिक्स';

  @override
  String planPerInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'प्रति माह',
      'yearly': 'प्रति वर्ष',
      'other': 'प्रति $interval',
    });
    return '$_temp0';
  }

  @override
  String planPriceEveryInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price प्रति माह',
      'yearly': '$price प्रति वर्ष',
      'other': '$price प्रति $interval',
    });
    return '$_temp0';
  }

  @override
  String planPricePerLabel(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'प्रति माह कीमत',
      'yearly': 'प्रति वर्ष कीमत',
      'other': 'प्रति $interval कीमत',
    });
    return '$_temp0';
  }

  @override
  String countOfTotal(int count, int total) {
    return '$total में से $count';
  }

  @override
  String get plansTitle => 'सदस्यता प्लान';

  @override
  String get plansSubtitle =>
      'प्लान सूची: कीमत, उपयोग की सीमाएँ और शामिल सुविधाएँ। सीमाएँ सर्वर द्वारा लागू की जाती हैं।';

  @override
  String get plansNounMany => 'प्लान';

  @override
  String get plansNounOne => 'प्लान';

  @override
  String get plansInCatalogue => 'सूची में प्लान';

  @override
  String get plansActive => 'सक्रिय प्लान';

  @override
  String get plansInactive => 'निष्क्रिय प्लान';

  @override
  String get plansLiveSubscriptions => 'चालू सदस्यताएँ';

  @override
  String get fieldBilling => 'बिलिंग';

  @override
  String get plansAllIntervals => 'सभी अवधियाँ';

  @override
  String get plansEmptyTitle => 'अभी कोई प्लान नहीं';

  @override
  String get plansEmptyMessage =>
      'एक प्लान बनाएँ, फिर उसे सक्रिय करें ताकि टेनेंट को असाइन किया जा सके।';

  @override
  String get planNew => 'नया प्लान';

  @override
  String planRowSemantic(String name, String status) {
    return 'प्लान $name, $status';
  }

  @override
  String get fieldTrial => 'ट्रायल';

  @override
  String get fieldLimits => 'सीमाएँ';

  @override
  String get fieldFeatures => 'सुविधाएँ';

  @override
  String get fieldClinics => 'क्लिनिक';

  @override
  String get fieldUpdated => 'अपडेट किया गया';

  @override
  String planVersionLabel(String version) {
    return 'संस्करण $version';
  }

  @override
  String get planPricingSection => 'कीमत और बिलिंग';

  @override
  String get fieldBillingInterval => 'बिलिंग अवधि';

  @override
  String get fieldCurrency => 'मुद्रा';

  @override
  String get fieldTrialPeriod => 'ट्रायल अवधि';

  @override
  String get planUsageLimits => 'उपयोग की सीमाएँ';

  @override
  String planIncludedCount(int count) {
    return 'शामिल ($count)';
  }

  @override
  String get planNoFeatures => 'कोई सुविधा शामिल नहीं है।';

  @override
  String planNotIncludedCount(int count) {
    return 'शामिल नहीं ($count)';
  }

  @override
  String get planRecordSection => 'रिकॉर्ड';

  @override
  String get fieldPlanId => 'प्लान ID';

  @override
  String get fieldVersion => 'संस्करण';

  @override
  String get fieldLastUpdated => 'पिछला अपडेट';

  @override
  String planIdSubtitle(String id) {
    return 'प्लान $id';
  }

  @override
  String get planDeactivateTitle => 'प्लान निष्क्रिय करें?';

  @override
  String get planDeactivateMessage =>
      'नई सदस्यताएँ अब यह प्लान उपयोग नहीं कर सकेंगी। चालू सदस्यताओं वाले प्लान निष्क्रिय नहीं किए जा सकते।';

  @override
  String get planDeactivated => 'प्लान निष्क्रिय किया गया।';

  @override
  String get planActivated => 'प्लान सक्रिय किया गया।';

  @override
  String get planClinicsOnPlan => 'इस प्लान पर क्लिनिक';

  @override
  String get planFeaturesIncluded => 'शामिल सुविधाएँ';

  @override
  String get planNoLiveSubscriptions =>
      'कोई चालू सदस्यता इस प्लान का उपयोग नहीं करती।';

  @override
  String planClinicSemantic(String name) {
    return 'क्लिनिक $name';
  }

  @override
  String get fieldSubscription => 'सदस्यता';

  @override
  String get planIncluded => 'शामिल';

  @override
  String get planNotIncluded => 'शामिल नहीं';

  @override
  String get planWholeNumber => 'पूर्ण संख्या दर्ज करें (0 या अधिक)।';

  @override
  String get planPriceInvalid => 'रुपये में राशि दर्ज करें, जैसे 999.00।';

  @override
  String get formFixFields =>
      'कुछ फ़ील्ड पर ध्यान देना ज़रूरी है। ऊपर फ़ॉर्म जाँचें।';

  @override
  String get planSaveFailed =>
      'प्लान सहेजा नहीं जा सका। दोबारा कोशिश करने से पहले प्लान सूची जाँचें।';

  @override
  String get planEdit => 'प्लान संपादित करें';

  @override
  String get planEditSubtitle =>
      'सहेजने से प्लान का नया संस्करण बनता है। मौजूदा सदस्यताएँ अपनी असाइन की गई शर्तों पर बनी रहती हैं।';

  @override
  String get planNewSubtitle =>
      'नए प्लान निष्क्रिय शुरू होते हैं। असाइन करने के लिए तैयार होने पर प्लान सक्रिय करें।';

  @override
  String get planDetailsSection => 'प्लान का विवरण';

  @override
  String get planName => 'प्लान का नाम';

  @override
  String get planNameInvalid => 'नाम दर्ज करें (2–80 अक्षर)।';

  @override
  String get planDescriptionHelper =>
      'प्लान असाइन करते समय प्लेटफ़ॉर्म एडमिन को दिखता है।';

  @override
  String planPriceField(String currency) {
    return 'कीमत ($currency)';
  }

  @override
  String get planTrialDaysField => 'ट्रायल (दिन)';

  @override
  String get planTrialHelper => 'ट्रायल न हो तो 0।';

  @override
  String get planLimitsHelp => 'असीमित के लिए सीमा खाली छोड़ें।';

  @override
  String get planCreate => 'प्लान बनाएँ';

  @override
  String get labFlagLow => 'कम';

  @override
  String get labFlagHigh => 'अधिक';

  @override
  String get labFlagAbnormal => 'असामान्य';

  @override
  String get labFlagCriticalLow => 'गंभीर रूप से कम';

  @override
  String get labFlagCriticalHigh => 'गंभीर रूप से अधिक';

  @override
  String get labFlagCritical => 'गंभीर';

  @override
  String get labFlagUnitMismatch => 'इकाई संदर्भ सीमा से अलग है';

  @override
  String get labFlagNoRange => 'कोई संदर्भ सीमा नहीं';

  @override
  String get labFlagNormal => 'सामान्य';

  @override
  String get labTileOrdersToday => 'आज के ऑर्डर';

  @override
  String get labTileOpenOrders => 'खुले ऑर्डर';

  @override
  String get labTileSamplesToCollect => 'लिए जाने वाले नमूने';

  @override
  String get labTileInProcessing => 'प्रक्रिया में';

  @override
  String get labTileAwaitingVerification => 'सत्यापन की प्रतीक्षा';

  @override
  String get labTileReportsPublished => 'प्रकाशित रिपोर्ट';

  @override
  String get labTileRecollections => 'दोबारा नमूने आवश्यक';

  @override
  String get labTileSamplesRejected => 'अस्वीकृत नमूने';

  @override
  String get labTileUrgentOpen => 'खुले अत्यावश्यक या आपात ऑर्डर';

  @override
  String get labDashboardSubtitle => 'लैब ऑर्डर और नमूनों की लाइव गिनती।';

  @override
  String get labTruncated =>
      'बहुत सारे ऑर्डर मेल खाते हैं; आँकड़े केवल सबसे हाल के ऑर्डर के हैं।';

  @override
  String get labDefinitions => 'परिभाषाएँ';

  @override
  String get labOrdersTitle => 'लैब ऑर्डर';

  @override
  String get labOrdersSubtitle => 'डॉक्टरों और लैब डेस्क से आए अनुरोध।';

  @override
  String get labOrderSearchHint => 'ऑर्डर नंबर (पूरा)';

  @override
  String get labPriority => 'प्राथमिकता';

  @override
  String get labOrdersEmptyTitle => 'कोई लैब ऑर्डर नहीं';

  @override
  String get labOrdersEmptyMessage =>
      'जब कोई डॉक्टर या डेस्क जाँच का अनुरोध करता है, तो ऑर्डर यहाँ दिखते हैं।';

  @override
  String get labNewOrder => 'नया ऑर्डर';

  @override
  String get labPriorityRoutine => 'सामान्य';

  @override
  String get labPriorityUrgent => 'अत्यावश्यक';

  @override
  String get labPriorityEmergency => 'आपातकालीन';

  @override
  String get labAddTestsFirst => 'पहले कैटलॉग में जाँचें जोड़ें।';

  @override
  String labNewOrderFor(String patient) {
    return '$patient के लिए नया ऑर्डर';
  }

  @override
  String get labCreateOrder => 'ऑर्डर बनाएँ';

  @override
  String get labTest => 'जाँच';

  @override
  String get labOrderCreated => 'ऑर्डर बन गया';

  @override
  String get labAccept => 'स्वीकार करें';

  @override
  String get labRejectOrder => 'यह ऑर्डर अस्वीकार करें';

  @override
  String get labAddSample => 'नमूना जोड़ें';

  @override
  String get labSampleAdded => 'नमूना जोड़ दिया गया';

  @override
  String get labVerifyResults => 'परिणाम सत्यापित करें';

  @override
  String get labReturnForCorrection => 'सुधार के लिए लौटाएँ';

  @override
  String get labReturned => 'लौटाया गया';

  @override
  String get labPublishReport => 'रिपोर्ट प्रकाशित करें';

  @override
  String get labReportPublished => 'रिपोर्ट प्रकाशित हो गई';

  @override
  String get labSubmitForVerification => 'सत्यापन के लिए भेजें';

  @override
  String get labSubmittedForVerification => 'सत्यापन के लिए भेजा गया';

  @override
  String get labUploadExternal => 'बाहरी रिपोर्ट अपलोड करें';

  @override
  String get labCancelOrder => 'ऑर्डर रद्द करें';

  @override
  String get labCancelThisOrder => 'यह ऑर्डर रद्द करें';

  @override
  String get labOrderCancelled => 'ऑर्डर रद्द हो गया';

  @override
  String get labOrder => 'ऑर्डर';

  @override
  String get labRequestedBy => 'अनुरोधकर्ता';

  @override
  String get labDesk => 'लैब डेस्क';

  @override
  String get labCreated => 'बनाया गया';

  @override
  String get labSource => 'स्रोत';

  @override
  String get labExternalLab => 'बाहरी प्रयोगशाला';

  @override
  String get labInHouseLab => 'क्लिनिक की प्रयोगशाला';

  @override
  String get labRejectedCancelled => 'अस्वीकृत / रद्द';

  @override
  String get labTests => 'जाँचें';

  @override
  String get labFastingRequired => 'खाली पेट आवश्यक';

  @override
  String get labEnterResults => 'परिणाम दर्ज करें';

  @override
  String get labSamples => 'नमूने';

  @override
  String get labNoSamples => 'अभी कोई नमूना नहीं।';

  @override
  String get labReportUploaded =>
      'रिपोर्ट अपलोड हो गई। प्रकाशित होने से पहले किसी सहकर्मी को इसकी समीक्षा करनी होगी।';

  @override
  String get labResultsSavedDraft => 'परिणाम ड्राफ़्ट के रूप में सहेजे गए';

  @override
  String labCollectSample(String number) {
    return 'नमूना $number लें';
  }

  @override
  String get labRecordCollection => 'नमूना लेना दर्ज करें';

  @override
  String get labCollectNote =>
      'पहले मरीज़ की पहचान जाँचें: उनसे अपना नाम पुष्टि करने को कहें और उनके कार्ड पर छपी मरीज़ संख्या दर्ज करें।';

  @override
  String get labConfirmMrn => 'मरीज़ संख्या (पहचान की पुष्टि)';

  @override
  String get labSampleLabel => 'नमूना लेबल / बारकोड';

  @override
  String get labSampleCollectedMsg => 'नमूना लिया गया';

  @override
  String labRejectSampleTitle(String number) {
    return 'नमूना $number अस्वीकार करें';
  }

  @override
  String get labRejectSample => 'नमूना अस्वीकार करें';

  @override
  String get labSampleRejectedMsg =>
      'नमूना अस्वीकार हुआ। दोबारा नमूना लेना आवश्यक है।';

  @override
  String labSampleLabelValue(String identifier) {
    return 'लेबल $identifier';
  }

  @override
  String labSampleCollectedAt(String date) {
    return '$date को लिया गया';
  }

  @override
  String get labCollect => 'नमूना लें';

  @override
  String get labRecollectionRequested => 'दोबारा नमूने का अनुरोध किया गया';

  @override
  String get labRequestRecollection => 'दोबारा नमूने का अनुरोध करें';

  @override
  String labMustBeNumber(String name) {
    return '$name एक संख्या होनी चाहिए।';
  }

  @override
  String get labEnterOneValue => 'कम से कम एक मान दर्ज करें।';

  @override
  String labResultsTitle(String test) {
    return 'परिणाम: $test';
  }

  @override
  String get labSaveDraft => 'ड्राफ़्ट सहेजें';

  @override
  String get labResults => 'परिणाम';

  @override
  String get labAmend => 'संशोधित करें';

  @override
  String labAmendedRevision(String revision, String reason) {
    return 'संशोधित: संस्करण $revision। $reason';
  }

  @override
  String get labNoRangeConfigured => 'कोई संदर्भ सीमा निर्धारित नहीं';

  @override
  String labRangeUpTo(String high) {
    return '$high तक';
  }

  @override
  String labRangeFrom(String low) {
    return '$low से';
  }

  @override
  String labReferenceRange(String range) {
    return 'संदर्भ $range';
  }

  @override
  String labReferenceRangeWithSource(String range, String source) {
    return 'संदर्भ $range ($source)';
  }

  @override
  String get labAmendWhy => 'इसे क्यों संशोधित किया जा रहा है?';

  @override
  String get labAmendNote =>
      'पिछले मान सुरक्षित रहते हैं। रिपोर्ट दोबारा प्रकाशित होने से पहले संशोधित परिणामों का सत्यापन किसी और को करना होगा।';

  @override
  String get labAmendmentSaved => 'संशोधन सहेजा गया। सत्यापन आवश्यक है।';

  @override
  String labReportVersion(String number, String version) {
    return '$number · संस्करण $version';
  }

  @override
  String get labNotReviewed => 'इस क्लिनिक ने अभी समीक्षा नहीं की';

  @override
  String labPublishedAt(String date) {
    return '$date को प्रकाशित';
  }

  @override
  String get labReportDownloaded => 'रिपोर्ट डाउनलोड हो गई';

  @override
  String get labTestsTitle => 'लैब जाँचें';

  @override
  String get labTestsSubtitle =>
      'कैटलॉग। संदर्भ सीमाएँ यह क्लिनिक तय करता है और उनके साथ हमेशा स्रोत दिया जाता है।';

  @override
  String get labTestSearchHint => 'जाँच का नाम';

  @override
  String get labNoTests => 'अभी कोई जाँच नहीं';

  @override
  String get labNoTestsMessage => 'आपकी लैब जो जाँचें करती है, उन्हें जोड़ें।';

  @override
  String get labAddTest => 'जाँच जोड़ें';

  @override
  String labTurnaroundHours(String hours) {
    return '$hours घं.';
  }

  @override
  String get labCategoryHematology => 'रुधिर विज्ञान';

  @override
  String get labCategoryBiochemistry => 'जैव रसायन';

  @override
  String get labCategoryClinicalPathology => 'क्लिनिकल पैथोलॉजी';

  @override
  String get labCategoryMicrobiology => 'सूक्ष्मजीव विज्ञान';

  @override
  String get labCategorySerology => 'सीरोलॉजी';

  @override
  String get labCategoryImmunology => 'प्रतिरक्षा विज्ञान';

  @override
  String get labCategoryOther => 'अन्य';

  @override
  String get labSampleBlood => 'रक्त';

  @override
  String get labSampleSerum => 'सीरम';

  @override
  String get labSamplePlasma => 'प्लाज़्मा';

  @override
  String get labSampleUrine => 'मूत्र';

  @override
  String get labSampleStool => 'मल';

  @override
  String get labSampleSwab => 'स्वैब';

  @override
  String get labSampleSputum => 'बलगम';

  @override
  String get labSampleTissue => 'ऊतक';

  @override
  String get labSampleCsf => 'CSF (मस्तिष्कमेरु द्रव)';

  @override
  String get labAddTestTitle => 'लैब जाँच जोड़ें';

  @override
  String get labAddTestNote =>
      'यह फ़ॉर्म एक मापे गए मान वाली जाँच जोड़ता है। संदर्भ सीमा के फ़ील्ड में केवल अपनी लैब द्वारा स्वीकृत आँकड़े ही भरें।';

  @override
  String get labCode => 'कोड';

  @override
  String get labSampleType => 'नमूने का प्रकार';

  @override
  String get labTurnaround => 'परिणाम का समय (घंटे)';

  @override
  String labPrice(String currency) {
    return 'मूल्य ($currency)';
  }

  @override
  String get labMeasuredValueName => 'मापे गए मान का नाम';

  @override
  String get labUnit => 'इकाई';

  @override
  String get labReferenceLow => 'संदर्भ निम्न सीमा';

  @override
  String get labReferenceHigh => 'संदर्भ उच्च सीमा';

  @override
  String get labReferenceSource => 'संदर्भ स्रोत';

  @override
  String get labTurnaroundWhole => 'परिणाम का समय पूर्ण संख्या होना चाहिए।';

  @override
  String get labTestAdded => 'जाँच जोड़ दी गई';

  @override
  String get labExternalTitle => 'बाहरी प्रयोगशालाएँ';

  @override
  String get labExternalSubtitle =>
      'वे प्रयोगशालाएँ जो ऐसी जाँचें करती हैं जो यह क्लिनिक नहीं करता। उनकी रिपोर्ट बाहरी के रूप में चिह्नित होती हैं।';

  @override
  String get labAddLaboratory => 'प्रयोगशाला जोड़ें';

  @override
  String get labAddExternalTitle => 'बाहरी प्रयोगशाला जोड़ें';

  @override
  String get labContactPerson => 'संपर्क व्यक्ति';

  @override
  String get labLaboratoryAdded => 'प्रयोगशाला जोड़ दी गई';

  @override
  String get labNoExternal => 'अभी कोई बाहरी प्रयोगशाला नहीं।';

  @override
  String get addressSection => 'पता';

  @override
  String get addressLine1 => 'पता पंक्ति 1';

  @override
  String get addressLine2 => 'पता पंक्ति 2';

  @override
  String get addressCity => 'शहर';

  @override
  String get addressState => 'राज्य';

  @override
  String get addressPostalCode => 'PIN / पोस्टल कोड';

  @override
  String get addressPinCode => 'PIN कोड';

  @override
  String get branchesSubtitle =>
      'आपके क्लिनिक के स्थान। सीमाएँ आपकी सदस्यता से तय होती हैं।';

  @override
  String get branchesSearchHint => 'नाम या कोड से खोजें';

  @override
  String get branchesEmptyTitle => 'अभी कोई शाखा नहीं';

  @override
  String get branchesEmptyMessage =>
      'डॉक्टर और स्टाफ़ असाइन करना शुरू करने के लिए अपनी पहली शाखा बनाएँ।';

  @override
  String get branchNew => 'नई शाखा';

  @override
  String branchCodeLine(String code, String id) {
    return 'कोड $code · $id';
  }

  @override
  String get branchDeactivateTitle => 'शाखा निष्क्रिय करें?';

  @override
  String get branchDeactivateMessage =>
      'शाखा अपने इतिहास के साथ रिकॉर्ड में रहती है, पर अब इस्तेमाल नहीं हो सकती। क्लिनिक में कम से कम एक सक्रिय शाखा होनी चाहिए।';

  @override
  String get branchDeactivated => 'शाखा निष्क्रिय की गई।';

  @override
  String get branchActivated => 'शाखा सक्रिय की गई।';

  @override
  String get branchTimeZone => 'समय क्षेत्र';

  @override
  String get branchClinicDefault => 'क्लिनिक डिफ़ॉल्ट';

  @override
  String get branchOperatingHours => 'कार्य समय';

  @override
  String get branchUsesClinicHours => 'क्लिनिक का समय इस्तेमाल करती है।';

  @override
  String branchDoctorsCount(int count) {
    return 'डॉक्टर ($count)';
  }

  @override
  String get branchNoDoctors => 'कोई डॉक्टर असाइन नहीं।';

  @override
  String branchStaffCount(int count) {
    return 'स्टाफ़ ($count)';
  }

  @override
  String get branchNoStaff => 'कोई स्टाफ़ असाइन नहीं।';

  @override
  String get branchEditTitle => 'शाखा संपादित करें';

  @override
  String get branchName => 'शाखा का नाम';

  @override
  String get branchCode => 'शाखा कोड';

  @override
  String get branchCodeInvalid => '2–12 अक्षर, अंक या हाइफ़न इस्तेमाल करें।';

  @override
  String get branchOwnHours => 'इस शाखा का अपना समय है';

  @override
  String get branchOwnHoursHelp => 'वरना यह क्लिनिक के समय का पालन करती है।';

  @override
  String get branchCreate => 'शाखा बनाएँ';

  @override
  String get branchTypeMain => 'मुख्य';

  @override
  String get branchTypeSatellite => 'उप-शाखा';

  @override
  String get branchTypeClinic => 'क्लिनिक';

  @override
  String get branchTypeDiagnostic => 'डायग्नोस्टिक';

  @override
  String get branchTypeOther => 'अन्य';

  @override
  String get clinicTypeGeneralMedicine => 'सामान्य चिकित्सा';

  @override
  String get clinicTypePaediatrics => 'बाल रोग';

  @override
  String get clinicTypeDentistry => 'दंत चिकित्सा';

  @override
  String get clinicTypeDermatology => 'त्वचा रोग';

  @override
  String get clinicTypeGynaecology => 'स्त्री रोग';

  @override
  String get clinicTypePhysiotherapy => 'फ़िज़ियोथेरेपी';

  @override
  String get clinicTypeMultiSpecialty => 'मल्टी स्पेशियलिटी';

  @override
  String get clinicTypeOther => 'अन्य';

  @override
  String get clinicProfileEditTitle => 'क्लिनिक प्रोफ़ाइल संपादित करें';

  @override
  String get clinicProfileEditSubtitle =>
      'पहचान, स्वामित्व और सत्यापन स्थिति यहाँ संपादित नहीं की जा सकती।';

  @override
  String get clinicProfileLogoUpdated => 'लोगो अपडेट किया गया।';

  @override
  String get clinicProfileLogo => 'लोगो';

  @override
  String get clinicProfileUploadLogo => 'लोगो अपलोड करें';

  @override
  String get clinicProfileChangeLogo => 'लोगो बदलें';

  @override
  String get clinicProfileLogoHelp => 'PNG, JPEG या WebP, अधिकतम 512 KB।';

  @override
  String get clinicProfileClinic => 'क्लिनिक';

  @override
  String get clinicProfileName => 'क्लिनिक का नाम';

  @override
  String get clinicProfileSpecialities =>
      'विशेषज्ञताएँ (अल्पविराम से अलग करें)';

  @override
  String get clinicProfileWebsite => 'वेबसाइट';

  @override
  String get clinicProfileContact => 'संपर्क';

  @override
  String get clinicProfileAltEmail => 'वैकल्पिक ईमेल';

  @override
  String get clinicProfileAltPhone => 'वैकल्पिक फ़ोन';

  @override
  String get settingsTimeZoneRequired => 'क्लिनिक का समय क्षेत्र चुनें।';

  @override
  String get settingsSaved => 'सेटिंग्स सहेजी गईं।';

  @override
  String get settingsSubtitleEdit =>
      'क्षेत्रीय सेटिंग्स और कार्य समय। शाखाएँ अपना समय अलग रख सकती हैं।';

  @override
  String get settingsSubtitleView =>
      'आप ये सेटिंग्स देख सकते हैं; केवल क्लिनिक मालिक और एडमिन इन्हें बदल सकते हैं।';

  @override
  String get settingsChooseTimeZone =>
      'अपने क्लिनिक का समय क्षेत्र चुनें। इसे कभी अपने आप नहीं माना जाता।';

  @override
  String get settingsRegional => 'क्षेत्रीय';

  @override
  String get settingsCurrency => 'मुद्रा';

  @override
  String get settingsCurrencyHelp => 'क्लिनिक के देश से तय होती है।';

  @override
  String get settingsDefaultAppointment => 'डिफ़ॉल्ट अपॉइंटमेंट (मिनट)';

  @override
  String get settingsDefaultConsultation => 'डिफ़ॉल्ट परामर्श (मिनट)';

  @override
  String get settingsDoctorPolicy => 'डॉक्टर नीति';

  @override
  String get settingsRequireRegistration =>
      'हर डॉक्टर के लिए चिकित्सा पंजीकरण संख्या ज़रूरी करें';

  @override
  String get settingsWeeklyHours => 'साप्ताहिक कार्य समय';

  @override
  String get settingsHolidays => 'छुट्टियाँ';

  @override
  String get settingsAddHoliday => 'छुट्टी जोड़ें';

  @override
  String get settingsNoHolidays => 'कोई छुट्टी नहीं।';

  @override
  String get settingsHolidayName => 'छुट्टी का नाम';

  @override
  String get settingsHolidayNameHint => 'जैसे गणतंत्र दिवस';

  @override
  String get settingsRemoveHoliday => 'छुट्टी हटाएँ';

  @override
  String get settingsSpecialDays => 'विशेष कार्य दिवस';

  @override
  String get settingsAddDay => 'दिन जोड़ें';

  @override
  String get settingsNoSpecialDays =>
      'कोई नहीं। विशेष दिन एक बार के लिए खुलने वाले दिन हैं, जैसे रविवार का कैंप (डिफ़ॉल्ट 10:00–13:00)।';

  @override
  String get settingsRemoveSpecialDay => 'विशेष दिन हटाएँ';

  @override
  String get settingsSave => 'सेटिंग्स सहेजें';

  @override
  String get languageNameEn => 'अंग्रेज़ी';

  @override
  String get languageNameHi => 'हिंदी';

  @override
  String get languageNameMr => 'मराठी';

  @override
  String get languageNameTa => 'तमिल';

  @override
  String get languageNameTe => 'तेलुगु';

  @override
  String get languageNameBn => 'बंगाली';

  @override
  String get languageNameGu => 'गुजराती';

  @override
  String get languageNameKn => 'कन्नड़';

  @override
  String get languageNameMl => 'मलयालम';

  @override
  String get languageNamePa => 'पंजाबी';

  @override
  String get patientTabOverview => 'अवलोकन';

  @override
  String get patientTabHistory => 'चिकित्सा इतिहास';

  @override
  String get patientTabAllergies => 'एलर्जी';

  @override
  String get patientTabMedications => 'दवाइयाँ';

  @override
  String get patientTabAlerts => 'अलर्ट';

  @override
  String get patientTabConsent => 'सहमति';

  @override
  String get patientTabDocuments => 'दस्तावेज़';

  @override
  String get patientTabIdentity => 'पहचान';

  @override
  String get patientTabAudit => 'ऑडिट';

  @override
  String patientHeaderSubtitle(String mrn, String birth, String sex) {
    return '$mrn · $birth · $sex';
  }

  @override
  String get patientBilling => 'बिलिंग';

  @override
  String get patientArchive => 'संग्रहीत करें';

  @override
  String get patientActivated => 'मरीज़ सक्रिय किया गया।';

  @override
  String get patientDeactivated => 'मरीज़ निष्क्रिय किया गया।';

  @override
  String get patientDeactivateTitle => 'मरीज़ को निष्क्रिय करें?';

  @override
  String get patientDeactivateMessage =>
      'रिकॉर्ड और उसका इतिहास सुरक्षित रहेगा।';

  @override
  String get patientArchived => 'मरीज़ संग्रहीत किया गया।';

  @override
  String get patientArchiveTitle => 'मरीज़ को संग्रहीत करें?';

  @override
  String get patientArchiveMessage =>
      'संग्रहीत रिकॉर्ड फ़ाइल में रहते हैं, लेकिन उन्हें बदला या फिर से सक्रिय नहीं किया जा सकता।';

  @override
  String patientAlertLine(String title, String message) {
    return '$title: $message';
  }

  @override
  String get patientNoAllergyInfo =>
      'एलर्जी की कोई जानकारी दर्ज नहीं है। इसका मतलब यह नहीं कि मरीज़ को कोई ज्ञात एलर्जी नहीं है।';

  @override
  String patientAllergyBanner(String list) {
    return 'एलर्जी: $list';
  }

  @override
  String patientAllergySevere(String allergen) {
    return '$allergen (गंभीर)';
  }

  @override
  String patientAllergyUnverified(String allergen) {
    return '$allergen (असत्यापित)';
  }

  @override
  String patientAllergySevereUnverified(String allergen) {
    return '$allergen (गंभीर) (असत्यापित)';
  }

  @override
  String get patientPersonalInformation => 'व्यक्तिगत जानकारी';

  @override
  String get patientUnknownBranch => 'अज्ञात शाखा';

  @override
  String get patientClinicId => 'क्लिनिक ID';

  @override
  String get patientMobileApp => 'मोबाइल ऐप';

  @override
  String get patientNotLinked => 'जुड़ा नहीं है';

  @override
  String get patientLastUpdated => 'अंतिम अपडेट';

  @override
  String get patientContactAndAddress => 'संपर्क और पता';

  @override
  String get patientLanguage => 'भाषा';

  @override
  String get patientPreferredContactShort => 'पसंदीदा संपर्क';

  @override
  String get patientGuardian => 'अभिभावक';

  @override
  String get patientVerification => 'सत्यापन';

  @override
  String patientVerifiedByStaff(String method) {
    return 'स्टाफ़ द्वारा सत्यापित ($method)';
  }

  @override
  String get patientNotVerified => 'सत्यापित नहीं';

  @override
  String get patientEmergencyContacts => 'आपातकालीन संपर्क';

  @override
  String get patientNoEmergencyContact => 'कोई आपातकालीन संपर्क दर्ज नहीं है।';

  @override
  String patientEmergencyContactName(String name, String relationship) {
    return '$name ($relationship)';
  }

  @override
  String patientEmergencyContactPreferred(String name, String relationship) {
    return '$name ($relationship) · प्राथमिक';
  }

  @override
  String get patientAddContact => 'संपर्क जोड़ें';

  @override
  String get patientReplaceMainContact => 'मुख्य संपर्क बदलें';

  @override
  String get patientEmergencyContact => 'आपातकालीन संपर्क';

  @override
  String get patientEmergencyContactSaved => 'आपातकालीन संपर्क सहेजा गया।';

  @override
  String patientSourceLabel(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get patientVerifiedByClinician => 'चिकित्सक द्वारा सत्यापित';

  @override
  String get patientRecordWhereFrom => 'यह जानकारी कहाँ से आई?';

  @override
  String get patientRecordUpdateNote =>
      'इसे बदलने पर चिकित्सक का सत्यापन हट जाएगा। पिछला संस्करण सुरक्षित रहेगा।';

  @override
  String get patientUpdated => 'अपडेट किया गया।';

  @override
  String get patientRecordLoadError => 'यह जानकारी लोड नहीं हो सकी';

  @override
  String get patientNothingRecorded => 'अभी कुछ दर्ज नहीं है';

  @override
  String get patientMarkVerified => 'सत्यापित के रूप में चिह्नित करें';

  @override
  String get patientMarkedVerified => 'सत्यापित के रूप में चिह्नित किया गया।';

  @override
  String get actionLoadMore => 'और लोड करें';

  @override
  String get patientHistoryAdd => 'इतिहास प्रविष्टि जोड़ें';

  @override
  String get patientHistoryUpdate => 'इतिहास प्रविष्टि अपडेट करें';

  @override
  String get patientHistoryAdded => 'इतिहास प्रविष्टि जोड़ी गई।';

  @override
  String get patientHistoryNone =>
      'कोई इतिहास प्रविष्टि दर्ज नहीं है। इससे यह पुष्टि नहीं होती कि कुछ भी नहीं है।';

  @override
  String get patientHistoryIntro =>
      'बीमारियाँ, सर्जरी, अस्पताल में भर्ती, पारिवारिक और टीकाकरण इतिहास।';

  @override
  String patientHistoryRelative(String category, String relative) {
    return '$category · $relative';
  }

  @override
  String patientHistorySince(String text, String date) {
    return '$text · $date से';
  }

  @override
  String get patientFieldCategory => 'श्रेणी';

  @override
  String get patientFieldConditionProcedure => 'बीमारी / प्रक्रिया / टीका';

  @override
  String get patientFieldRelative => 'रिश्तेदार (पारिवारिक इतिहास)';

  @override
  String get patientFieldOnsetDate => 'शुरुआत की तारीख';

  @override
  String get patientFieldResolvedDate => 'ठीक होने की तारीख';

  @override
  String get patientFieldEventDate => 'प्रक्रिया / टीकाकरण की तारीख';

  @override
  String get patientFieldProvider => 'अस्पताल / सर्जन / प्रदाता';

  @override
  String get patientAllergyAdd => 'एलर्जी जोड़ें';

  @override
  String get patientAllergyUpdate => 'एलर्जी अपडेट करें';

  @override
  String get patientAllergyAdded => 'एलर्जी जोड़ी गई।';

  @override
  String get patientAllergyNone =>
      'कोई एलर्जी दर्ज नहीं है। इससे यह पुष्टि नहीं होती कि कोई एलर्जी नहीं है।';

  @override
  String get patientAllergyNote =>
      'नई एलर्जी तब तक \"असत्यापित\" रहती है जब तक डॉक्टर उसे सत्यापित न करें।';

  @override
  String get patientAllergyIntro =>
      'रिकॉर्ड न होने का मतलब यह नहीं कि कोई ज्ञात एलर्जी नहीं है।';

  @override
  String patientAllergySubtitle(String category, String severity) {
    return '$category · गंभीरता $severity';
  }

  @override
  String get patientFieldAllergen => 'एलर्जी कारक';

  @override
  String get patientFieldReaction => 'प्रतिक्रिया';

  @override
  String get patientFieldSeverity => 'गंभीरता';

  @override
  String get patientMedicationAdd => 'दवा जोड़ें';

  @override
  String get patientMedicationUpdate => 'दवा अपडेट करें';

  @override
  String get patientMedicationAdded => 'दवा जोड़ी गई।';

  @override
  String get patientMedicationNone =>
      'कोई दवा दर्ज नहीं है। इससे यह पुष्टि नहीं होती कि कोई दवा नहीं है।';

  @override
  String get patientMedicationNote =>
      'यह दवाइयों का इतिहास है, पर्चा नहीं। दवा लिखना बाद में आएगा।';

  @override
  String get patientMedicationIntro =>
      'मरीज़ द्वारा ली गई या ली जा रही दवाइयाँ, जैसा बताया या दर्ज किया गया।';

  @override
  String get patientFieldMedicine => 'दवा';

  @override
  String get patientFieldGenericName => 'जेनेरिक नाम';

  @override
  String get patientFieldStrength => 'स्ट्रेंथ';

  @override
  String get patientFieldDosage => 'खुराक';

  @override
  String get patientFieldRoute => 'देने का तरीका';

  @override
  String get patientFieldFrequency => 'आवृत्ति';

  @override
  String get patientFieldStartDate => 'शुरू होने की तारीख';

  @override
  String get patientFieldEndDate => 'समाप्ति की तारीख';

  @override
  String get patientFieldPrescriber => 'किसने लिखी';

  @override
  String get patientAlertAdd => 'अलर्ट जोड़ें';

  @override
  String get patientAlertUpdate => 'अलर्ट अपडेट करें';

  @override
  String get patientAlertAdded => 'अलर्ट जोड़ा गया।';

  @override
  String get patientAlertNone =>
      'कोई अलर्ट दर्ज नहीं है। इससे यह पुष्टि नहीं होती कि कोई अलर्ट नहीं है।';

  @override
  String get patientAlertNote =>
      'चिकित्सा और एलर्जी अलर्ट केवल क्लिनिकल स्टाफ़ बना सकता है।';

  @override
  String get patientAlertIntro =>
      'मरीज़ के रिकॉर्ड में सबसे ऊपर दिखने वाली महत्वपूर्ण जानकारी।';

  @override
  String get patientFieldTitle => 'शीर्षक';

  @override
  String get patientFieldMessage => 'संदेश';

  @override
  String get patientFieldPriority => 'प्राथमिकता';

  @override
  String patientThreeParts(String a, String b, String c) {
    return '$a · $b · $c';
  }

  @override
  String get patientConsentIntro =>
      'हर सहमति विशिष्ट होती है, किसने दी इसके साथ दर्ज की जाती है, और कभी भी वापस ली जा सकती है।';

  @override
  String get patientRecordConsent => 'सहमति दर्ज करें';

  @override
  String get patientConsentRecorded => 'सहमति दर्ज की गई।';

  @override
  String get patientConsentLoadError => 'सहमतियाँ लोड नहीं हो सकीं';

  @override
  String get patientNoConsent => 'कोई सहमति दर्ज नहीं है';

  @override
  String get patientNoConsentMessage => 'चुप्पी को सहमति नहीं माना जाता।';

  @override
  String patientConsentDecided(
    String when,
    String by,
    String method,
    String version,
  ) {
    return 'निर्णय $when · $by द्वारा · $method · पाठ v$version';
  }

  @override
  String patientConsentRevokedAt(String when, String reason) {
    return '$when को निरस्त: $reason';
  }

  @override
  String get patientRevokeConsentTitle => 'सहमति निरस्त करें?';

  @override
  String get patientRevokeConsentMessage =>
      'इस सहमति पर निर्भर नई प्रोसेसिंग रुक जाएगी। मूल रिकॉर्ड प्रमाण के रूप में सुरक्षित रहेगा।';

  @override
  String get patientRevoke => 'निरस्त करें';

  @override
  String get patientConsentRevoked => 'सहमति निरस्त की गई।';

  @override
  String get patientPurpose => 'उद्देश्य';

  @override
  String get patientDescribePurpose => 'उद्देश्य का वर्णन करें';

  @override
  String get patientTheDecision => 'निर्णय';

  @override
  String get patientDecisionAgreed => 'सहमत';

  @override
  String get patientDecisionDeclined => 'अस्वीकार किया';

  @override
  String get patientMinorGuardianDecision =>
      'यह मरीज़ नाबालिग है: निर्णय सत्यापित अभिभावक द्वारा दिया गया दर्ज किया जाएगा।';

  @override
  String get patientRecord => 'दर्ज करें';

  @override
  String get patientConsentDataProcessing => 'डेटा प्रोसेसिंग';

  @override
  String get patientConsentCommSms => 'SMS संचार';

  @override
  String get patientConsentCommEmail => 'ईमेल संचार';

  @override
  String get patientConsentCommWhatsapp => 'WhatsApp संचार';

  @override
  String get patientConsentFamilyAccess => 'परिवार की पहुँच';

  @override
  String get patientConsentRecordSharing => 'रिकॉर्ड साझा करना';

  @override
  String get patientConsentDocumentProcessing => 'दस्तावेज़ प्रोसेसिंग';

  @override
  String get patientConsentAccountLinking => 'खाता लिंक करना';

  @override
  String get patientGrantorPatient => 'मरीज़';

  @override
  String get patientGrantorGuardian => 'अभिभावक';

  @override
  String patientUploadTitle(String file) {
    return '$file अपलोड करें';
  }

  @override
  String get patientUploadNote =>
      'मरीज़ की दस्तावेज़ सहमति आवश्यक है। फ़ाइलें केवल इसी क्लिनिक के लिए निजी रूप से सहेजी जाती हैं।';

  @override
  String get patientDocumentName => 'दस्तावेज़ का नाम';

  @override
  String get patientFieldSource => 'स्रोत';

  @override
  String get patientFieldAccess => 'पहुँच';

  @override
  String get patientDocumentUploaded => 'दस्तावेज़ अपलोड किया गया।';

  @override
  String get patientDocumentsIntro =>
      'इस क्लिनिक के लिए रिपोर्ट और रिकॉर्ड। हर बार पहुँच की जाँच और लॉग किया जाता है।';

  @override
  String get patientUploadDocument => 'दस्तावेज़ अपलोड करें';

  @override
  String get patientDocumentsLoadError => 'दस्तावेज़ लोड नहीं हो सके';

  @override
  String get patientNoDocuments => 'कोई दस्तावेज़ नहीं';

  @override
  String get patientNoDocumentsMessage =>
      'कोई बाहरी रिपोर्ट या स्कैन किया गया रिकॉर्ड अपलोड करें।';

  @override
  String get patientFileSize => 'आकार';

  @override
  String patientFileSizeKb(String size) {
    return '$size KB';
  }

  @override
  String get patientUploaded => 'अपलोड किया गया';

  @override
  String get patientRemoveDocumentTitle => 'दस्तावेज़ हटाएँ?';

  @override
  String get patientRemoveDocumentMessage =>
      'यह सूची से छिप जाएगा। सहेजी गई फ़ाइल क्लिनिक की रिटेंशन नीति के अनुसार रखी जाएगी।';

  @override
  String get patientDocumentRemoved => 'दस्तावेज़ हटाया गया।';

  @override
  String get patientRestricted => 'प्रतिबंधित';

  @override
  String get patientAccountLink => 'मरीज़ खाता लिंक';

  @override
  String get patientLinkedToAccount => 'मरीज़ खाते से जुड़ा';

  @override
  String get patientLinkingInfo =>
      'लिंक करने से मरीज़ ऐप में इस क्लिनिक की अपनी जानकारी देख सकता है। यह रिकॉर्ड कभी किसी दूसरे क्लिनिक से साझा नहीं होता, और मिलता-जुलता फ़ोन नंबर या ईमेल कभी कुछ लिंक नहीं करता।';

  @override
  String get patientIssueLinkCode => 'लिंक कोड जारी करें';

  @override
  String get patientIssueCode => 'कोड जारी करें';

  @override
  String get patientIssueCodeNote =>
      'पहले मरीज़ की पहचान व्यक्तिगत रूप से जाँचें। मरीज़ सत्यापित ईमेल के साथ अपने ऐप में कोड दर्ज करता है। यह एक बार ही काम करता है और 24 घंटे में समाप्त हो जाता है।';

  @override
  String get patientHowIdentified => 'आपने उनकी पहचान कैसे की?';

  @override
  String get patientConfirmIdentity => 'पहचान जाँच की पुष्टि करें';

  @override
  String get patientConfirmIdentityMessage =>
      'मैंने इस मरीज़ की व्यक्तिगत रूप से पहचान की है और उन्होंने अपना खाता लिंक करने का अनुरोध किया है।';

  @override
  String get patientConfirmAndIssue => 'पुष्टि करें और जारी करें';

  @override
  String get patientUnlinkAccount => 'खाता अनलिंक करें';

  @override
  String get patientUnlinkTitle => 'मरीज़ खाता अनलिंक करें?';

  @override
  String get patientUnlinkMessage =>
      'क्लिनिक यह रिकॉर्ड रखेगा। मरीज़ को बाद में फिर से लिंक किया जा सकता है।';

  @override
  String get patientUnlink => 'अनलिंक करें';

  @override
  String get patientAccountUnlinked => 'खाता अनलिंक किया गया।';

  @override
  String get patientFamilyDependents => 'परिवार और आश्रित';

  @override
  String get patientFamilyInfo =>
      'पारिवारिक रिश्ते मरीज़ के अपने खाते से जुड़े होते हैं और मरीज़ ऐप में उन्हें प्रबंधित करता है। क्लिनिक रिश्तों का कोई विवरण नहीं देखते, और कोई रिश्ता इस रिकॉर्ड तक पहुँच नहीं देता।';

  @override
  String get patientLinkCode => 'लिंक कोड';

  @override
  String get patientLinkCodeWarning =>
      'यह केवल एक बार दिखाया जाता है। इसे मरीज़ को व्यक्तिगत रूप से दें; संदेश से न भेजें।';

  @override
  String patientExpires(String when) {
    return '$when को समाप्त होगा';
  }

  @override
  String get actionCopy => 'कॉपी करें';

  @override
  String get patientAuditIntro =>
      'किसने क्या और कब किया। प्रविष्टियों में केवल संदर्भ होते हैं, कभी क्लिनिकल सामग्री नहीं।';

  @override
  String get patientAuditLoadError => 'ऑडिट इतिहास लोड नहीं हो सका';

  @override
  String get patientNoEntries => 'कोई प्रविष्टि नहीं';

  @override
  String get patientNothingRecordedYet => 'अभी कुछ दर्ज नहीं है।';

  @override
  String patientTwoParts(String a, String b) {
    return '$a · $b';
  }

  @override
  String get patientOptCondition => 'बीमारी';

  @override
  String get patientOptChronicCondition => 'पुरानी बीमारी';

  @override
  String get patientOptPreviousIllness => 'पिछली बीमारी';

  @override
  String get patientOptSurgery => 'सर्जरी';

  @override
  String get patientOptHospitalization => 'अस्पताल में भर्ती';

  @override
  String get patientOptFamilyHistory => 'पारिवारिक इतिहास';

  @override
  String get patientOptImmunization => 'टीकाकरण';

  @override
  String get patientOptLifestyle => 'जीवनशैली';

  @override
  String get patientOptEnteredInError => 'गलती से दर्ज';

  @override
  String get patientOptDrug => 'दवा';

  @override
  String get patientOptFood => 'भोजन';

  @override
  String get patientOptEnvironmental => 'पर्यावरणीय';

  @override
  String get patientOptInsect => 'कीट';

  @override
  String get patientOptLatex => 'लेटेक्स';

  @override
  String get patientOptOther => 'अन्य';

  @override
  String get patientOptMild => 'हल्की';

  @override
  String get patientOptModerate => 'मध्यम';

  @override
  String get patientOptSevere => 'गंभीर';

  @override
  String get patientOptUnknown => 'अज्ञात';

  @override
  String get patientOptCurrent => 'वर्तमान';

  @override
  String get patientOptDiscontinued => 'बंद की गई';

  @override
  String get patientOptMedical => 'चिकित्सा';

  @override
  String get patientOptAllergy => 'एलर्जी';

  @override
  String get patientOptSpecialAssistance => 'विशेष सहायता';

  @override
  String get patientOptCommunication => 'संचार';

  @override
  String get patientOptAdministrative => 'प्रशासनिक';

  @override
  String get patientOptInfo => 'सूचना';

  @override
  String get patientOptWarning => 'चेतावनी';

  @override
  String get patientOptCritical => 'गंभीर';

  @override
  String get patientOptPatientReported => 'मरीज़ द्वारा बताया गया';

  @override
  String get patientOptCaregiverReported => 'देखभालकर्ता द्वारा बताया गया';

  @override
  String get patientOptClinicRecorded => 'क्लिनिक द्वारा दर्ज';

  @override
  String get patientOptImported => 'आयात किया गया';

  @override
  String get patientOptPreviousReport => 'पिछली रिपोर्ट';

  @override
  String get patientOptLabReport => 'लैब रिपोर्ट';

  @override
  String get patientOptScannedRecord => 'स्कैन किया गया रिकॉर्ड';

  @override
  String get patientOptReferral => 'रेफ़रल';

  @override
  String get patientOptPatientPrescription => 'मरीज़ का पर्चा';

  @override
  String get patientOptPatientProvided => 'मरीज़ द्वारा दिया गया';

  @override
  String get patientOptExternalClinic => 'बाहरी क्लिनिक';

  @override
  String get patientOptClinicScanned => 'क्लिनिक द्वारा स्कैन';

  @override
  String get patientOptNormal => 'सामान्य';

  @override
  String complianceRegistersCount(String count) {
    return 'रजिस्टर: $count';
  }

  @override
  String complianceAwaitingLegalCount(String count) {
    return 'कानूनी पुष्टि की प्रतीक्षा: $count';
  }

  @override
  String complianceEvidenceAwaitingCount(String count) {
    return 'समीक्षा की प्रतीक्षा में साक्ष्य: $count';
  }

  @override
  String complianceConfirmedApplicabilitiesCount(String count) {
    return 'पुष्ट प्रयोज्यता: $count';
  }

  @override
  String complianceClinicSubtitle(String clinic, String country) {
    return 'क्लिनिक $clinic · देश $country';
  }

  @override
  String get complianceCountryNotAssigned => 'तय नहीं';

  @override
  String complianceJurisdictionChip(String country, String jurisdiction) {
    return '$country · $jurisdiction';
  }

  @override
  String complianceQueueTitle(String requirement, String register) {
    return '$requirement · $register';
  }

  @override
  String get subscriptionsTitle => 'सदस्यताएँ';

  @override
  String get subscriptionsSubtitle =>
      'हर क्लिनिक का प्लान, अवधि और स्थिति। एडमिन द्वारा प्रबंधित; अभी कोई ऑनलाइन भुगतान जुड़ा नहीं है।';

  @override
  String get subscriptionsNounMany => 'सदस्यताएँ';

  @override
  String get subscriptionsNounOne => 'सदस्यता';

  @override
  String get subscriptionsOnTrial => 'ट्रायल पर';

  @override
  String get fieldDateRange => 'तारीख सीमा';

  @override
  String get subscriptionsAllPlans => 'सभी प्लान';

  @override
  String get subscriptionsEmptyTitle => 'अभी कोई सदस्यता नहीं';

  @override
  String get subscriptionsEmptyMessage =>
      'सदस्यता बनाने के लिए किसी स्वीकृत क्लिनिक को प्लान असाइन करें।';

  @override
  String subscriptionRowSemantic(String clinic, String status) {
    return '$clinic की सदस्यता, $status';
  }

  @override
  String get fieldStarted => 'शुरू हुई';

  @override
  String subscriptionLapsed(String when) {
    return 'समाप्त $when';
  }

  @override
  String subscriptionRecorded(String status) {
    return 'दर्ज स्थिति: $status';
  }

  @override
  String get subscriptionAuditNote => 'यह ऑडिट लॉग में दर्ज होता है।';

  @override
  String get subscriptionExtendTrial => 'ट्रायल बढ़ाएँ';

  @override
  String subscriptionExtendTrialBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ट्रायल $days दिन बढ़ाएँ',
      one: 'ट्रायल 1 दिन बढ़ाएँ',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionExtend => 'बढ़ाएँ';

  @override
  String get subscriptionTrialExtended => 'ट्रायल बढ़ाया गया।';

  @override
  String get subscriptionRenew => 'नवीनीकरण करें';

  @override
  String get subscriptionRenewed => 'सदस्यता का नवीनीकरण हुआ।';

  @override
  String get subscriptionMarkPastDue => 'देय तिथि निकली चिह्नित करें';

  @override
  String get subscriptionMarkedPastDue => 'देय तिथि निकली के रूप में चिह्नित।';

  @override
  String get subscriptionChangePlan => 'प्लान बदलें';

  @override
  String get subscriptionPlanChanged => 'प्लान बदला गया।';

  @override
  String get subscriptionSuspendTitle => 'सदस्यता निलंबित करें';

  @override
  String get subscriptionSuspended => 'सदस्यता निलंबित की गई।';

  @override
  String get subscriptionCancelTitle => 'सदस्यता रद्द करें';

  @override
  String get subscriptionCancelled => 'सदस्यता रद्द की गई।';

  @override
  String subscriptionTreatedExpired(String status) {
    return 'दर्ज स्थिति \"$status\" है, लेकिन समाप्ति तिथि निकल चुकी है, इसलिए इसे समाप्त माना जा रहा है। पहुँच बहाल करने के लिए नवीनीकरण करें।';
  }

  @override
  String get subscriptionTermsSection => 'शर्तें (असाइन करते समय की)';

  @override
  String get fieldTenant => 'टेनेंट';

  @override
  String get fieldTrialEnds => 'ट्रायल समाप्ति';

  @override
  String get fieldCancellationReason => 'रद्द करने का कारण';

  @override
  String get fieldPreviousSubscription => 'पिछली सदस्यता';

  @override
  String get subscriptionOverridesTitle => 'अधिकार ओवरराइड';

  @override
  String get subscriptionSaveOverrides => 'अधिकार ओवरराइड सहेजें';

  @override
  String get subscriptionOverridesSaved => 'ओवरराइड सहेजे गए।';

  @override
  String get subscriptionNoOverrides =>
      'कोई नहीं। प्लान के डिफ़ॉल्ट लागू होते हैं।';

  @override
  String get valueEnabled => 'चालू';

  @override
  String get valueDisabled => 'बंद';

  @override
  String get subscriptionHistory => 'इतिहास';

  @override
  String get subscriptionDaysField => 'दिन (1–90)';

  @override
  String get subscriptionDaysInvalid => '1 से 90 तक दर्ज करें।';

  @override
  String get subscriptionChooseNewPlan => 'नया प्लान चुनें';

  @override
  String get subscriptionPlanDefault => 'प्लान डिफ़ॉल्ट';

  @override
  String get importPluralPatients => 'मरीज़';

  @override
  String get importPluralDoctors => 'डॉक्टर';

  @override
  String get importPluralStaff => 'स्टाफ़ सदस्य';

  @override
  String get importPluralServices => 'सेवाएँ';

  @override
  String get importPluralAppointmentTypes => 'अपॉइंटमेंट के प्रकार';

  @override
  String get importNounPatient => 'मरीज़';

  @override
  String get importNounDoctor => 'डॉक्टर';

  @override
  String get importNounStaff => 'स्टाफ़ सदस्य';

  @override
  String get importNounService => 'सेवा';

  @override
  String get importNounAppointmentType => 'अपॉइंटमेंट का प्रकार';

  @override
  String get importListStaff => 'स्टाफ़';

  @override
  String get importListServices => 'सेवाएँ और शुल्क';

  @override
  String importCountPatients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मरीज़',
      one: '1 मरीज़',
    );
    return '$_temp0';
  }

  @override
  String importCountDoctors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डॉक्टर',
      one: '1 डॉक्टर',
    );
    return '$_temp0';
  }

  @override
  String importCountStaff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टाफ़ सदस्य',
      one: '1 स्टाफ़ सदस्य',
    );
    return '$_temp0';
  }

  @override
  String importCountServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेवाएँ',
      one: '1 सेवा',
    );
    return '$_temp0';
  }

  @override
  String importCountAppointmentTypes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपॉइंटमेंट प्रकार',
      one: '1 अपॉइंटमेंट प्रकार',
    );
    return '$_temp0';
  }

  @override
  String get importTemplateDownloaded => 'टेम्पलेट डाउनलोड हो गया।';

  @override
  String get importReportDownloaded => 'रिपोर्ट डाउनलोड हो गई।';

  @override
  String get importCouldNotSave => 'फ़ाइल सहेजी नहीं जा सकी।';

  @override
  String get importNothingHereTitle => 'यहाँ आयात करने के लिए कुछ नहीं';

  @override
  String get importTypeMissing => 'यह आयात प्रकार मौजूद नहीं है।';

  @override
  String importTitle(String plural) {
    return '$plural आयात करें';
  }

  @override
  String importSubtitle(String plural) {
    return 'CSV फ़ाइल से एक साथ कई $plural जोड़ें। हर पंक्ति की जाँच वैसे ही होती है जैसे हाथ से एक जोड़ने पर।';
  }

  @override
  String importBackTo(String list) {
    return '$list पर वापस जाएँ';
  }

  @override
  String get importStep1 => '1. टेम्पलेट डाउनलोड करें';

  @override
  String importTemplateHelp(String noun) {
    return 'हर $noun के लिए एक पंक्ति भरें, फिर फ़ाइल को CSV के रूप में सहेजें (Excel में: File → Save As → \"CSV UTF-8\")। हेडर पंक्ति रहने दें। # से शुरू होने वाली पंक्तियाँ अनदेखी की जाती हैं। तारीखें YYYY-MM-DD में लिखें; एक सेल में कई मान \";\" से अलग करें।';
  }

  @override
  String importSeats(String limit, String plural, String used) {
    return 'आपके प्लान में $limit $plural की अनुमति है; $used उपयोग में हैं। सीमा से अधिक पंक्तियाँ आयात नहीं होंगी।';
  }

  @override
  String get importDownloadTemplate => 'टेम्पलेट डाउनलोड करें';

  @override
  String importColumnGuide(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कॉलम गाइड ($count कॉलम)',
      one: 'कॉलम गाइड (1 कॉलम)',
    );
    return '$_temp0';
  }

  @override
  String get importColColumn => 'कॉलम';

  @override
  String get importColRequired => 'आवश्यक';

  @override
  String get importColWhatToEnter => 'क्या भरें';

  @override
  String importValues(String values) {
    return 'मान: $values।';
  }

  @override
  String importBranchesYouCanUse(String list) {
    return 'आप इन शाखाओं का उपयोग कर सकते हैं: $list।';
  }

  @override
  String get importStep2 => '2. अपनी फ़ाइल अपलोड करें';

  @override
  String get importChooseCsv => 'CSV फ़ाइल चुनें';

  @override
  String get importChooseAnother => 'दूसरी फ़ाइल चुनें';

  @override
  String importFileLine(String name, String count) {
    return '$name · $count';
  }

  @override
  String get importCheckingRows => 'पंक्तियों की जाँच हो रही है';

  @override
  String importProgress(String label, int done, int total) {
    return '$label: $total में से $done';
  }

  @override
  String get importStep3 => '3. समीक्षा करें और आयात करें';

  @override
  String importReadyCount(int count) {
    return '$count आयात के लिए तैयार';
  }

  @override
  String importNeedFixingCount(int count) {
    return '$count में सुधार ज़रूरी';
  }

  @override
  String get importFixingHelp =>
      'जिन पंक्तियों में सुधार चाहिए वे आयात नहीं होतीं। उन्हें डाउनलोड करें, समस्याएँ ठीक करें और बाद में वह फ़ाइल आयात करें।';

  @override
  String get importDownloadProblems => 'सुधार वाली पंक्तियाँ डाउनलोड करें';

  @override
  String get importConsent =>
      'मैं पुष्टि करता/करती हूँ कि इस फ़ाइल के हर मरीज़ (या नाबालिग के अभिभावक) ने सहमति कॉलम में दर्ज अनुसार क्लिनिक द्वारा अपने डेटा के प्रसंस्करण पर सहमति दी है।';

  @override
  String get importNothingToImport => 'आयात करने के लिए कुछ नहीं';

  @override
  String importAction(String count) {
    return '$count आयात करें';
  }

  @override
  String get importColLine => 'पंक्ति';

  @override
  String get importColProblem => 'समस्या';

  @override
  String importShowingFirst(int shown, int total) {
    return 'पहली $shown दिखाई जा रही हैं। डाउनलोड में सभी $total हैं।';
  }

  @override
  String get importImporting => 'आयात हो रहा है…';

  @override
  String get importFinished => 'आयात पूरा हुआ';

  @override
  String get importImportingRows => 'पंक्तियाँ आयात हो रही हैं';

  @override
  String get importKeepOpen => 'आयात पूरा होने तक यह पृष्ठ खुला रखें।';

  @override
  String get importStopping => 'इस भाग के बाद रुक रहा है…';

  @override
  String get importStop => 'रोकें';

  @override
  String importSummaryImported(String count) {
    return '$count आयात किए गए।';
  }

  @override
  String importSummaryFailed(int count) {
    return '$count आयात नहीं हो सके।';
  }

  @override
  String importSummarySkipped(int count) {
    return '$count में सुधार ज़रूरी था, इसलिए छोड़ दिए गए।';
  }

  @override
  String importSummaryNotSent(int count) {
    return '$count भेजे नहीं गए (रोका गया)।';
  }

  @override
  String importFailureKept(String error) {
    return '$error अब तक आयात हुई पंक्तियाँ रखी गई हैं; नीचे की रिपोर्ट में उनकी सूची है।';
  }

  @override
  String get importDownloadNotImported => 'आयात न हुई पंक्तियाँ डाउनलोड करें';

  @override
  String importView(String plural) {
    return '$plural देखें';
  }

  @override
  String get importAnother => 'दूसरी फ़ाइल आयात करें';

  @override
  String get importRecent => 'हाल के आयात';

  @override
  String get importColStarted => 'शुरू हुआ';

  @override
  String get importColFile => 'फ़ाइल';

  @override
  String get importColBy => 'द्वारा';

  @override
  String get importColImported => 'आयातित';

  @override
  String get importColNotImported => 'आयात नहीं हुए';

  @override
  String get importStatusFinished => 'पूरा हुआ';

  @override
  String get importStatusNotFinished => 'अधूरा';

  @override
  String get importErrNotCsv =>
      '.csv फ़ाइल चुनें। Excel में File → Save As → \"CSV UTF-8\" का उपयोग करें।';

  @override
  String get importErrTooLarge =>
      'फ़ाइल 2 MB से बड़ी है। इसे छोटी फ़ाइलों में बाँटें।';

  @override
  String importErrUnreadable(String detail) {
    return 'फ़ाइल पढ़ी नहीं जा सकी: $detail';
  }

  @override
  String importErrUnreadableLine(int line, String detail) {
    return 'फ़ाइल पढ़ी नहीं जा सकी (पंक्ति $line): $detail';
  }

  @override
  String get importErrNoRows =>
      'फ़ाइल में आयात करने के लिए कोई पंक्ति नहीं है। # से शुरू होने वाली पंक्तियाँ अनदेखी की जाती हैं।';

  @override
  String importErrTooManyRows(int rows, int max) {
    return 'फ़ाइल में $rows पंक्तियाँ हैं; एक बार में अधिकतम $max आयात हो सकती हैं। इसे छोटी फ़ाइलों में बाँटें।';
  }

  @override
  String importDuplicate(String columns, int line) {
    return 'पंक्ति $line जैसा ही $columns।';
  }

  @override
  String commonAndJoin(String first, String second) {
    return '$first और $second';
  }

  @override
  String get notifSubtitle => 'इस क्लिनिक के बारे में आपके लिए संदेश।';

  @override
  String get notifMarkAllRead => 'सभी को पढ़ा हुआ मार्क करें';

  @override
  String get notifAllMarkedRead => 'सभी पढ़े हुए मार्क किए गए';

  @override
  String get notifPreferences => 'प्राथमिकताएँ';

  @override
  String notifUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपठित',
    );
    return '$_temp0';
  }

  @override
  String notifUnreadCapped(int count) {
    return '$count+ अपठित';
  }

  @override
  String get notifEmptyTitle => 'कोई सूचना नहीं';

  @override
  String get notifEmptyMessage =>
      'अपॉइंटमेंट, रिपोर्ट और क्लिनिक से जुड़े नए संदेश यहाँ दिखेंगे।';

  @override
  String get notifDismiss => 'हटाएँ';

  @override
  String get notifDismissed => 'हटा दिया गया';

  @override
  String get notifPrefsSaved => 'प्राथमिकताएँ सहेजी गईं';

  @override
  String get notifPrefsTitle => 'सूचना प्राथमिकताएँ';

  @override
  String get notifPrefsSubtitle =>
      'सेवा संदेश हमेशा आपके सूचना केंद्र में दिखते हैं। आप चुनते हैं कि कौन-से संदेश पुश, ईमेल, SMS या WhatsApp पर भी आएँ।';

  @override
  String get notifChannels => 'चैनल';

  @override
  String get notifPush => 'पुश सूचनाएँ';

  @override
  String get notifChannelSetupNote =>
      'केवल तभी इस्तेमाल होता है जब आपके क्लिनिक ने यह चैनल सेट किया हो।';

  @override
  String get notifMessages => 'संदेश';

  @override
  String get notifEssentialNote =>
      'सेवा संदेश: ऐप में हमेशा दिखता है। यह स्विच अतिरिक्त चैनल नियंत्रित करता है।';

  @override
  String get notifOptionalNote => 'वैकल्पिक। केवल चालू करने पर भेजा जाता है।';

  @override
  String get notifAdminTitle => 'सूचना प्रबंधन';

  @override
  String get notifAdminSubtitle =>
      'इस क्लिनिक के लिए डिलीवरी निगरानी, टेम्पलेट और चैनल।';

  @override
  String get notifDeliveries => 'डिलीवरी';

  @override
  String get notifTemplates => 'टेम्पलेट';

  @override
  String get notifHealthFailed => 'विफल';

  @override
  String get notifHealthRetryBacklog => 'भेजे जाने की प्रतीक्षा में';

  @override
  String get notifHealthConfigRequired => 'कॉन्फ़िगरेशन आवश्यक';

  @override
  String get notifHealthEventsWaiting => 'प्रतीक्षारत इवेंट';

  @override
  String get notifSentMeaning =>
      '\"भेजा गया\" का मतलब है कि प्रदाता ने संदेश स्वीकार कर लिया। इससे यह पुष्टि नहीं होती कि व्यक्ति को संदेश मिल गया।';

  @override
  String get notifFilterByStatus => 'स्थिति से फ़िल्टर करें';

  @override
  String get notifDeliveriesEmptyTitle => 'कोई डिलीवरी नहीं';

  @override
  String get notifDeliveriesEmptyMessage =>
      'सूचनाएँ बनने पर डिलीवरी दिखती हैं।';

  @override
  String notifDeliveryMeta(String when, int count) {
    return '$when · प्रयास $count';
  }

  @override
  String get notifRetryTitle => 'यह डिलीवरी दोबारा करें?';

  @override
  String get notifRetryMessage =>
      'संदेश उसी प्राप्तकर्ता को दोबारा भेजा जाता है। यह ऑडिट रिकॉर्ड में दर्ज होता है।';

  @override
  String get notifRetry => 'दोबारा कोशिश करें';

  @override
  String get notifRetryStarted => 'दोबारा कोशिश शुरू हुई';

  @override
  String get notifNewTemplate => 'नया टेम्पलेट';

  @override
  String notifTemplateNote(
    String clinicNameToken,
    String doctorNameToken,
    String dateToken,
    String timeToken,
  ) {
    return 'जहाँ इवेंट अनुमति दे, वहाँ $clinicNameToken, $doctorNameToken, $dateToken और $timeToken इस्तेमाल करें। संदेश में कभी भी क्लिनिकल जानकारी न डालें।';
  }

  @override
  String get notifEvent => 'इवेंट';

  @override
  String get notifChannel => 'चैनल';

  @override
  String get notifLanguageCode => 'भाषा (2 अक्षर)';

  @override
  String get notifSubject => 'विषय';

  @override
  String get notifMessage => 'संदेश';

  @override
  String get notifTemplateCreated => 'टेम्पलेट बनाया गया';

  @override
  String notifTemplateBuiltIn(String version) {
    return 'बिल्ट-इन · संस्करण $version';
  }

  @override
  String notifTemplateClinic(String version) {
    return 'यह क्लिनिक · संस्करण $version';
  }

  @override
  String get notifPreview => 'पूर्वावलोकन';

  @override
  String get notifEditTemplate => 'टेम्पलेट संपादित करें';

  @override
  String notifEditTemplateNote(int version) {
    return 'सहेजने पर संस्करण $version बनता है। पिछले संस्करण रखे जाते हैं।';
  }

  @override
  String get notifTemplateSaved => 'टेम्पलेट सहेजा गया';

  @override
  String get notifChannelPaused => 'रोका गया: कतार में संदेश प्रतीक्षा करेंगे';

  @override
  String get notifChannelConfigured => 'कॉन्फ़िगर किया गया';

  @override
  String get notifChannelNotConfigured =>
      'कॉन्फ़िगरेशन आवश्यक: इस परिवेश के लिए कोई प्रदाता सेट नहीं है';

  @override
  String get notifChannelResumed => 'चैनल फिर से शुरू हुआ';

  @override
  String get notifChannelPausedDone => 'चैनल रोका गया';

  @override
  String get notifResume => 'फिर शुरू करें';

  @override
  String get notifPause => 'रोकें';

  @override
  String get notifChannelInApp => 'ऐप में';

  @override
  String get notifChannelPush => 'पुश';

  @override
  String get notifChannelEmail => 'ईमेल';

  @override
  String get notifChannelSms => 'SMS';

  @override
  String get notifChannelWhatsapp => 'WhatsApp';

  @override
  String get notifEventAppointmentBooked => 'अपॉइंटमेंट बुक हुआ';

  @override
  String get notifEventAppointmentConfirmed => 'अपॉइंटमेंट की पुष्टि हुई';

  @override
  String get notifEventAppointmentRescheduled =>
      'अपॉइंटमेंट पुनर्निर्धारित हुआ';

  @override
  String get notifEventAppointmentCancelled => 'अपॉइंटमेंट रद्द हुआ';

  @override
  String get notifEventAppointmentReminder => 'अपॉइंटमेंट रिमाइंडर';

  @override
  String get notifEventTokenGenerated => 'टोकन बना';

  @override
  String get notifEventDoctorCalling => 'डॉक्टर बुला रहे हैं';

  @override
  String get notifEventQueueChanged => 'कतार बदली';

  @override
  String get notifEventSummaryAvailable => 'सारांश उपलब्ध';

  @override
  String get notifEventPrescriptionAvailable => 'पर्चा उपलब्ध';

  @override
  String get notifEventReportAvailable => 'रिपोर्ट उपलब्ध';

  @override
  String get notifEventFollowupReminder => 'फ़ॉलो-अप रिमाइंडर';

  @override
  String get notifEventInvoiceGenerated => 'इनवॉइस बना';

  @override
  String get notifEventPaymentReceived => 'भुगतान प्राप्त हुआ';

  @override
  String get notifEventRefundStatus => 'रिफ़ंड की स्थिति';

  @override
  String get notifEventLabSampleRejected => 'लैब नमूना अस्वीकृत';

  @override
  String get notifEventSecurityEvent => 'सुरक्षा घटना';

  @override
  String get notifEventComplianceExpiry => 'अनुपालन समाप्ति';

  @override
  String get notifEventClinicAnnouncement => 'क्लिनिक घोषणा';

  @override
  String get countryWarnNeverReviewed => 'अभी समीक्षा नहीं हुई';

  @override
  String get countryWarnNoReviewSources => 'समीक्षा के स्रोत दर्ज नहीं हैं';

  @override
  String get countryWarnNoTimezone => 'कोई सुझाया गया समय क्षेत्र नहीं';

  @override
  String get countryWarnNoCurrencies => 'कोई समर्थित मुद्रा सूचीबद्ध नहीं';

  @override
  String get countryWarnPostalPattern =>
      'पोस्टल कोड आवश्यक है, पर कोई प्रारूप तय नहीं';

  @override
  String get countryWarnNoNativeName => 'स्थानीय भाषा में नाम नहीं';

  @override
  String get countryWarnInvalidProfile =>
      'सहेजी गई प्रोफ़ाइल अमान्य है और ऑनबोर्डिंग से छिपी है';

  @override
  String get countriesTitle => 'देश';

  @override
  String get countriesSubtitle =>
      'नए क्लिनिक कहाँ पंजीकरण कर सकते हैं। क्लिनिक का कानूनी देश स्वीकृति के समय तय होता है और केवल ऑडिट किए गए माइग्रेशन से ही सुधारा जा सकता है।';

  @override
  String get countriesBackfillReport => 'बैकफ़िल रिपोर्ट';

  @override
  String get countriesSeed => 'भारत और UAE जोड़ें';

  @override
  String get countriesSeeded =>
      'मूल प्रोफ़ाइल जाँची गईं। मौजूदा प्रोफ़ाइल नहीं बदली गईं।';

  @override
  String get countriesEmptyTitle => 'अभी कोई देश नहीं';

  @override
  String get countriesEmptyMessage =>
      'समीक्षित भारत और UAE प्रोफ़ाइल जोड़ें, या API से कोई देश जोड़ें।';

  @override
  String get countryUpdated => 'देश अपडेट किया गया।';

  @override
  String countryNameCode(String name, String code) {
    return '$name ($code)';
  }

  @override
  String get countryOnboardingOpen => 'ऑनबोर्डिंग खुली है';

  @override
  String get countryOnboardingPaused => 'ऑनबोर्डिंग रुकी है';

  @override
  String get countryInvalid => 'अमान्य';

  @override
  String countryVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String countryActiveClinics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय क्लिनिक',
      one: '1 सक्रिय क्लिनिक',
    );
    return '$_temp0';
  }

  @override
  String get countryPauseOnboarding => 'ऑनबोर्डिंग रोकें';

  @override
  String get countryOpenOnboarding => 'ऑनबोर्डिंग खोलें';

  @override
  String get countryPauseOnboardingTitle => 'ऑनबोर्डिंग रोकें?';

  @override
  String get countryOpenOnboardingTitle => 'ऑनबोर्डिंग खोलें?';

  @override
  String get countryPauseOnboardingMessage =>
      'नए क्लिनिक यह देश नहीं चुन सकेंगे। मौजूदा क्लिनिक पर असर नहीं पड़ेगा।';

  @override
  String get countryOpenOnboardingMessage =>
      'नए क्लिनिक यह देश चुन सकेंगे। पहले समीक्षा की तारीख और स्रोत दर्ज होने चाहिए।';

  @override
  String get countryDisableBlocked =>
      'जब तक क्लिनिक इस देश का उपयोग करते हैं, अनुमति नहीं है।';

  @override
  String get countryDisableHint => 'इस देश को बंद करें।';

  @override
  String get countryDisable => 'बंद करें';

  @override
  String countryDisableTitle(String code) {
    return '$code बंद करें?';
  }

  @override
  String get countryDisableMessage =>
      'यह देश अब उपयोग नहीं किया जा सकेगा। कोई क्लिनिक इसका उपयोग नहीं करता।';

  @override
  String get backfillTitle => 'देश बैकफ़िल रिपोर्ट';

  @override
  String get backfillSubtitle =>
      'ड्राई रन: बिना कानूनी देश वाले क्लिनिकों को आवेदक की दर्ज जानकारी से वर्गीकृत करता है। नीचे किसी क्लिनिक को देश असाइन करने तक कुछ नहीं बदलता।';

  @override
  String get backfillBack => 'देशों पर वापस जाएँ';

  @override
  String backfillAlreadyAssigned(String count) {
    return 'पहले से असाइन: $count';
  }

  @override
  String backfillClass(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'सत्यापित',
      'ambiguous': 'अस्पष्ट',
      'unmapped': 'अमैप्ड',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String backfillClassCount(String kind, String count) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'सत्यापित: $count',
      'ambiguous': 'अस्पष्ट: $count',
      'unmapped': 'अमैप्ड: $count',
      'other': '$kind: $count',
    });
    return '$_temp0';
  }

  @override
  String get backfillNothingTitle => 'माइग्रेट करने को कुछ नहीं';

  @override
  String get backfillNothingMessage => 'हर क्लिनिक का पहले से कानूनी देश है।';

  @override
  String backfillCandidate(String code) {
    return 'संभावित: $code';
  }

  @override
  String get backfillAssignCountry => 'देश असाइन करें…';

  @override
  String get backfillCountryAssigned => 'देश असाइन किया गया।';

  @override
  String backfillAssignTitle(String clinic) {
    return '$clinic को देश असाइन करें';
  }

  @override
  String get backfillAssignInfo =>
      'इससे क्लिनिक का कानूनी देश तय होता है। यह ऑडिट होता है और क्लिनिक इसे बदल नहीं सकता।';

  @override
  String get backfillChooseCountry => 'कोई देश चुनें।';

  @override
  String get validationMin3Chars => 'कम से कम 3 अक्षर दर्ज करें।';

  @override
  String get applyClinicTypeGeneralMedicine => 'सामान्य चिकित्सा';

  @override
  String get applyClinicTypePaediatrics => 'बाल रोग';

  @override
  String get applyClinicTypeDentistry => 'दंत चिकित्सा';

  @override
  String get applyClinicTypeDermatology => 'त्वचा रोग';

  @override
  String get applyClinicTypeGynaecology => 'स्त्री रोग';

  @override
  String get applyClinicTypePhysiotherapy => 'फ़िज़ियोथेरेपी';

  @override
  String get applyClinicTypeMultiSpecialty => 'मल्टी स्पेशियलिटी';

  @override
  String get applyClinicTypeOther => 'अन्य';

  @override
  String get applyThisField => 'यह फ़ील्ड';

  @override
  String get applyPostalCodeLower => 'पोस्टल कोड';

  @override
  String applyEnterValidLabel(String label) {
    return 'मान्य $label दर्ज करें।';
  }

  @override
  String get applyUrlInvalid => 'पूरा http(s) पता दर्ज करें।';

  @override
  String get applyLoadingCountries => 'देश लोड हो रहे हैं…';

  @override
  String get applyCountriesLoadFailed => 'देश लोड नहीं हो सके।';

  @override
  String applyNoCountries(String brand) {
    return 'क्लिनिक पंजीकरण अभी किसी देश में खुला नहीं है। कृपया $brand सहायता से संपर्क करें।';
  }

  @override
  String get applyTitle => 'अपना क्लिनिक पंजीकृत करें';

  @override
  String get applySubtitle =>
      'हमें अपने क्लिनिक के बारे में बताएँ। हर आवेदन की समीक्षा प्लेटफ़ॉर्म एडमिनिस्ट्रेटर करता है। जमा करने से अभी किसी क्लिनिक की पहुँच नहीं मिलती।';

  @override
  String get applyMyApplications => 'मेरे आवेदन';

  @override
  String get applyClinicName => 'क्लिनिक का नाम';

  @override
  String get applyClinicType => 'क्लिनिक का प्रकार / विशेषज्ञता';

  @override
  String get applyRegistrationNumber => 'पंजीकरण संख्या (यदि हो)';

  @override
  String get applyClinicEmail => 'क्लिनिक का ईमेल';

  @override
  String get applyClinicPhone => 'क्लिनिक का फ़ोन';

  @override
  String get applyWebsiteOptional => 'वेबसाइट (वैकल्पिक)';

  @override
  String get applyDescriptionOptional => 'विवरण (वैकल्पिक)';

  @override
  String get applyAddressLine1 => 'पता पंक्ति 1';

  @override
  String get applyAddressLine2Optional => 'पता पंक्ति 2 (वैकल्पिक)';

  @override
  String get fieldPostalCodeShort => 'पोस्टल कोड';

  @override
  String get applyMobileNumber => 'मोबाइल नंबर';

  @override
  String get applyDesignationOptional => 'पेशेवर पद (वैकल्पिक)';

  @override
  String get applyNumberOfDoctors => 'डॉक्टरों की संख्या';

  @override
  String get applyNumberOfStaff => 'स्टाफ़ की संख्या';

  @override
  String get applySubmit => 'आवेदन जमा करें';

  @override
  String get reportKindQueues => 'कतारें';

  @override
  String get reportKindConsultations => 'परामर्श';

  @override
  String get reportNotEnoughData => 'पर्याप्त डेटा नहीं';

  @override
  String get reportFromIso => 'से (YYYY-MM-DD)';

  @override
  String get reportToIso => 'तक (YYYY-MM-DD)';

  @override
  String reportDateFormatHint(String example) {
    return '$example जैसी तारीखें इस्तेमाल करें।';
  }

  @override
  String get reportsSubtitle =>
      'आपकी चुनी अवधि के लिए क्लिनिक के अपने रिकॉर्ड से निकाले गए आँकड़े।';

  @override
  String reportFreshness(String when, String from, String to, String timezone) {
    return 'अंतिम अपडेट $when · अवधि $from से $to तक ($timezone)';
  }

  @override
  String reportLastUpdated(String when) {
    return 'अंतिम अपडेट $when';
  }

  @override
  String get reportNoShowRate => 'न आने की दर';

  @override
  String get reportQueueTokens => 'कतार टोकन';

  @override
  String get reportNewRegistrations => 'नए पंजीकरण';

  @override
  String get reportActivePatients => 'सक्रिय मरीज़';

  @override
  String get reportReportsPublished => 'प्रकाशित रिपोर्ट';

  @override
  String get reportGrossBilled => 'कुल बिल राशि';

  @override
  String get reportOutstandingOnInvoices => 'इन इनवॉइस पर बकाया';

  @override
  String get reportPerDay => 'प्रतिदिन अपॉइंटमेंट';

  @override
  String get reportOpen => 'रिपोर्ट खोलें';

  @override
  String get reportUnavailable => 'आपकी भूमिका या प्लान के लिए उपलब्ध नहीं।';

  @override
  String get reportTruncated =>
      'रिकॉर्ड बहुत ज़्यादा हैं: ये आँकड़े अधूरे हैं।';

  @override
  String reportPeriod(String from, String to) {
    return 'अवधि $from से $to तक';
  }

  @override
  String get reportAll => 'सभी रिपोर्ट';

  @override
  String get reportExportCsv => 'CSV निर्यात करें';

  @override
  String get reportExportPdf => 'PDF निर्यात करें';

  @override
  String get reportExportDownloadedExpiry =>
      'निर्यात डाउनलोड हो गया। फ़ाइल का लिंक 6 घंटे में समाप्त हो जाएगा।';

  @override
  String get reportSummary => 'सारांश';

  @override
  String get reportTable => 'तालिका';

  @override
  String get reportNoRows => 'इस अवधि में कोई रिकॉर्ड नहीं।';

  @override
  String get reportHowCalculated => 'ये आँकड़े कैसे निकाले जाते हैं';

  @override
  String get reportRecentExports => 'आपके हाल के निर्यात';

  @override
  String get reportNoExports => 'अभी कोई निर्यात नहीं।';

  @override
  String reportExportRows(String when, int count) {
    return '$when · $count पंक्तियाँ';
  }

  @override
  String get reportExportDownloaded => 'निर्यात डाउनलोड हुआ';

  @override
  String get dashGoodMorning => 'सुप्रभात';

  @override
  String get dashGoodAfternoon => 'नमस्कार';

  @override
  String get dashGoodEvening => 'शुभ संध्या';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashNoShow => 'नहीं आए';

  @override
  String get dashWalkIn => 'वॉक-इन';

  @override
  String dashCheckInAt(String time) {
    return 'चेक-इन $time';
  }

  @override
  String dashWalkInToken(String token) {
    return 'वॉक-इन टोकन $token';
  }

  @override
  String get dashOnDuty => 'ड्यूटी पर';

  @override
  String get dashOnLeave => 'अवकाश पर';

  @override
  String get dashNoHoursSet => 'समय तय नहीं';

  @override
  String get dashOffToday => 'आज छुट्टी';

  @override
  String dashAway(String spans) {
    return 'अनुपस्थित $spans';
  }

  @override
  String dashClosureKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'clinic_holiday': 'क्लिनिक की छुट्टी',
      'branch_closure': 'शाखा बंद',
      'emergency_unavailability': 'बंद (आपात स्थिति)',
      'sick_leave': 'बीमारी की छुट्टी',
      'personal_leave': 'निजी छुट्टी',
      'other': 'छुट्टी',
    });
    return '$_temp0';
  }

  @override
  String dashDoctorOnLeave(String name, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'sick_leave': 'बीमारी की छुट्टी पर',
      'personal_leave': 'निजी छुट्टी पर',
      'other': 'छुट्टी पर',
    });
    return '$name $_temp0';
  }

  @override
  String dashDoctorUnavailable(String name) {
    return '$name उपलब्ध नहीं';
  }

  @override
  String dashWithTime(String text, String from, String to) {
    return '$text $from–$to';
  }

  @override
  String dashUntil(String text, String date) {
    return '$text $date तक';
  }

  @override
  String dashSpecialHours(String name, String spans) {
    return '$name: विशेष समय $spans';
  }

  @override
  String dashChangedHours(String name, String spans) {
    return '$name: बदला हुआ समय $spans';
  }

  @override
  String dashFullyBookedSuffix(String text) {
    return '$text · पूरी तरह बुक';
  }

  @override
  String get dashFullyBooked => 'पूरी तरह बुक';

  @override
  String get dashADoctor => 'एक डॉक्टर';

  @override
  String get dashHoliday => 'छुट्टी';

  @override
  String get dashLeaveDay => 'अवकाश';

  @override
  String get dashClosed => 'बंद';

  @override
  String get dashVerifyTitle => 'क्लिनिक प्रोफ़ाइल सत्यापित नहीं है।';

  @override
  String get dashVerifyText => 'अपनी प्रोफ़ाइल का विवरण जाँचें।';

  @override
  String get dashVerifyAction => 'सत्यापित करें';

  @override
  String dashHoursTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डॉक्टरों के लिए बुकिंग नहीं हो सकती',
      one: '1 डॉक्टर के लिए बुकिंग नहीं हो सकती',
    );
    return '$_temp0';
  }

  @override
  String get dashHoursText => '— कोई साप्ताहिक समय-सारणी नहीं।';

  @override
  String get dashHoursAction => 'समय तय करें';

  @override
  String dashClashTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बुकिंग टकरा रही हैं',
      one: '1 बुकिंग टकरा रही है',
    );
    return '$_temp0';
  }

  @override
  String get dashClashText => 'छुट्टी या अवकाश के साथ।';

  @override
  String get dashReview => 'समीक्षा करें';

  @override
  String dashDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ड्राफ़्ट इनवॉइस',
      one: '1 ड्राफ़्ट इनवॉइस',
    );
    return '$_temp0';
  }

  @override
  String dashDraftsTitleCapped(int count) {
    return '$count+ ड्राफ़्ट इनवॉइस';
  }

  @override
  String get dashDraftsText => 'अंतिम रूप नहीं दिया गया।';

  @override
  String get dashLoading => 'लोड हो रहा है';

  @override
  String get dashLoadError => 'यह लोड नहीं हो सका';

  @override
  String get dashNoActiveBranch => 'कोई सक्रिय शाखा नहीं';

  @override
  String get dashNoActiveBranchMessage =>
      'यहाँ अपॉइंटमेंट, डॉक्टर और बुकिंग देखने के लिए कोई शाखा जोड़ें या सक्रिय करें।';

  @override
  String get dashAddBranch => 'शाखा जोड़ें';

  @override
  String get dashWalkInButton => 'वॉक-इन';

  @override
  String get dashNeedsAttention => 'ध्यान दें';

  @override
  String get dashAppointmentsToday => 'आज के अपॉइंटमेंट';

  @override
  String dashAppointmentsBreakdown(int booked, int walkIns, int cancelled) {
    return '$booked बुक · $walkIns वॉक-इन · $cancelled रद्द';
  }

  @override
  String get dashNextPatient => 'अगला मरीज़';

  @override
  String get dashNoMoreToday => 'आज और नहीं';

  @override
  String get dashWalkInsToday => 'आज के वॉक-इन';

  @override
  String get dashNoWalkInsYet => 'अभी कोई वॉक-इन नहीं';

  @override
  String dashTokenSeenAround(String token, String time) {
    return 'टोकन $token · लगभग $time बजे';
  }

  @override
  String dashSeenAround(String time) {
    return 'लगभग $time बजे';
  }

  @override
  String get dashCollectedToday => 'आज की वसूली';

  @override
  String dashPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भुगतान',
      one: '1 भुगतान',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवॉइस ड्राफ़्ट में',
      one: '1 इनवॉइस ड्राफ़्ट में',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraftCapped(int count) {
    return '$count+ इनवॉइस ड्राफ़्ट में';
  }

  @override
  String get dashTodaysSchedule => 'आज की समय-सारणी';

  @override
  String get dashOpenQueue => 'कतार खोलें';

  @override
  String get dashNoAppointmentsToday => 'आज कोई अपॉइंटमेंट नहीं';

  @override
  String get dashNoAppointmentsTodayMessage =>
      'इस शाखा की बुकिंग आते ही यहाँ दिखेंगी।';

  @override
  String dashShowingFirst(int count) {
    return 'पहले $count दिखाए जा रहे हैं। पूरे दिन के लिए अपॉइंटमेंट खोलें।';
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
  String get dashDoctorsToday => 'आज के डॉक्टर';

  @override
  String get dashNoDoctorsAssigned => 'इस शाखा में कोई डॉक्टर नियुक्त नहीं है।';

  @override
  String get dashComingUp => 'आगामी';

  @override
  String get dashNothingComingUp =>
      'अगले 7 दिनों में कोई छुट्टी, अवकाश या पूरी तरह बुक दिन नहीं है।';

  @override
  String get dashBookingsThisWeek => 'इस सप्ताह की बुकिंग';

  @override
  String dashWeekTotal(String range, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपॉइंटमेंट',
      one: '1 अपॉइंटमेंट',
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
      other: '$count अपॉइंटमेंट',
      one: '1 अपॉइंटमेंट',
    );
    return '$day: $_temp0';
  }

  @override
  String dashBarClosedSemantics(String day, String reason) {
    return '$day: $reason';
  }

  @override
  String dashBarFullyBooked(String text) {
    return '$text, पूरी तरह बुक';
  }

  @override
  String dashBarToday(String text) {
    return '$text, आज';
  }

  @override
  String get dashPlanAndClinic => 'प्लान और क्लिनिक';

  @override
  String get dashPlan => 'प्लान';

  @override
  String get dashClinicLogo => 'क्लिनिक का लोगो';

  @override
  String dashClinicIdLine(String id) {
    return 'क्लिनिक ID $id';
  }

  @override
  String get dashEditProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String dashUsageUnlimited(String used) {
    return '$used · असीमित';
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
    return '$label: $text, सीमा पूरी';
  }

  @override
  String get myApplicationsTitle => 'मेरे क्लिनिक आवेदन';

  @override
  String get myApplicationsEmptyTitle => 'अभी कोई आवेदन नहीं';

  @override
  String get myApplicationsEmptyMessage =>
      'शुरू करने के लिए अपना क्लिनिक पंजीकृत करें।';

  @override
  String get myApplicationsRegister => 'क्लिनिक पंजीकृत करें';

  @override
  String myApplicationsRowSubtitle(String date, String id) {
    return 'जमा किया $date · $id';
  }

  @override
  String myApplicationIdSubtitle(String id) {
    return 'आवेदन $id';
  }

  @override
  String get myApplicationWithdraw => 'वापस लें';

  @override
  String get myApplicationWithdrawTitle => 'आवेदन वापस लें?';

  @override
  String get myApplicationWithdrawMessage =>
      'बाद में आप नया आवेदन जमा कर सकते हैं।';

  @override
  String get myApplicationWithdrawn => 'आवेदन वापस लिया गया।';

  @override
  String get myApplicationApproved =>
      'आपका क्लिनिक स्वीकृत हो गया है। अगर अभी नहीं दिख रहा है, तो साइन आउट करके दोबारा साइन इन करें।';

  @override
  String myApplicationNotApproved(String reason) {
    return 'स्वीकृत नहीं: $reason';
  }

  @override
  String get myApplicationNoReason => 'कोई कारण नहीं बताया गया';

  @override
  String myApplicationNeedInfo(String message) {
    return 'हमें और जानकारी चाहिए: $message';
  }

  @override
  String myApplicationWithTeam(String brand) {
    return 'आपका आवेदन $brand टीम के पास है। निर्णय यहीं दिखेगा।';
  }

  @override
  String get myApplicationRespond => 'जवाब दें';

  @override
  String get myApplicationRespondTitle => 'अनुरोध का जवाब दें';

  @override
  String get myApplicationRespondMessage =>
      'आपका जवाब समीक्षक को भेजा जाएगा और आपका आवेदन फिर से जमा हो जाएगा।';

  @override
  String get myApplicationSendResponse => 'जवाब भेजें';

  @override
  String get myApplicationYourResponse => 'आपका जवाब';

  @override
  String get myApplicationResponseSent => 'जवाब भेजा गया।';

  @override
  String get fieldSubmitted => 'जमा किया गया';

  @override
  String get myApplicationProgress => 'प्रगति';

  @override
  String get inviteJoinClinic => 'क्लिनिक से जुड़ें';

  @override
  String get inviteLinkIncomplete =>
      'यह आमंत्रण लिंक अधूरा है। क्लिनिक से इसे दोबारा भेजने को कहें।';

  @override
  String inviteSignedInAs(String email) {
    return 'आप $email के रूप में साइन इन हैं। आमंत्रण केवल उसी ईमेल पते के लिए काम करता है जिस पर भेजा गया था।';
  }

  @override
  String get inviteYourAccount => 'आपका खाता';

  @override
  String get inviteAccept => 'आमंत्रण स्वीकार करें';

  @override
  String get inviteUseDifferentAccount => 'दूसरे खाते का उपयोग करें';

  @override
  String get clinicHomeTitle => 'आपका क्लिनिक';

  @override
  String get clinicHomeSubtitle =>
      'क्लिनिक प्रबंधन मॉड्यूल जारी होते ही यहाँ दिखेंगे।';

  @override
  String get clinicHomeReadOnly =>
      'आपकी सदस्यता का भुगतान बकाया है। नवीनीकरण होने तक आप मौजूदा जानकारी देख सकते हैं, लेकिन बदलाव नहीं कर सकते।';

  @override
  String get clinicHomeIncludedFeatures => 'शामिल सुविधाएँ';

  @override
  String clinicHomeSuspended(String brand) {
    return 'आपका क्लिनिक निलंबित है। $brand सहायता से संपर्क करें।';
  }

  @override
  String get clinicHomeClosed => 'आपका क्लिनिक खाता बंद है।';

  @override
  String get clinicHomeProvisioning =>
      'आपका क्लिनिक अभी सेट अप हो रहा है। कृपया थोड़ी देर बाद देखें।';

  @override
  String clinicHomeExpired(String brand) {
    return 'आपकी सदस्यता समाप्त हो गई है। नवीनीकरण के लिए $brand से संपर्क करें।';
  }

  @override
  String get clinicHomeCancelled => 'आपकी सदस्यता रद्द कर दी गई।';

  @override
  String clinicHomeSubSuspended(String brand) {
    return 'आपकी सदस्यता निलंबित है। $brand सहायता से संपर्क करें।';
  }

  @override
  String get clinicHomeNoSubscription =>
      'आपके क्लिनिक की अभी कोई सदस्यता नहीं है।';

  @override
  String clinicHomeRestricted(String brand) {
    return 'आपके क्लिनिक की पहुँच सीमित है। $brand सहायता से संपर्क करें।';
  }

  @override
  String get foundationDescription => 'क्लिनिक प्रबंधन वेब';

  @override
  String foundationEnvironment(String name) {
    return 'परिवेश: $name';
  }

  @override
  String get foundationPhase0 => 'चरण 0 आधार';

  @override
  String get foundationOpenDesignSystem => 'डिज़ाइन सिस्टम खोलें';

  @override
  String get actionRetry => 'फिर से प्रयास करें';

  @override
  String get authClinicAudience =>
      'अपना क्लिनिक प्रबंधित करने के लिए साइन इन करें';

  @override
  String authClinicRegistrationNote(String brand) {
    return 'खाता बनाने से किसी क्लिनिक तक पहुँच नहीं मिलती। पहुँच आपका क्लिनिक या $brand देता है।';
  }

  @override
  String get authClinicDeniedHint =>
      'आप साइन इन हैं, लेकिन आपके खाते को अभी किसी क्लिनिक की पहुँच नहीं दी गई है। अपने क्लिनिक एडमिन से आपको आमंत्रित करने के लिए कहें।';

  @override
  String get statusFull => 'पूर्ण पहुँच';

  @override
  String get statusReadOnly => 'केवल देखने के लिए';

  @override
  String get statusBlocked => 'अवरुद्ध';

  @override
  String get validationPhoneRequired => 'फ़ोन नंबर आवश्यक है।';

  @override
  String get validationPhoneNotMobile =>
      'मोबाइल नंबर दर्ज करें: लैंडलाइन पर संदेश नहीं भेजे जा सकते।';

  @override
  String validationPhoneInvalid(String example) {
    return 'मान्य फ़ोन नंबर दर्ज करें। किसी दूसरे देश के नंबर के लिए + और देश कोड से शुरू करें (जैसे $example)।';
  }

  @override
  String get validationEmailRequired => 'ईमेल आवश्यक है।';

  @override
  String get apptNewDateLabel => 'नई तारीख';

  @override
  String get pendingAccessTitle => 'आपके लिए क्लिनिक एक्सेस प्रतीक्षा में है';

  @override
  String get pendingAccessStaffHint =>
      'एक क्लिनिक ने यह ईमेल अपनी टीम में जोड़ा है। वहाँ काम शुरू करने के लिए स्वीकार करें, या पहचान न होने पर अस्वीकार करें।';

  @override
  String get pendingAccessPatientHint =>
      'एक क्लिनिक ने इस ईमेल से आपको मरीज़ के रूप में पंजीकृत किया है। उस क्लिनिक से अपनी विज़िट, पर्चे और रिपोर्ट देखने के लिए स्वीकार करें।';

  @override
  String get pendingAccessAccept => 'स्वीकार करें';

  @override
  String get pendingAccessDecline => 'अस्वीकार करें';

  @override
  String get pendingAccessDeclineTitle => 'इस क्लिनिक को अस्वीकार करें?';

  @override
  String pendingAccessDeclineMessage(String clinic) {
    return '$clinic को आपके खाते का एक्सेस नहीं मिलेगा। क्लिनिक आपको बाद में फिर से आमंत्रित कर सकता है।';
  }

  @override
  String pendingAccessAccepted(String clinic) {
    return 'अब आप $clinic से जुड़ गए हैं।';
  }

  @override
  String get pendingAccessDeclined => 'आमंत्रण अस्वीकार किया गया।';

  @override
  String get pendingAccessActionFailed =>
      'यह नहीं हो सका। कृपया फिर से प्रयास करें।';

  @override
  String get pendingAccessLoadFailed => 'हम क्लिनिक आमंत्रण नहीं देख सके।';

  @override
  String get pendingAccessUnnamedClinic => 'एक क्लिनिक';

  @override
  String get pendingAccessAsPatient => 'मरीज़ के रूप में';

  @override
  String pendingAccessAsRole(String role) {
    return '$role के रूप में';
  }

  @override
  String get firstTimeHere => 'पहली बार यहाँ?';

  @override
  String get setYourPassword => 'अपना पासवर्ड सेट करें';

  @override
  String get patientNoAccessTitle => 'आपका क्लिनिक आपको एक्सेस देता है';

  @override
  String get patientNoAccessMessage =>
      'मरीज़ों के EazyClinic खाते आपका क्लिनिक बनाता है। क्लिनिक से अपना ईमेल जोड़कर ऐप एक्सेस देने को कहें, फिर उनके भेजे ईमेल से अपना पासवर्ड सेट करें।';

  @override
  String inviteDeliveryEmailSent(String email) {
    return 'हमने $email को पासवर्ड सेट करने का लिंक ईमेल किया है। फिर वे इसी ईमेल से साइन इन करेंगे।';
  }

  @override
  String inviteDeliveryExistingLogin(String email) {
    return '$email का पहले से EazyClinic लॉगिन है, इसलिए कोई ईमेल नहीं भेजा गया। साइन इन करने पर उन्हें यह अनुरोध दिखेगा और उसे स्वीकार करना होगा।';
  }

  @override
  String inviteDeliveryNotSent(String email) {
    return 'कोई ईमेल नहीं भेजा गया। नीचे दिया लिंक कॉपी करके $email को भेजें।';
  }

  @override
  String inviteDeliveryFailed(String email) {
    return '$email को ईमेल नहीं भेजा जा सका। नीचे दिया लिंक कॉपी करके भेजें, या बाद में फिर से भेजें।';
  }

  @override
  String get inviteLinkHelp => 'सक्रियण लिंक (एक बार, केवल इस ईमेल के लिए):';

  @override
  String get giveAppAccess => 'ऐप एक्सेस दें';

  @override
  String get giveAppAccessHelp =>
      'इस ईमेल के लिए लॉगिन बनाता है और पासवर्ड सेट करने का लिंक ईमेल करता है।';

  @override
  String get patientGiveAppAccessHelp =>
      'मरीज़ को इस ईमेल से EazyClinic मरीज़ ऐप इस्तेमाल करने देता है। केवल वयस्कों के लिए।';

  @override
  String appAccessNotGiven(String reason) {
    return 'सहेजा गया, पर ऐप एक्सेस नहीं दिया गया: $reason';
  }

  @override
  String get appAccessSectionTitle => 'ऐप एक्सेस';

  @override
  String get appAccessNone => 'यह मरीज़ अभी ऐप इस्तेमाल नहीं करता।';

  @override
  String get appAccessPending =>
      'मरीज़ के पासवर्ड सेट करने या स्वीकार करने की प्रतीक्षा है।';

  @override
  String get appAccessLinked => 'मरीज़ ऐप से जुड़ा है।';

  @override
  String get appAccessExpired =>
      'सक्रियण लिंक की अवधि समाप्त हो गई। नया लिंक बनाने के लिए फिर से भेजें।';

  @override
  String get appAccessDeclined => 'मरीज़ ने जुड़ने से मना कर दिया।';

  @override
  String get appAccessRevoked => 'उपयोग से पहले ऐप एक्सेस वापस लिया गया।';

  @override
  String get appAccessResend => 'फिर से भेजें';

  @override
  String get appAccessRevoke => 'वापस लें';

  @override
  String get appAccessRevokeTitle => 'ऐप एक्सेस वापस लें?';

  @override
  String get appAccessRevokeMessage =>
      'सक्रियण लिंक काम करना बंद कर देगा। मरीज़ का रिकॉर्ड नहीं बदलेगा।';

  @override
  String get appAccessRevokedToast => 'ऐप एक्सेस वापस लिया गया।';

  @override
  String get appAccessNeedsEmail => 'ऐप एक्सेस देने के लिए ईमेल पता जोड़ें।';

  @override
  String get activateTitle => 'अपना EazyClinic लॉगिन सेट करें';

  @override
  String activateFor(String email, String clinic) {
    return '$email · $clinic';
  }

  @override
  String get activateChoosePassword => 'इस लॉगिन के लिए पासवर्ड चुनें।';

  @override
  String get activateSubmit => 'पासवर्ड सेट करें';

  @override
  String get activateDoneTitle => 'पासवर्ड सेट हो गया';

  @override
  String activateDone(String email) {
    return '$email से साइन इन करें। पहली बार हम आपसे अपना ईमेल पता पुष्टि करने को कहेंगे।';
  }

  @override
  String activateSignInExisting(String email) {
    return 'इस लॉगिन का पासवर्ड पहले से है। आगे बढ़ने के लिए $email से साइन इन करें।';
  }

  @override
  String get activateInvalid =>
      'यह लिंक अमान्य है या इसकी अवधि समाप्त हो गई है। अपने क्लिनिक से नया लिंक माँगें।';

  @override
  String get activateWherePatient =>
      'EazyClinic मरीज़ ऐप खोलें और साइन इन करें।';

  @override
  String get activateWhereDoctor =>
      'EazyClinic डॉक्टर ऐप या वेब पर डॉक्टर वर्कस्पेस से साइन इन करें।';

  @override
  String get activateGoToSignIn => 'साइन इन पर जाएँ';

  @override
  String get navClinicPlan => 'प्लान';

  @override
  String get navPlanRequests => 'प्लान अनुरोध';

  @override
  String get planDirectionUpgrade => 'अपग्रेड';

  @override
  String get planDirectionDowngrade => 'डाउनग्रेड';

  @override
  String get planDirectionChange => 'बदलाव';

  @override
  String get clinicPlanTitle => 'प्लान';

  @override
  String get clinicPlanSubtitle =>
      'आपके प्लान में क्या शामिल है, आप कितना उपयोग कर रहे हैं, और किन प्लान पर जा सकते हैं।';

  @override
  String get clinicPlanRestricted =>
      'अभी आपके क्लिनिक की पहुँच सीमित है। आप यहाँ फिर भी दूसरा प्लान माँग सकते हैं।';

  @override
  String clinicPlanPending(String plan, String date) {
    return '$plan पर जाने का आपका अनुरोध $date को भेजा गया। EazyClinic टीम इसकी समीक्षा करेगी।';
  }

  @override
  String get clinicPlanWithdraw => 'अनुरोध वापस लें';

  @override
  String clinicPlanWithdrawConfirm(String plan) {
    return '$plan पर जाने का अनुरोध वापस लें?';
  }

  @override
  String get clinicPlanWithdrawn => 'अनुरोध वापस लिया गया';

  @override
  String get clinicPlanCurrent => 'मौजूदा प्लान';

  @override
  String get clinicPlanNone =>
      'अभी आपके क्लिनिक का कोई प्लान नहीं है। नीचे एक चुनें, EazyClinic टीम उसे सेट कर देगी।';

  @override
  String get clinicPlanNoPlanName => 'कोई प्लान नहीं';

  @override
  String get clinicPlanUsage => 'उपयोग';

  @override
  String get clinicPlanOthers => 'अन्य प्लान';

  @override
  String get clinicPlanNoOthers => 'अभी कोई अन्य प्लान उपलब्ध नहीं है।';

  @override
  String get clinicPlanRequestUpgrade => 'अपग्रेड का अनुरोध करें';

  @override
  String get clinicPlanRequestDowngrade => 'डाउनग्रेड का अनुरोध करें';

  @override
  String get clinicPlanRequestChange => 'यह प्लान माँगें';

  @override
  String clinicPlanExceeds(String limits) {
    return 'आप पहले से इस प्लान की सीमा से अधिक उपयोग कर रहे हैं: $limits।';
  }

  @override
  String clinicPlanLoses(String features) {
    return 'इस प्लान में शामिल नहीं: $features।';
  }

  @override
  String clinicPlanDialogTitle(String direction) {
    String _temp0 = intl.Intl.selectLogic(direction, {
      'upgrade': 'अपग्रेड का अनुरोध',
      'downgrade': 'डाउनग्रेड का अनुरोध',
      'other': 'प्लान बदलने का अनुरोध',
    });
    return '$_temp0';
  }

  @override
  String clinicPlanDialogBody(String from, String to) {
    return 'हम EazyClinic टीम से आपके क्लिनिक को $from से $to पर ले जाने के लिए कहेंगे। उनकी मंज़ूरी तक कुछ नहीं बदलेगा।';
  }

  @override
  String get clinicPlanPaymentNote =>
      'प्लान बदलने से सदस्यता का नवीनीकरण या भुगतान नहीं होता। किसी भी भुगतान के लिए EazyClinic टीम आपसे संपर्क करेगी।';

  @override
  String get clinicPlanNoteLabel => 'EazyClinic टीम के लिए संदेश (वैकल्पिक)';

  @override
  String get clinicPlanSend => 'अनुरोध भेजें';

  @override
  String get clinicPlanSent => 'अनुरोध EazyClinic टीम को भेजा गया';

  @override
  String get clinicPlanHistory => 'अनुरोध';

  @override
  String get clinicPlanHistoryEmpty => 'अभी तक प्लान बदलने का कोई अनुरोध नहीं।';

  @override
  String clinicPlanFromTo(String from, String to) {
    return '$from → $to';
  }

  @override
  String clinicPlanDecisionNote(String note) {
    return 'EazyClinic टीम का नोट: $note';
  }

  @override
  String get clinicPlanViewPlans => 'प्लान देखें';

  @override
  String get planRequestsTitle => 'प्लान बदलने के अनुरोध';

  @override
  String get planRequestsSubtitle =>
      'दूसरे प्लान पर जाने का अनुरोध करने वाले क्लिनिक। मंज़ूरी देते ही प्लान बदल जाता है; भुगतान अलग से होता है।';

  @override
  String get planRequestsNounMany => 'अनुरोध';

  @override
  String get planRequestsNounOne => 'अनुरोध';

  @override
  String get planRequestsEmptyTitle => 'प्लान बदलने का कोई अनुरोध नहीं';

  @override
  String get planRequestsEmptyMessage =>
      'क्लिनिक अपने प्लान पेज से जो अनुरोध भेजते हैं, वे यहाँ दिखते हैं।';

  @override
  String planRequestRowSemantic(String clinic, String status) {
    return '$clinic से प्लान बदलने का अनुरोध, $status';
  }

  @override
  String get planRequestChange => 'बदलाव';

  @override
  String get planRequestRequestedBy => 'अनुरोधकर्ता';

  @override
  String get planRequestSent => 'भेजा गया';

  @override
  String planRequestDetailTitle(String clinic) {
    return '$clinic: प्लान बदलाव';
  }

  @override
  String get planRequestApprove => 'मंज़ूर करें';

  @override
  String get planRequestReject => 'अस्वीकार करें';

  @override
  String get planRequestApproveTitle => 'प्लान बदलाव मंज़ूर करें';

  @override
  String planRequestApproveBody(String clinic, String plan) {
    return '$clinic अभी $plan पर चला जाएगा। कीमत, सीमाएँ और सुविधाएँ प्लान से आती हैं; सदस्यता की स्थिति और तारीखें वही रहती हैं।';
  }

  @override
  String get planRequestNoteForClinic => 'क्लिनिक के लिए नोट (वैकल्पिक)';

  @override
  String get planRequestApproved => 'प्लान बदल गया';

  @override
  String get planRequestRejectTitle => 'प्लान बदलाव अस्वीकार करें';

  @override
  String get planRequestRejectMessage =>
      'क्लिनिक यह कारण अपने प्लान पेज पर देखेगा।';

  @override
  String get planRequestRejected => 'अनुरोध अस्वीकार किया गया';

  @override
  String get planRequestPlanMoved =>
      'यह अनुरोध भेजे जाने के बाद क्लिनिक का प्लान बदल चुका है।';

  @override
  String planRequestExceedsWarn(String limits) {
    return 'क्लिनिक माँगे गए प्लान की सीमा से अधिक उपयोग कर रहा है ($limits)। मंज़ूरी से कुछ हटेगा नहीं, पर सीमा में आने तक उस तरह के नए रिकॉर्ड नहीं बनेंगे।';
  }

  @override
  String planRequestLosesWarn(String features) {
    return 'क्लिनिक के लिए ये सुविधाएँ बंद हो जाएँगी: $features।';
  }

  @override
  String get planRequestDetails => 'अनुरोध';

  @override
  String get planRequestCurrentNow => 'अभी का प्लान';

  @override
  String get planRequestRequested => 'माँगा गया प्लान';

  @override
  String get planRequestSubscription => 'सदस्यता';

  @override
  String get planRequestClinicNote => 'क्लिनिक का संदेश';

  @override
  String get planRequestUsageNow => 'माँगे गए प्लान के मुकाबले अभी का उपयोग';

  @override
  String planRequestUsageOf(String used, String limit) {
    return '$limit में से $used';
  }

  @override
  String get planRequestDecision => 'निर्णय';

  @override
  String get platformStatPlanRequests => 'लंबित प्लान अनुरोध';

  @override
  String platformPlanRequestsWaiting(String count) {
    return 'निर्णय की प्रतीक्षा में: $count';
  }

  @override
  String get backAgainToExit => 'बाहर निकलने के लिए फिर से वापस दबाएँ';

  @override
  String get platformNavSectionClinics => 'क्लिनिक';

  @override
  String get platformNavSectionPlans => 'प्लान और बिलिंग';

  @override
  String get platformNavSectionPlatform => 'प्लेटफ़ॉर्म';
}
