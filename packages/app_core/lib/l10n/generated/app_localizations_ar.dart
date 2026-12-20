// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'إيزي كلينك';

  @override
  String get retry => 'حاول مرة أخرى';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get save => 'حفظ';

  @override
  String get back => 'رجوع';

  @override
  String get language => 'اللغة';

  @override
  String get country => 'الدولة';

  @override
  String get selectCountry => 'اختر دولتك';

  @override
  String get welcome => 'مرحبًا';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get languageSystem => 'لغة الجهاز';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get searchHint => 'بحث';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get errorStateTitle => 'حدث خطأ ما';

  @override
  String get errorStateMessage => 'يرجى التحقق من اتصالك والمحاولة مرة أخرى.';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get createYourAccount => 'أنشئ حسابك';

  @override
  String get newToApp => 'جديد في إيزي كلينك؟';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get resetYourPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get backToSignIn => 'العودة إلى تسجيل الدخول';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get acceptTerms => 'أوافق على شروط الخدمة وأقرّ بسياسة الخصوصية.';

  @override
  String get mustAcceptTerms => 'يجب قبول الشروط للمتابعة.';

  @override
  String get checkingSession => 'جارٍ التحقق من جلستك…';

  @override
  String get offlineTitle => 'يبدو أنك غير متصل بالإنترنت';

  @override
  String get cannotSignInTitle => 'تعذّر تسجيل دخولك';

  @override
  String get offlineMessage => 'تحقق من اتصالك بالإنترنت ثم حاول مرة أخرى.';

  @override
  String get sessionVerifyFailed =>
      'تعذّر التحقق من جلستك. يرجى المحاولة مرة أخرى.';

  @override
  String get accountSuspendedTitle => 'الحساب موقوف';

  @override
  String get accountSuspendedMessage =>
      'تم إيقاف هذا الحساب. يرجى التواصل مع دعم إيزي كلينك أو مسؤول عيادتك.';

  @override
  String get accountDisabledTitle => 'الحساب معطّل';

  @override
  String get accountDisabledMessage =>
      'تم تعطيل هذا الحساب. يرجى التواصل مع دعم إيزي كلينك.';

  @override
  String get accessUnavailableTitle => 'الوصول غير متاح';

  @override
  String get verifyEmailTitle => 'تحقّق من بريدك الإلكتروني';

  @override
  String get verificationSentGeneric => 'أرسلنا إليك رابط التحقق.';

  @override
  String verificationSentTo(String email) {
    return 'أرسلنا رابط التحقق إلى $email.';
  }

  @override
  String get verifyEmailInstructions =>
      'افتح الرابط في ذلك البريد ثم عد وتابع. ستحصل على الوصول بعد التحقق من بريدك الإلكتروني.';

  @override
  String get resendVerification => 'إعادة إرسال بريد التحقق';

  @override
  String get verificationResent => 'تم إرسال بريد التحقق.';

  @override
  String get emailNotVerifiedYet =>
      'لم يتم التحقق من بريدك الإلكتروني بعد. يرجى فتح الرابط الذي أرسلناه، ثم المحاولة مرة أخرى.';

  @override
  String verificationEmailSentTo(String email) {
    return 'تم إرسال بريد التحقق إلى $email.';
  }

  @override
  String resendVerificationIn(int seconds) {
    return 'إعادة الإرسال خلال $seconds ثانية';
  }

  @override
  String get checkYourEmailTitle => 'تحقّق من بريدك الإلكتروني';

  @override
  String get resetLinkInfo =>
      'إذا كان هناك حساب لهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة تعيين كلمة المرور. تحقق من بريدك الوارد ومجلد الرسائل غير المرغوبة. تنتهي صلاحية الرابط بعد وقت قصير.';

  @override
  String get verifiedMyEmail => 'لقد تحققت من بريدي الإلكتروني';

  @override
  String get useDifferentEmail => 'استخدم بريدًا إلكترونيًا آخر';

  @override
  String validationRequired(String field) {
    return '$field مطلوب.';
  }

  @override
  String get validationEmail => 'أدخل عنوان بريد إلكتروني صالحًا.';

  @override
  String get validationPhone => 'أدخل رقم هاتف صالحًا.';

  @override
  String get validationPasswordLength => 'يجب ألا تقل كلمة المرور عن 8 أحرف.';

  @override
  String get validationPasswordMix =>
      'يجب أن تحتوي كلمة المرور على أحرف وأرقام.';

  @override
  String validationTooShort(String field, int min) {
    return 'يجب ألا يقل $field عن $min أحرف.';
  }

  @override
  String validationTooLong(String field, int max) {
    return 'يجب ألا يزيد $field عن $max حرفًا.';
  }

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة.';

  @override
  String get confirmPasswordPrompt => 'يرجى تأكيد كلمة المرور.';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get errorGeneric => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get errorNetwork =>
      'تعذّر الوصول إلى الخادم. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get authInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى.';

  @override
  String get authAccountDisabled =>
      'تم تعطيل هذا الحساب. يرجى التواصل مع الدعم.';

  @override
  String get authEmailInUse =>
      'قد يكون هناك حساب بهذا البريد الإلكتروني بالفعل. جرّب تسجيل الدخول أو إعادة تعيين كلمة المرور.';

  @override
  String get authWeakPassword =>
      'يرجى اختيار كلمة مرور أقوى (8 أحرف أو أكثر مع أحرف وأرقام).';

  @override
  String get authInvalidEmail => 'يرجى إدخال عنوان بريد إلكتروني صالح.';

  @override
  String get authTooManyRequests =>
      'محاولات كثيرة جدًا. يرجى الانتظار بضع دقائق ثم المحاولة مرة أخرى.';

  @override
  String get authRequiresRecentLogin =>
      'حفاظًا على أمانك، يرجى تسجيل الدخول مرة أخرى للمتابعة.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navAppointments => 'المواعيد';

  @override
  String get navPatients => 'المرضى';

  @override
  String get navBilling => 'الفواتير';

  @override
  String get navReports => 'التقارير';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navDashboard => 'لوحة التحكم';

  @override
  String get navToday => 'اليوم';

  @override
  String get navQueue => 'الطابور';

  @override
  String get navFollowups => 'المتابعات';

  @override
  String get navNotifications => 'الإشعارات';

  @override
  String get navAccount => 'الحساب';

  @override
  String get navRecords => 'السجلات';

  @override
  String get navClinics => 'العيادات';

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navBranches => 'الفروع';

  @override
  String get navLaboratory => 'المختبر';

  @override
  String get bookAppointment => 'حجز موعد';

  @override
  String get myAppointments => 'مواعيدي';

  @override
  String get prescriptions => 'الوصفات الطبية';

  @override
  String get labReports => 'تقارير المختبر';

  @override
  String get upcomingAppointment => 'الموعد القادم';

  @override
  String get noAppointments => 'لا توجد مواعيد بعد';

  @override
  String get statusBooked => 'محجوز';

  @override
  String get statusConfirmed => 'مؤكد';

  @override
  String get statusCheckedIn => 'تم تسجيل الوصول';

  @override
  String get statusInConsultation => 'في الاستشارة';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get statusNoShow => 'لم يحضر';

  @override
  String get statusDraft => 'مسودة';

  @override
  String get statusFinalized => 'نهائي';

  @override
  String get statusPaid => 'مدفوع';

  @override
  String get statusPartiallyPaid => 'مدفوع جزئيًا';

  @override
  String get statusOutstanding => 'مستحق';

  @override
  String get statusRefunded => 'تم الاسترداد';

  @override
  String appointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موعد',
      many: '$count موعدًا',
      few: '$count مواعيد',
      two: 'موعدان',
      one: 'موعد واحد',
      zero: 'لا توجد مواعيد',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      many: 'قبل $count دقيقة',
      few: 'قبل $count دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusRescheduled => 'أُعيدت جدولته';

  @override
  String get statusInProgress => 'قيد التنفيذ';

  @override
  String get statusWaiting => 'في الانتظار';

  @override
  String get statusCalled => 'تم النداء';

  @override
  String get statusSkipped => 'تم التخطي';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusInactive => 'غير نشط';

  @override
  String get statusSuspended => 'موقوف';

  @override
  String get statusDeactivated => 'أُلغي تفعيله';

  @override
  String get statusInvited => 'تمت دعوته';

  @override
  String get statusAccepted => 'مقبول';

  @override
  String get statusRevoked => 'مُلغى';

  @override
  String get statusExpired => 'منتهي الصلاحية';

  @override
  String get statusVerified => 'موثّق';

  @override
  String get statusUnverified => 'غير موثّق';

  @override
  String get statusVerificationPending => 'بانتظار التحقق';

  @override
  String get statusUnderReview => 'قيد المراجعة';

  @override
  String get statusApproved => 'معتمد';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusSubmitted => 'مُقدَّم';

  @override
  String get statusAdditionalInformationRequired => 'مطلوب معلومات إضافية';

  @override
  String get statusWithdrawn => 'مسحوب';

  @override
  String get statusProvisioning => 'قيد الإعداد';

  @override
  String get statusTrial => 'فترة تجريبية';

  @override
  String get statusPastDue => 'متأخر السداد';

  @override
  String get statusClosed => 'مغلق';

  @override
  String get statusArchived => 'مؤرشف';

  @override
  String get statusMerged => 'مدمج';

  @override
  String get statusPublished => 'منشور';

  @override
  String get statusFailed => 'فشل';

  @override
  String get statusPermanentlyFailed => 'فشل نهائيًا';

  @override
  String get statusProcessing => 'قيد المعالجة';

  @override
  String get statusQueued => 'في قائمة الانتظار';

  @override
  String get statusSent => 'مُرسَل';

  @override
  String get statusDelivered => 'تم التسليم';

  @override
  String get statusRetryScheduled => 'إعادة المحاولة مجدولة';

  @override
  String get statusConfigurationRequired => 'يتطلب إعدادًا';

  @override
  String get statusIntent => 'بدأت';

  @override
  String get statusAuthorized => 'مُصرَّح به';

  @override
  String get statusCaptured => 'تم التحصيل';

  @override
  String get statusPartiallyRefunded => 'مسترد جزئيًا';

  @override
  String get statusDisputed => 'متنازع عليه';

  @override
  String get statusOverdue => 'متأخر';

  @override
  String get statusRequested => 'مطلوب';

  @override
  String get statusSamplePending => 'بانتظار العينة';

  @override
  String get statusSampleCollected => 'تم أخذ العينة';

  @override
  String get statusRecollectionRequired => 'يلزم إعادة أخذ العينة';

  @override
  String get statusResultEntered => 'تم إدخال النتيجة';

  @override
  String get statusOpen => 'مفتوح';

  @override
  String get statusResolved => 'تم الحل';

  @override
  String get statusNotAssessed => 'لم يُقيَّم';

  @override
  String get statusPendingEvidence => 'بانتظار الأدلة';

  @override
  String get statusNotApplicable => 'غير منطبق';

  @override
  String get statusMonthly => 'شهري';

  @override
  String get statusYearly => 'سنوي';

  @override
  String get statusReady => 'جاهز';

  @override
  String get statusScheduled => 'مجدول';

  @override
  String get statusAmended => 'معدَّل';

  @override
  String get statusSuperseded => 'مُستبدَل';

  @override
  String get statusDisabled => 'معطّل';

  @override
  String get statusRemoved => 'تمت الإزالة';

  @override
  String get statusVoided => 'مُبطَل';

  @override
  String get statusLinked => 'مرتبط';

  @override
  String get statusUnlinked => 'غير مرتبط';

  @override
  String get statusGranted => 'ممنوح';

  @override
  String get statusCollected => 'تم الجمع';

  @override
  String get statusReceived => 'تم الاستلام';

  @override
  String get statusIssued => 'صادر';

  @override
  String get roleSuperAdmin => 'مشرف عام';

  @override
  String get rolePlatformSupportAdmin => 'مشرف الدعم';

  @override
  String get roleClinicOwner => 'مالك العيادة';

  @override
  String get roleClinicAdmin => 'مدير العيادة';

  @override
  String get roleDoctor => 'طبيب';

  @override
  String get roleReceptionist => 'موظف استقبال';

  @override
  String get roleNurse => 'ممرض';

  @override
  String get roleAccountant => 'محاسب';

  @override
  String get roleLabTechnician => 'فني مختبر';

  @override
  String get rolePharmacist => 'صيدلي';

  @override
  String get sexMale => 'ذكر';

  @override
  String get sexFemale => 'أنثى';

  @override
  String get sexOther => 'آخر';

  @override
  String get sexUnknown => 'غير محدد';

  @override
  String ageSex(int age, String sex) {
    return '$age سنة · $sex';
  }

  @override
  String ageYears(int age) {
    return '$age سنة';
  }

  @override
  String get navLabOrders => 'طلبات المختبر';

  @override
  String get navLabTests => 'تحاليل المختبر';

  @override
  String get navExternalLabs => 'مختبرات خارجية';

  @override
  String get navInvoices => 'الفواتير';

  @override
  String get navPayments => 'المدفوعات';

  @override
  String get navRefunds => 'المستردات';

  @override
  String get navExpenses => 'المصروفات';

  @override
  String get navFinance => 'المالية';

  @override
  String get navFinanceReports => 'التقارير المالية';

  @override
  String get navDoctors => 'الأطباء';

  @override
  String get navStaff => 'الموظفون';

  @override
  String get navInvitations => 'الدعوات';

  @override
  String get navAvailability => 'أوقات التوفر';

  @override
  String get navAppointmentTypes => 'أنواع المواعيد';

  @override
  String get navServicesCharges => 'الخدمات والرسوم';

  @override
  String get navClinicSettings => 'إعدادات العيادة';

  @override
  String get navRolesAccess => 'الأدوار والصلاحيات';

  @override
  String get navCompliance => 'الامتثال';

  @override
  String get navNotificationAdmin => 'إدارة الإشعارات';

  @override
  String get navSectionFrontDesk => 'الاستقبال';

  @override
  String get navSectionLaboratory => 'المختبر';

  @override
  String get navSectionBillingFinance => 'الفوترة والمالية';

  @override
  String get navSectionInsights => 'التحليلات';

  @override
  String get navSectionPracticeSetup => 'إعداد العيادة';

  @override
  String get navSectionAdministration => 'الإدارة';

  @override
  String get crumbNew => 'جديد';

  @override
  String get crumbEdit => 'تعديل';

  @override
  String get crumbImport => 'استيراد';

  @override
  String get crumbDetails => 'التفاصيل';

  @override
  String get crumbDoctorQueue => 'طابور الطبيب';

  @override
  String get breadcrumbLabel => 'مسار التنقل';

  @override
  String get actionEdit => 'تعديل';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionCreate => 'إنشاء';

  @override
  String get actionAdd => 'إضافة';

  @override
  String get actionRemove => 'إزالة';

  @override
  String get actionSearch => 'بحث';

  @override
  String get actionNext => 'التالي';

  @override
  String get actionPrevious => 'السابق';

  @override
  String get actionToday => 'اليوم';

  @override
  String get actionRefresh => 'تحديث';

  @override
  String get actionClearFilters => 'مسح عوامل التصفية';

  @override
  String get actionShowAll => 'عرض الكل';

  @override
  String get actionView => 'عرض';

  @override
  String get actionOpen => 'فتح';

  @override
  String get actionDownload => 'تنزيل';

  @override
  String get actionUpload => 'رفع';

  @override
  String get actionExport => 'تصدير';

  @override
  String get actionImportCsv => 'استيراد CSV';

  @override
  String get actionSubmit => 'إرسال';

  @override
  String get actionApply => 'تطبيق';

  @override
  String get actionDone => 'تم';

  @override
  String get actionYes => 'نعم';

  @override
  String get actionNo => 'لا';

  @override
  String get actionActivate => 'تفعيل';

  @override
  String get actionDeactivate => 'إلغاء التفعيل';

  @override
  String get actionSaveChanges => 'حفظ التغييرات';

  @override
  String get filterAllStatuses => 'كل الحالات';

  @override
  String get filterAllBranches => 'كل الفروع';

  @override
  String get filterAllDoctors => 'كل الأطباء';

  @override
  String get fieldStatus => 'الحالة';

  @override
  String get fieldBranch => 'الفرع';

  @override
  String get fieldDoctor => 'الطبيب';

  @override
  String get fieldPatient => 'المريض';

  @override
  String get fieldDate => 'التاريخ';

  @override
  String get fieldTime => 'الوقت';

  @override
  String get fieldType => 'النوع';

  @override
  String get fieldName => 'الاسم';

  @override
  String get fieldPhone => 'الهاتف';

  @override
  String get fieldNotes => 'ملاحظات';

  @override
  String get fieldReason => 'السبب';

  @override
  String get fieldAmount => 'المبلغ';

  @override
  String get fieldDescription => 'الوصف';

  @override
  String fieldOptional(String label) {
    return '$label (اختياري)';
  }

  @override
  String validationRequiredField(String label) {
    return '$label مطلوب.';
  }

  @override
  String get emptyNothingHere => 'لا يوجد شيء هنا بعد';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      many: '$count رسالة غير مقروءة',
      few: '$count رسائل غير مقروءة',
      two: 'رسالتان غير مقروءتين',
      one: 'رسالة واحدة غير مقروءة',
      zero: 'لا توجد رسائل غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get rowsPerPage => 'صفوف لكل صفحة';

  @override
  String pageOf(int page, int pages) {
    return 'الصفحة $page من $pages';
  }

  @override
  String footerCopyright(String year, String company) {
    return '© $year $company. جميع الحقوق محفوظة.';
  }

  @override
  String footerTagline(String brand) {
    return '$brand · أنتم تعتنون، ونحن ندير.';
  }

  @override
  String get noValue => '—';

  @override
  String get shellLoadingClinic => 'جارٍ تحميل عيادتك…';

  @override
  String get shellNoAccessTitle => 'لا توجد صلاحية';

  @override
  String get shellNoAccessMessage => 'لا توجد أقسام متاحة لدورك بعد.';

  @override
  String get shellReadOnlyBanner =>
      'دفعة اشتراكك متأخرة. يمكنك عرض المعلومات، لكن لا يمكنك إجراء تغييرات حتى يتم التجديد.';

  @override
  String get shellWritesDisabledBanner =>
      'التغييرات معطّلة حاليًا لهذه العيادة.';

  @override
  String get shellClinicWorkspace => 'مساحة عمل العيادة';

  @override
  String get shellAccount => 'الحساب';

  @override
  String get shellClinicProfile => 'ملف العيادة';

  @override
  String get navApplications => 'الطلبات';

  @override
  String get navTenants => 'المستأجرون';

  @override
  String get navPlans => 'الخطط';

  @override
  String get navSubscriptions => 'الاشتراكات';

  @override
  String get navCountries => 'الدول';

  @override
  String get navAdministrators => 'المشرفون';

  @override
  String get navAuditLog => 'سجل التدقيق';

  @override
  String get platformAdminTitle => 'إدارة المنصة';

  @override
  String get platformNoRole => 'لا يوجد دور';

  @override
  String get platformNoAccessMessage => 'لا توجد أقسام متاحة لدورك في المنصة.';

  @override
  String get platformSupportAdminLong => 'مشرف دعم المنصة';

  @override
  String get platformOverviewTitle => 'نظرة عامة على المنصة';

  @override
  String platformOverviewSubtitle(String time) {
    return 'الأرقام مأخوذة من البيانات الحية. آخر تحديث: $time.';
  }

  @override
  String get platformStatsClinics => 'العيادات';

  @override
  String get platformStatRegisteredClinics => 'العيادات المسجلة';

  @override
  String get platformStatActiveClinics => 'العيادات النشطة';

  @override
  String get platformStatsApplications => 'الطلبات';

  @override
  String get platformStatPendingReview => 'بانتظار المراجعة';

  @override
  String get platformStatInfoRequested => 'طُلبت معلومات';

  @override
  String get platformStatsSubscriptions => 'الاشتراكات';

  @override
  String get platformStatTrials => 'الفترات التجريبية';

  @override
  String get platformPlanDistribution => 'توزيع خطط الاشتراك';

  @override
  String get platformNoPlansYet => 'لا توجد خطط بعد.';

  @override
  String platformSubscriptionsCount(String count) {
    return '$count اشتراك';
  }

  @override
  String get platformMrrTitle => 'الإيراد الشهري المتكرر';

  @override
  String get platformMrrUnavailable =>
      'غير متاح بعد: الفوترة الإلكترونية غير مفعّلة، لذا لا توجد بيانات إيرادات موثوقة.';

  @override
  String get platformRecentApplications => 'أحدث طلبات العيادات';

  @override
  String get platformViewAll => 'عرض الكل';

  @override
  String get platformNoApplicationsYet => 'لا توجد طلبات بعد.';

  @override
  String get platformRecentlyApproved => 'العيادات المعتمدة حديثًا';

  @override
  String get platformNoApprovedYet => 'لا توجد عيادات معتمدة بعد.';

  @override
  String get platformRecentActivity => 'أحدث نشاط على المنصة';

  @override
  String get platformNoActivityYet => 'لا يوجد نشاط بعد.';

  @override
  String get platformActorSystem => 'النظام';

  @override
  String get adminsTitle => 'مشرفو المنصة';

  @override
  String adminsSubtitle(String brand) {
    return 'الأشخاص الذين يمكنهم تشغيل منصة $brand. يمكن لمشرفي الدعم الاطلاع فقط، ويمكن للمشرفين العامين إجراء التغييرات.';
  }

  @override
  String get adminsAdd => 'إضافة مشرف';

  @override
  String get adminsAddTitle => 'إضافة مشرف للمنصة';

  @override
  String get adminsGrantRole => 'منح الدور';

  @override
  String get adminsAddNote =>
      'يجب أن يكون الشخص قد سجّل بالفعل وتحقّق من بريده الإلكتروني.';

  @override
  String get fieldEmailAddress => 'عنوان البريد الإلكتروني';

  @override
  String get fieldRole => 'الدور';

  @override
  String get adminsRoleGranted => 'تم منح الدور';

  @override
  String adminsRemoveTitle(String name) {
    return 'إزالة $name من المشرفين';
  }

  @override
  String get adminsRemoveRole => 'إزالة الدور';

  @override
  String get adminsRemoveNote =>
      'يحتفظون بحسابهم لكنهم يفقدون كل صلاحيات المنصة فورًا.';

  @override
  String get adminsRoleRemoved => 'تمت إزالة الدور';

  @override
  String get applicationsTitle => 'طلبات العيادات';

  @override
  String applicationsSubtitle(String brand) {
    return 'راجِع العيادات التي ترغب في الانضمام إلى $brand.';
  }

  @override
  String get applicationsSearchHint => 'ابحث باسم العيادة أو رقم الطلب';

  @override
  String get applicationsEmptyTitle => 'لم يتم العثور على طلبات';

  @override
  String get applicationsEmptyMessage =>
      'تظهر الطلبات هنا عندما تُرسل عيادة طلب تسجيلها.';

  @override
  String applicationHeaderSubtitle(String id, String date) {
    return 'الطلب $id · قُدّم في $date';
  }

  @override
  String get applicationStartReview => 'بدء المراجعة';

  @override
  String get applicationReviewStarted => 'بدأت المراجعة.';

  @override
  String get applicationRequestInfo => 'طلب معلومات';

  @override
  String get applicationRequestInfoTitle => 'طلب معلومات إضافية';

  @override
  String get applicationRequestInfoMessage =>
      'سيرى مقدّم الطلب هذه الرسالة ويمكنه الرد.';

  @override
  String get applicationSendRequest => 'إرسال الطلب';

  @override
  String get fieldMessage => 'الرسالة';

  @override
  String get applicationInfoRequested => 'تم طلب المعلومات.';

  @override
  String get applicationReject => 'رفض';

  @override
  String get applicationRejectTitle => 'رفض الطلب';

  @override
  String get applicationRejectMessage =>
      'سيرى مقدّم الطلب السبب. لا يمكن التراجع عن ذلك.';

  @override
  String get applicationRejected => 'تم رفض الطلب.';

  @override
  String get applicationApproveEllipsis => 'اعتماد…';

  @override
  String applicationInfoRequestedBanner(String message) {
    return 'المعلومات المطلوبة: $message';
  }

  @override
  String applicationDecisionNote(String note) {
    return 'ملاحظة القرار: $note';
  }

  @override
  String get applicationTenantSection => 'المستأجر';

  @override
  String applicationOpenTenant(String id) {
    return 'فتح المستأجر $id';
  }

  @override
  String get applicationClinicSection => 'العيادة';

  @override
  String get fieldRegistrationNumber => 'رقم التسجيل';

  @override
  String get fieldEmail => 'البريد الإلكتروني';

  @override
  String get fieldWebsite => 'الموقع الإلكتروني';

  @override
  String get fieldAddress => 'العنوان';

  @override
  String get fieldAddressLine1 => 'السطر 1';

  @override
  String get fieldAddressLine2 => 'السطر 2';

  @override
  String get fieldCity => 'المدينة';

  @override
  String get fieldState => 'الولاية / المنطقة';

  @override
  String get fieldCountry => 'الدولة';

  @override
  String get fieldPostalCode => 'الرمز البريدي';

  @override
  String get applicationApplicantSection => 'مقدّم الطلب / المالك';

  @override
  String get fieldFullName => 'الاسم الكامل';

  @override
  String get fieldDesignation => 'المسمى الوظيفي';

  @override
  String get applicationSignedInApplicant => 'مقدّم الطلب المسجّل الدخول';

  @override
  String get applicationExpectedUsage => 'الاستخدام المتوقع';

  @override
  String get applicationPatientsPerMonth => 'المرضى شهريًا';

  @override
  String get applicationPreferredPlan => 'الخطة المفضلة';

  @override
  String get applicationStatusHistory => 'سجل الحالة';

  @override
  String get applicationInternalNotes =>
      'ملاحظات داخلية (لا يراها مقدّم الطلب)';

  @override
  String get applicationAddNoteTitle => 'إضافة ملاحظة داخلية';

  @override
  String get applicationAddNoteMessage => 'لا يراها إلا فريق المنصة.';

  @override
  String get applicationAddNote => 'إضافة ملاحظة';

  @override
  String get fieldNote => 'ملاحظة';

  @override
  String get applicationNoteAdded => 'تمت إضافة الملاحظة.';

  @override
  String get applicationNoNotes => 'لا توجد ملاحظات.';

  @override
  String get applicationApprovedActive => 'تم اعتماد الطلب. العيادة نشطة الآن.';

  @override
  String get applicationApprovedProvisioningFailed =>
      'تم الاعتماد، لكن الإعداد لم يكتمل. افتح المستأجر وأعد محاولة الإعداد.';

  @override
  String get applicationApproveTitle => 'هل تريد اعتماد هذه العيادة؟';

  @override
  String get fieldOwner => 'المالك';

  @override
  String get fieldOwnerEmail => 'بريد المالك';

  @override
  String get fieldOwnerPhone => 'هاتف المالك';

  @override
  String get applicationRequestedPlan => 'الخطة المطلوبة';

  @override
  String get valueNone => 'لا شيء';

  @override
  String get applicationApproveInfo =>
      'يؤدي الاعتماد إلى إنشاء عيادة جديدة (مستأجر) وجعل مقدّم الطلب مالكها. تصبح العيادة نشطة بعد اكتمال الإعداد. يُسجَّل ذلك في سجل التدقيق.';

  @override
  String get applicationPlansLoadFailed =>
      'تعذّر تحميل الخطط. يمكنك الاعتماد بدون اشتراك.';

  @override
  String get applicationInitialPlan => 'خطة الاشتراك الأولية (اختياري)';

  @override
  String get applicationNoSubscriptionYet => 'لا يوجد اشتراك بعد';

  @override
  String get applicationStartTrial => 'البدء بفترة تجريبية';

  @override
  String get fieldNoteOptional => 'ملاحظة (اختياري)';

  @override
  String get applicationApproveCreate => 'اعتماد وإنشاء العيادة';

  @override
  String get validationRequiredShort => 'مطلوب.';

  @override
  String get validationWholeNumber => 'أدخل عددًا صحيحًا.';

  @override
  String validationWholeNumberMax(int max) {
    return 'أدخل عددًا صحيحًا حتى $max.';
  }

  @override
  String get validationEnterAmount => 'أدخل مبلغًا.';

  @override
  String get weekdayMonday => 'الاثنين';

  @override
  String get weekdayTuesday => 'الثلاثاء';

  @override
  String get weekdayWednesday => 'الأربعاء';

  @override
  String get weekdayThursday => 'الخميس';

  @override
  String get weekdayFriday => 'الجمعة';

  @override
  String get weekdaySaturday => 'السبت';

  @override
  String get weekdaySunday => 'الأحد';

  @override
  String hoursOpens(String time) {
    return 'يفتح $time';
  }

  @override
  String hoursCloses(String time) {
    return 'يغلق $time';
  }

  @override
  String get hoursAddBreak => 'إضافة استراحة';

  @override
  String get hoursClosed => 'مغلق';

  @override
  String get hoursOvernight => 'يغلق بعد منتصف الليل (طوال الليل).';

  @override
  String get hoursBreak => 'استراحة';

  @override
  String get hoursTo => 'إلى';

  @override
  String get hoursRemoveBreak => 'إزالة الاستراحة';

  @override
  String get teamGender => 'الجنس';

  @override
  String get teamGenderUndisclosed => 'أفضّل عدم الإفصاح';

  @override
  String get teamGenderHelper =>
      'يحدد صورة الملف الشخصي. يظهر شعار الدور عند اختيار \"آخر\" أو \"أفضّل عدم الإفصاح\".';

  @override
  String get roleDescClinicOwner => 'يملك حساب العيادة';

  @override
  String get roleDescClinicAdmin => 'يدير العيادة والفريق والإعدادات';

  @override
  String get roleDescDoctor => 'الاستشارات والوصفات الطبية';

  @override
  String get roleDescReceptionist => 'الاستقبال والمواعيد والطابور';

  @override
  String get roleDescNurse => 'العلامات الحيوية ورعاية المرضى';

  @override
  String get roleDescAccountant => 'الفواتير والمدفوعات والمصروفات';

  @override
  String get roleDescLabTechnician => 'طلبات المختبر والنتائج';

  @override
  String get roleDescPharmacist => 'الأدوية وصرفها';

  @override
  String get inviteCreatedTitle => 'تم إنشاء الدعوة';

  @override
  String get inviteNotSentWarning =>
      'لم يُرسَل أي بريد إلكتروني أو رسالة SMS: الإرسال غير مُعدّ. انسخ هذا الرابط وأرسله إلى المدعو. يظهر مرة واحدة فقط ويعمل لشخص واحد فقط.';

  @override
  String inviteInvitee(String email) {
    return 'المدعو: $email';
  }

  @override
  String inviteExpires(String date) {
    return 'تنتهي الصلاحية: $date';
  }

  @override
  String get inviteSameEmail =>
      'يجب أن يسجّل الدخول (أو ينشئ حسابًا) بهذا البريد الإلكتروني نفسه تمامًا.';

  @override
  String get inviteLinkCopied => 'تم نسخ الرابط.';

  @override
  String get inviteCopyLink => 'نسخ الرابط';

  @override
  String get navOpenMenu => 'فتح قائمة التنقل';

  @override
  String get navExpand => 'توسيع قائمة التنقل';

  @override
  String get navCollapse => 'طي قائمة التنقل';

  @override
  String get navMain => 'التنقل الرئيسي';

  @override
  String brandSemanticLabel(String brand) {
    return '$brand. أنتم تعتنون، ونحن ندير.';
  }

  @override
  String get dateRangeLabel => 'نطاق التاريخ';

  @override
  String get dateAnyTime => 'أي وقت';

  @override
  String get dateYesterday => 'أمس';

  @override
  String get dateLast7Days => 'آخر 7 أيام';

  @override
  String get dateLast30Days => 'آخر 30 يومًا';

  @override
  String get dateThisMonth => 'هذا الشهر';

  @override
  String get dateLastMonth => 'الشهر الماضي';

  @override
  String get dateLast12Months => 'آخر 12 شهرًا';

  @override
  String get dateCustomRange => 'نطاق مخصص…';

  @override
  String get dateClear => 'مسح التواريخ';

  @override
  String get pageFirst => 'الصفحة الأولى';

  @override
  String get pagePrevious => 'الصفحة السابقة';

  @override
  String get pageNext => 'الصفحة التالية';

  @override
  String pageNumber(int page) {
    return 'الصفحة $page';
  }

  @override
  String get listNounRecords => 'سجلات';

  @override
  String get listNounRecord => 'سجل';

  @override
  String listShowingRange(int from, int to, String noun) {
    return 'عرض $from–$to من $noun';
  }

  @override
  String listShowingRangeOf(int from, int to, int total, String noun) {
    return 'عرض $from–$to من أصل $total من $noun';
  }

  @override
  String listShowingFirst(int count, String noun) {
    return 'عرض أول $count من $noun';
  }

  @override
  String listCount(int count, String noun, String nounOne) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count $noun',
      many: '$count $noun',
      few: '$count $noun',
      two: '$count $noun',
      one: '$nounOne واحد',
    );
    return '$_temp0';
  }

  @override
  String listNoMatching(String noun) {
    return 'لا توجد $noun مطابقة';
  }

  @override
  String get listNoMatchingMessage =>
      'لا شيء يطابق عوامل التصفية هذه. وسّع نطاق التاريخ أو امسح عوامل التصفية.';

  @override
  String get listNotCombined => 'لا يُجمع مع عامل التصفية المجاور';

  @override
  String get listDateOf => 'تاريخ';

  @override
  String get listLoadMore => 'تحميل المزيد';

  @override
  String get listCouldNotLoad => 'تعذّر تحميل هذه القائمة';

  @override
  String get commonNotPermitted => 'غير مسموح';

  @override
  String get commonCouldNotLoadPage => 'تعذّر تحميل هذه الصفحة';

  @override
  String get commonPleaseTryAgain => 'يُرجى المحاولة مرة أخرى.';

  @override
  String get commonSomethingWentWrong => 'حدث خطأ ما. يُرجى المحاولة مرة أخرى.';

  @override
  String get commonUnlimited => 'غير محدود';

  @override
  String get commonAll => 'الكل';

  @override
  String get relativeToday => 'اليوم';

  @override
  String get relativeTomorrow => 'غدًا';

  @override
  String get relativeYesterday => 'أمس';

  @override
  String relativeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بعد $days يوم',
      many: 'بعد $days يومًا',
      few: 'بعد $days أيام',
      two: 'بعد يومين',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قبل $days يوم',
      many: 'قبل $days يومًا',
      few: 'قبل $days أيام',
      two: 'قبل يومين',
    );
    return '$_temp0';
  }

  @override
  String get appFrameMyClinic => 'عيادتي';

  @override
  String get appFrameApplications => 'الطلبات';

  @override
  String get actionContinue => 'متابعة';

  @override
  String dialogDateFieldLabel(String label) {
    return '$label (YYYY-MM-DD)';
  }

  @override
  String dialogMoneyFieldLabel(String label, String currency) {
    return '$label ($currency)';
  }

  @override
  String get dialogDateFormatError => 'استخدم الصيغة YYYY-MM-DD.';

  @override
  String get dialogAmountFormatError => 'أدخل مبلغًا مثل 1250.50.';

  @override
  String get fieldGender => 'الجنس';

  @override
  String get patientsSubtitle =>
      'كل من سُجّل في عيادتك. بيانات الاتصال مخفية جزئيًا؛ افتح السجل لعرضها كاملة.';

  @override
  String get patientsSearchHint =>
      'ابحث بالاسم أو MRN أو الهاتف أو البريد الإلكتروني';

  @override
  String get patientsEmptyTitle => 'لم يُعثر على مرضى';

  @override
  String get patientsEmptyMessage =>
      'سجّل مريضًا، أو غيّر البحث وعوامل التصفية.';

  @override
  String get patientRegister => 'تسجيل مريض';

  @override
  String get patientsNoun => 'مرضى';

  @override
  String get patientsNounOne => 'مريض';

  @override
  String get patientColAgeSex => 'العمر / الجنس';

  @override
  String get patientDateOfBirth => 'تاريخ الميلاد';

  @override
  String get patientDobEstimated => 'تقديري';

  @override
  String get patientRegistered => 'تاريخ التسجيل';

  @override
  String get patientAppLinked => 'مرتبط بالتطبيق';

  @override
  String get patientGenderUndisclosed => 'غير مُفصَح عنه';

  @override
  String patientAgeMonths(int months) {
    return '$months شهر';
  }

  @override
  String patientAgeYearsApprox(int age) {
    return '~$age سنة';
  }

  @override
  String patientAgeAndSex(String age, String sex) {
    return '$age · $sex';
  }

  @override
  String patientRowSemantics(String name, String mrn, String status) {
    return '$name، $mrn، $status';
  }

  @override
  String get patientConsentRequired =>
      'يتطلب التسجيل موافقة المريض. اسأله وحدّد المربع فقط إذا وافق.';

  @override
  String get patientMaybeAlreadySaved =>
      'ربما حُفظ هذا التسجيل بالفعل. راجع قائمة المرضى قبل التسجيل مرة أخرى.';

  @override
  String get patientEditTitle => 'تعديل بيانات المريض';

  @override
  String get patientEditSubtitle => 'لا يمكن تغيير الهوية وMRN والفرع من هنا.';

  @override
  String get patientRegisterSubtitle => 'يُعيَّن معرّف العيادة وMRN تلقائيًا.';

  @override
  String get patientPersonalDetails => 'البيانات الشخصية';

  @override
  String get patientChooseBranch => 'اختر فرعًا.';

  @override
  String get patientPreferredName => 'الاسم المفضل';

  @override
  String get patientAgeOnly => 'العمر فقط';

  @override
  String get patientAgeInYears => 'العمر بالسنوات';

  @override
  String get patientAgeHelper => 'يُحفظ كتاريخ ميلاد تقديري.';

  @override
  String get patientAgeInvalid => 'أدخل العمر بالسنوات الكاملة (0-125).';

  @override
  String get patientDobFieldLabel => 'تاريخ الميلاد (YYYY-MM-DD)';

  @override
  String get patientDobInvalid =>
      'استخدم الصيغة YYYY-MM-DD، أو اختر \"العمر فقط\".';

  @override
  String get patientChooseOne => 'اختر واحدًا.';

  @override
  String get patientBloodGroup => 'فصيلة الدم';

  @override
  String get patientBloodUnknown => 'غير معروفة';

  @override
  String get patientOccupation => 'المهنة';

  @override
  String get patientContact => 'الاتصال';

  @override
  String get patientPhoneOrEmail => 'أدخل رقم هاتف أو عنوان بريد إلكتروني.';

  @override
  String get patientAlternatePhone => 'هاتف بديل';

  @override
  String get patientPreferredLanguage => 'اللغة المفضلة (مثل en، ar)';

  @override
  String get patientPreferredContact => 'طريقة الاتصال المفضلة';

  @override
  String get patientContactSms => 'رسالة نصية (SMS)';

  @override
  String get patientContactWhatsapp => 'واتساب';

  @override
  String get patientAddressOptional => 'العنوان (اختياري)';

  @override
  String get patientAddressLine1 => 'سطر العنوان 1';

  @override
  String get patientAddressLine2 => 'سطر العنوان 2';

  @override
  String get patientCity => 'المدينة';

  @override
  String get patientState => 'الولاية / المنطقة';

  @override
  String get patientPostalCode => 'الرمز البريدي';

  @override
  String get patientAddress => 'العنوان';

  @override
  String get patientPin => 'الرمز البريدي';

  @override
  String patientValidationMinChars(String label, int min) {
    return 'يجب ألا يقل $label عن $min أحرف.';
  }

  @override
  String get patientGuardianSection => 'ولي الأمر (للقاصر)';

  @override
  String get patientGuardianInfo =>
      'يحتاج القاصر إلى ولي أمر. التحقق هو إقرارك بعد الاطلاع على مستند؛ ذكر صلة القرابة وحده لا يثبت شيئًا.';

  @override
  String get patientGuardianName => 'اسم ولي الأمر';

  @override
  String get patientRelationship => 'صلة القرابة';

  @override
  String get patientGuardianPhone => 'هاتف ولي الأمر';

  @override
  String get patientDocumentSeen => 'المستند المُطَّلع عليه';

  @override
  String get patientCheckGovernmentId => 'تم الاطلاع على هوية حكومية';

  @override
  String get patientCheckBirthCertificate => 'تم الاطلاع على شهادة الميلاد';

  @override
  String get patientCheckCourtOrder => 'تم الاطلاع على أمر المحكمة';

  @override
  String get patientCheckOtherDocument => 'تم الاطلاع على مستند آخر';

  @override
  String get patientCheckKnownInPerson => 'مريض معروف شخصيًا';

  @override
  String get patientRestrictedNotes => 'ملاحظات مقيّدة';

  @override
  String get patientRestrictedNotesLabel => 'ملاحظات يراها الطاقم السريري فقط';

  @override
  String get patientConsentSection => 'الموافقة';

  @override
  String get patientConsentHow => 'كيف أُعطيت؟';

  @override
  String get patientMethodInPersonSigned => 'حضوريًا بتوقيع';

  @override
  String get patientMethodInPersonVerbal => 'حضوريًا شفهيًا';

  @override
  String get patientMethodDigitalForm => 'نموذج رقمي';

  @override
  String get patientMethodPhoneRecorded => 'مسجّلة هاتفيًا';

  @override
  String get patientConsentReference => 'رقم النموذج / المرجع (اختياري)';

  @override
  String get patientConsentByGuardian =>
      'أعطى ولي الأمر المُتحقَّق منه هذه الموافقة';

  @override
  String get patientConsentByPatient => 'أعطى المريض هذه الموافقة';

  @override
  String get patientConsentLeaveUnticked =>
      'اتركه دون تحديد ما لم يوافق بوضوح.';

  @override
  String get patientConsentDefaultText =>
      'أوافق على أن تجمع هذه العيادة معلوماتي الشخصية والطبية وتخزّنها وتستخدمها لتقديم الرعاية لي.';

  @override
  String get patientDuplicateTitle => 'مرضى مكررون محتملون';

  @override
  String get patientDuplicateInfo =>
      'لا تُدمج السجلات تلقائيًا أبدًا. راجع هؤلاء الأشخاص؛ وإن كان هذا شخصًا مختلفًا، فاذكر السبب وتابع.';

  @override
  String patientDuplicateMatch(
    String birth,
    String phone,
    String level,
    String reasons,
  ) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'high': 'تطابق مرتفع',
      'medium': 'تطابق متوسط',
      'low': 'تطابق منخفض',
      'other': 'تطابق محتمل',
    });
    return '$birth · $phone · $_temp0 ($reasons)';
  }

  @override
  String get patientMatchNameBirth => 'الاسم وتاريخ الميلاد';

  @override
  String get patientMatchPhoneAddress => 'الهاتف والعنوان';

  @override
  String get patientDuplicateWhy => 'لماذا هذا شخص مختلف؟';

  @override
  String get patientGoBack => 'رجوع';

  @override
  String get patientDifferentPerson => 'شخص مختلف، متابعة';

  @override
  String get listSeparator => '، ';

  @override
  String get patientAgeEstimated => 'العمر تقديري';

  @override
  String patientAboutYearsEstimated(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'نحو $age سنة (تاريخ ميلاد تقديري)',
      many: 'نحو $age سنة (تاريخ ميلاد تقديري)',
      few: 'نحو $age سنوات (تاريخ ميلاد تقديري)',
      two: 'نحو سنتين (تاريخ ميلاد تقديري)',
      one: 'نحو سنة واحدة (تاريخ ميلاد تقديري)',
      zero: 'أقل من سنة (تاريخ ميلاد تقديري)',
    );
    return '$_temp0';
  }

  @override
  String get teamSearchByName => 'البحث بالاسم';

  @override
  String get teamSpeciality => 'التخصص';

  @override
  String get teamRole => 'الدور';

  @override
  String get teamDesignation => 'المسمى الوظيفي';

  @override
  String get teamDepartment => 'القسم';

  @override
  String get teamDateOfBirth => 'تاريخ الميلاد';

  @override
  String get teamDateOfBirthIso => 'تاريخ الميلاد (YYYY-MM-DD)';

  @override
  String get teamNoBranchYet => 'لا يوجد فرع بعد';

  @override
  String get teamLogin => 'تسجيل الدخول';

  @override
  String get teamAccountNone => 'لا يوجد';

  @override
  String get teamInviteToSignIn => 'دعوة لتسجيل الدخول';

  @override
  String get teamInvitationPendingNote =>
      'هناك دعوة معلّقة. يمكنك إدارتها من صفحة \"الدعوات\".';

  @override
  String get teamNoActiveBranches =>
      'لا توجد فروع نشطة بعد. يمكنك تعيين الفروع لاحقًا.';

  @override
  String get doctorsSubtitleAll => 'جميع الأطباء الذين يمكنك رؤيتهم.';

  @override
  String get doctorsSubtitleBranch => 'الأطباء المعيّنون في الفرع المحدد.';

  @override
  String get doctorsEmptyTitle => 'لم يتم العثور على أطباء';

  @override
  String get doctorsEmptyMessage => 'أضف ملف طبيب، ثم عيّنه في أحد الفروع.';

  @override
  String get doctorAdd => 'إضافة طبيب';

  @override
  String get doctorHasLogin => 'لديه حساب دخول';

  @override
  String get doctorProfileTitle => 'ملف الطبيب';

  @override
  String get doctorDeactivateTitle => 'إلغاء تفعيل الطبيب؟';

  @override
  String get doctorDeactivateMessage =>
      'يُحتفظ بالملف وسجل التعيينات. يؤدي ذلك إلى تحرير مقعد طبيب.';

  @override
  String get doctorDeactivated => 'تم إلغاء تفعيل الطبيب.';

  @override
  String get doctorActivated => 'تم تفعيل الطبيب.';

  @override
  String doctorRegShort(String number) {
    return 'رقم التسجيل $number';
  }

  @override
  String get doctorProfessionalProfile => 'الملف المهني';

  @override
  String get doctorQualifications => 'المؤهلات';

  @override
  String get doctorRegistrationNumber => 'رقم التسجيل';

  @override
  String get doctorRegistrationCouncil => 'مجلس التسجيل';

  @override
  String get doctorExperience => 'الخبرة';

  @override
  String doctorYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      many: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: 'أقل من سنة',
    );
    return '$_temp0';
  }

  @override
  String get doctorLanguages => 'اللغات';

  @override
  String get doctorConsultationFee => 'رسوم الاستشارة';

  @override
  String get doctorAssignToBranch => 'تعيين في فرع';

  @override
  String get doctorNotAssigned => 'غير معيّن في أي فرع.';

  @override
  String doctorBranchSince(String date) {
    return 'منذ $date';
  }

  @override
  String doctorBranchSinceFee(String date, String fee) {
    return 'منذ $date · الرسوم $fee';
  }

  @override
  String get doctorRemoveFromBranch => 'إزالة من الفرع';

  @override
  String get doctorRemoveFromBranchTitle => 'إزالة من الفرع؟';

  @override
  String get doctorRemoveFromBranchMessage => 'يُنهى التعيين ويُحفظ في السجل.';

  @override
  String get doctorAssignmentEnded => 'انتهى التعيين.';

  @override
  String get doctorAssigned => 'تم تعيين الطبيب.';

  @override
  String doctorBranchFeeOptional(String currency) {
    return 'رسوم الاستشارة في الفرع بـ$currency (اختياري)';
  }

  @override
  String get doctorAssign => 'تعيين';

  @override
  String get doctorEditTitle => 'تعديل الطبيب';

  @override
  String get doctorFormSubtitle =>
      'للطبيب ملف واحد ويمكنه العمل في عدة فروع. يُنشأ حساب الدخول لاحقًا عبر دعوة.';

  @override
  String get doctorNewPlaceholder => 'طبيب جديد';

  @override
  String get doctorQualificationsInput => 'المؤهلات (مفصولة بفواصل)';

  @override
  String get doctorSubSpeciality => 'التخصص الفرعي';

  @override
  String get doctorYearsOfExperience => 'سنوات الخبرة';

  @override
  String get doctorLanguagesInput => 'اللغات (مفصولة بفواصل)';

  @override
  String doctorDefaultFee(String currency) {
    return 'رسوم الاستشارة الافتراضية ($currency)';
  }

  @override
  String get doctorBiography => 'نبذة';

  @override
  String get doctorMedicalRegistration => 'التسجيل الطبي';

  @override
  String get doctorRegistrationCouncilState => 'مجلس التسجيل / الولاية';

  @override
  String get staffSubtitleAll => 'الأشخاص الذين يعملون في عيادتك.';

  @override
  String get staffSubtitleBranch => 'موظفو الفرع المحدد.';

  @override
  String get staffEmptyTitle => 'لا يوجد موظفون بعد';

  @override
  String get staffEmptyMessage => 'أضف موظفًا وادعه لتسجيل الدخول.';

  @override
  String get staffAdd => 'إضافة موظف';

  @override
  String get staffAccessConfirmMessage =>
      'يحتفظ الشخص بحساب EazyClinic الخاص به؛ يتغير فقط وصوله إلى هذه العيادة.';

  @override
  String get staffProfileTitle => 'ملف الموظف';

  @override
  String get staffSendInvitation => 'إرسال دعوة';

  @override
  String get staffActivated => 'تم تفعيل الموظف.';

  @override
  String get staffSuspend => 'إيقاف';

  @override
  String get staffSuspended => 'تم إيقاف الموظف.';

  @override
  String get staffSuspendTitle => 'إيقاف الوصول؟';

  @override
  String get staffDeactivated => 'تم إلغاء تفعيل الموظف.';

  @override
  String get staffDeactivateTitle => 'إلغاء تفعيل هذا الشخص؟';

  @override
  String staffInvitationPendingUntil(String date) {
    return 'الدعوة معلّقة حتى $date. يمكنك إعادة إرسالها أو إلغاؤها من صفحة \"الدعوات\".';
  }

  @override
  String get staffInvitationExpired =>
      'انتهت صلاحية الدعوة. أعد إرسالها من صفحة \"الدعوات\".';

  @override
  String get staffJoined => 'تاريخ الانضمام';

  @override
  String get staffNotActivatedYet => 'لم يُفعَّل بعد';

  @override
  String get staffAccessSection => 'الوصول';

  @override
  String get staffEditTitle => 'تعديل الموظف';

  @override
  String get staffAddTitle => 'إضافة موظف';

  @override
  String get staffFormSubtitle =>
      'لا يحصلون على الوصول إلا بعد قبول دعوة مرسلة إلى هذا البريد الإلكتروني.';

  @override
  String get staffChooseBranch =>
      'اختر فرعًا واحدًا على الأقل، أو جميع الفروع.';

  @override
  String get staffNewPlaceholder => 'موظف جديد';

  @override
  String get staffJoiningDateIso => 'تاريخ الانضمام (YYYY-MM-DD)';

  @override
  String get staffRoleAndBranches => 'الدور والفروع';

  @override
  String get staffAllBranchesAccess => 'الوصول إلى جميع الفروع';

  @override
  String get staffRoleChangedElsewhere =>
      'يُغيَّر دور الشخص المدعو أو النشط وفروعه من صفحة \"الأدوار والصلاحيات\".';

  @override
  String get staffInviteNow => 'إنشاء الدعوة الآن';

  @override
  String get staffInviteNowHelp => 'يستخدم مقعد موظف واحدًا من خطتك.';

  @override
  String get invitationsSubtitle =>
      'روابط تُستخدم مرة واحدة تتيح للأشخاص الانضمام إلى عيادتك. الإرسال عبر البريد الإلكتروني/SMS غير مُعدّ: شارك الروابط بنفسك.';

  @override
  String get invitationsEmptyTitle => 'لا توجد دعوات';

  @override
  String get invitationsEmptyMessage =>
      'تظهر الدعوات هنا عند دعوة موظفين أو أطباء.';

  @override
  String get invitationKindStaff => 'موظف';

  @override
  String get invitationKindDoctor => 'طبيب';

  @override
  String invitationRowMeta(String kind, String role, String date) {
    return '$kind · $role · تنتهي في $date';
  }

  @override
  String get invitationResend => 'إعادة الإرسال';

  @override
  String get invitationRevoke => 'إلغاء';

  @override
  String get invitationRevokeTitle => 'إلغاء الدعوة؟';

  @override
  String get invitationRevokeMessage => 'يتوقف الرابط عن العمل فورًا.';

  @override
  String get invitationRevoked => 'تم إلغاء الدعوة.';

  @override
  String get finFindPatient => 'البحث عن مريض';

  @override
  String get finChangePatient => 'تغيير المريض';

  @override
  String get finPatientSearchLabel => 'الاسم أو رقم المريض أو الهاتف';

  @override
  String get finNoPatientsFound => 'لم يتم العثور على مرضى.';

  @override
  String get finHistory => 'السجل';

  @override
  String get finApprove => 'اعتماد';

  @override
  String get finReject => 'رفض';

  @override
  String get finCategory => 'الفئة';

  @override
  String get finPayment => 'دفعة';

  @override
  String get finClinic => 'العيادة';

  @override
  String get finCurrency => 'العملة';

  @override
  String get finFilterByStatus => 'التصفية حسب الحالة';

  @override
  String get finDownloadPdf => 'تنزيل PDF';

  @override
  String get finPdfDownloaded => 'تم تنزيل PDF';

  @override
  String get finQuantity => 'الكمية';

  @override
  String get finService => 'الخدمة';

  @override
  String get finUnitPrice => 'سعر الوحدة';

  @override
  String get finReference => 'المرجع';

  @override
  String get paymentMethodCash => 'نقدًا';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'بطاقة';

  @override
  String get paymentMethodBankTransfer => 'تحويل بنكي';

  @override
  String get paymentMethodCheque => 'شيك';

  @override
  String get paymentMethodOnline => 'عبر الإنترنت';

  @override
  String get invoicesSubtitle =>
      'الفواتير الصادرة للمرضى. يحسب الخادم المبالغ.';

  @override
  String get invoicesSearchHint => 'رقم الفاتورة (INV-000001)';

  @override
  String get invoicesEmptyTitle => 'لا توجد فواتير';

  @override
  String get invoicesEmptyMessage => 'أنشئ فاتورة لبدء الفوترة.';

  @override
  String get invoiceNew => 'فاتورة جديدة';

  @override
  String invoiceDueOn(String date) {
    return 'تستحق في $date';
  }

  @override
  String invoiceDueAmount(String amount) {
    return 'المستحق $amount';
  }

  @override
  String get invoiceNewSubtitle =>
      'اختر المريض، ثم أضف الخدمات في الشاشة التالية.';

  @override
  String get invoiceLinkedToAppointment =>
      'سترتبط هذه الفاتورة بالموعد الذي جئت منه.';

  @override
  String get invoiceCreateDraft => 'إنشاء مسودة';

  @override
  String get invoiceUpdated => 'تم تحديث الفاتورة.';

  @override
  String invoiceTitleNumber(String number) {
    return 'الفاتورة $number';
  }

  @override
  String get invoiceDraftTitle => 'مسودة فاتورة';

  @override
  String get invoicePatientAccount => 'حساب المريض';

  @override
  String invoiceOverdueSince(String date, String amount) {
    return 'متأخرة منذ $date. المبلغ المستحق $amount.';
  }

  @override
  String get invoiceDateLabel => 'تاريخ الفاتورة';

  @override
  String get invoiceDueDateLabel => 'تاريخ الاستحقاق';

  @override
  String get invoiceLines => 'البنود';

  @override
  String get invoiceAddService => 'إضافة خدمة';

  @override
  String get invoiceCustomItem => 'بند مخصص';

  @override
  String get invoiceNoLines => 'لا توجد بنود بعد. أضف خدمة من الكتالوج.';

  @override
  String invoiceLineQuantity(String quantity, String price) {
    return '$quantity × $price';
  }

  @override
  String invoiceLineDiscount(String amount) {
    return 'خصم $amount';
  }

  @override
  String invoiceLineTax(String amount, String rule) {
    return 'ضريبة $amount ($rule)';
  }

  @override
  String get invoiceRemoveLine => 'إزالة البند';

  @override
  String get invoiceTotals => 'الإجماليات';

  @override
  String get invoiceDiscount => 'خصم';

  @override
  String get invoiceSubtotal => 'المجموع الفرعي';

  @override
  String get invoiceDiscounts => 'الخصومات';

  @override
  String get invoiceTax => 'الضريبة';

  @override
  String get invoiceGrandTotal => 'الإجمالي الكلي';

  @override
  String get invoiceDebitNotes => 'إشعارات المدين';

  @override
  String get invoiceCreditNotes => 'إشعارات الدائن';

  @override
  String get invoiceFromAdvanceCredit => 'من الرصيد المسبق';

  @override
  String get invoiceAdjustments => 'التسويات';

  @override
  String get invoiceCreditNote => 'إشعار دائن';

  @override
  String get invoiceDebitNote => 'إشعار مدين';

  @override
  String get invoiceFinalize => 'اعتماد الفاتورة نهائيًا';

  @override
  String get invoiceFinalizeConfirmTitle => 'اعتماد الفاتورة نهائيًا؟';

  @override
  String get invoiceFinalizeConfirmBody =>
      'ستُثبَّت الأسعار والضريبة. أي تغيير لاحق يحتاج إلى إشعار دائن أو مدين.';

  @override
  String get invoiceFinalizeAction => 'اعتماد نهائي';

  @override
  String get invoiceFinalized => 'تم اعتماد الفاتورة نهائيًا.';

  @override
  String get invoiceCreditDebitNote => 'إشعار دائن / مدين';

  @override
  String get invoiceCancel => 'إلغاء الفاتورة';

  @override
  String get invoiceCancelMessage =>
      'تبقى الفاتورة الملغاة في السجل مع السبب الذي تذكره.';

  @override
  String get invoiceCancelled => 'تم إلغاء الفاتورة.';

  @override
  String get invoiceCatalogueEmpty =>
      'كتالوج الخدمات فارغ. أضف خدمات أولًا، أو استخدم بندًا مخصصًا.';

  @override
  String get invoiceAddServiceNote =>
      'يطبّق الخادم سعر الكتالوج الحالي والضريبة.';

  @override
  String get invoiceCustomItemNote => 'لرسم لمرة واحدة غير موجود في الكتالوج.';

  @override
  String get invoiceDiscountTitle => 'خصم الفاتورة';

  @override
  String get invoiceDiscountNote =>
      'لدورك حدّ خصم تحدده العيادة. اترك القيمة فارغة لإزالة الخصم.';

  @override
  String get invoiceDiscountValue =>
      'القيمة (نسبة مئوية، أو روبيات للمبلغ الثابت)';

  @override
  String get invoiceDiscountApplied => 'تم تطبيق الخصم.';

  @override
  String get discountTypePercent => 'نسبة مئوية';

  @override
  String get discountTypeFixed => 'مبلغ ثابت';

  @override
  String get invoiceAdjustTitle => 'إشعار دائن أو مدين';

  @override
  String get invoiceAdjustNote =>
      'يخفّض إشعار الدائن المبلغ المستحق (دون أن يقل عن الصفر). يُعاد المال المدفوع مسبقًا عبر استرداد.';

  @override
  String get noteTypeCredit => 'دائن';

  @override
  String get noteTypeDebit => 'مدين';

  @override
  String get invoiceNoteRecorded => 'تم تسجيل الإشعار.';

  @override
  String get invoiceField => 'الفاتورة';

  @override
  String get paymentCollect => 'تحصيل دفعة';

  @override
  String paymentCollectNote(String amount) {
    return 'سجّل المال الذي استلمته فعلًا. المبلغ المستحق $amount.';
  }

  @override
  String get paymentRecord => 'تسجيل دفعة';

  @override
  String get paymentAmountReceived => 'المبلغ المستلم';

  @override
  String get paymentMethod => 'الطريقة';

  @override
  String get paymentReferenceHint => 'مرجع المعاملة (UPI / بطاقة / بنك / شيك)';

  @override
  String get paymentReference => 'مرجع المعاملة';

  @override
  String get paymentRecorded => 'تم تسجيل الدفعة.';

  @override
  String get paymentRecordAdvance => 'تسجيل دفعة مقدمة';

  @override
  String get paymentAdvanceNote =>
      'يُحفظ المبلغ رصيدًا لهذا المريض ويمكن تطبيقه على الفواتير لاحقًا.';

  @override
  String get paymentAdvanceRecorded => 'تم تسجيل الدفعة المقدمة.';

  @override
  String get paymentsSubtitle => 'المبالغ المستلمة في العيادة.';

  @override
  String get paymentsSearchHint => 'البحث عبر عامل التصفية أدناه';

  @override
  String get paymentsEmptyTitle => 'لا توجد مدفوعات بعد';

  @override
  String get paymentsEmptyMessage =>
      'تظهر المدفوعات هنا بعد تحصيلها مقابل فاتورة أو كدفعة مقدمة.';

  @override
  String paymentTitle(String number) {
    return 'الدفعة $number';
  }

  @override
  String get paymentViewReceipt => 'عرض الإيصال';

  @override
  String get paymentReceived => 'تاريخ الاستلام';

  @override
  String get paymentReceivedBy => 'استلمها';

  @override
  String get paymentAppliedToInvoices => 'المطبّق على الفواتير';

  @override
  String get paymentAdvanceCredit => 'دفعة مقدمة (رصيد)';

  @override
  String get paymentAppliedTo => 'طُبّقت على';

  @override
  String get paymentKeptAsAdvance => 'حُفظت بالكامل رصيدًا مسبقًا.';

  @override
  String get refundRequest => 'طلب استرداد';

  @override
  String get refundRequestNote =>
      'يحتاج الاسترداد إلى موافقة، ولا يُسجَّل إلا عند إعادة المال فعلًا.';

  @override
  String get refundInvoiceAgainst => 'الفاتورة المراد الاسترداد مقابلها';

  @override
  String get refundAmount => 'المبلغ المراد استرداده';

  @override
  String get refundRequested => 'تم طلب الاسترداد.';

  @override
  String receiptTitle(String number) {
    return 'الإيصال $number';
  }

  @override
  String get receiptSubtitle =>
      'يمكن فتح نسخة من هذا الإيصال مرة أخرى في أي وقت.';

  @override
  String get receiptNumber => 'رقم الإيصال';

  @override
  String receiptBalanceAfter(String amount) {
    return 'الرصيد بعد هذه الدفعة: $amount';
  }

  @override
  String get receiptAdvanceKept => 'دفعة مقدمة محفوظة رصيدًا';

  @override
  String receiptPatientOutstanding(String amount) {
    return 'إجمالي المستحق على هذا المريض الآن: $amount';
  }

  @override
  String get patientAccountSubtitle =>
      'الفواتير والرصيد المستحق والرصيد المسبق.';

  @override
  String get patientNothingOwed => 'لا يوجد مبلغ مستحق.';

  @override
  String get patientAdvanceCredit => 'الرصيد المسبق';

  @override
  String get patientAvailableCredit => 'الرصيد المتاح';

  @override
  String get patientApplyCreditToInvoice => 'تطبيق الرصيد على فاتورة';

  @override
  String get patientNoCreditHistory => 'لا يوجد سجل للرصيد.';

  @override
  String patientLedgerBalance(String amount) {
    return 'الرصيد $amount';
  }

  @override
  String get creditAdvanceIn => 'دفعة مقدمة واردة';

  @override
  String get creditApplied => 'مطبّق';

  @override
  String get creditRefundOut => 'استرداد صادر';

  @override
  String get patientNoOutstandingInvoice => 'لا توجد فاتورة عليها رصيد مستحق.';

  @override
  String patientInvoiceDueChoice(String number, String amount) {
    return '$number — $amount مستحق';
  }

  @override
  String get patientApplyCredit => 'تطبيق الرصيد';

  @override
  String get patientApplyCreditNote =>
      'يُطبَّق الرصيد الأقدم أولًا، ويحدّ الخادم المبلغ بما تبقّى.';

  @override
  String get patientCreditApplied => 'تم تطبيق الرصيد.';

  @override
  String get tenantsTitle => 'المستأجرون';

  @override
  String tenantsSubtitle(String brand) {
    return 'العيادات المعتمدة على $brand.';
  }

  @override
  String get tenantsSearchHint => 'ابحث باسم العيادة';

  @override
  String get tenantsEmptyTitle => 'لم يتم العثور على مستأجرين';

  @override
  String get tenantsEmptyMessage => 'يُنشأ المستأجر عند اعتماد طلب العيادة.';

  @override
  String tenantHeaderSubtitle(String id, String slug) {
    return 'المستأجر $id · /$slug';
  }

  @override
  String get tenantRetryProvisioning => 'إعادة محاولة الإعداد';

  @override
  String get tenantProvisioningRetried => 'تمت إعادة محاولة الإعداد.';

  @override
  String get tenantSuspend => 'إيقاف';

  @override
  String get tenantSuspendTitle => 'إيقاف العيادة';

  @override
  String get tenantSuspendMessage =>
      'تفقد العيادة صلاحية الوصول فورًا، وتُحفظ بياناتها.';

  @override
  String get tenantSuspended => 'تم إيقاف العيادة.';

  @override
  String get tenantReactivate => 'إعادة التفعيل';

  @override
  String get tenantReactivateTitle => 'إعادة تفعيل العيادة';

  @override
  String get tenantReactivateMessage =>
      'يتطلب اشتراكًا صالحًا. لا تُستعاد الصلاحية إلا إذا نجحت فحوص الخادم.';

  @override
  String get tenantReactivated => 'تمت إعادة تفعيل العيادة.';

  @override
  String get tenantClose => 'إغلاق العيادة';

  @override
  String get tenantCloseMessage =>
      'الإغلاق نهائي: يُلغى الاشتراك ولا يمكن إعادة فتح العيادة. لا تُحذف أي بيانات سريرية أو مالية.';

  @override
  String get tenantClosePermanently => 'إغلاق العيادة نهائيًا';

  @override
  String get tenantClosed => 'تم إغلاق العيادة.';

  @override
  String tenantProvisioningFailed(String error) {
    return 'فشل الإعداد ($error). العيادة غير نشطة بعد. أعد المحاولة بعد إصلاح السبب.';
  }

  @override
  String tenantLastStatusReason(String reason) {
    return 'سبب آخر حالة: $reason';
  }

  @override
  String get tenantOverview => 'نظرة عامة';

  @override
  String get fieldTenantId => 'معرّف المستأجر';

  @override
  String get fieldSlug => 'المعرّف المختصر';

  @override
  String get fieldCreated => 'تاريخ الإنشاء';

  @override
  String get fieldApproved => 'تاريخ الاعتماد';

  @override
  String get fieldApprovedBy => 'اعتمده';

  @override
  String get fieldOwnerAccountId => 'معرّف حساب المالك';

  @override
  String get tenantApplicationSection => 'الطلب';

  @override
  String tenantApplicationLink(String id, String status) {
    return '$id ($status)';
  }

  @override
  String get tenantSubscriptionSection => 'الاشتراك';

  @override
  String get tenantAssignSubscription => 'تعيين اشتراك';

  @override
  String get tenantNoSubscription => 'لا يوجد اشتراك.';

  @override
  String get fieldPlan => 'الخطة';

  @override
  String planNameVersion(String name, String version) {
    return '$name (الإصدار $version)';
  }

  @override
  String get fieldPrice => 'السعر';

  @override
  String pricePerInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price / شهريًا',
      'yearly': '$price / سنويًا',
      'other': '$price / $interval',
    });
    return '$_temp0';
  }

  @override
  String get fieldEnds => 'ينتهي في';

  @override
  String get tenantOpenSubscription => 'فتح الاشتراك';

  @override
  String get tenantProvisioningSection => 'الإعداد';

  @override
  String get fieldJobStatus => 'حالة المهمة';

  @override
  String get fieldAttempts => 'المحاولات';

  @override
  String get fieldLastError => 'آخر خطأ';

  @override
  String get tenantAuditHistory => 'سجل التدقيق';

  @override
  String get tenantNoEntries => 'لا توجد إدخالات.';

  @override
  String get tenantSubscriptionAssigned => 'تم تعيين الاشتراك.';

  @override
  String get tenantStartAsTrial => 'البدء كفترة تجريبية';

  @override
  String get actionAssign => 'تعيين';

  @override
  String get auditTitle => 'سجل التدقيق';

  @override
  String get auditSubtitle =>
      'سجل غير قابل للتعديل يوثّق من فعل ماذا ومتى ولماذا. لا يمكن تعديل الإدخالات أو حذفها.';

  @override
  String get auditNounMany => 'إدخالات';

  @override
  String get auditNounOne => 'إدخال';

  @override
  String get fieldCategory => 'الفئة';

  @override
  String get auditAllCategories => 'كل الفئات';

  @override
  String get fieldAction => 'الإجراء';

  @override
  String get auditActionHint => 'مثال: tenant.suspended';

  @override
  String get fieldActorUid => 'معرّف المنفّذ';

  @override
  String get auditEmptyTitle => 'لا توجد إدخالات تدقيق';

  @override
  String get auditEmptyMessage => 'ستظهر إجراءات المنصة هنا عند حدوثها.';

  @override
  String get fieldWhen => 'الوقت';

  @override
  String get fieldTarget => 'الهدف';

  @override
  String get fieldClinic => 'العيادة';

  @override
  String get auditPlatform => 'المنصة';

  @override
  String get fieldActor => 'المنفّذ';

  @override
  String get auditActorSystem => 'النظام';

  @override
  String get auditNothingRecorded => 'لم يُسجَّل شيء.';

  @override
  String get auditEntry => 'الإدخال';

  @override
  String get fieldOutcome => 'النتيجة';

  @override
  String get fieldTargetId => 'معرّف الهدف';

  @override
  String get auditPlatformLevel => 'على مستوى المنصة';

  @override
  String get fieldActorRole => 'دور المنفّذ';

  @override
  String get fieldRequestId => 'معرّف الطلب';

  @override
  String get fieldEntryId => 'معرّف الإدخال';

  @override
  String get auditBefore => 'قبل';

  @override
  String get auditAfter => 'بعد';

  @override
  String get auditCatAppointmentType => 'نوع الموعد';

  @override
  String get auditCatBranch => 'الفرع';

  @override
  String get auditCatClinic => 'العيادة';

  @override
  String get auditCatClinicApplication => 'طلب العيادة';

  @override
  String get auditCatComplianceCredential => 'اعتماد الامتثال';

  @override
  String get auditCatComplianceEvidence => 'دليل الامتثال';

  @override
  String get auditCatComplianceItem => 'بند الامتثال';

  @override
  String get auditCatComplianceProfile => 'ملف الامتثال';

  @override
  String get auditCatCountry => 'الدولة';

  @override
  String get auditCatDoctor => 'الطبيب';

  @override
  String get auditCatDoctorAvailability => 'توفر الطبيب';

  @override
  String get auditCatInvitation => 'الدعوة';

  @override
  String get auditCatMember => 'العضو';

  @override
  String get auditCatPaymentEligibility => 'أهلية الدفع';

  @override
  String get auditCatPlatformUser => 'مستخدم المنصة';

  @override
  String get auditCatRole => 'الدور';

  @override
  String get auditCatScheduleException => 'استثناء في الجدول';

  @override
  String get auditCatStaff => 'الموظف';

  @override
  String get auditCatSubscription => 'الاشتراك';

  @override
  String get auditCatSubscriptionPlan => 'خطة الاشتراك';

  @override
  String get auditCatTaxPolicy => 'سياسة الضريبة';

  @override
  String get auditCatTenant => 'المستأجر';

  @override
  String minutesShort(Object minutes) {
    return '$minutes د';
  }

  @override
  String validationWholeNumberRange(int min, int max) {
    return 'أدخل عددًا صحيحًا من $min إلى $max.';
  }

  @override
  String apptTypeAudienceSpecialitiesOnly(String specialities) {
    return '$specialities فقط';
  }

  @override
  String apptTypeAudienceDoctorsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبيب فقط',
      many: '$count طبيبًا فقط',
      few: '$count أطباء فقط',
      two: 'طبيبان فقط',
      one: 'طبيب واحد فقط',
    );
    return '$_temp0';
  }

  @override
  String get apptTypeChooseSpeciality => 'اختر تخصصًا واحدًا على الأقل.';

  @override
  String get apptTypeChooseDoctor => 'اختر طبيبًا واحدًا على الأقل.';

  @override
  String get apptTypeNewTitle => 'نوع موعد جديد';

  @override
  String get apptTypeEditTitle => 'تعديل نوع الموعد';

  @override
  String get apptTypeDurationLabel => 'المدة (بالدقائق)';

  @override
  String get apptTypeBufferLabel => 'فاصل بعد الموعد (بالدقائق)';

  @override
  String get apptTypeFeeLabel => 'الرسوم الافتراضية (بالبيسة، اختياري)';

  @override
  String get apptTypeAvailableFor => 'متاح لـ';

  @override
  String get apptTypeAudienceTheseSpecialities => 'هذه التخصصات';

  @override
  String get apptTypeAudienceTheseDoctors => 'هؤلاء الأطباء';

  @override
  String get apptTypeNoSpecialities => 'لا يوجد طبيب له تخصص بعد.';

  @override
  String get apptTypeAudienceNote =>
      'لن يظهر هذا النوع للأطباء الآخرين عند الحجز. لا تتغير الحجوزات الحالية.';

  @override
  String get apptTypesSubtitle =>
      'أنواع الزيارات مع مدتها وفاصلها. تُبنى الفترات الزمنية منها.';

  @override
  String get apptTypesEmptyTitle => 'لا توجد أنواع مواعيد بعد';

  @override
  String get apptTypesEmptyMessage =>
      'أضف نوعًا مثل \"استشارة عامة\" قبل الحجز.';

  @override
  String get apptTypesNew => 'نوع جديد';

  @override
  String get apptTypeCreated => 'تم إنشاء نوع الموعد.';

  @override
  String get apptTypeUpdated => 'تم تحديث نوع الموعد.';

  @override
  String get apptTypeActivated => 'تم تفعيل نوع الموعد.';

  @override
  String get apptTypeDeactivated => 'تم إلغاء تفعيل نوع الموعد.';

  @override
  String apptTypeDurationWithBuffer(Object minutes, Object buffer) {
    return '$minutes د + فاصل $buffer د';
  }

  @override
  String get schedTitle => 'أوقات توفر الطبيب';

  @override
  String get schedSubtitle =>
      'الساعات الأسبوعية لكل فرع، والإجازات، والعطل، والأيام الخاصة.';

  @override
  String get schedSaved => 'تم حفظ الجدول.';

  @override
  String get schedSavedShort => 'تم الحفظ.';

  @override
  String get schedChooseBranchFirst => 'اختر فرعًا أولًا.';

  @override
  String get schedChooseBranch => 'اختر فرعًا.';

  @override
  String get schedBranchHolidayTitle => 'عطلة أو إغلاق الفرع';

  @override
  String get schedDoctorLeaveTitle => 'إجازة الطبيب أو ساعات خاصة';

  @override
  String get schedExceptionNote =>
      'لا تُلغى المواعيد الحالية في هذه الفترة: تُعرض في قائمة لتعيد جدولتها أو تلغيها بنفسك.';

  @override
  String get schedFirstDay => 'اليوم الأول';

  @override
  String get schedLastDayOptional => 'اليوم الأخير (اختياري)';

  @override
  String get schedOnlyFrom => 'فقط من (HH:MM، اختياري)';

  @override
  String get schedOnlyUntil => 'فقط حتى (HH:MM، اختياري)';

  @override
  String get schedSpecialDayHours => 'ساعات العمل ليوم خاص (09:00-13:00)';

  @override
  String schedAffectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موعد يحتاج إلى متابعة',
      many: '$count موعدًا يحتاج إلى متابعة',
      few: '$count مواعيد تحتاج إلى متابعة',
      two: 'موعدان يحتاجان إلى متابعة',
      one: 'موعد واحد يحتاج إلى متابعة',
    );
    return '$_temp0';
  }

  @override
  String get schedAffectedMessage =>
      'ما زالت محجوزة. افتح كل موعد لإعادة جدولته أو إلغائه.';

  @override
  String get schedLoadingDoctors => 'جارٍ تحميل الأطباء…';

  @override
  String get schedDoctorsLoadFailed => 'تعذّر تحميل الأطباء.';

  @override
  String get schedNoDoctorsYet => 'لا يوجد أطباء بعد.';

  @override
  String get schedNoDoctorsAtBranch => 'لا يوجد أطباء في هذا الفرع بعد.';

  @override
  String get schedChooseDoctorTitle => 'اختر طبيبًا';

  @override
  String get schedChooseDoctorMessage =>
      'اختر فرعًا وطبيبًا لعرض جدوله أو تعديله.';

  @override
  String get schedWeeklyTitle => 'الجداول الأسبوعية';

  @override
  String get schedNew => 'جدول جديد';

  @override
  String get schedNone => 'لا يوجد جدول بعد: لا يمكن الحجز مع هذا الطبيب.';

  @override
  String schedFrom(String branch, String from) {
    return '$branch · من $from';
  }

  @override
  String schedFromTo(String branch, String from, String to) {
    return '$branch · من $from إلى $to';
  }

  @override
  String schedDayHours(String day, String hours) {
    return '$day: $hours';
  }

  @override
  String get schedClosed => 'مغلق';

  @override
  String schedSessionsWithBreaks(String sessions, String breaks) {
    return '$sessions (استراحة $breaks)';
  }

  @override
  String schedDefaults(
    Object duration,
    Object buffer,
    Object perSlot,
    String timezone,
  ) {
    return 'افتراضيًا $duration د، فاصل $buffer د، $perSlot لكل فترة · $timezone';
  }

  @override
  String get schedEndTitle => 'إنهاء هذا الجدول؟';

  @override
  String get schedEndMessage =>
      'لن يعود الحجز مع الطبيب ممكنًا في هذه التواريخ. يُحفظ الجدول في السجل.';

  @override
  String get schedEndAction => 'إنهاء الجدول';

  @override
  String get schedEnded => 'تم إنهاء الجدول.';

  @override
  String get schedLeaveTitle => 'الإجازات والأيام الخاصة';

  @override
  String get schedAddLeave => 'إضافة إجازة';

  @override
  String get schedHolidaysTitle => 'عطل الفرع وإغلاقاته';

  @override
  String get schedAddHoliday => 'إضافة عطلة';

  @override
  String get schedNothingUpcoming => 'لا يوجد شيء قادم.';

  @override
  String schedExceptionDay(String type, String date) {
    return '$type: $date';
  }

  @override
  String schedExceptionDays(String type, String start, String end) {
    return '$type: من $start إلى $end';
  }

  @override
  String schedExceptionHours(String text, String hours) {
    return '$text ($hours)';
  }

  @override
  String get schedDeclaredByDoctor => 'أعلنه الطبيب';

  @override
  String get schedCancelEntryTitle => 'إلغاء هذا الإدخال؟';

  @override
  String get schedCancelEntryMessage =>
      'يصبح الحجز مع الطبيب متاحًا مجددًا في هذه التواريخ.';

  @override
  String get schedCancelEntryAction => 'إلغاء الإدخال';

  @override
  String get schedEntryCancelled => 'تم إلغاء الإدخال.';

  @override
  String get schedRangesInvalid => 'استخدم الصيغة 09:00-13:00, 17:00-20:00';

  @override
  String get schedNewWeekly => 'جدول أسبوعي جديد';

  @override
  String get schedEditWeekly => 'تعديل الجدول الأسبوعي';

  @override
  String get schedWeeklyHelp =>
      'اكتب كل يوم كفترات زمنية، مثل 09:00-13:00, 17:00-20:00. اترك اليوم فارغًا إذا لم يعمل الطبيب فيه. الأوقات بتوقيت الفرع.';

  @override
  String get schedSessions => 'فترات العمل';

  @override
  String get schedBreaks => 'الاستراحات';

  @override
  String get schedSlotMin => 'الفترة (د)';

  @override
  String get schedBufferMin => 'الفاصل (د)';

  @override
  String get schedPerSlot => 'لكل فترة';

  @override
  String get schedEffectiveFrom => 'ساري من (YYYY-MM-DD)';

  @override
  String get schedUntilOptional => 'حتى (اختياري)';

  @override
  String get schedSaveSchedule => 'حفظ الجدول';

  @override
  String get schedExceptionClinicHoliday => 'عطلة العيادة';

  @override
  String get schedExceptionBranchClosure => 'إغلاق الفرع';

  @override
  String get schedExceptionEmergency => 'عدم توفر طارئ';

  @override
  String get schedExceptionDoctorLeave => 'إجازة الطبيب';

  @override
  String get schedExceptionPersonalLeave => 'إجازة شخصية';

  @override
  String get schedExceptionSickLeave => 'إجازة مرضية';

  @override
  String get schedExceptionSpecialDay => 'يوم عمل خاص';

  @override
  String get queueDoctorSubtitle =>
      'مرضى اليوم لطبيب واحد: نداء وتخطٍّ وإكمال.';

  @override
  String get queueLive => 'مباشر';

  @override
  String get queueLiveTooltip => 'تتحدث الصفحة تلقائيًا كل بضع ثوانٍ.';

  @override
  String get queueRefreshNow => 'تحديث الآن';

  @override
  String get queueChooseDoctorMessage =>
      'اختر الفرع والطبيب الذي تريد إدارة طابوره.';

  @override
  String get queueNoShow => 'لم يحضر';

  @override
  String get queueNowServing => 'يُخدم الآن';

  @override
  String get queueNext => 'التالي';

  @override
  String get queueCallNext => 'نداء التالي';

  @override
  String get queueNextCalled => 'تم نداء المريض التالي.';

  @override
  String queueUpdatedAt(String time) {
    return 'آخر تحديث $time';
  }

  @override
  String get queueEmptyTitle => 'لم يسجّل أحد وصوله بعد';

  @override
  String get queueEmptyMessage =>
      'يظهر المرضى هنا بعد تسجيل الوصول أو عند الزيارة بدون موعد.';

  @override
  String queuePosition(Object position) {
    return 'الترتيب $position';
  }

  @override
  String get queuePriority => 'أولوية';

  @override
  String get queueReasonRecorded => 'يُسجَّل هذا في سجل الطابور.';

  @override
  String get queueActionCall => 'نداء';

  @override
  String get queueActionSkip => 'تخطٍّ';

  @override
  String get queueActionRecall => 'إعادة النداء';

  @override
  String get queueActionStart => 'بدء';

  @override
  String get queueActionRestore => 'استعادة';

  @override
  String get queueActionComplete => 'إكمال';

  @override
  String get queuePatientCalled => 'تم نداء المريض.';

  @override
  String get queuePatientSkipped => 'تم تخطي المريض.';

  @override
  String get queuePrioritySet => 'تم تعيين الأولوية.';

  @override
  String get queuePatientRecalled => 'تمت إعادة نداء المريض.';

  @override
  String get queueConsultationStarted => 'بدأت الاستشارة.';

  @override
  String get queuePatientRestored => 'عاد المريض إلى الطابور.';

  @override
  String get queueConsultationCompleted => 'اكتملت الاستشارة.';

  @override
  String get queueRemoved => 'تمت الإزالة من الطابور.';

  @override
  String get queueGivePriorityTitle => 'منح الأولوية؟';

  @override
  String get queueGivePriorityMessage => 'للحالات العاجلة فقط. يُسجَّل السبب.';

  @override
  String get queueGivePriority => 'منح الأولوية';

  @override
  String get queueRemoveTitle => 'الإزالة من الطابور؟';

  @override
  String get queueOpenQueue => 'فتح الطابور';

  @override
  String get boardSubtitle => 'مواعيد اليوم لكل طبيب في الفرع، أولًا بأول.';

  @override
  String get boardLiveTooltip => 'تتحدث اللوحة تلقائيًا كل بضع ثوانٍ.';

  @override
  String get boardChooseBranchTitle => 'اختر فرعًا';

  @override
  String get boardChooseBranchMessage =>
      'اختر فرعًا هنا أو في الشريط العلوي لعرض أطبائه ومرضاهم اليوم.';

  @override
  String boardTodayDate(String date) {
    return 'اليوم، $date';
  }

  @override
  String get boardYetToArrive => 'لم يصلوا بعد';

  @override
  String boardTotalSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String get boardTruncated =>
      'لدى هذا الفرع اليوم مواعيد أكثر مما تعرضه اللوحة. استخدم صفحة المواعيد للقائمة الكاملة.';

  @override
  String get boardNoDoctorsTitle => 'لا يوجد أطباء في هذا الفرع';

  @override
  String get boardNoDoctorsMessage => 'عيّن أطباء للفرع لعرض مواعيدهم هنا.';

  @override
  String boardDoctorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبيب · مرّر أفقيًا لرؤية كل طبيب',
      many: '$count طبيبًا · مرّر أفقيًا لرؤية كل طبيب',
      few: '$count أطباء · مرّر أفقيًا لرؤية كل طبيب',
      two: 'طبيبان · مرّر أفقيًا لرؤية كل منهما',
      one: 'طبيب واحد',
    );
    return '$_temp0';
  }

  @override
  String get boardPreviousDoctors => 'الأطباء السابقون';

  @override
  String get boardMoreDoctors => 'مزيد من الأطباء';

  @override
  String boardDoctorSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موعد اليوم',
      many: '$count موعدًا اليوم',
      few: '$count مواعيد اليوم',
      two: 'موعدان اليوم',
      one: 'موعد واحد اليوم',
      zero: 'لا مواعيد اليوم',
    );
    return '$name، $_temp0';
  }

  @override
  String apptBookedCount(int count) {
    return '$count محجوز';
  }

  @override
  String boardWaitingCount(int count) {
    return '$count في الانتظار';
  }

  @override
  String boardDoneCount(int count) {
    return '$count مكتمل';
  }

  @override
  String get boardNoAppointmentsToday => 'لا توجد مواعيد اليوم.';

  @override
  String boardWaitingPosition(Object position) {
    return 'في الانتظار · #$position';
  }

  @override
  String get boardLeftQueue => 'غادر الطابور';

  @override
  String get apptSubtitle =>
      'تقويم الحجوزات وقائمتها. تأتي الفترات والتعارضات من الخادم.';

  @override
  String get apptWalkIn => 'زيارة بدون موعد';

  @override
  String get apptViewDay => 'يوم';

  @override
  String get apptViewWeek => 'أسبوع';

  @override
  String get apptViewMonth => 'شهر';

  @override
  String get apptViewList => 'قائمة';

  @override
  String apptRangeLabel(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String get apptSearchLabel => 'ابحث عن مريض أو MRN أو مرجع';

  @override
  String get apptAttentionNote =>
      'تُعرض الحجوزات القادمة التي تتعارض مع إجازة أو عطلة. أعد جدولة كل منها أو ألغه.';

  @override
  String apptRangeTruncated(int count) {
    return 'تُعرض أول $count حجوزات. ضيّق النطاق أو صفِّ حسب الطبيب لرؤية البقية.';
  }

  @override
  String get apptNoAvailabilityInfo => 'لا توجد معلومات عن التوفر.';

  @override
  String get apptNotAvailable => 'غير متاح';

  @override
  String get apptNotAvailableDot => 'غير متاح.';

  @override
  String apptWorking(String ranges) {
    return 'ساعات العمل: $ranges';
  }

  @override
  String apptBreaksLine(String ranges) {
    return 'الاستراحات: $ranges';
  }

  @override
  String apptBlockedLine(String ranges) {
    return 'محجوب: $ranges';
  }

  @override
  String get apptNoOpenSlots => 'لا توجد فترات متاحة.';

  @override
  String get apptNoAppointmentsTitle => 'لا توجد مواعيد';

  @override
  String get apptNoAppointmentsMessage =>
      'لا توجد حجوزات لهذه الفترة وعوامل التصفية.';

  @override
  String apptToken(String token) {
    return 'رقم الدور $token';
  }

  @override
  String get apptNeedsAttentionTooltip => 'يحتاج إلى متابعة: الطبيب غير متاح';

  @override
  String get apptOverlapTooltip => 'يتداخل مع موعد آخر لهذا الطبيب';

  @override
  String apptWeekRowStatus(String line, String status) {
    return '$line ($status)';
  }

  @override
  String apptPickerSelected(String name, String mrn) {
    return 'المريض: $name · $mrn';
  }

  @override
  String get apptFindPatient => 'ابحث عن مريض (الاسم أو MRN أو الهاتف)';

  @override
  String get apptChangePatient => 'تغيير المريض';

  @override
  String get apptSearching => 'جارٍ البحث…';

  @override
  String get apptSearchFailed => 'فشل البحث.';

  @override
  String get apptNoPatientFound => 'لم يتم العثور على مريض.';

  @override
  String get apptRegisterNewPatient => 'تسجيل مريض جديد';

  @override
  String get apptNoFreeTimesToday =>
      'لم يتبقَّ وقت متاح اليوم، لذا يُعرض الغد. غيّر التاريخ لاختيار يوم آخر.';

  @override
  String get apptWalkInAdded => 'تمت إضافة زيارة بدون موعد';

  @override
  String get apptTokenLabel => 'رقم الدور';

  @override
  String apptSeenAround(String time, String doctor) {
    return 'يراه $doctor نحو الساعة $time';
  }

  @override
  String get apptWalkInTitle => 'مريض بدون موعد';

  @override
  String get apptWalkInSubtitle =>
      'يضيف المريض إلى طابور اليوم في أول فترة متاحة. لا يمكن تجاوز سعة يوم ممتلئ.';

  @override
  String get apptBookSubtitle =>
      'اختر المريض والطبيب والموعد. تأتي الأوقات المتاحة من الخادم.';

  @override
  String get apptStepPatient => '1. المريض';

  @override
  String get apptStepBranchDoctorType => '2. الفرع والطبيب والنوع';

  @override
  String get apptStepDateTime => '3. التاريخ والوقت';

  @override
  String get apptStepReview => '3. المراجعة';

  @override
  String get apptStepReviewConfirm => '4. المراجعة والتأكيد';

  @override
  String get apptLoadingBranches => 'جارٍ تحميل الفروع…';

  @override
  String get apptBranchesLoadFailed => 'تعذّر تحميل الفروع.';

  @override
  String get apptNoActiveBranches => 'لا توجد فروع نشطة بعد.';

  @override
  String get apptAddBranch => 'إضافة فرع';

  @override
  String get apptAddDoctor => 'إضافة طبيب';

  @override
  String get apptTypeField => 'نوع الموعد';

  @override
  String get apptLoadingTypes => 'جارٍ تحميل أنواع المواعيد…';

  @override
  String get apptTypesLoadFailed => 'تعذّر تحميل أنواع المواعيد.';

  @override
  String get apptNoTypesYet => 'لا توجد أنواع مواعيد بعد.';

  @override
  String get apptCreateType => 'إنشاء نوع موعد';

  @override
  String apptTypeWithDuration(String name, Object minutes) {
    return '$name ($minutes د)';
  }

  @override
  String get apptChooseAllToSeeTimes =>
      'اختر المريض والفرع والطبيب والنوع والتاريخ لعرض الأوقات.';

  @override
  String get apptNoFreeTimesOnDate => 'لا توجد أوقات متاحة في هذا التاريخ.';

  @override
  String apptReviewWalkIn(String patient) {
    return 'ستتم إضافة $patient إلى طابور اليوم.';
  }

  @override
  String apptReviewBooking(String patient, String date, String time) {
    return '$patient في $date الساعة $time.';
  }

  @override
  String get apptCompleteSteps => 'أكمل الخطوات أعلاه.';

  @override
  String get apptAddWalkIn => 'إضافة زيارة بدون موعد';

  @override
  String get apptConfirmBooking => 'تأكيد الحجز';

  @override
  String get apptCancelTitle => 'إلغاء الموعد؟';

  @override
  String get apptCancelCheckedInMessage =>
      'سجّل المريض وصوله. الإلغاء يزيله من الطابور.';

  @override
  String get apptCancelMessage =>
      'تصبح الفترة متاحة مجددًا. يبقى الحجز في السجل.';

  @override
  String get apptCancelAction => 'إلغاء الموعد';

  @override
  String get apptCancelled => 'تم إلغاء الموعد.';

  @override
  String get apptCreateInvoice => 'إنشاء فاتورة';

  @override
  String get apptConfirmed => 'تم تأكيد الموعد.';

  @override
  String get apptCheckIn => 'تسجيل الوصول';

  @override
  String get apptCheckedIn => 'تم تسجيل وصول المريض.';

  @override
  String get apptReschedule => 'إعادة الجدولة';

  @override
  String get apptMarkNoShow => 'تسجيل عدم الحضور';

  @override
  String get apptMarkNoShowTitle => 'تسجيل عدم الحضور؟';

  @override
  String get apptNoShowMessage => 'لم يحضر المريض. يتم تحرير الفترة.';

  @override
  String get apptMarkedNoShow => 'تم تسجيل عدم الحضور.';

  @override
  String get apptCompleted => 'اكتمل الموعد.';

  @override
  String get apptDoctorUnavailable =>
      'الطبيب غير متاح في هذا الوقت. أعد جدولة الموعد أو ألغه.';

  @override
  String get apptSectionAppointment => 'الموعد';

  @override
  String get apptReference => 'المرجع';

  @override
  String get apptWhen => 'الموعد';

  @override
  String get apptBookedVia => 'تم الحجز عبر';

  @override
  String get apptRescheduledTo => 'أُعيدت جدولته إلى';

  @override
  String get apptRescheduledFrom => 'أُعيدت جدولته من';

  @override
  String get apptRescheduledNote => 'أُعيدت جدولته';

  @override
  String get apptHistory => 'السجل';

  @override
  String get apptNoHistory => 'لا يوجد سجل بعد.';

  @override
  String get apptRescheduleTitle => 'إعادة جدولة الموعد';

  @override
  String apptRescheduleNow(String date, String time, String doctor) {
    return 'حاليًا: $date $time مع $doctor. يُحفظ الحجز القديم في السجل.';
  }

  @override
  String get apptDoctorNoTypes => 'لا يقدم هذا الطبيب أي نوع من المواعيد.';

  @override
  String apptTypeNotOffered(String type, String doctor) {
    return 'لا يقدم $doctor النوع $type. اختر نوعًا آخر للحجز الجديد.';
  }

  @override
  String get apptCurrentType => 'النوع الحالي';

  @override
  String get apptLoadingTimes => 'جارٍ تحميل الأوقات…';

  @override
  String get apptTimesLoadFailed => 'تعذّر تحميل الأوقات.';

  @override
  String get apptPatientTabIntro =>
      'الزيارات والحجوزات في هذه العيادة، الأحدث أولًا. لا تُعرض ملاحظات سريرية هنا.';

  @override
  String get apptBook => 'حجز';

  @override
  String get apptPatientNoBookings => 'لا توجد حجوزات لهذا المريض بعد.';

  @override
  String get apptSourceWalkIn => 'زيارة بدون موعد';

  @override
  String get apptSourcePatientApp => 'تطبيق المريض';

  @override
  String get apptSourceClinicAdmin => 'إدارة العيادة';

  @override
  String get apptSourceDoctor => 'الطبيب';

  @override
  String get apptSourceReception => 'الاستقبال';

  @override
  String get apptSourceQueue => 'الطابور';

  @override
  String get apptSourcePatient => 'المريض';

  @override
  String get apptSourceClinic => 'العيادة';

  @override
  String get apptSourceSystem => 'النظام';

  @override
  String get accessTabMembers => 'الأعضاء';

  @override
  String get accessTabRoles => 'الأدوار';

  @override
  String get accessTabMatrix => 'مصفوفة الصلاحيات';

  @override
  String get accessRolesSubtitle =>
      'يبدأ كل دور بالصلاحيات القياسية. يمكن للمالك إضافة صلاحيات أو إزالتها لكل دور؛ ولا يمكن تغيير دور المالك نفسه.';

  @override
  String get accessCustomised => 'مخصّص';

  @override
  String get accessYouCanAssign => 'يمكنك تعيينه';

  @override
  String get accessEditPermissions => 'تعديل الصلاحيات';

  @override
  String get accessRoleReset => 'أُعيد الدور إلى الصلاحيات القياسية';

  @override
  String get accessPermissionsSaved => 'تم حفظ الصلاحيات';

  @override
  String get accessReasonMin => 'اذكر سببًا (5 أحرف على الأقل).';

  @override
  String accessPermissionsOf(String role) {
    return 'صلاحيات $role';
  }

  @override
  String get accessDialogNote =>
      'تُطبَّق التغييرات على جميع من لديهم هذا الدور فورًا وتُسجَّل. لا يزال تدوين السجلات السريرية مقتصرًا على الطبيب.';

  @override
  String get accessOwnerOnly => 'للمالك فقط';

  @override
  String get accessAddedForClinic => 'أُضيف لهذه العيادة';

  @override
  String get accessRemovedForClinic => 'أُزيل لهذه العيادة';

  @override
  String get accessReasonLabel => 'سبب التغيير';

  @override
  String get accessUseStandard => 'استخدام الصلاحيات القياسية';

  @override
  String get accessMatrixSubtitle =>
      'ما يمكن لكل دور فعله. يفرضه الخادم على كل طلب.';

  @override
  String get accessPermission => 'الصلاحية';

  @override
  String get accessAllowed => 'مسموح';

  @override
  String get accessNotAllowed => 'غير مسموح';

  @override
  String get accessMembersSubtitle =>
      'الأشخاص الذين لديهم وصول إلى هذه العيادة. حساب Firebase الخاص بهم منفصل: إزالة الوصول هنا لا تحذفه أبدًا.';

  @override
  String get accessMembersEmptyTitle => 'لا يوجد أعضاء';

  @override
  String get accessMembersEmptyMessage => 'يظهر الأعضاء هنا بعد قبول الدعوات.';

  @override
  String accessYou(String name) {
    return '$name (أنت)';
  }

  @override
  String accessBranchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرع',
      many: '$count فرعًا',
      few: '$count فروع',
      two: 'فرعان',
      one: 'فرع واحد',
      zero: 'لا فروع',
    );
    return '$_temp0';
  }

  @override
  String accessMemberMeta(String role, String branches) {
    return '$role · $branches';
  }

  @override
  String get accessChangeRole => 'تغيير الدور';

  @override
  String get accessRoleUpdated => 'تم تحديث الدور.';

  @override
  String get accessBranchAccess => 'الوصول إلى الفروع';

  @override
  String get accessBranchAccessUpdated => 'تم تحديث الوصول إلى الفروع.';

  @override
  String get accessNewRole => 'الدور الجديد';

  @override
  String get refundsSubtitle =>
      'الطلبات والموافقات والمبالغ المُعادة. لا يعدّل الاسترداد الدفعة الأصلية أبدًا.';

  @override
  String get refundsEmptyTitle => 'لا توجد عمليات استرداد';

  @override
  String get refundsEmptyMessage => 'يُطلب الاسترداد من صفحة الدفعة.';

  @override
  String get refundAdvance => 'دفعة مقدمة';

  @override
  String refundTitle(String amount) {
    return 'استرداد $amount';
  }

  @override
  String get refundAdvanceCredit => 'رصيد مسبق';

  @override
  String get refundOriginalPayment => 'الدفعة الأصلية';

  @override
  String get refundRequestedAt => 'تاريخ الطلب';

  @override
  String get refundPaidBackBy => 'طريقة الإعادة';

  @override
  String get refundAttempts => 'المحاولات';

  @override
  String get refundFailure => 'سبب الفشل';

  @override
  String get refundApproved => 'تم اعتماد الاسترداد.';

  @override
  String get refundAbandon => 'التخلي عن الاسترداد';

  @override
  String get refundRejectTitle => 'رفض الاسترداد';

  @override
  String get refundRejectMessage => 'تبقى دفعة المريض كما هي.';

  @override
  String get refundRejected => 'تم رفض الاسترداد.';

  @override
  String get refundRetryPayout => 'إعادة محاولة الدفع';

  @override
  String get refundRecordPayout => 'تسجيل المبلغ المُعاد';

  @override
  String get refundRecordPayoutNote => 'سجّل كيف أُعيد المال فعلًا.';

  @override
  String get refundOutcome => 'النتيجة';

  @override
  String get refundFailureReason => 'سبب الفشل (إن فشل)';

  @override
  String get refundUpdated => 'تم تحديث الاسترداد.';

  @override
  String get expensesSubtitle => 'مصروفات العيادة والفروع مع الاعتماد.';

  @override
  String get expensesEmptyTitle => 'لا توجد مصروفات';

  @override
  String get expensesEmptyMessage => 'أضف مصروفًا لتتبّع إنفاق العيادة.';

  @override
  String get expenseNew => 'مصروف جديد';

  @override
  String get expenseCategories => 'الفئات';

  @override
  String get expenseNoVendor => 'بدون مورّد';

  @override
  String get expenseAddCategoryFirst => 'أضف فئة مصروفات أولًا.';

  @override
  String get expenseEdit => 'تعديل المصروف';

  @override
  String get expenseVendor => 'المورّد / المستفيد';

  @override
  String get expensePaymentMethod => 'طريقة الدفع';

  @override
  String get expenseReceiptRef => 'مرجع الإيصال / الفاتورة';

  @override
  String get expenseSavedDraft => 'تم حفظ المصروف كمسودة.';

  @override
  String get expenseUpdated => 'تم تحديث المصروف.';

  @override
  String get expenseClinicWide => 'على مستوى العيادة';

  @override
  String get expenseReceiptReference => 'مرجع الإيصال';

  @override
  String expensePaidBy(String date, String method) {
    return '$date عبر $method';
  }

  @override
  String get expenseSubmitForApproval => 'إرسال للاعتماد';

  @override
  String get expenseSubmitted => 'تم إرسال المصروف.';

  @override
  String get expenseApproved => 'تم اعتماد المصروف.';

  @override
  String get expenseRejectTitle => 'رفض المصروف';

  @override
  String get expenseRejectMessage => 'سيرى مقدّم الطلب السبب الذي تذكره.';

  @override
  String get expenseRejected => 'تم رفض المصروف.';

  @override
  String get expenseRecord => 'تسجيل';

  @override
  String get expenseCategoriesTitle => 'فئات المصروفات';

  @override
  String get expenseCategoriesSubtitle =>
      'الإيجار واللوازم والمرافق وغيرها، بالأسماء التي تستخدمها عيادتك.';

  @override
  String get expenseAddCategory => 'إضافة فئة';

  @override
  String get expenseCategoryAdded => 'تمت إضافة الفئة.';

  @override
  String get expenseNoCategories => 'لا توجد فئات';

  @override
  String get expenseNoCategoriesMessage => 'أضف الفئات التي تستخدمها عيادتك.';

  @override
  String financeAsOf(String date) {
    return 'حتى $date. التحصيلات هي الأموال المستلمة، وليست الربح.';
  }

  @override
  String get financePartialData => 'بيانات جزئية: ضيّق الفترة';

  @override
  String get financeCollected => 'المحصَّل';

  @override
  String get financeNetCollected => 'صافي المحصَّل';

  @override
  String get financeLast7Days => 'آخر 7 أيام';

  @override
  String get financeThisMonth => 'هذا الشهر';

  @override
  String get financeInvoiced => 'المفوتر';

  @override
  String get financeExpensesApproved => 'المصروفات المعتمدة';

  @override
  String get financeExpensesPaid => 'المصروفات المدفوعة';

  @override
  String financeOutstandingInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستحق ($count فاتورة)',
      many: 'مستحق ($count فاتورة)',
      few: 'مستحق ($count فواتير)',
      two: 'مستحق (فاتورتان)',
      one: 'مستحق (فاتورة واحدة)',
      zero: 'مستحق (لا فواتير)',
    );
    return '$_temp0';
  }

  @override
  String financeOverdueInvoices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر ($count فاتورة)',
      many: 'متأخر ($count فاتورة)',
      few: 'متأخر ($count فواتير)',
      two: 'متأخر (فاتورتان)',
      one: 'متأخر (فاتورة واحدة)',
      zero: 'متأخر (لا فواتير)',
    );
    return '$_temp0';
  }

  @override
  String get financePaymentMethodsMonth => 'طرق الدفع هذا الشهر';

  @override
  String get financeNoPaymentsMonth => 'لا توجد مدفوعات هذا الشهر.';

  @override
  String get financeBranchWiseMonth => 'حسب الفرع هذا الشهر';

  @override
  String get financeNoActivityMonth => 'لا يوجد نشاط هذا الشهر.';

  @override
  String financeBranchLine(String invoiced, String refunded) {
    return 'المفوتر $invoiced · المسترد $refunded';
  }

  @override
  String get financeDoctorRevenue => 'إيرادات الاستشارات حسب الطبيب (المفوترة)';

  @override
  String get financeNoConsultationLines => 'لم تُفوتر أي استشارات هذا الشهر.';

  @override
  String financeConsultationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استشارة',
      many: '$count استشارة',
      few: '$count استشارات',
      two: 'استشارتان',
      one: 'استشارة واحدة',
      zero: 'لا استشارات',
    );
    return '$_temp0';
  }

  @override
  String get financeOpenReports => 'فتح التقارير';

  @override
  String get financeServicesTitle => 'الخدمات والرسوم';

  @override
  String get financeServicesSubtitle =>
      'الأسعار والضرائب المستخدمة في الفوترة. تغيير السعر لا يغيّر أبدًا فاتورة معتمدة نهائيًا.';

  @override
  String get financeSearchServices => 'البحث في الخدمات';

  @override
  String get financeNoServices => 'لا توجد خدمات بعد';

  @override
  String get financeNoServicesMessage =>
      'أضف رسوم الاستشارة والرسوم الأخرى لبدء الفوترة.';

  @override
  String get financeNewService => 'خدمة جديدة';

  @override
  String get financeEditService => 'تعديل الخدمة';

  @override
  String get financeTaxRules => 'قواعد الضريبة';

  @override
  String financeServiceVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get financePriceHistory => 'سجل الأسعار';

  @override
  String financePriceVersion(String version, String amount) {
    return 'الإصدار $version · $amount';
  }

  @override
  String get financeServiceAdded => 'تمت إضافة الخدمة.';

  @override
  String get financeServiceUpdated => 'تم تحديث الخدمة.';

  @override
  String get financeNoTaxExempt => 'بدون ضريبة (معفى)';

  @override
  String get financeCurrentRule => 'القاعدة الحالية';

  @override
  String get financeTaxConfigNote =>
      'نسب الضريبة من إعدادات عيادتك. اطلب من محاسبك تأكيدها.';

  @override
  String get financeDefaultPrice => 'السعر الافتراضي';

  @override
  String get financeAmountInvalid => 'أدخل مبلغًا، مثل 500 أو 1250.50.';

  @override
  String get financeTaxRule => 'قاعدة الضريبة';

  @override
  String get financeLoadingTaxRules => 'جارٍ تحميل قواعد الضريبة…';

  @override
  String get financeTaxRulesFailed =>
      'تعذّر تحميل قواعد الضريبة؛ يمكن حفظ الخدمة بدون ضريبة.';

  @override
  String get serviceCategoryConsultation => 'استشارة';

  @override
  String get serviceCategoryFollowUp => 'استشارة متابعة';

  @override
  String get serviceCategoryRegistration => 'تسجيل';

  @override
  String get serviceCategoryProcedure => 'إجراء';

  @override
  String get serviceCategoryDiagnostic => 'تشخيص';

  @override
  String get serviceCategoryLaboratory => 'مختبر';

  @override
  String get serviceCategoryCustom => 'مخصص';

  @override
  String get financeTaxRulesSubtitle =>
      'لا يتضمن المنتج أي نسب ضريبية. أدخل المكوّنات التي تفرضها عيادتك واطلب تأكيدها من محاسبك أو مستشارك الضريبي.';

  @override
  String get financeNewTaxRule => 'قاعدة ضريبة جديدة';

  @override
  String get financeTaxRuleName => 'الاسم (مثلًا GST 18%)';

  @override
  String get financeFirstComponentName => 'اسم المكوّن الأول';

  @override
  String get financeFirstComponentRate => 'نسبة المكوّن الأول (%)';

  @override
  String get financeSecondComponentName => 'اسم المكوّن الثاني (اختياري)';

  @override
  String get financeSecondComponentRate => 'نسبة المكوّن الثاني (%)';

  @override
  String get financePricesAre => 'الأسعار';

  @override
  String get taxModeExclusive => 'غير شاملة للضريبة';

  @override
  String get taxModeInclusive => 'شاملة للضريبة';

  @override
  String get financeRatesInvalid => 'أدخل نسبًا مثل 9 أو 2.5.';

  @override
  String get financeTaxRuleAdded => 'تمت إضافة قاعدة الضريبة.';

  @override
  String get financeNoTaxRules => 'لا توجد قواعد ضريبة';

  @override
  String get financeNoTaxRulesMessage =>
      'تُفوتر الخدمات بدون ضريبة حتى تضيف قاعدة.';

  @override
  String get financePriceIncludesTax => 'السعر شامل للضريبة';

  @override
  String get financeTaxAddedToPrice => 'تُضاف الضريبة إلى السعر';

  @override
  String get financeReportCollections => 'التحصيلات';

  @override
  String get financeReportBranchWise => 'حسب الفرع';

  @override
  String get financeReportDoctorWise => 'حسب الطبيب';

  @override
  String get financeReportsSubtitle => 'يجمعها الخادم للفترة التي تختارها.';

  @override
  String get financeFromDate => 'من (YYYY-MM-DD)';

  @override
  String get financeToDate => 'إلى (YYYY-MM-DD)';

  @override
  String get financeDatesInvalid => 'استخدم تواريخ مثل 2026-06-01.';

  @override
  String get financeTooManyRecords =>
      'السجلات كثيرة جدًا لهذه الفترة. ضيّق التواريخ للحصول على أرقام كاملة.';

  @override
  String get financeByMethod => 'حسب الطريقة';

  @override
  String get financeByStatus => 'حسب الحالة';

  @override
  String get financeByCategory => 'حسب الفئة';

  @override
  String get financeAgeing => 'أعمار الديون';

  @override
  String get financeNoRecords => 'لا توجد سجلات في هذه الفترة.';

  @override
  String get reportColPeriod => 'الفترة';

  @override
  String get reportColInvoiceNumber => 'رقم الفاتورة';

  @override
  String get reportColPatientName => 'اسم المريض';

  @override
  String get reportColPatientMrn => 'رقم المريض MRN';

  @override
  String get reportColDaysOverdue => 'أيام التأخير';

  @override
  String get reportColInvoices => 'الفواتير';

  @override
  String get reportColCurrent => 'غير مستحقة بعد';

  @override
  String get reportColDays1to30 => '1–30 يومًا';

  @override
  String get reportColDays31to60 => '31–60 يومًا';

  @override
  String get reportColDays61to90 => '61–90 يومًا';

  @override
  String get reportColOver90 => 'أكثر من 90 يومًا';

  @override
  String get reportColApprovedAndPaid => 'معتمد ومدفوع';

  @override
  String get reportColRevenue => 'الإيرادات';

  @override
  String get reportColConsultations => 'الاستشارات';

  @override
  String get reportColAmountPaid => 'المبلغ المدفوع';

  @override
  String get reportColTotal => 'الإجمالي';

  @override
  String get reportColBranchName => 'الفرع';

  @override
  String get reportColDoctor => 'الطبيب';

  @override
  String commonRequiredMinChars(String label, int min) {
    return '$label مطلوب (على الأقل $min أحرف).';
  }

  @override
  String get complianceStatusEvidenceNeeded => 'مطلوب دليل';

  @override
  String get complianceStatusEvidenceApproved => 'تم اعتماد الدليل';

  @override
  String get complianceReadinessUnconfirmed =>
      'بانتظار أن يؤكد مراجع السجلات التي تنطبق على عيادتك.';

  @override
  String get complianceReadinessAwaitingLegal =>
      'لم يتحقق المستشار القانوني بعد من السجلات المنطبقة.';

  @override
  String get complianceReadinessIncomplete =>
      'لا تزال بعض المتطلبات بحاجة إلى دليل أو مراجعة.';

  @override
  String get complianceReadinessAllApproved =>
      'اعتمد مراجع جميع الأدلة المطلوبة. هذا ليس شهادة ولا استشارة قانونية.';

  @override
  String get complianceReadinessNoCountry =>
      'لم تُحدَّد دولة قانونية لعيادتك بعد. تواصل مع الدعم.';

  @override
  String get complianceValid => 'ساري';

  @override
  String get complianceExpiringSoon => 'ينتهي قريبًا';

  @override
  String get complianceNoEndDate => 'لم يُسجَّل تاريخ انتهاء';

  @override
  String get complianceVerifiedByReviewer => 'تحقق منه المراجع';

  @override
  String get complianceRejectedByReviewer => 'رفضه المراجع';

  @override
  String get complianceNotVerified => 'غير موثّق';

  @override
  String get complianceKindLicense => 'ترخيص';

  @override
  String get complianceKindRegistration => 'تسجيل';

  @override
  String get complianceKindCertificate => 'شهادة';

  @override
  String get complianceKindPolicy => 'سياسة';

  @override
  String get complianceKindAssessment => 'تقييم';

  @override
  String get complianceKindAgreement => 'اتفاقية';

  @override
  String get complianceKindOther => 'أخرى';

  @override
  String get complianceKindFacilityLicense => 'ترخيص المنشأة';

  @override
  String get complianceKindFacilityRegistration => 'تسجيل المنشأة';

  @override
  String get complianceKindPractitionerRegistration => 'تسجيل الممارس';

  @override
  String get complianceKindPractitionerLicense => 'ترخيص الممارس';

  @override
  String get complianceSubjectFacility => 'المنشأة';

  @override
  String get complianceSubjectPractitioner => 'الممارس';

  @override
  String get complianceSubjectPlatform => 'المنصة';

  @override
  String get complianceCategoryStatutory => 'نظامي';

  @override
  String get complianceCategoryContractual => 'تعاقدي';

  @override
  String get complianceCategoryPlatformControl => 'ضابط المنصة';

  @override
  String get complianceCategoryOptionalIntegration => 'تكامل اختياري';

  @override
  String get complianceSubtitle =>
      'أدلة السجلات التي تنطبق على عيادتك. يعتمد مراجع المنصة الأدلة.';

  @override
  String get complianceNoRegistersForCountry => 'لا توجد سجلات لدولتك بعد';

  @override
  String get complianceRegistersAppearHere =>
      'تظهر السجلات هنا بمجرد توفرها لدولتك.';

  @override
  String complianceVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get complianceValidatedByCounsel => 'تحقق منه المستشار القانوني';

  @override
  String get complianceNotValidatedByCounsel =>
      'لم يتحقق منه المستشار القانوني';

  @override
  String get complianceAppliesToClinic => 'ينطبق على عيادتك';

  @override
  String get complianceDoesNotApply => 'لا ينطبق';

  @override
  String get complianceApplicabilityNotConfirmed => 'لم يُؤكَّد الانطباق';

  @override
  String get complianceRecordedNotApply => 'سجّل مراجع أن هذا السجل لا ينطبق.';

  @override
  String get complianceMustConfirmApplies =>
      'يجب أن يؤكد مراجع انطباق هذا السجل قبل أن تتمكن من إضافة أدلة.';

  @override
  String get complianceNeededBeforeGoLive => 'مطلوب قبل التشغيل';

  @override
  String complianceExpiredOn(String date) {
    return 'انتهت صلاحيته في $date';
  }

  @override
  String complianceApprovalValidUntil(String date) {
    return 'الاعتماد ساري حتى $date';
  }

  @override
  String complianceValidUntil(String date) {
    return 'ساري حتى $date';
  }

  @override
  String get complianceRequirementChanged =>
      'تغيّر هذا المتطلب بعد اعتماده. يلزم دليل جديد.';

  @override
  String complianceReviewerNote(String note) {
    return 'ملاحظة المراجع: $note';
  }

  @override
  String get complianceUploadEvidence => 'رفع دليل';

  @override
  String get complianceUploadNewEvidence => 'رفع دليل جديد';

  @override
  String get complianceDownloadFile => 'تنزيل الملف';

  @override
  String get complianceFileDownloaded => 'تم تنزيل الملف.';

  @override
  String get complianceEvidenceSubmitted => 'تم تقديم الدليل للمراجعة.';

  @override
  String get complianceEnterExpiryDate => 'أدخل تاريخ انتهاء الصلاحية.';

  @override
  String get complianceDateFormatHint => 'استخدم الصيغة 2027-03-31.';

  @override
  String get complianceDocumentType => 'نوع المستند';

  @override
  String get complianceFieldTitle => 'العنوان';

  @override
  String get complianceEnterTitle => 'أدخل عنوانًا.';

  @override
  String get complianceDocumentNumberOptional => 'رقم المستند (اختياري)';

  @override
  String get complianceValidUntilField => 'ساري حتى (YYYY-MM-DD)';

  @override
  String get complianceValidUntilOptionalField =>
      'ساري حتى (اختياري، YYYY-MM-DD)';

  @override
  String get complianceChooseFile => 'اختيار ملف';

  @override
  String get complianceChangeFile => 'تغيير الملف';

  @override
  String get complianceFileTypesHint => 'PDF أو PNG أو JPEG، حتى 3 ميغابايت';

  @override
  String get complianceChooseAFile => 'اختر ملفًا.';

  @override
  String get complianceCredentialsAndLicences => 'الاعتمادات والتراخيص';

  @override
  String complianceValidCount(String count) {
    return 'سارية: $count';
  }

  @override
  String complianceExpiringSoonCount(String count) {
    return 'تنتهي قريبًا: $count';
  }

  @override
  String complianceExpiredCount(String count) {
    return 'منتهية: $count';
  }

  @override
  String complianceNotVerifiedCount(String count) {
    return 'غير موثّقة: $count';
  }

  @override
  String get complianceAddCredential => 'إضافة اعتماد';

  @override
  String get complianceCredentialSaved => 'تم حفظ الاعتماد.';

  @override
  String get complianceNoCredentialsYet => 'لم تُسجَّل أي اعتمادات بعد.';

  @override
  String get complianceNoCredentials => 'لا توجد اعتمادات مسجلة.';

  @override
  String complianceCredentialLine(String authority, String number) {
    return '$authority · رقم $number';
  }

  @override
  String complianceCredentialLineValid(
    String authority,
    String number,
    String date,
  ) {
    return '$authority · رقم $number · ساري حتى $date';
  }

  @override
  String get complianceAttachDocument => 'إرفاق مستند';

  @override
  String get complianceDocumentSubmitted => 'تم تقديم المستند للمراجعة.';

  @override
  String get complianceArchive => 'أرشفة';

  @override
  String get complianceArchiveCredentialTitle => 'أرشفة هذا الاعتماد؟';

  @override
  String get complianceArchiveCredentialMessage =>
      'لن تتم متابعته بعد الآن ولن يُصدر تنبيهات انتهاء الصلاحية.';

  @override
  String get complianceCredentialArchived => 'تمت أرشفة الاعتماد.';

  @override
  String get complianceEnterName => 'أدخل اسمًا.';

  @override
  String get complianceEnterAuthorityCode => 'أدخل رمز الجهة.';

  @override
  String get complianceEnterAuthorityName => 'أدخل اسم الجهة.';

  @override
  String get complianceEnterNumber => 'أدخل الرقم.';

  @override
  String get complianceAppliesTo => 'ينطبق على';

  @override
  String get complianceFacilityName => 'اسم المنشأة';

  @override
  String get compliancePractitionerName => 'اسم الممارس';

  @override
  String get complianceAuthorityCodeField => 'رمز الجهة (مثل DHA، NMC)';

  @override
  String get complianceIssuingAuthority => 'الجهة المُصدِرة';

  @override
  String get complianceLicenceNumber => 'رقم الترخيص أو التسجيل';

  @override
  String get complianceRegistersTitle => 'سجلات الامتثال';

  @override
  String get complianceRegistersSubtitle =>
      'سجلات الدول والولايات القضائية والجهات، والأدلة التي تقدمها العيادات بشأنها.';

  @override
  String get complianceSeedBaseline => 'إضافة السجلات الأساسية';

  @override
  String get complianceSeedDone =>
      'تم التحقق من السجلات الأساسية. لم تتغير السجلات الموجودة.';

  @override
  String get complianceEvidenceWaiting => 'أدلة بانتظار المراجعة';

  @override
  String get complianceNothingWaiting => 'لا يوجد شيء بانتظار المراجعة.';

  @override
  String get complianceCredentialDocument => 'مستند اعتماد';

  @override
  String complianceQueueSubtitle(String clinic, String when) {
    return 'العيادة $clinic · قُدِّم في $when';
  }

  @override
  String get complianceReview => 'مراجعة';

  @override
  String get complianceRegisters => 'السجلات';

  @override
  String get complianceNoRegistersYet => 'لا توجد سجلات بعد';

  @override
  String get complianceSeedToStart => 'أضف السجلات الأساسية للبدء.';

  @override
  String complianceRequirementsCount(int count, String authority) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$authority · $count متطلب',
      many: '$authority · $count متطلبًا',
      few: '$authority · $count متطلبات',
      two: '$authority · متطلبان',
      one: '$authority · متطلب واحد',
      zero: '$authority · لا متطلبات',
    );
    return '$_temp0';
  }

  @override
  String get complianceClinicTitle => 'امتثال العيادة';

  @override
  String get complianceApplicabilityMessage =>
      'يحدد هذا ما إذا كان السجل ينطبق على هذه العيادة. يُسجَّل مع السبب الذي تذكره.';

  @override
  String get complianceApplicabilityUpdated => 'تم تحديث الانطباق.';

  @override
  String get complianceApplies => 'ينطبق';

  @override
  String get complianceNotConfirmed => 'غير مؤكد';

  @override
  String get complianceConfirmApplies => 'تأكيد الانطباق';

  @override
  String get complianceConfirmAppliesTitle => 'تأكيد أن هذا السجل ينطبق؟';

  @override
  String get complianceMarkNotApplicable => 'وضع علامة غير منطبق';

  @override
  String get complianceMarkRegisterNaTitle =>
      'وضع علامة غير منطبق على هذا السجل؟';

  @override
  String get complianceResetUnknown => 'إعادة التعيين إلى غير معروف';

  @override
  String get complianceResetTitle => 'إعادة تعيين الانطباق؟';

  @override
  String get complianceRejectEvidenceTitle => 'رفض هذا الدليل؟';

  @override
  String get complianceRejectEvidenceMessage =>
      'ستطّلع العيادة على السبب ويمكنها رفع دليل جديد.';

  @override
  String get complianceReject => 'رفض';

  @override
  String get complianceApproveEvidenceTitle => 'اعتماد هذا الدليل؟';

  @override
  String get complianceApproveEvidenceMessage =>
      'لا تعتمد إلا بعد التحقق من المستند. ينتهي الاعتماد بانتهاء صلاحية المستند.';

  @override
  String get complianceApprove => 'اعتماد';

  @override
  String get complianceEvidenceApproved => 'تم اعتماد الدليل.';

  @override
  String get complianceEvidenceRejected => 'تم رفض الدليل.';

  @override
  String get complianceRecordedWithReason => 'يُسجَّل هذا مع السبب الذي تذكره.';

  @override
  String get complianceRequirementUpdated => 'تم تحديث المتطلب.';

  @override
  String get complianceMarkRequirementNaTitle =>
      'وضع علامة غير منطبق على هذا المتطلب؟';

  @override
  String get complianceAskEvidenceAgain => 'طلب الدليل مجددًا';

  @override
  String get complianceReopenTitle => 'إعادة فتح هذا المتطلب؟';

  @override
  String get complianceCredentials => 'الاعتمادات';

  @override
  String get complianceVerify => 'توثيق';

  @override
  String get complianceCredentialVerified => 'تم توثيق الاعتماد.';

  @override
  String get complianceRejectCredentialTitle => 'رفض هذا الاعتماد؟';

  @override
  String get complianceRejectCredentialMessage => 'ستطّلع العيادة على السبب.';

  @override
  String get complianceCredentialRejected => 'تم رفض الاعتماد.';

  @override
  String get planNoTrial => 'بدون فترة تجريبية';

  @override
  String planTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String planDoctorsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبيب',
      many: '$count طبيبًا',
      few: '$count أطباء',
      two: 'طبيبان',
      one: 'طبيب واحد',
      zero: 'لا أطباء',
    );
    return '$_temp0';
  }

  @override
  String planBranchesLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرع',
      many: '$count فرعًا',
      few: '$count فروع',
      two: 'فرعان',
      one: 'فرع واحد',
      zero: 'لا فروع',
    );
    return '$_temp0';
  }

  @override
  String planStaffLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موظف',
      many: '$count موظفًا',
      few: '$count موظفين',
      two: 'موظفان',
      one: 'موظف واحد',
      zero: 'لا موظفين',
    );
    return '$_temp0';
  }

  @override
  String planPatientsLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مريض',
      many: '$count مريضًا',
      few: '$count مرضى',
      two: 'مريضان',
      one: 'مريض واحد',
      zero: 'لا مرضى',
    );
    return '$_temp0';
  }

  @override
  String get planUnlimitedDoctors => 'أطباء بلا حدود';

  @override
  String get planUnlimitedBranches => 'فروع بلا حدود';

  @override
  String get planUnlimitedStaff => 'موظفون بلا حدود';

  @override
  String get planUnlimitedPatients => 'مرضى بلا حدود';

  @override
  String get planUnlimited => 'بلا حدود';

  @override
  String get planLimitMaxBranches => 'الحد الأقصى للفروع';

  @override
  String get planLimitMaxDoctors => 'الحد الأقصى للأطباء';

  @override
  String get planLimitMaxStaff => 'الحد الأقصى للموظفين';

  @override
  String get planLimitMaxPatients => 'الحد الأقصى للمرضى';

  @override
  String get planFeatureAppointments => 'المواعيد';

  @override
  String get planFeaturePatientManagement => 'إدارة المرضى';

  @override
  String get planFeatureDoctorWorkspace => 'مساحة عمل الطبيب';

  @override
  String get planFeaturePrescriptions => 'الوصفات الطبية';

  @override
  String get planFeatureBilling => 'الفوترة';

  @override
  String get planFeatureReports => 'التقارير';

  @override
  String get planFeatureLaboratory => 'المختبر';

  @override
  String get planFeaturePatientMobileApp => 'تطبيق المريض للجوال';

  @override
  String get planFeatureMultipleBranches => 'فروع متعددة';

  @override
  String get planFeatureAdvancedAnalytics => 'تحليلات متقدمة';

  @override
  String planPerInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'شهريًا',
      'yearly': 'سنويًا',
      'other': 'لكل $interval',
    });
    return '$_temp0';
  }

  @override
  String planPriceEveryInterval(String price, String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': '$price شهريًا',
      'yearly': '$price سنويًا',
      'other': '$price لكل $interval',
    });
    return '$_temp0';
  }

  @override
  String planPricePerLabel(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'monthly': 'السعر الشهري',
      'yearly': 'السعر السنوي',
      'other': 'السعر لكل $interval',
    });
    return '$_temp0';
  }

  @override
  String countOfTotal(int count, int total) {
    return '$count من $total';
  }

  @override
  String get plansTitle => 'خطط الاشتراك';

  @override
  String get plansSubtitle =>
      'كتالوج الخطط: السعر وحدود الاستخدام والميزات المضمّنة. يفرض الخادم هذه الحدود.';

  @override
  String get plansNounMany => 'خطط';

  @override
  String get plansNounOne => 'خطة';

  @override
  String get plansInCatalogue => 'الخطط في الكتالوج';

  @override
  String get plansActive => 'الخطط النشطة';

  @override
  String get plansInactive => 'الخطط غير النشطة';

  @override
  String get plansLiveSubscriptions => 'الاشتراكات السارية';

  @override
  String get fieldBilling => 'الفوترة';

  @override
  String get plansAllIntervals => 'كل الفترات';

  @override
  String get plansEmptyTitle => 'لا توجد خطط بعد';

  @override
  String get plansEmptyMessage =>
      'أنشئ خطة ثم فعّلها ليمكن تعيين المستأجرين لها.';

  @override
  String get planNew => 'خطة جديدة';

  @override
  String planRowSemantic(String name, String status) {
    return 'الخطة $name، $status';
  }

  @override
  String get fieldTrial => 'الفترة التجريبية';

  @override
  String get fieldLimits => 'الحدود';

  @override
  String get fieldFeatures => 'الميزات';

  @override
  String get fieldClinics => 'العيادات';

  @override
  String get fieldUpdated => 'آخر تحديث';

  @override
  String planVersionLabel(String version) {
    return 'الإصدار $version';
  }

  @override
  String get planPricingSection => 'التسعير والفوترة';

  @override
  String get fieldBillingInterval => 'فترة الفوترة';

  @override
  String get fieldCurrency => 'العملة';

  @override
  String get fieldTrialPeriod => 'الفترة التجريبية';

  @override
  String get planUsageLimits => 'حدود الاستخدام';

  @override
  String planIncludedCount(int count) {
    return 'مضمّنة ($count)';
  }

  @override
  String get planNoFeatures => 'لا توجد ميزات مضمّنة.';

  @override
  String planNotIncludedCount(int count) {
    return 'غير مضمّنة ($count)';
  }

  @override
  String get planRecordSection => 'السجل';

  @override
  String get fieldPlanId => 'معرّف الخطة';

  @override
  String get fieldVersion => 'الإصدار';

  @override
  String get fieldLastUpdated => 'آخر تحديث';

  @override
  String planIdSubtitle(String id) {
    return 'الخطة $id';
  }

  @override
  String get planDeactivateTitle => 'هل تريد إلغاء تفعيل الخطة؟';

  @override
  String get planDeactivateMessage =>
      'لن تتمكن الاشتراكات الجديدة من استخدام هذه الخطة. لا يمكن إلغاء تفعيل الخطط التي لها اشتراكات سارية.';

  @override
  String get planDeactivated => 'تم إلغاء تفعيل الخطة.';

  @override
  String get planActivated => 'تم تفعيل الخطة.';

  @override
  String get planClinicsOnPlan => 'العيادات على هذه الخطة';

  @override
  String get planFeaturesIncluded => 'الميزات المضمّنة';

  @override
  String get planNoLiveSubscriptions =>
      'لا توجد اشتراكات سارية تستخدم هذه الخطة.';

  @override
  String planClinicSemantic(String name) {
    return 'العيادة $name';
  }

  @override
  String get fieldSubscription => 'الاشتراك';

  @override
  String get planIncluded => 'مضمّنة';

  @override
  String get planNotIncluded => 'غير مضمّنة';

  @override
  String get planWholeNumber => 'أدخل عددًا صحيحًا (0 أو أكثر).';

  @override
  String get planPriceInvalid => 'أدخل المبلغ بالروبية، مثل 999.00.';

  @override
  String get formFixFields =>
      'بعض الحقول تحتاج إلى مراجعة. تحقّق من النموذج أعلاه.';

  @override
  String get planSaveFailed =>
      'تعذّر حفظ الخطة. تحقّق من قائمة الخطط قبل المحاولة مرة أخرى.';

  @override
  String get planEdit => 'تعديل الخطة';

  @override
  String get planEditSubtitle =>
      'يؤدي الحفظ إلى إنشاء إصدار جديد من الخطة. تحتفظ الاشتراكات الحالية بالشروط التي عُيّنت بها.';

  @override
  String get planNewSubtitle =>
      'تبدأ الخطط الجديدة غير نشطة. فعّل الخطة عندما تكون جاهزة للتعيين.';

  @override
  String get planDetailsSection => 'تفاصيل الخطة';

  @override
  String get planName => 'اسم الخطة';

  @override
  String get planNameInvalid => 'أدخل اسمًا (2–80 حرفًا).';

  @override
  String get planDescriptionHelper => 'يظهر لمشرفي المنصة عند تعيين الخطط.';

  @override
  String planPriceField(String currency) {
    return 'السعر ($currency)';
  }

  @override
  String get planTrialDaysField => 'الفترة التجريبية (أيام)';

  @override
  String get planTrialHelper => '0 لعدم وجود فترة تجريبية.';

  @override
  String get planLimitsHelp => 'اترك الحد فارغًا ليكون بلا حدود.';

  @override
  String get planCreate => 'إنشاء الخطة';

  @override
  String get labFlagLow => 'منخفض';

  @override
  String get labFlagHigh => 'مرتفع';

  @override
  String get labFlagAbnormal => 'غير طبيعي';

  @override
  String get labFlagCriticalLow => 'منخفض بشكل حرج';

  @override
  String get labFlagCriticalHigh => 'مرتفع بشكل حرج';

  @override
  String get labFlagCritical => 'حرج';

  @override
  String get labFlagUnitMismatch => 'الوحدة تختلف عن المرجع';

  @override
  String get labFlagNoRange => 'لا يوجد نطاق مرجعي';

  @override
  String get labFlagNormal => 'طبيعي';

  @override
  String get labTileOrdersToday => 'طلبات اليوم';

  @override
  String get labTileOpenOrders => 'الطلبات المفتوحة';

  @override
  String get labTileSamplesToCollect => 'عينات بانتظار الأخذ';

  @override
  String get labTileInProcessing => 'قيد المعالجة';

  @override
  String get labTileAwaitingVerification => 'بانتظار التحقق';

  @override
  String get labTileReportsPublished => 'التقارير المنشورة';

  @override
  String get labTileRecollections => 'عينات تحتاج إعادة أخذ';

  @override
  String get labTileSamplesRejected => 'العينات المرفوضة';

  @override
  String get labTileUrgentOpen => 'طلبات عاجلة أو طارئة مفتوحة';

  @override
  String get labDashboardSubtitle => 'أعداد مباشرة من طلبات المختبر والعينات.';

  @override
  String get labTruncated => 'تطابق طلبات كثيرة جدًا؛ تغطي الأرقام أحدثها فقط.';

  @override
  String get labDefinitions => 'التعريفات';

  @override
  String get labOrdersTitle => 'طلبات المختبر';

  @override
  String get labOrdersSubtitle => 'طلبات الأطباء ومكتب المختبر.';

  @override
  String get labOrderSearchHint => 'رقم الطلب (مطابق تمامًا)';

  @override
  String get labPriority => 'الأولوية';

  @override
  String get labOrdersEmptyTitle => 'لا توجد طلبات مختبر';

  @override
  String get labOrdersEmptyMessage =>
      'تظهر الطلبات هنا عندما يطلب طبيب أو المكتب تحاليل.';

  @override
  String get labNewOrder => 'طلب جديد';

  @override
  String get labPriorityRoutine => 'روتيني';

  @override
  String get labPriorityUrgent => 'عاجل';

  @override
  String get labPriorityEmergency => 'طارئ';

  @override
  String get labAddTestsFirst => 'أضف تحاليل إلى الكتالوج أولًا.';

  @override
  String labNewOrderFor(String patient) {
    return 'طلب جديد لـ $patient';
  }

  @override
  String get labCreateOrder => 'إنشاء الطلب';

  @override
  String get labTest => 'التحليل';

  @override
  String get labOrderCreated => 'تم إنشاء الطلب';

  @override
  String get labAccept => 'قبول';

  @override
  String get labRejectOrder => 'رفض هذا الطلب';

  @override
  String get labAddSample => 'إضافة عينة';

  @override
  String get labSampleAdded => 'تمت إضافة العينة';

  @override
  String get labVerifyResults => 'التحقق من النتائج';

  @override
  String get labReturnForCorrection => 'إعادة للتصحيح';

  @override
  String get labReturned => 'تمت الإعادة';

  @override
  String get labPublishReport => 'نشر التقرير';

  @override
  String get labReportPublished => 'تم نشر التقرير';

  @override
  String get labSubmitForVerification => 'إرسال للتحقق';

  @override
  String get labSubmittedForVerification => 'تم الإرسال للتحقق';

  @override
  String get labUploadExternal => 'رفع تقرير خارجي';

  @override
  String get labCancelOrder => 'إلغاء الطلب';

  @override
  String get labCancelThisOrder => 'إلغاء هذا الطلب';

  @override
  String get labOrderCancelled => 'تم إلغاء الطلب';

  @override
  String get labOrder => 'الطلب';

  @override
  String get labRequestedBy => 'طلبه';

  @override
  String get labDesk => 'مكتب المختبر';

  @override
  String get labCreated => 'تاريخ الإنشاء';

  @override
  String get labSource => 'المصدر';

  @override
  String get labExternalLab => 'مختبر خارجي';

  @override
  String get labInHouseLab => 'مختبر داخلي';

  @override
  String get labRejectedCancelled => 'مرفوض / ملغى';

  @override
  String get labTests => 'التحاليل';

  @override
  String get labFastingRequired => 'يتطلب الصيام';

  @override
  String get labEnterResults => 'إدخال النتائج';

  @override
  String get labSamples => 'العينات';

  @override
  String get labNoSamples => 'لا توجد عينات بعد.';

  @override
  String get labReportUploaded =>
      'تم رفع التقرير. يجب أن يراجعه زميل قبل نشره.';

  @override
  String get labResultsSavedDraft => 'تم حفظ النتائج كمسودة';

  @override
  String labCollectSample(String number) {
    return 'أخذ العينة $number';
  }

  @override
  String get labRecordCollection => 'تسجيل أخذ العينة';

  @override
  String get labCollectNote =>
      'تحقّق من هوية المريض أولًا: اطلب منه تأكيد اسمه وأدخل رقم المريض المطبوع على بطاقته.';

  @override
  String get labConfirmMrn => 'رقم المريض (لتأكيد الهوية)';

  @override
  String get labSampleLabel => 'ملصق العينة / الباركود';

  @override
  String get labSampleCollectedMsg => 'تم أخذ العينة';

  @override
  String labRejectSampleTitle(String number) {
    return 'رفض العينة $number';
  }

  @override
  String get labRejectSample => 'رفض العينة';

  @override
  String get labSampleRejectedMsg => 'تم رفض العينة. يلزم إعادة أخذها.';

  @override
  String labSampleLabelValue(String identifier) {
    return 'الملصق $identifier';
  }

  @override
  String labSampleCollectedAt(String date) {
    return 'أُخذت في $date';
  }

  @override
  String get labCollect => 'أخذ العينة';

  @override
  String get labRecollectionRequested => 'تم طلب إعادة أخذ العينة';

  @override
  String get labRequestRecollection => 'طلب إعادة أخذ العينة';

  @override
  String labMustBeNumber(String name) {
    return 'يجب أن تكون قيمة $name رقمًا.';
  }

  @override
  String get labEnterOneValue => 'أدخل قيمة واحدة على الأقل.';

  @override
  String labResultsTitle(String test) {
    return 'النتائج: $test';
  }

  @override
  String get labSaveDraft => 'حفظ كمسودة';

  @override
  String get labResults => 'النتائج';

  @override
  String get labAmend => 'تعديل';

  @override
  String labAmendedRevision(String revision, String reason) {
    return 'معدَّلة: المراجعة $revision. $reason';
  }

  @override
  String get labNoRangeConfigured => 'لم يُضبط نطاق مرجعي';

  @override
  String labRangeUpTo(String high) {
    return 'حتى $high';
  }

  @override
  String labRangeFrom(String low) {
    return 'من $low';
  }

  @override
  String labReferenceRange(String range) {
    return 'المرجع $range';
  }

  @override
  String labReferenceRangeWithSource(String range, String source) {
    return 'المرجع $range ($source)';
  }

  @override
  String get labAmendWhy => 'لماذا يتم تعديل هذا؟';

  @override
  String get labAmendNote =>
      'تُحفظ القيم السابقة. يجب أن يتحقق شخص آخر من النتائج المعدّلة قبل إعادة نشر التقرير.';

  @override
  String get labAmendmentSaved => 'تم حفظ التعديل. يلزم التحقق.';

  @override
  String labReportVersion(String number, String version) {
    return '$number · الإصدار $version';
  }

  @override
  String get labNotReviewed => 'لم تراجعه هذه العيادة بعد';

  @override
  String labPublishedAt(String date) {
    return 'نُشر في $date';
  }

  @override
  String get labReportDownloaded => 'تم تنزيل التقرير';

  @override
  String get labTestsTitle => 'تحاليل المختبر';

  @override
  String get labTestsSubtitle =>
      'الكتالوج. تحدد هذه العيادة النطاقات المرجعية ويُذكر مصدرها دائمًا.';

  @override
  String get labTestSearchHint => 'اسم التحليل';

  @override
  String get labNoTests => 'لا توجد تحاليل بعد';

  @override
  String get labNoTestsMessage => 'أضف التحاليل التي يقدمها مختبرك.';

  @override
  String get labAddTest => 'إضافة تحليل';

  @override
  String labTurnaroundHours(String hours) {
    return '$hours س';
  }

  @override
  String get labCategoryHematology => 'أمراض الدم';

  @override
  String get labCategoryBiochemistry => 'الكيمياء الحيوية';

  @override
  String get labCategoryClinicalPathology => 'علم الأمراض السريري';

  @override
  String get labCategoryMicrobiology => 'الأحياء الدقيقة';

  @override
  String get labCategorySerology => 'علم الأمصال';

  @override
  String get labCategoryImmunology => 'علم المناعة';

  @override
  String get labCategoryOther => 'أخرى';

  @override
  String get labSampleBlood => 'دم';

  @override
  String get labSampleSerum => 'مصل';

  @override
  String get labSamplePlasma => 'بلازما';

  @override
  String get labSampleUrine => 'بول';

  @override
  String get labSampleStool => 'براز';

  @override
  String get labSampleSwab => 'مسحة';

  @override
  String get labSampleSputum => 'بلغم';

  @override
  String get labSampleTissue => 'نسيج';

  @override
  String get labSampleCsf => 'السائل الدماغي الشوكي (CSF)';

  @override
  String get labAddTestTitle => 'إضافة تحليل مخبري';

  @override
  String get labAddTestNote =>
      'يضيف هذا النموذج تحليلًا بقيمة مقاسة واحدة. استخدم حقول النطاق المرجعي فقط بأرقام اعتمدها مختبرك.';

  @override
  String get labCode => 'الرمز';

  @override
  String get labSampleType => 'نوع العينة';

  @override
  String get labTurnaround => 'مدة الإنجاز (ساعات)';

  @override
  String labPrice(String currency) {
    return 'السعر ($currency)';
  }

  @override
  String get labMeasuredValueName => 'اسم القيمة المقاسة';

  @override
  String get labUnit => 'الوحدة';

  @override
  String get labReferenceLow => 'الحد الأدنى المرجعي';

  @override
  String get labReferenceHigh => 'الحد الأعلى المرجعي';

  @override
  String get labReferenceSource => 'مصدر المرجع';

  @override
  String get labTurnaroundWhole => 'يجب أن تكون مدة الإنجاز عددًا صحيحًا.';

  @override
  String get labTestAdded => 'تمت إضافة التحليل';

  @override
  String get labExternalTitle => 'المختبرات الخارجية';

  @override
  String get labExternalSubtitle =>
      'مختبرات تجري تحاليل لا تجريها هذه العيادة. تُوسم تقاريرها بأنها خارجية.';

  @override
  String get labAddLaboratory => 'إضافة مختبر';

  @override
  String get labAddExternalTitle => 'إضافة مختبر خارجي';

  @override
  String get labContactPerson => 'جهة الاتصال';

  @override
  String get labLaboratoryAdded => 'تمت إضافة المختبر';

  @override
  String get labNoExternal => 'لا توجد مختبرات خارجية بعد.';

  @override
  String get addressSection => 'العنوان';

  @override
  String get addressLine1 => 'سطر العنوان 1';

  @override
  String get addressLine2 => 'سطر العنوان 2';

  @override
  String get addressCity => 'المدينة';

  @override
  String get addressState => 'الولاية';

  @override
  String get addressPostalCode => 'الرمز البريدي / PIN';

  @override
  String get addressPinCode => 'الرمز البريدي';

  @override
  String get branchesSubtitle => 'مواقع عيادتك. تحدد الحدود حسب اشتراكك.';

  @override
  String get branchesSearchHint => 'البحث بالاسم أو الرمز';

  @override
  String get branchesEmptyTitle => 'لا توجد فروع بعد';

  @override
  String get branchesEmptyMessage =>
      'أنشئ فرعك الأول لبدء تعيين الأطباء والموظفين.';

  @override
  String get branchNew => 'فرع جديد';

  @override
  String branchCodeLine(String code, String id) {
    return 'الرمز $code · $id';
  }

  @override
  String get branchDeactivateTitle => 'إلغاء تفعيل الفرع؟';

  @override
  String get branchDeactivateMessage =>
      'يبقى الفرع مسجّلًا مع سجله لكن لا يمكن استخدامه بعد الآن. تحتاج العيادة إلى فرع نشط واحد على الأقل.';

  @override
  String get branchDeactivated => 'تم إلغاء تفعيل الفرع.';

  @override
  String get branchActivated => 'تم تفعيل الفرع.';

  @override
  String get branchTimeZone => 'المنطقة الزمنية';

  @override
  String get branchClinicDefault => 'إعداد العيادة الافتراضي';

  @override
  String get branchOperatingHours => 'ساعات العمل';

  @override
  String get branchUsesClinicHours => 'يستخدم ساعات عمل العيادة.';

  @override
  String branchDoctorsCount(int count) {
    return 'الأطباء ($count)';
  }

  @override
  String get branchNoDoctors => 'لا يوجد أطباء معيّنون.';

  @override
  String branchStaffCount(int count) {
    return 'الموظفون ($count)';
  }

  @override
  String get branchNoStaff => 'لا يوجد موظفون معيّنون.';

  @override
  String get branchEditTitle => 'تعديل الفرع';

  @override
  String get branchName => 'اسم الفرع';

  @override
  String get branchCode => 'رمز الفرع';

  @override
  String get branchCodeInvalid => 'استخدم من 2 إلى 12 حرفًا أو رقمًا أو شرطة.';

  @override
  String get branchOwnHours => 'لهذا الفرع ساعات عمل خاصة';

  @override
  String get branchOwnHoursHelp => 'وإلا فإنه يتبع ساعات عمل العيادة.';

  @override
  String get branchCreate => 'إنشاء الفرع';

  @override
  String get branchTypeMain => 'رئيسي';

  @override
  String get branchTypeSatellite => 'فرعي';

  @override
  String get branchTypeClinic => 'عيادة';

  @override
  String get branchTypeDiagnostic => 'تشخيصي';

  @override
  String get branchTypeOther => 'آخر';

  @override
  String get clinicTypeGeneralMedicine => 'الطب العام';

  @override
  String get clinicTypePaediatrics => 'طب الأطفال';

  @override
  String get clinicTypeDentistry => 'طب الأسنان';

  @override
  String get clinicTypeDermatology => 'الأمراض الجلدية';

  @override
  String get clinicTypeGynaecology => 'أمراض النساء';

  @override
  String get clinicTypePhysiotherapy => 'العلاج الطبيعي';

  @override
  String get clinicTypeMultiSpecialty => 'متعدد التخصصات';

  @override
  String get clinicTypeOther => 'أخرى';

  @override
  String get clinicProfileEditTitle => 'تعديل ملف العيادة';

  @override
  String get clinicProfileEditSubtitle =>
      'لا يمكن تعديل الهوية والملكية وحالة التحقق هنا.';

  @override
  String get clinicProfileLogoUpdated => 'تم تحديث الشعار.';

  @override
  String get clinicProfileLogo => 'الشعار';

  @override
  String get clinicProfileUploadLogo => 'رفع الشعار';

  @override
  String get clinicProfileChangeLogo => 'تغيير الشعار';

  @override
  String get clinicProfileLogoHelp => 'PNG أو JPEG أو WebP، بحد أقصى 512 KB.';

  @override
  String get clinicProfileClinic => 'العيادة';

  @override
  String get clinicProfileName => 'اسم العيادة';

  @override
  String get clinicProfileSpecialities => 'التخصصات (مفصولة بفواصل)';

  @override
  String get clinicProfileWebsite => 'الموقع الإلكتروني';

  @override
  String get clinicProfileContact => 'التواصل';

  @override
  String get clinicProfileAltEmail => 'بريد إلكتروني بديل';

  @override
  String get clinicProfileAltPhone => 'هاتف بديل';

  @override
  String get settingsTimeZoneRequired => 'اختر المنطقة الزمنية للعيادة.';

  @override
  String get settingsSaved => 'تم حفظ الإعدادات.';

  @override
  String get settingsSubtitleEdit =>
      'الإعدادات الإقليمية وساعات العمل. يمكن للفروع تجاوز ساعات العمل.';

  @override
  String get settingsSubtitleView =>
      'يمكنك عرض هذه الإعدادات؛ ولا يمكن تغييرها إلا لمالكي العيادة ومديريها.';

  @override
  String get settingsChooseTimeZone =>
      'اختر المنطقة الزمنية لعيادتك. لا يتم افتراضها أبدًا.';

  @override
  String get settingsRegional => 'الإعدادات الإقليمية';

  @override
  String get settingsCurrency => 'العملة';

  @override
  String get settingsCurrencyHelp => 'تُحدَّد حسب بلد العيادة.';

  @override
  String get settingsDefaultAppointment => 'مدة الموعد الافتراضية (بالدقائق)';

  @override
  String get settingsDefaultConsultation =>
      'مدة الاستشارة الافتراضية (بالدقائق)';

  @override
  String get settingsDoctorPolicy => 'سياسة الأطباء';

  @override
  String get settingsRequireRegistration => 'اشتراط رقم تسجيل طبي لكل طبيب';

  @override
  String get settingsWeeklyHours => 'ساعات العمل الأسبوعية';

  @override
  String get settingsHolidays => 'العطلات';

  @override
  String get settingsAddHoliday => 'إضافة عطلة';

  @override
  String get settingsNoHolidays => 'لا توجد عطلات.';

  @override
  String get settingsHolidayName => 'اسم العطلة';

  @override
  String get settingsHolidayNameHint => 'مثال: يوم الجمهورية';

  @override
  String get settingsRemoveHoliday => 'إزالة العطلة';

  @override
  String get settingsSpecialDays => 'أيام عمل استثنائية';

  @override
  String get settingsAddDay => 'إضافة يوم';

  @override
  String get settingsNoSpecialDays =>
      'لا يوجد. الأيام الاستثنائية هي أيام عمل لمرة واحدة، مثل مخيم يوم الأحد (من 10:00 إلى 13:00 افتراضيًا).';

  @override
  String get settingsRemoveSpecialDay => 'إزالة اليوم الاستثنائي';

  @override
  String get settingsSave => 'حفظ الإعدادات';

  @override
  String get languageNameEn => 'الإنجليزية';

  @override
  String get languageNameHi => 'الهندية';

  @override
  String get languageNameMr => 'الماراثية';

  @override
  String get languageNameTa => 'التاميلية';

  @override
  String get languageNameTe => 'التيلوغوية';

  @override
  String get languageNameBn => 'البنغالية';

  @override
  String get languageNameGu => 'الغوجاراتية';

  @override
  String get languageNameKn => 'الكنادية';

  @override
  String get languageNameMl => 'المالايالامية';

  @override
  String get languageNamePa => 'البنجابية';

  @override
  String get patientTabOverview => 'نظرة عامة';

  @override
  String get patientTabHistory => 'التاريخ الطبي';

  @override
  String get patientTabAllergies => 'الحساسية';

  @override
  String get patientTabMedications => 'الأدوية';

  @override
  String get patientTabAlerts => 'التنبيهات';

  @override
  String get patientTabConsent => 'الموافقة';

  @override
  String get patientTabDocuments => 'المستندات';

  @override
  String get patientTabIdentity => 'الهوية';

  @override
  String get patientTabAudit => 'التدقيق';

  @override
  String patientHeaderSubtitle(String mrn, String birth, String sex) {
    return '$mrn · $birth · $sex';
  }

  @override
  String get patientBilling => 'الفوترة';

  @override
  String get patientArchive => 'أرشفة';

  @override
  String get patientActivated => 'تم تفعيل المريض.';

  @override
  String get patientDeactivated => 'تم إلغاء تفعيل المريض.';

  @override
  String get patientDeactivateTitle => 'إلغاء تفعيل المريض؟';

  @override
  String get patientDeactivateMessage => 'يُحتفظ بالسجل وتاريخه.';

  @override
  String get patientArchived => 'تمت أرشفة المريض.';

  @override
  String get patientArchiveTitle => 'أرشفة المريض؟';

  @override
  String get patientArchiveMessage =>
      'تبقى السجلات المؤرشفة محفوظة، لكن لا يمكن تعديلها أو إعادة تفعيلها.';

  @override
  String patientAlertLine(String title, String message) {
    return '$title: $message';
  }

  @override
  String get patientNoAllergyInfo =>
      'لا توجد معلومات حساسية مسجلة. وهذا لا يعني أن المريض ليست لديه حساسية معروفة.';

  @override
  String patientAllergyBanner(String list) {
    return 'الحساسية: $list';
  }

  @override
  String patientAllergySevere(String allergen) {
    return '$allergen (شديدة)';
  }

  @override
  String patientAllergyUnverified(String allergen) {
    return '$allergen (غير مؤكدة)';
  }

  @override
  String patientAllergySevereUnverified(String allergen) {
    return '$allergen (شديدة) (غير مؤكدة)';
  }

  @override
  String get patientPersonalInformation => 'المعلومات الشخصية';

  @override
  String get patientUnknownBranch => 'فرع غير معروف';

  @override
  String get patientClinicId => 'معرّف العيادة';

  @override
  String get patientMobileApp => 'تطبيق الجوال';

  @override
  String get patientNotLinked => 'غير مرتبط';

  @override
  String get patientLastUpdated => 'آخر تحديث';

  @override
  String get patientContactAndAddress => 'الاتصال والعنوان';

  @override
  String get patientLanguage => 'اللغة';

  @override
  String get patientPreferredContactShort => 'طريقة الاتصال المفضلة';

  @override
  String get patientGuardian => 'ولي الأمر';

  @override
  String get patientVerification => 'التحقق';

  @override
  String patientVerifiedByStaff(String method) {
    return 'تحقق منه الموظفون ($method)';
  }

  @override
  String get patientNotVerified => 'لم يُتحقق منه';

  @override
  String get patientEmergencyContacts => 'جهات اتصال الطوارئ';

  @override
  String get patientNoEmergencyContact => 'لا توجد جهة اتصال طوارئ مسجلة.';

  @override
  String patientEmergencyContactName(String name, String relationship) {
    return '$name ($relationship)';
  }

  @override
  String patientEmergencyContactPreferred(String name, String relationship) {
    return '$name ($relationship) · المفضّل';
  }

  @override
  String get patientAddContact => 'إضافة جهة اتصال';

  @override
  String get patientReplaceMainContact => 'استبدال جهة الاتصال الرئيسية';

  @override
  String get patientEmergencyContact => 'جهة اتصال الطوارئ';

  @override
  String get patientEmergencyContactSaved => 'تم حفظ جهة اتصال الطوارئ.';

  @override
  String patientSourceLabel(String source) {
    return 'المصدر: $source';
  }

  @override
  String get patientVerifiedByClinician => 'تحقق منه الطبيب';

  @override
  String get patientRecordWhereFrom => 'ما مصدر هذه المعلومات؟';

  @override
  String get patientRecordUpdateNote =>
      'تغيير هذا يلغي تحقق الطبيب منه. يُحتفظ بالنسخة السابقة.';

  @override
  String get patientUpdated => 'تم التحديث.';

  @override
  String get patientRecordLoadError => 'تعذّر تحميل هذه المعلومات';

  @override
  String get patientNothingRecorded => 'لم يُسجَّل شيء بعد';

  @override
  String get patientMarkVerified => 'تعليم كمُتحقَّق منه';

  @override
  String get patientMarkedVerified => 'تم التعليم كمُتحقَّق منه.';

  @override
  String get actionLoadMore => 'تحميل المزيد';

  @override
  String get patientHistoryAdd => 'إضافة سجل تاريخ مرضي';

  @override
  String get patientHistoryUpdate => 'تحديث سجل التاريخ المرضي';

  @override
  String get patientHistoryAdded => 'تمت إضافة سجل التاريخ المرضي.';

  @override
  String get patientHistoryNone =>
      'لم يُسجَّل أي تاريخ مرضي. وهذا لا يؤكد عدم وجوده.';

  @override
  String get patientHistoryIntro =>
      'الحالات المرضية والعمليات الجراحية ومرات الدخول إلى المستشفى والتاريخ العائلي وتاريخ التطعيم.';

  @override
  String patientHistoryRelative(String category, String relative) {
    return '$category · $relative';
  }

  @override
  String patientHistorySince(String text, String date) {
    return '$text · منذ $date';
  }

  @override
  String get patientFieldCategory => 'الفئة';

  @override
  String get patientFieldConditionProcedure => 'الحالة / الإجراء / اللقاح';

  @override
  String get patientFieldRelative => 'القريب (التاريخ العائلي)';

  @override
  String get patientFieldOnsetDate => 'تاريخ البدء';

  @override
  String get patientFieldResolvedDate => 'تاريخ الشفاء';

  @override
  String get patientFieldEventDate => 'تاريخ الإجراء / التطعيم';

  @override
  String get patientFieldProvider => 'المستشفى / الجرّاح / مقدّم الرعاية';

  @override
  String get patientAllergyAdd => 'إضافة حساسية';

  @override
  String get patientAllergyUpdate => 'تحديث الحساسية';

  @override
  String get patientAllergyAdded => 'تمت إضافة الحساسية.';

  @override
  String get patientAllergyNone =>
      'لم تُسجَّل أي حساسية. وهذا لا يؤكد عدم وجودها.';

  @override
  String get patientAllergyNote =>
      'تبقى الحساسية الجديدة \"غير مؤكدة\" حتى يتحقق منها الطبيب.';

  @override
  String get patientAllergyIntro =>
      'غياب السجل لا يعني عدم وجود حساسية معروفة.';

  @override
  String patientAllergySubtitle(String category, String severity) {
    return '$category · الشدة $severity';
  }

  @override
  String get patientFieldAllergen => 'مسبّب الحساسية';

  @override
  String get patientFieldReaction => 'رد الفعل';

  @override
  String get patientFieldSeverity => 'الشدة';

  @override
  String get patientMedicationAdd => 'إضافة دواء';

  @override
  String get patientMedicationUpdate => 'تحديث الدواء';

  @override
  String get patientMedicationAdded => 'تمت إضافة الدواء.';

  @override
  String get patientMedicationNone =>
      'لم يُسجَّل أي دواء. وهذا لا يؤكد عدم وجوده.';

  @override
  String get patientMedicationNote =>
      'هذا سجل للأدوية وليس وصفة طبية. تأتي الوصفات لاحقًا.';

  @override
  String get patientMedicationIntro =>
      'الأدوية التي تناولها المريض أو يتناولها، كما أُبلغ عنها أو سُجّلت.';

  @override
  String get patientFieldMedicine => 'الدواء';

  @override
  String get patientFieldGenericName => 'الاسم العلمي';

  @override
  String get patientFieldStrength => 'التركيز';

  @override
  String get patientFieldDosage => 'الجرعة';

  @override
  String get patientFieldRoute => 'طريقة الإعطاء';

  @override
  String get patientFieldFrequency => 'عدد المرات';

  @override
  String get patientFieldStartDate => 'تاريخ البدء';

  @override
  String get patientFieldEndDate => 'تاريخ الانتهاء';

  @override
  String get patientFieldPrescriber => 'وصفه';

  @override
  String get patientAlertAdd => 'إضافة تنبيه';

  @override
  String get patientAlertUpdate => 'تحديث التنبيه';

  @override
  String get patientAlertAdded => 'تمت إضافة التنبيه.';

  @override
  String get patientAlertNone => 'لم يُسجَّل أي تنبيه. وهذا لا يؤكد عدم وجوده.';

  @override
  String get patientAlertNote =>
      'لا يمكن إنشاء التنبيهات الطبية وتنبيهات الحساسية إلا من قِبل الطاقم السريري.';

  @override
  String get patientAlertIntro => 'معلومات مهمة تظهر أعلى سجل المريض.';

  @override
  String get patientFieldTitle => 'العنوان';

  @override
  String get patientFieldMessage => 'الرسالة';

  @override
  String get patientFieldPriority => 'الأولوية';

  @override
  String patientThreeParts(String a, String b, String c) {
    return '$a · $b · $c';
  }

  @override
  String get patientConsentIntro =>
      'كل موافقة محددة، وتُسجَّل مع من أعطاها، ويمكن سحبها في أي وقت.';

  @override
  String get patientRecordConsent => 'تسجيل موافقة';

  @override
  String get patientConsentRecorded => 'تم تسجيل الموافقة.';

  @override
  String get patientConsentLoadError => 'تعذّر تحميل الموافقات';

  @override
  String get patientNoConsent => 'لا توجد موافقة مسجلة';

  @override
  String get patientNoConsentMessage => 'لا يُفترض شيء من السكوت.';

  @override
  String patientConsentDecided(
    String when,
    String by,
    String method,
    String version,
  ) {
    return 'تقرر في $when · بواسطة $by · $method · النص v$version';
  }

  @override
  String patientConsentRevokedAt(String when, String reason) {
    return 'أُلغيت في $when: $reason';
  }

  @override
  String get patientRevokeConsentTitle => 'إلغاء الموافقة؟';

  @override
  String get patientRevokeConsentMessage =>
      'تتوقف أي معالجة جديدة تعتمد على هذه الموافقة. ويُحتفظ بالسجل الأصلي كدليل.';

  @override
  String get patientRevoke => 'إلغاء';

  @override
  String get patientConsentRevoked => 'تم إلغاء الموافقة.';

  @override
  String get patientPurpose => 'الغرض';

  @override
  String get patientDescribePurpose => 'صف الغرض';

  @override
  String get patientTheDecision => 'القرار';

  @override
  String get patientDecisionAgreed => 'وافق';

  @override
  String get patientDecisionDeclined => 'رفض';

  @override
  String get patientMinorGuardianDecision =>
      'هذا المريض قاصر: يُسجَّل القرار على أنه صادر عن ولي الأمر المُتحقَّق منه.';

  @override
  String get patientRecord => 'تسجيل';

  @override
  String get patientConsentDataProcessing => 'معالجة البيانات';

  @override
  String get patientConsentCommSms => 'التواصل عبر الرسائل النصية';

  @override
  String get patientConsentCommEmail => 'التواصل عبر البريد الإلكتروني';

  @override
  String get patientConsentCommWhatsapp => 'التواصل عبر واتساب';

  @override
  String get patientConsentFamilyAccess => 'وصول العائلة';

  @override
  String get patientConsentRecordSharing => 'مشاركة السجلات';

  @override
  String get patientConsentDocumentProcessing => 'معالجة المستندات';

  @override
  String get patientConsentAccountLinking => 'ربط الحساب';

  @override
  String get patientGrantorPatient => 'المريض';

  @override
  String get patientGrantorGuardian => 'ولي الأمر';

  @override
  String patientUploadTitle(String file) {
    return 'رفع $file';
  }

  @override
  String get patientUploadNote =>
      'يتطلب ذلك موافقة المريض على المستندات. تُخزَّن الملفات بشكل خاص لهذه العيادة فقط.';

  @override
  String get patientDocumentName => 'اسم المستند';

  @override
  String get patientFieldSource => 'المصدر';

  @override
  String get patientFieldAccess => 'الوصول';

  @override
  String get patientDocumentUploaded => 'تم رفع المستند.';

  @override
  String get patientDocumentsIntro =>
      'التقارير والسجلات الخاصة بهذه العيادة. يُتحقق من الوصول ويُسجَّل في كل مرة.';

  @override
  String get patientUploadDocument => 'رفع مستند';

  @override
  String get patientDocumentsLoadError => 'تعذّر تحميل المستندات';

  @override
  String get patientNoDocuments => 'لا توجد مستندات';

  @override
  String get patientNoDocumentsMessage =>
      'ارفع تقريرًا خارجيًا أو سجلًا ممسوحًا ضوئيًا.';

  @override
  String get patientFileSize => 'الحجم';

  @override
  String patientFileSizeKb(String size) {
    return '$size كيلوبايت';
  }

  @override
  String get patientUploaded => 'تاريخ الرفع';

  @override
  String get patientRemoveDocumentTitle => 'إزالة المستند؟';

  @override
  String get patientRemoveDocumentMessage =>
      'يُخفى من القائمة. ويُحتفظ بالملف المخزّن وفق سياسة الاحتفاظ في العيادة.';

  @override
  String get patientDocumentRemoved => 'تمت إزالة المستند.';

  @override
  String get patientRestricted => 'مقيّد';

  @override
  String get patientAccountLink => 'ربط حساب المريض';

  @override
  String get patientLinkedToAccount => 'مرتبط بحساب مريض';

  @override
  String get patientLinkingInfo =>
      'يتيح الربط للمريض رؤية معلوماته الخاصة في هذه العيادة عبر التطبيق. ولا يشارك هذا السجل مع أي عيادة أخرى أبدًا، ولا يؤدي تطابق رقم الهاتف أو البريد الإلكتروني إلى ربط أي شيء.';

  @override
  String get patientIssueLinkCode => 'إصدار رمز الربط';

  @override
  String get patientIssueCode => 'إصدار الرمز';

  @override
  String get patientIssueCodeNote =>
      'تحقق من هوية المريض شخصيًا أولًا. يُدخل المريض الرمز في تطبيقه ببريد إلكتروني مُتحقَّق منه. يعمل الرمز مرة واحدة وتنتهي صلاحيته خلال 24 ساعة.';

  @override
  String get patientHowIdentified => 'كيف تحققت من هويته؟';

  @override
  String get patientConfirmIdentity => 'تأكيد التحقق من الهوية';

  @override
  String get patientConfirmIdentityMessage =>
      'تحققت من هوية هذا المريض شخصيًا، وقد طلب ربط حسابه.';

  @override
  String get patientConfirmAndIssue => 'تأكيد وإصدار';

  @override
  String get patientUnlinkAccount => 'إلغاء ربط الحساب';

  @override
  String get patientUnlinkTitle => 'إلغاء ربط حساب المريض؟';

  @override
  String get patientUnlinkMessage =>
      'تحتفظ العيادة بهذا السجل. ويمكن ربط المريض مرة أخرى لاحقًا.';

  @override
  String get patientUnlink => 'إلغاء الربط';

  @override
  String get patientAccountUnlinked => 'تم إلغاء ربط الحساب.';

  @override
  String get patientFamilyDependents => 'العائلة والمُعالون';

  @override
  String get patientFamilyInfo =>
      'تتبع العلاقات العائلية حساب المريض الخاص، ويديرها المريض في التطبيق. لا ترى العيادات أي تفاصيل عن العلاقات، ولا تمنح أي علاقة وصولًا إلى هذا السجل.';

  @override
  String get patientLinkCode => 'رمز الربط';

  @override
  String get patientLinkCodeWarning =>
      'يُعرض مرة واحدة فقط. سلّمه للمريض شخصيًا؛ ولا ترسله في رسالة.';

  @override
  String patientExpires(String when) {
    return 'تنتهي صلاحيته في $when';
  }

  @override
  String get actionCopy => 'نسخ';

  @override
  String get patientAuditIntro =>
      'من فعل ماذا ومتى. تحتوي السجلات على مراجع فقط، ولا تحتوي على أي محتوى سريري.';

  @override
  String get patientAuditLoadError => 'تعذّر تحميل سجل التدقيق';

  @override
  String get patientNoEntries => 'لا توجد إدخالات';

  @override
  String get patientNothingRecordedYet => 'لم يُسجَّل شيء بعد.';

  @override
  String patientTwoParts(String a, String b) {
    return '$a · $b';
  }

  @override
  String get patientOptCondition => 'حالة مرضية';

  @override
  String get patientOptChronicCondition => 'مرض مزمن';

  @override
  String get patientOptPreviousIllness => 'مرض سابق';

  @override
  String get patientOptSurgery => 'عملية جراحية';

  @override
  String get patientOptHospitalization => 'دخول المستشفى';

  @override
  String get patientOptFamilyHistory => 'التاريخ العائلي';

  @override
  String get patientOptImmunization => 'التطعيم';

  @override
  String get patientOptLifestyle => 'نمط الحياة';

  @override
  String get patientOptEnteredInError => 'أُدخل خطأً';

  @override
  String get patientOptDrug => 'دواء';

  @override
  String get patientOptFood => 'طعام';

  @override
  String get patientOptEnvironmental => 'بيئية';

  @override
  String get patientOptInsect => 'حشرات';

  @override
  String get patientOptLatex => 'اللاتكس';

  @override
  String get patientOptOther => 'أخرى';

  @override
  String get patientOptMild => 'خفيفة';

  @override
  String get patientOptModerate => 'متوسطة';

  @override
  String get patientOptSevere => 'شديدة';

  @override
  String get patientOptUnknown => 'غير معروف';

  @override
  String get patientOptCurrent => 'حالي';

  @override
  String get patientOptDiscontinued => 'متوقف';

  @override
  String get patientOptMedical => 'طبي';

  @override
  String get patientOptAllergy => 'حساسية';

  @override
  String get patientOptSpecialAssistance => 'مساعدة خاصة';

  @override
  String get patientOptCommunication => 'التواصل';

  @override
  String get patientOptAdministrative => 'إداري';

  @override
  String get patientOptInfo => 'معلومة';

  @override
  String get patientOptWarning => 'تحذير';

  @override
  String get patientOptCritical => 'حرج';

  @override
  String get patientOptPatientReported => 'أبلغ عنه المريض';

  @override
  String get patientOptCaregiverReported => 'أبلغ عنه مقدّم الرعاية';

  @override
  String get patientOptClinicRecorded => 'سجّلته العيادة';

  @override
  String get patientOptImported => 'مستورد';

  @override
  String get patientOptPreviousReport => 'تقرير سابق';

  @override
  String get patientOptLabReport => 'تقرير مختبر';

  @override
  String get patientOptScannedRecord => 'سجل ممسوح ضوئيًا';

  @override
  String get patientOptReferral => 'إحالة';

  @override
  String get patientOptPatientPrescription => 'وصفة المريض';

  @override
  String get patientOptPatientProvided => 'قدّمه المريض';

  @override
  String get patientOptExternalClinic => 'عيادة خارجية';

  @override
  String get patientOptClinicScanned => 'مسحته العيادة ضوئيًا';

  @override
  String get patientOptNormal => 'عادي';

  @override
  String complianceRegistersCount(String count) {
    return 'السجلات: $count';
  }

  @override
  String complianceAwaitingLegalCount(String count) {
    return 'بانتظار التحقق القانوني: $count';
  }

  @override
  String complianceEvidenceAwaitingCount(String count) {
    return 'أدلة بانتظار المراجعة: $count';
  }

  @override
  String complianceConfirmedApplicabilitiesCount(String count) {
    return 'حالات الانطباق المؤكدة: $count';
  }

  @override
  String complianceClinicSubtitle(String clinic, String country) {
    return 'العيادة $clinic · الدولة $country';
  }

  @override
  String get complianceCountryNotAssigned => 'غير محددة';

  @override
  String complianceJurisdictionChip(String country, String jurisdiction) {
    return '$country · $jurisdiction';
  }

  @override
  String complianceQueueTitle(String requirement, String register) {
    return '$requirement · $register';
  }

  @override
  String get subscriptionsTitle => 'الاشتراكات';

  @override
  String get subscriptionsSubtitle =>
      'خطة كل عيادة ومدتها وحالتها. تُدار يدويًا من المشرفين؛ لم يُربط الدفع الإلكتروني بعد.';

  @override
  String get subscriptionsNounMany => 'اشتراكات';

  @override
  String get subscriptionsNounOne => 'اشتراك';

  @override
  String get subscriptionsOnTrial => 'في الفترة التجريبية';

  @override
  String get fieldDateRange => 'نطاق التاريخ';

  @override
  String get subscriptionsAllPlans => 'كل الخطط';

  @override
  String get subscriptionsEmptyTitle => 'لا توجد اشتراكات بعد';

  @override
  String get subscriptionsEmptyMessage =>
      'عيّن خطة لعيادة معتمدة لإنشاء اشتراك.';

  @override
  String subscriptionRowSemantic(String clinic, String status) {
    return 'اشتراك $clinic، $status';
  }

  @override
  String get fieldStarted => 'تاريخ البدء';

  @override
  String subscriptionLapsed(String when) {
    return 'انتهت $when';
  }

  @override
  String subscriptionRecorded(String status) {
    return 'المسجَّل: $status';
  }

  @override
  String get subscriptionAuditNote => 'يُسجَّل هذا في سجل التدقيق.';

  @override
  String get subscriptionExtendTrial => 'تمديد الفترة التجريبية';

  @override
  String subscriptionExtendTrialBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'تمديد الفترة التجريبية $days يوم',
      many: 'تمديد الفترة التجريبية $days يومًا',
      few: 'تمديد الفترة التجريبية $days أيام',
      two: 'تمديد الفترة التجريبية يومين',
      one: 'تمديد الفترة التجريبية يومًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionExtend => 'تمديد';

  @override
  String get subscriptionTrialExtended => 'تم تمديد الفترة التجريبية.';

  @override
  String get subscriptionRenew => 'تجديد';

  @override
  String get subscriptionRenewed => 'تم تجديد الاشتراك.';

  @override
  String get subscriptionMarkPastDue => 'وضع علامة متأخر السداد';

  @override
  String get subscriptionMarkedPastDue => 'تم وضع علامة متأخر السداد.';

  @override
  String get subscriptionChangePlan => 'تغيير الخطة';

  @override
  String get subscriptionPlanChanged => 'تم تغيير الخطة.';

  @override
  String get subscriptionSuspendTitle => 'إيقاف الاشتراك';

  @override
  String get subscriptionSuspended => 'تم إيقاف الاشتراك.';

  @override
  String get subscriptionCancelTitle => 'إلغاء الاشتراك';

  @override
  String get subscriptionCancelled => 'تم إلغاء الاشتراك.';

  @override
  String subscriptionTreatedExpired(String status) {
    return 'الحالة المسجّلة \"$status\" لكن تاريخ الانتهاء مضى، لذا تُعامل كمنتهية. جدّدها لاستعادة الوصول.';
  }

  @override
  String get subscriptionTermsSection => 'الشروط (كما كانت عند التعيين)';

  @override
  String get fieldTenant => 'المستأجر';

  @override
  String get fieldTrialEnds => 'نهاية الفترة التجريبية';

  @override
  String get fieldCancellationReason => 'سبب الإلغاء';

  @override
  String get fieldPreviousSubscription => 'الاشتراك السابق';

  @override
  String get subscriptionOverridesTitle => 'تجاوزات الصلاحيات';

  @override
  String get subscriptionSaveOverrides => 'حفظ تجاوزات الصلاحيات';

  @override
  String get subscriptionOverridesSaved => 'تم حفظ التجاوزات.';

  @override
  String get subscriptionNoOverrides =>
      'لا يوجد. تنطبق الإعدادات الافتراضية للخطة.';

  @override
  String get valueEnabled => 'مفعّل';

  @override
  String get valueDisabled => 'معطّل';

  @override
  String get subscriptionHistory => 'السجل';

  @override
  String get subscriptionDaysField => 'الأيام (1–90)';

  @override
  String get subscriptionDaysInvalid => 'أدخل رقمًا من 1 إلى 90.';

  @override
  String get subscriptionChooseNewPlan => 'اختر الخطة الجديدة';

  @override
  String get subscriptionPlanDefault => 'افتراضي الخطة';

  @override
  String get importPluralPatients => 'المرضى';

  @override
  String get importPluralDoctors => 'الأطباء';

  @override
  String get importPluralStaff => 'الموظفين';

  @override
  String get importPluralServices => 'الخدمات';

  @override
  String get importPluralAppointmentTypes => 'أنواع المواعيد';

  @override
  String get importNounPatient => 'مريض';

  @override
  String get importNounDoctor => 'طبيب';

  @override
  String get importNounStaff => 'موظف';

  @override
  String get importNounService => 'خدمة';

  @override
  String get importNounAppointmentType => 'نوع موعد';

  @override
  String get importListStaff => 'الموظفين';

  @override
  String get importListServices => 'الخدمات والرسوم';

  @override
  String importCountPatients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مريض',
      many: '$count مريضًا',
      few: '$count مرضى',
      two: 'مريضان',
      one: 'مريض واحد',
      zero: 'لا مرضى',
    );
    return '$_temp0';
  }

  @override
  String importCountDoctors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبيب',
      many: '$count طبيبًا',
      few: '$count أطباء',
      two: 'طبيبان',
      one: 'طبيب واحد',
      zero: 'لا أطباء',
    );
    return '$_temp0';
  }

  @override
  String importCountStaff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موظف',
      many: '$count موظفًا',
      few: '$count موظفين',
      two: 'موظفان',
      one: 'موظف واحد',
      zero: 'لا موظفين',
    );
    return '$_temp0';
  }

  @override
  String importCountServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة',
      many: '$count خدمة',
      few: '$count خدمات',
      two: 'خدمتان',
      one: 'خدمة واحدة',
      zero: 'لا خدمات',
    );
    return '$_temp0';
  }

  @override
  String importCountAppointmentTypes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نوع موعد',
      many: '$count نوع موعد',
      few: '$count أنواع مواعيد',
      two: 'نوعا موعد',
      one: 'نوع موعد واحد',
      zero: 'لا أنواع مواعيد',
    );
    return '$_temp0';
  }

  @override
  String get importTemplateDownloaded => 'تم تنزيل القالب.';

  @override
  String get importReportDownloaded => 'تم تنزيل التقرير.';

  @override
  String get importCouldNotSave => 'تعذّر حفظ الملف.';

  @override
  String get importNothingHereTitle => 'لا يوجد ما يمكن استيراده هنا';

  @override
  String get importTypeMissing => 'نوع الاستيراد هذا غير موجود.';

  @override
  String importTitle(String plural) {
    return 'استيراد $plural';
  }

  @override
  String importSubtitle(String plural) {
    return 'أضف عددًا كبيرًا من $plural دفعة واحدة من ملف CSV. يُفحص كل صف بالطريقة نفسها كما لو أضفته يدويًا.';
  }

  @override
  String importBackTo(String list) {
    return 'العودة إلى $list';
  }

  @override
  String get importStep1 => '1. نزّل القالب';

  @override
  String importTemplateHelp(String noun) {
    return 'املأ صفًا واحدًا لكل $noun، ثم احفظ الملف بصيغة CSV (في Excel: File → Save As → \"CSV UTF-8\"). أبقِ صف العناوين. تُتجاهل الصفوف التي تبدأ بـ #. التواريخ بالصيغة YYYY-MM-DD؛ وافصل بين عدة قيم في الخلية نفسها بـ \";\".';
  }

  @override
  String importSeats(String limit, String plural, String used) {
    return 'تسمح خطتك بـ $limit من $plural؛ المستخدم حاليًا $used. لن تُستورد الصفوف التي تتجاوز الحد.';
  }

  @override
  String get importDownloadTemplate => 'تنزيل القالب';

  @override
  String importColumnGuide(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دليل الأعمدة ($count عمود)',
      many: 'دليل الأعمدة ($count عمودًا)',
      few: 'دليل الأعمدة ($count أعمدة)',
      two: 'دليل الأعمدة (عمودان)',
      one: 'دليل الأعمدة (عمود واحد)',
      zero: 'دليل الأعمدة (لا أعمدة)',
    );
    return '$_temp0';
  }

  @override
  String get importColColumn => 'العمود';

  @override
  String get importColRequired => 'مطلوب';

  @override
  String get importColWhatToEnter => 'ما يجب إدخاله';

  @override
  String importValues(String values) {
    return 'القيم: $values.';
  }

  @override
  String importBranchesYouCanUse(String list) {
    return 'الفروع التي يمكنك استخدامها: $list.';
  }

  @override
  String get importStep2 => '2. ارفع ملفك';

  @override
  String get importChooseCsv => 'اختيار ملف CSV';

  @override
  String get importChooseAnother => 'اختيار ملف آخر';

  @override
  String importFileLine(String name, String count) {
    return '$name · $count';
  }

  @override
  String get importCheckingRows => 'جارٍ فحص الصفوف';

  @override
  String importProgress(String label, int done, int total) {
    return '$label: $done من $total';
  }

  @override
  String get importStep3 => '3. راجِع واستورد';

  @override
  String importReadyCount(int count) {
    return '$count جاهزة للاستيراد';
  }

  @override
  String importNeedFixingCount(int count) {
    return '$count بحاجة إلى تصحيح';
  }

  @override
  String get importFixingHelp =>
      'لا تُستورد الصفوف التي تحتاج إلى تصحيح. نزّلها وصحّح المشكلات ثم استورد ذلك الملف لاحقًا.';

  @override
  String get importDownloadProblems => 'تنزيل الصفوف التي تحتاج إلى تصحيح';

  @override
  String get importConsent =>
      'أؤكد أن كل مريض في هذا الملف (أو ولي أمر القاصر) وافق على معالجة العيادة لبياناته، كما هو مسجل في أعمدة الموافقة.';

  @override
  String get importNothingToImport => 'لا شيء للاستيراد';

  @override
  String importAction(String count) {
    return 'استيراد $count';
  }

  @override
  String get importColLine => 'السطر';

  @override
  String get importColProblem => 'المشكلة';

  @override
  String importShowingFirst(int shown, int total) {
    return 'يُعرض أول $shown. يحتوي الملف المُنزَّل على جميع الصفوف ($total).';
  }

  @override
  String get importImporting => 'جارٍ الاستيراد…';

  @override
  String get importFinished => 'اكتمل الاستيراد';

  @override
  String get importImportingRows => 'جارٍ استيراد الصفوف';

  @override
  String get importKeepOpen => 'أبقِ هذه الصفحة مفتوحة حتى ينتهي الاستيراد.';

  @override
  String get importStopping => 'سيتوقف بعد هذا الجزء…';

  @override
  String get importStop => 'إيقاف';

  @override
  String importSummaryImported(String count) {
    return 'تم استيراد $count.';
  }

  @override
  String importSummaryFailed(int count) {
    return 'تعذّر استيراد $count.';
  }

  @override
  String importSummarySkipped(int count) {
    return 'تم تخطي $count لأنها تحتاج إلى تصحيح.';
  }

  @override
  String importSummaryNotSent(int count) {
    return 'لم يُرسَل $count (تم الإيقاف).';
  }

  @override
  String importFailureKept(String error) {
    return '$error يُحتفظ بالصفوف المستوردة حتى الآن؛ ويعرضها التقرير أدناه.';
  }

  @override
  String get importDownloadNotImported => 'تنزيل الصفوف غير المستوردة';

  @override
  String importView(String plural) {
    return 'عرض $plural';
  }

  @override
  String get importAnother => 'استيراد ملف آخر';

  @override
  String get importRecent => 'عمليات الاستيراد الأخيرة';

  @override
  String get importColStarted => 'البدء';

  @override
  String get importColFile => 'الملف';

  @override
  String get importColBy => 'بواسطة';

  @override
  String get importColImported => 'المستورد';

  @override
  String get importColNotImported => 'غير المستورد';

  @override
  String get importStatusFinished => 'منتهٍ';

  @override
  String get importStatusNotFinished => 'غير مكتمل';

  @override
  String get importErrNotCsv =>
      'اختر ملفًا بامتداد ‎.csv. في Excel استخدم File → Save As → \"CSV UTF-8\".';

  @override
  String get importErrTooLarge =>
      'حجم الملف أكبر من 2 ميغابايت. قسّمه إلى ملفات أصغر.';

  @override
  String importErrUnreadable(String detail) {
    return 'تعذّرت قراءة الملف: $detail';
  }

  @override
  String importErrUnreadableLine(int line, String detail) {
    return 'تعذّرت قراءة الملف (السطر $line): $detail';
  }

  @override
  String get importErrNoRows =>
      'لا يحتوي الملف على صفوف للاستيراد. تُتجاهل الصفوف التي تبدأ بـ #.';

  @override
  String importErrTooManyRows(int rows, int max) {
    return 'يحتوي الملف على $rows صفًا؛ يمكن استيراد $max صف كحد أقصى في المرة الواحدة. قسّمه إلى ملفات أصغر.';
  }

  @override
  String importDuplicate(String columns, int line) {
    return '$columns نفسه كما في السطر $line.';
  }

  @override
  String commonAndJoin(String first, String second) {
    return '$first و$second';
  }

  @override
  String get notifSubtitle => 'رسائل موجّهة إليك بشأن هذه العيادة.';

  @override
  String get notifMarkAllRead => 'تعليم الكل كمقروء';

  @override
  String get notifAllMarkedRead => 'تم تعليم الكل كمقروء';

  @override
  String get notifPreferences => 'التفضيلات';

  @override
  String notifUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'غير المقروءة: $count',
    );
    return '$_temp0';
  }

  @override
  String notifUnreadCapped(int count) {
    return 'غير المقروءة: +$count';
  }

  @override
  String get notifEmptyTitle => 'لا توجد إشعارات';

  @override
  String get notifEmptyMessage =>
      'تظهر هنا الرسائل الجديدة عن المواعيد والتقارير والعيادة.';

  @override
  String get notifDismiss => 'تجاهل';

  @override
  String get notifDismissed => 'تم التجاهل';

  @override
  String get notifPrefsSaved => 'تم حفظ التفضيلات';

  @override
  String get notifPrefsTitle => 'تفضيلات الإشعارات';

  @override
  String get notifPrefsSubtitle =>
      'تظهر رسائل الخدمة دائمًا في مركز الإشعارات. أنت تختار أيّها يصلك أيضًا عبر الإشعارات الفورية أو البريد الإلكتروني أو SMS أو WhatsApp.';

  @override
  String get notifChannels => 'القنوات';

  @override
  String get notifPush => 'الإشعارات الفورية';

  @override
  String get notifChannelSetupNote =>
      'تُستخدم فقط إذا أعدّت عيادتك هذه القناة.';

  @override
  String get notifMessages => 'الرسائل';

  @override
  String get notifEssentialNote =>
      'رسالة خدمة: تظهر دائمًا في التطبيق. يتحكم هذا المفتاح في القنوات الإضافية.';

  @override
  String get notifOptionalNote => 'اختياري. لا يُرسَل إلا إذا فعّلته.';

  @override
  String get notifAdminTitle => 'إدارة الإشعارات';

  @override
  String get notifAdminSubtitle =>
      'مراقبة الإرسال والقوالب والقنوات لهذه العيادة.';

  @override
  String get notifDeliveries => 'عمليات الإرسال';

  @override
  String get notifTemplates => 'القوالب';

  @override
  String get notifHealthFailed => 'فاشلة';

  @override
  String get notifHealthRetryBacklog => 'بانتظار الإرسال';

  @override
  String get notifHealthConfigRequired => 'تحتاج إلى إعداد';

  @override
  String get notifHealthEventsWaiting => 'أحداث بالانتظار';

  @override
  String get notifSentMeaning =>
      '\"مُرسَل\" يعني أن مزوّد الخدمة قبِل الرسالة، ولا يؤكد أن الشخص استلمها.';

  @override
  String get notifFilterByStatus => 'التصفية حسب الحالة';

  @override
  String get notifDeliveriesEmptyTitle => 'لا توجد عمليات إرسال';

  @override
  String get notifDeliveriesEmptyMessage =>
      'تظهر عمليات الإرسال عند إنشاء الإشعارات.';

  @override
  String notifDeliveryMeta(String when, int count) {
    return '$when · المحاولات $count';
  }

  @override
  String get notifRetryTitle => 'إعادة محاولة هذا الإرسال؟';

  @override
  String get notifRetryMessage =>
      'تُرسَل الرسالة مرة أخرى إلى المستلم نفسه. ويُسجَّل ذلك في سجل التدقيق.';

  @override
  String get notifRetry => 'إعادة المحاولة';

  @override
  String get notifRetryStarted => 'بدأت إعادة المحاولة';

  @override
  String get notifNewTemplate => 'قالب جديد';

  @override
  String notifTemplateNote(
    String clinicNameToken,
    String doctorNameToken,
    String dateToken,
    String timeToken,
  ) {
    return 'استخدم $clinicNameToken و$doctorNameToken و$dateToken و$timeToken حيث يسمح الحدث بذلك. لا تضع أي تفاصيل سريرية في الرسالة أبدًا.';
  }

  @override
  String get notifEvent => 'الحدث';

  @override
  String get notifChannel => 'القناة';

  @override
  String get notifLanguageCode => 'اللغة (حرفان)';

  @override
  String get notifSubject => 'الموضوع';

  @override
  String get notifMessage => 'الرسالة';

  @override
  String get notifTemplateCreated => 'تم إنشاء القالب';

  @override
  String notifTemplateBuiltIn(String version) {
    return 'مدمج · الإصدار $version';
  }

  @override
  String notifTemplateClinic(String version) {
    return 'هذه العيادة · الإصدار $version';
  }

  @override
  String get notifPreview => 'معاينة';

  @override
  String get notifEditTemplate => 'تعديل القالب';

  @override
  String notifEditTemplateNote(int version) {
    return 'يؤدي الحفظ إلى إنشاء الإصدار $version. تُحفظ الإصدارات السابقة.';
  }

  @override
  String get notifTemplateSaved => 'تم حفظ القالب';

  @override
  String get notifChannelPaused =>
      'متوقفة مؤقتًا: تنتظر الرسائل في قائمة الانتظار';

  @override
  String get notifChannelConfigured => 'مُعدّة';

  @override
  String get notifChannelNotConfigured =>
      'يتطلب إعدادًا: لا يوجد مزوّد مُعدّ لهذه البيئة';

  @override
  String get notifChannelResumed => 'تم استئناف القناة';

  @override
  String get notifChannelPausedDone => 'تم إيقاف القناة مؤقتًا';

  @override
  String get notifResume => 'استئناف';

  @override
  String get notifPause => 'إيقاف مؤقت';

  @override
  String get notifChannelInApp => 'داخل التطبيق';

  @override
  String get notifChannelPush => 'إشعار فوري';

  @override
  String get notifChannelEmail => 'البريد الإلكتروني';

  @override
  String get notifChannelSms => 'SMS';

  @override
  String get notifChannelWhatsapp => 'WhatsApp';

  @override
  String get notifEventAppointmentBooked => 'تم حجز موعد';

  @override
  String get notifEventAppointmentConfirmed => 'تم تأكيد الموعد';

  @override
  String get notifEventAppointmentRescheduled => 'أُعيدت جدولة الموعد';

  @override
  String get notifEventAppointmentCancelled => 'أُلغي الموعد';

  @override
  String get notifEventAppointmentReminder => 'تذكير بالموعد';

  @override
  String get notifEventTokenGenerated => 'تم إنشاء رقم الدور';

  @override
  String get notifEventDoctorCalling => 'الطبيب ينادي';

  @override
  String get notifEventQueueChanged => 'تغيّر الطابور';

  @override
  String get notifEventSummaryAvailable => 'الملخص متاح';

  @override
  String get notifEventPrescriptionAvailable => 'الوصفة الطبية متاحة';

  @override
  String get notifEventReportAvailable => 'التقرير متاح';

  @override
  String get notifEventFollowupReminder => 'تذكير بالمتابعة';

  @override
  String get notifEventInvoiceGenerated => 'تم إصدار الفاتورة';

  @override
  String get notifEventPaymentReceived => 'تم استلام الدفعة';

  @override
  String get notifEventRefundStatus => 'حالة الاسترداد';

  @override
  String get notifEventLabSampleRejected => 'رُفضت عينة المختبر';

  @override
  String get notifEventSecurityEvent => 'حدث أمني';

  @override
  String get notifEventComplianceExpiry => 'انتهاء صلاحية الامتثال';

  @override
  String get notifEventClinicAnnouncement => 'إعلان العيادة';

  @override
  String get countryWarnNeverReviewed => 'لم تتم المراجعة بعد';

  @override
  String get countryWarnNoReviewSources => 'لم تُسجَّل مصادر المراجعة';

  @override
  String get countryWarnNoTimezone => 'لا توجد منطقة زمنية مقترحة';

  @override
  String get countryWarnNoCurrencies => 'لا توجد عملات مدعومة مدرجة';

  @override
  String get countryWarnPostalPattern =>
      'الرمز البريدي مطلوب لكن لم يُحدَّد له تنسيق';

  @override
  String get countryWarnNoNativeName => 'لا يوجد اسم باللغة المحلية';

  @override
  String get countryWarnInvalidProfile =>
      'الملف المحفوظ غير صالح ومخفي من التسجيل';

  @override
  String get countriesTitle => 'الدول';

  @override
  String get countriesSubtitle =>
      'الأماكن التي يمكن للعيادات الجديدة التسجيل فيها. تُحدَّد الدولة القانونية للعيادة عند اعتمادها ولا يمكن تصحيحها إلا بترحيل خاضع للتدقيق.';

  @override
  String get countriesBackfillReport => 'تقرير الاستكمال';

  @override
  String get countriesSeed => 'إضافة الهند والإمارات';

  @override
  String get countriesSeeded =>
      'تم التحقق من الملفات الأساسية. لم تتغير الملفات الموجودة.';

  @override
  String get countriesEmptyTitle => 'لا توجد دول بعد';

  @override
  String get countriesEmptyMessage =>
      'أضف ملفَي الهند والإمارات المراجَعين، أو أضف دولة عبر واجهة API.';

  @override
  String get countryUpdated => 'تم تحديث الدولة.';

  @override
  String countryNameCode(String name, String code) {
    return '$name ($code)';
  }

  @override
  String get countryOnboardingOpen => 'التسجيل مفتوح';

  @override
  String get countryOnboardingPaused => 'التسجيل متوقف';

  @override
  String get countryInvalid => 'غير صالح';

  @override
  String countryVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String countryActiveClinics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عيادة نشطة',
      many: '$count عيادة نشطة',
      few: '$count عيادات نشطة',
      two: 'عيادتان نشطتان',
      one: 'عيادة نشطة واحدة',
      zero: 'لا عيادات نشطة',
    );
    return '$_temp0';
  }

  @override
  String get countryPauseOnboarding => 'إيقاف التسجيل';

  @override
  String get countryOpenOnboarding => 'فتح التسجيل';

  @override
  String get countryPauseOnboardingTitle => 'هل تريد إيقاف التسجيل؟';

  @override
  String get countryOpenOnboardingTitle => 'هل تريد فتح التسجيل؟';

  @override
  String get countryPauseOnboardingMessage =>
      'لن تتمكن العيادات الجديدة من اختيار هذه الدولة. لا تتأثر العيادات الحالية.';

  @override
  String get countryOpenOnboardingMessage =>
      'ستتمكن العيادات الجديدة من اختيار هذه الدولة. يجب تسجيل تاريخ المراجعة ومصادرها أولًا.';

  @override
  String get countryDisableBlocked =>
      'غير مسموح ما دامت عيادات تستخدم هذه الدولة.';

  @override
  String get countryDisableHint => 'تعطيل هذه الدولة.';

  @override
  String get countryDisable => 'تعطيل';

  @override
  String countryDisableTitle(String code) {
    return 'هل تريد تعطيل $code؟';
  }

  @override
  String get countryDisableMessage =>
      'لن يعود بالإمكان استخدام هذه الدولة. لا توجد عيادات تستخدمها.';

  @override
  String get backfillTitle => 'تقرير استكمال الدول';

  @override
  String get backfillSubtitle =>
      'تشغيل تجريبي: يصنّف العيادات التي ليس لها دولة قانونية بناءً على ما أدخله مقدّم الطلب. لا يتغير شيء حتى تعيّن دولة لعيادة أدناه.';

  @override
  String get backfillBack => 'العودة إلى الدول';

  @override
  String backfillAlreadyAssigned(String count) {
    return 'معيّنة مسبقًا: $count';
  }

  @override
  String backfillClass(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'موثّق',
      'ambiguous': 'غامض',
      'unmapped': 'غير مطابق',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String backfillClassCount(String kind, String count) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'verified': 'موثّق: $count',
      'ambiguous': 'غامض: $count',
      'unmapped': 'غير مطابق: $count',
      'other': '$kind: $count',
    });
    return '$_temp0';
  }

  @override
  String get backfillNothingTitle => 'لا يوجد ما يُرحَّل';

  @override
  String get backfillNothingMessage => 'لكل عيادة دولة قانونية بالفعل.';

  @override
  String backfillCandidate(String code) {
    return 'المرشّحة: $code';
  }

  @override
  String get backfillAssignCountry => 'تعيين الدولة…';

  @override
  String get backfillCountryAssigned => 'تم تعيين الدولة.';

  @override
  String backfillAssignTitle(String clinic) {
    return 'تعيين دولة لـ $clinic';
  }

  @override
  String get backfillAssignInfo =>
      'يحدد هذا الدولة القانونية للعيادة. يخضع للتدقيق ولا يمكن للعيادة تغييره.';

  @override
  String get backfillChooseCountry => 'اختر دولة.';

  @override
  String get validationMin3Chars => 'أدخل 3 أحرف على الأقل.';

  @override
  String get applyClinicTypeGeneralMedicine => 'الطب العام';

  @override
  String get applyClinicTypePaediatrics => 'طب الأطفال';

  @override
  String get applyClinicTypeDentistry => 'طب الأسنان';

  @override
  String get applyClinicTypeDermatology => 'الأمراض الجلدية';

  @override
  String get applyClinicTypeGynaecology => 'أمراض النساء';

  @override
  String get applyClinicTypePhysiotherapy => 'العلاج الطبيعي';

  @override
  String get applyClinicTypeMultiSpecialty => 'متعدد التخصصات';

  @override
  String get applyClinicTypeOther => 'أخرى';

  @override
  String get applyThisField => 'هذا الحقل';

  @override
  String get applyPostalCodeLower => 'الرمز البريدي';

  @override
  String applyEnterValidLabel(String label) {
    return 'أدخل $label صالحًا.';
  }

  @override
  String get applyUrlInvalid => 'أدخل عنوانًا كاملًا يبدأ بـ http(s).';

  @override
  String get applyLoadingCountries => 'جارٍ تحميل الدول…';

  @override
  String get applyCountriesLoadFailed => 'تعذّر تحميل الدول.';

  @override
  String applyNoCountries(String brand) {
    return 'تسجيل العيادات غير مفتوح في أي دولة بعد. يُرجى التواصل مع دعم $brand.';
  }

  @override
  String get applyTitle => 'سجّل عيادتك';

  @override
  String get applySubtitle =>
      'أخبرنا عن عيادتك. يراجع مشرف المنصة كل طلب. لا يمنح الإرسال أي صلاحية وصول إلى عيادة بعد.';

  @override
  String get applyMyApplications => 'طلباتي';

  @override
  String get applyClinicName => 'اسم العيادة';

  @override
  String get applyClinicType => 'نوع العيادة / التخصص';

  @override
  String get applyRegistrationNumber => 'رقم التسجيل (إن وجد)';

  @override
  String get applyClinicEmail => 'بريد العيادة';

  @override
  String get applyClinicPhone => 'هاتف العيادة';

  @override
  String get applyWebsiteOptional => 'الموقع الإلكتروني (اختياري)';

  @override
  String get applyDescriptionOptional => 'الوصف (اختياري)';

  @override
  String get applyAddressLine1 => 'سطر العنوان 1';

  @override
  String get applyAddressLine2Optional => 'سطر العنوان 2 (اختياري)';

  @override
  String get fieldPostalCodeShort => 'الرمز البريدي';

  @override
  String get applyMobileNumber => 'رقم الجوال';

  @override
  String get applyDesignationOptional => 'المسمى المهني (اختياري)';

  @override
  String get applyNumberOfDoctors => 'عدد الأطباء';

  @override
  String get applyNumberOfStaff => 'عدد الموظفين';

  @override
  String get applySubmit => 'إرسال الطلب';

  @override
  String get reportKindQueues => 'الطوابير';

  @override
  String get reportKindConsultations => 'الاستشارات';

  @override
  String get reportNotEnoughData => 'لا توجد بيانات كافية';

  @override
  String get reportFromIso => 'من (YYYY-MM-DD)';

  @override
  String get reportToIso => 'إلى (YYYY-MM-DD)';

  @override
  String reportDateFormatHint(String example) {
    return 'استخدم تواريخ بصيغة $example.';
  }

  @override
  String get reportsSubtitle =>
      'أرقام محسوبة من سجلات العيادة نفسها للفترة التي تختارها.';

  @override
  String reportFreshness(String when, String from, String to, String timezone) {
    return 'آخر تحديث $when · الفترة من $from إلى $to ($timezone)';
  }

  @override
  String reportLastUpdated(String when) {
    return 'آخر تحديث $when';
  }

  @override
  String get reportNoShowRate => 'نسبة عدم الحضور';

  @override
  String get reportQueueTokens => 'أرقام الدور';

  @override
  String get reportNewRegistrations => 'تسجيلات جديدة';

  @override
  String get reportActivePatients => 'المرضى النشطون';

  @override
  String get reportReportsPublished => 'التقارير المنشورة';

  @override
  String get reportGrossBilled => 'إجمالي المفوتر';

  @override
  String get reportOutstandingOnInvoices => 'المستحق على هذه الفواتير';

  @override
  String get reportPerDay => 'المواعيد يوميًا';

  @override
  String get reportOpen => 'فتح التقرير';

  @override
  String get reportUnavailable => 'غير متاح لدورك أو خطتك.';

  @override
  String get reportTruncated =>
      'عدد السجلات كبير جدًا: هذه الأرقام غير مكتملة.';

  @override
  String reportPeriod(String from, String to) {
    return 'الفترة من $from إلى $to';
  }

  @override
  String get reportAll => 'كل التقارير';

  @override
  String get reportExportCsv => 'تصدير CSV';

  @override
  String get reportExportPdf => 'تصدير PDF';

  @override
  String get reportExportDownloadedExpiry =>
      'تم تنزيل الملف المُصدَّر. تنتهي صلاحية رابط الملف خلال 6 ساعات.';

  @override
  String get reportSummary => 'الملخص';

  @override
  String get reportTable => 'الجدول';

  @override
  String get reportNoRows => 'لا توجد سجلات في هذه الفترة.';

  @override
  String get reportHowCalculated => 'كيف تُحسب هذه الأرقام';

  @override
  String get reportRecentExports => 'عمليات التصدير الأخيرة';

  @override
  String get reportNoExports => 'لا توجد عمليات تصدير بعد.';

  @override
  String reportExportRows(String when, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف',
      many: '$count صفًا',
      few: '$count صفوف',
      two: 'صفان',
      one: 'صف واحد',
      zero: 'لا صفوف',
    );
    return '$when · $_temp0';
  }

  @override
  String get reportExportDownloaded => 'تم تنزيل الملف المُصدَّر';

  @override
  String get dashGoodMorning => 'صباح الخير';

  @override
  String get dashGoodAfternoon => 'مساء الخير';

  @override
  String get dashGoodEvening => 'مساء الخير';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get dashNoShow => 'لم يحضر';

  @override
  String get dashWalkIn => 'بدون موعد';

  @override
  String dashCheckInAt(String time) {
    return 'تسجيل الوصول $time';
  }

  @override
  String dashWalkInToken(String token) {
    return 'رقم دور بدون موعد $token';
  }

  @override
  String get dashOnDuty => 'في العمل';

  @override
  String get dashOnLeave => 'في إجازة';

  @override
  String get dashNoHoursSet => 'لم تُحدَّد ساعات';

  @override
  String get dashOffToday => 'غير متاح اليوم';

  @override
  String dashAway(String spans) {
    return 'غائب $spans';
  }

  @override
  String dashClosureKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'clinic_holiday': 'عطلة العيادة',
      'branch_closure': 'الفرع مغلق',
      'emergency_unavailability': 'مغلق (طارئ)',
      'sick_leave': 'إجازة مرضية',
      'personal_leave': 'إجازة شخصية',
      'other': 'إجازة',
    });
    return '$_temp0';
  }

  @override
  String dashDoctorOnLeave(String name, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'sick_leave': 'إجازة مرضية',
      'personal_leave': 'إجازة شخصية',
      'other': 'إجازة',
    });
    return '$name في $_temp0';
  }

  @override
  String dashDoctorUnavailable(String name) {
    return '$name غير متاح';
  }

  @override
  String dashWithTime(String text, String from, String to) {
    return '$text $from–$to';
  }

  @override
  String dashUntil(String text, String date) {
    return '$text حتى $date';
  }

  @override
  String dashSpecialHours(String name, String spans) {
    return '$name: ساعات خاصة $spans';
  }

  @override
  String dashChangedHours(String name, String spans) {
    return '$name: ساعات معدّلة $spans';
  }

  @override
  String dashFullyBookedSuffix(String text) {
    return '$text · محجوز بالكامل';
  }

  @override
  String get dashFullyBooked => 'محجوز بالكامل';

  @override
  String get dashADoctor => 'أحد الأطباء';

  @override
  String get dashHoliday => 'عطلة';

  @override
  String get dashLeaveDay => 'إجازة';

  @override
  String get dashClosed => 'مغلق';

  @override
  String get dashVerifyTitle => 'ملف العيادة غير موثّق.';

  @override
  String get dashVerifyText => 'راجع التفاصيل في ملفك.';

  @override
  String get dashVerifyAction => 'توثيق';

  @override
  String dashHoursTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا يمكن الحجز لدى $count طبيب',
      many: 'لا يمكن الحجز لدى $count طبيبًا',
      few: 'لا يمكن الحجز لدى $count أطباء',
      two: 'لا يمكن الحجز لدى طبيبين',
      one: 'لا يمكن الحجز لدى طبيب واحد',
    );
    return '$_temp0';
  }

  @override
  String get dashHoursText => '— لا يوجد جدول أسبوعي.';

  @override
  String get dashHoursAction => 'تحديد الساعات';

  @override
  String dashClashTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجز متعارض',
      many: '$count حجزًا متعارضًا',
      few: '$count حجوزات متعارضة',
      two: 'حجزان متعارضان',
      one: 'حجز واحد متعارض',
    );
    return '$_temp0';
  }

  @override
  String get dashClashText => 'مع إجازة أو عطلة.';

  @override
  String get dashReview => 'مراجعة';

  @override
  String dashDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فاتورة مسودة',
      many: '$count فاتورة مسودة',
      few: '$count فواتير مسودة',
      two: 'فاتورتان مسودتان',
      one: 'فاتورة مسودة واحدة',
    );
    return '$_temp0';
  }

  @override
  String dashDraftsTitleCapped(int count) {
    return 'أكثر من $count فاتورة مسودة';
  }

  @override
  String get dashDraftsText => 'غير نهائية.';

  @override
  String get dashLoading => 'جارٍ التحميل';

  @override
  String get dashLoadError => 'تعذّر تحميل هذا';

  @override
  String get dashNoActiveBranch => 'لا يوجد فرع نشط';

  @override
  String get dashNoActiveBranchMessage =>
      'أضف فرعًا أو فعّله لعرض المواعيد والأطباء والحجوزات هنا.';

  @override
  String get dashAddBranch => 'إضافة فرع';

  @override
  String get dashWalkInButton => 'زيارة بدون موعد';

  @override
  String get dashNeedsAttention => 'يحتاج إلى انتباه';

  @override
  String get dashAppointmentsToday => 'مواعيد اليوم';

  @override
  String dashAppointmentsBreakdown(int booked, int walkIns, int cancelled) {
    return '$booked محجوز · $walkIns بدون موعد · $cancelled ملغى';
  }

  @override
  String get dashNextPatient => 'المريض التالي';

  @override
  String get dashNoMoreToday => 'لا مزيد اليوم';

  @override
  String get dashWalkInsToday => 'زيارات اليوم بدون موعد';

  @override
  String get dashNoWalkInsYet => 'لا توجد زيارات بدون موعد بعد';

  @override
  String dashTokenSeenAround(String token, String time) {
    return 'رقم الدور $token · نحو الساعة $time';
  }

  @override
  String dashSeenAround(String time) {
    return 'نحو الساعة $time';
  }

  @override
  String get dashCollectedToday => 'المُحصَّل اليوم';

  @override
  String dashPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة',
      many: '$count دفعة',
      few: '$count دفعات',
      two: 'دفعتان',
      one: 'دفعة واحدة',
      zero: 'لا توجد دفعات',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فاتورة مسودة',
      many: '$count فاتورة مسودة',
      few: '$count فواتير مسودة',
      two: 'فاتورتان مسودتان',
      one: 'فاتورة واحدة مسودة',
      zero: 'لا توجد فواتير مسودة',
    );
    return '$_temp0';
  }

  @override
  String dashInvoicesInDraftCapped(int count) {
    return 'أكثر من $count فاتورة مسودة';
  }

  @override
  String get dashTodaysSchedule => 'جدول اليوم';

  @override
  String get dashOpenQueue => 'فتح الطابور';

  @override
  String get dashNoAppointmentsToday => 'لا توجد مواعيد اليوم';

  @override
  String get dashNoAppointmentsTodayMessage =>
      'تظهر حجوزات هذا الفرع هنا فور وصولها.';

  @override
  String dashShowingFirst(int count) {
    return 'يُعرض أول $count. افتح المواعيد لعرض اليوم كاملًا.';
  }

  @override
  String dashScheduleRowSemantics(
    String time,
    String name,
    String detail,
    String status,
  ) {
    return '$time، $name، $detail، $status';
  }

  @override
  String get dashDoctorsToday => 'أطباء اليوم';

  @override
  String get dashNoDoctorsAssigned => 'لا يوجد أطباء معيّنون لهذا الفرع.';

  @override
  String get dashComingUp => 'القادم';

  @override
  String get dashNothingComingUp =>
      'لا توجد إجازات أو عطلات أو أيام محجوزة بالكامل خلال الأيام السبعة القادمة.';

  @override
  String get dashBookingsThisWeek => 'حجوزات هذا الأسبوع';

  @override
  String dashWeekTotal(String range, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موعد',
      many: '$count موعدًا',
      few: '$count مواعيد',
      two: 'موعدان',
      one: 'موعد واحد',
      zero: 'لا توجد مواعيد',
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
      other: '$count موعد',
      many: '$count موعدًا',
      few: '$count مواعيد',
      two: 'موعدان',
      one: 'موعد واحد',
      zero: 'لا توجد مواعيد',
    );
    return '$day: $_temp0';
  }

  @override
  String dashBarClosedSemantics(String day, String reason) {
    return '$day: $reason';
  }

  @override
  String dashBarFullyBooked(String text) {
    return '$text، محجوز بالكامل';
  }

  @override
  String dashBarToday(String text) {
    return '$text، اليوم';
  }

  @override
  String get dashPlanAndClinic => 'الخطة والعيادة';

  @override
  String get dashPlan => 'الخطة';

  @override
  String get dashClinicLogo => 'شعار العيادة';

  @override
  String dashClinicIdLine(String id) {
    return 'معرّف العيادة $id';
  }

  @override
  String get dashEditProfile => 'تعديل الملف';

  @override
  String dashUsageUnlimited(String used) {
    return '$used · غير محدود';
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
    return '$label: $text، بلغ الحد';
  }

  @override
  String get myApplicationsTitle => 'طلبات عيادتي';

  @override
  String get myApplicationsEmptyTitle => 'لا توجد طلبات بعد';

  @override
  String get myApplicationsEmptyMessage => 'سجّل عيادتك للبدء.';

  @override
  String get myApplicationsRegister => 'تسجيل عيادة';

  @override
  String myApplicationsRowSubtitle(String date, String id) {
    return 'قُدّم في $date · $id';
  }

  @override
  String myApplicationIdSubtitle(String id) {
    return 'الطلب $id';
  }

  @override
  String get myApplicationWithdraw => 'سحب';

  @override
  String get myApplicationWithdrawTitle => 'هل تريد سحب الطلب؟';

  @override
  String get myApplicationWithdrawMessage => 'يمكنك تقديم طلب جديد لاحقًا.';

  @override
  String get myApplicationWithdrawn => 'تم سحب الطلب.';

  @override
  String get myApplicationApproved =>
      'تم اعتماد عيادتك. سجّل الخروج ثم الدخول مجددًا إن لم تظهر بعد.';

  @override
  String myApplicationNotApproved(String reason) {
    return 'لم يُعتمد: $reason';
  }

  @override
  String get myApplicationNoReason => 'لم يُذكر سبب';

  @override
  String myApplicationNeedInfo(String message) {
    return 'نحتاج إلى مزيد من المعلومات: $message';
  }

  @override
  String myApplicationWithTeam(String brand) {
    return 'طلبك لدى فريق $brand. سترى القرار هنا.';
  }

  @override
  String get myApplicationRespond => 'الرد';

  @override
  String get myApplicationRespondTitle => 'الرد على الطلب';

  @override
  String get myApplicationRespondMessage =>
      'يُرسَل ردك إلى المراجِع ويُعاد تقديم طلبك.';

  @override
  String get myApplicationSendResponse => 'إرسال الرد';

  @override
  String get myApplicationYourResponse => 'ردك';

  @override
  String get myApplicationResponseSent => 'تم إرسال الرد.';

  @override
  String get fieldSubmitted => 'تاريخ التقديم';

  @override
  String get myApplicationProgress => 'التقدّم';

  @override
  String get inviteJoinClinic => 'الانضمام إلى عيادة';

  @override
  String get inviteLinkIncomplete =>
      'رابط الدعوة هذا غير مكتمل. اطلب من العيادة إرساله مجددًا.';

  @override
  String inviteSignedInAs(String email) {
    return 'أنت مسجّل الدخول باسم $email. لا تصلح الدعوة إلا لعنوان البريد الذي أُرسلت إليه.';
  }

  @override
  String get inviteYourAccount => 'حسابك';

  @override
  String get inviteAccept => 'قبول الدعوة';

  @override
  String get inviteUseDifferentAccount => 'استخدام حساب آخر';

  @override
  String get clinicHomeTitle => 'عيادتك';

  @override
  String get clinicHomeSubtitle => 'ستظهر وحدات إدارة العيادة هنا عند إطلاقها.';

  @override
  String get clinicHomeReadOnly =>
      'دفعة اشتراكك متأخرة. يمكنك عرض المعلومات الحالية، لكن لا يمكنك إجراء تغييرات حتى يتم التجديد.';

  @override
  String get clinicHomeIncludedFeatures => 'الميزات المضمّنة';

  @override
  String clinicHomeSuspended(String brand) {
    return 'عيادتك موقوفة. تواصل مع دعم $brand.';
  }

  @override
  String get clinicHomeClosed => 'حساب عيادتك مغلق.';

  @override
  String get clinicHomeProvisioning =>
      'لا تزال عيادتك قيد الإعداد. يُرجى المراجعة بعد قليل.';

  @override
  String clinicHomeExpired(String brand) {
    return 'انتهى اشتراكك. تواصل مع $brand لتجديده.';
  }

  @override
  String get clinicHomeCancelled => 'تم إلغاء اشتراكك.';

  @override
  String clinicHomeSubSuspended(String brand) {
    return 'اشتراكك موقوف. تواصل مع دعم $brand.';
  }

  @override
  String get clinicHomeNoSubscription => 'ليس لعيادتك اشتراك بعد.';

  @override
  String clinicHomeRestricted(String brand) {
    return 'الوصول إلى عيادتك مقيّد. تواصل مع دعم $brand.';
  }

  @override
  String get foundationDescription => 'إدارة العيادات على الويب';

  @override
  String foundationEnvironment(String name) {
    return 'البيئة: $name';
  }

  @override
  String get foundationPhase0 => 'أساس المرحلة 0';

  @override
  String get foundationOpenDesignSystem => 'فتح نظام التصميم';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get authClinicAudience => 'سجّل الدخول لإدارة عيادتك';

  @override
  String authClinicRegistrationNote(String brand) {
    return 'إنشاء حساب لا يمنحك الوصول إلى أي عيادة. تمنح عيادتك أو $brand صلاحية الوصول.';
  }

  @override
  String get authClinicDeniedHint =>
      'تم تسجيل دخولك، لكن لم يُمنح حسابك صلاحية الوصول إلى أي عيادة بعد. اطلب من مسؤول عيادتك أن يرسل إليك دعوة.';

  @override
  String get statusFull => 'وصول كامل';

  @override
  String get statusReadOnly => 'قراءة فقط';

  @override
  String get statusBlocked => 'محظور';

  @override
  String get validationPhoneRequired => 'رقم الهاتف مطلوب.';

  @override
  String get validationPhoneNotMobile =>
      'أدخل رقم هاتف محمول: لا يمكن إرسال الرسائل إلى هاتف أرضي.';

  @override
  String validationPhoneInvalid(String example) {
    return 'أدخل رقم هاتف صحيحًا. لرقم من دولة أخرى، ابدأ بـ + ورمز الدولة (مثل $example).';
  }

  @override
  String get validationEmailRequired => 'البريد الإلكتروني مطلوب.';

  @override
  String get apptNewDateLabel => 'التاريخ الجديد';

  @override
  String get pendingAccessTitle => 'وصول إلى عيادة بانتظارك';

  @override
  String get pendingAccessStaffHint =>
      'أضافت عيادة هذا البريد الإلكتروني إلى فريقها. اقبل لتبدأ العمل هناك، أو ارفض إذا لم تتعرف عليها.';

  @override
  String get pendingAccessPatientHint =>
      'سجّلتك عيادة كمريض بهذا البريد الإلكتروني. اقبل لترى زياراتك ووصفاتك وتقاريرك من تلك العيادة.';

  @override
  String get pendingAccessAccept => 'قبول';

  @override
  String get pendingAccessDecline => 'رفض';

  @override
  String get pendingAccessDeclineTitle => 'رفض هذه العيادة؟';

  @override
  String pendingAccessDeclineMessage(String clinic) {
    return 'لن تحصل $clinic على وصول إلى حسابك. يمكن للعيادة دعوتك مرة أخرى لاحقًا.';
  }

  @override
  String pendingAccessAccepted(String clinic) {
    return 'أنت الآن متصل بـ $clinic.';
  }

  @override
  String get pendingAccessDeclined => 'تم رفض الدعوة.';

  @override
  String get pendingAccessActionFailed =>
      'لم ينجح ذلك. يرجى المحاولة مرة أخرى.';

  @override
  String get pendingAccessLoadFailed => 'تعذّر علينا التحقق من دعوات العيادات.';

  @override
  String get pendingAccessUnnamedClinic => 'عيادة';

  @override
  String get pendingAccessAsPatient => 'كمريض';

  @override
  String pendingAccessAsRole(String role) {
    return 'بصفة $role';
  }

  @override
  String get firstTimeHere => 'أول مرة هنا؟';

  @override
  String get setYourPassword => 'عيّن كلمة المرور';

  @override
  String get patientNoAccessTitle => 'عيادتك تمنحك الوصول';

  @override
  String get patientNoAccessMessage =>
      'تُنشئ عيادتك حسابات المرضى في EazyClinic. اطلب من العيادة إضافة بريدك الإلكتروني ومنحك الوصول إلى التطبيق، ثم استخدم البريد الذي ترسله لتعيين كلمة المرور.';

  @override
  String inviteDeliveryEmailSent(String email) {
    return 'أرسلنا إلى $email رابطًا لتعيين كلمة المرور. بعد ذلك يسجّل الدخول بهذا البريد.';
  }

  @override
  String inviteDeliveryExistingLogin(String email) {
    return 'لدى $email حساب دخول في EazyClinic بالفعل، لذا لم يُرسل بريد. بعد تسجيل الدخول سيرى هذا الطلب ويجب أن يقبله.';
  }

  @override
  String inviteDeliveryNotSent(String email) {
    return 'لم يُرسل أي بريد. انسخ الرابط أدناه وشاركه مع $email.';
  }

  @override
  String inviteDeliveryFailed(String email) {
    return 'تعذّر إرسال البريد إلى $email. انسخ الرابط أدناه وشاركه، أو أعد الإرسال لاحقًا.';
  }

  @override
  String get inviteLinkHelp => 'رابط التفعيل (مرة واحدة، لهذا البريد فقط):';

  @override
  String get giveAppAccess => 'منح الوصول إلى التطبيق';

  @override
  String get giveAppAccessHelp =>
      'ينشئ حساب دخول لهذا البريد ويرسل رابطًا لتعيين كلمة المرور.';

  @override
  String get patientGiveAppAccessHelp =>
      'يتيح للمريض استخدام تطبيق EazyClinic للمرضى بهذا البريد. للبالغين فقط.';

  @override
  String appAccessNotGiven(String reason) {
    return 'تم الحفظ، لكن لم يُمنح الوصول إلى التطبيق: $reason';
  }

  @override
  String get appAccessSectionTitle => 'الوصول إلى التطبيق';

  @override
  String get appAccessNone => 'لا يستخدم هذا المريض التطبيق بعد.';

  @override
  String get appAccessPending => 'بانتظار أن يعيّن المريض كلمة المرور أو يقبل.';

  @override
  String get appAccessLinked => 'متصل بتطبيق المرضى.';

  @override
  String get appAccessExpired =>
      'انتهت صلاحية رابط التفعيل. أعد الإرسال لإنشاء رابط جديد.';

  @override
  String get appAccessDeclined => 'رفض المريض الاتصال.';

  @override
  String get appAccessRevoked => 'تم سحب الوصول إلى التطبيق قبل استخدامه.';

  @override
  String get appAccessResend => 'إعادة الإرسال';

  @override
  String get appAccessRevoke => 'سحب';

  @override
  String get appAccessRevokeTitle => 'سحب الوصول إلى التطبيق؟';

  @override
  String get appAccessRevokeMessage =>
      'سيتوقف رابط التفعيل عن العمل. لن يتغير سجل المريض.';

  @override
  String get appAccessRevokedToast => 'تم سحب الوصول إلى التطبيق.';

  @override
  String get appAccessNeedsEmail =>
      'أضف عنوان بريد إلكتروني لمنح الوصول إلى التطبيق.';

  @override
  String get activateTitle => 'إعداد حساب الدخول إلى EazyClinic';

  @override
  String activateFor(String email, String clinic) {
    return '$email · $clinic';
  }

  @override
  String get activateChoosePassword => 'اختر كلمة مرور لحساب الدخول هذا.';

  @override
  String get activateSubmit => 'تعيين كلمة المرور';

  @override
  String get activateDoneTitle => 'تم تعيين كلمة المرور';

  @override
  String activateDone(String email) {
    return 'سجّل الدخول باستخدام $email. في المرة الأولى سنطلب منك تأكيد بريدك الإلكتروني.';
  }

  @override
  String activateSignInExisting(String email) {
    return 'لحساب الدخول هذا كلمة مرور بالفعل. سجّل الدخول باستخدام $email للمتابعة.';
  }

  @override
  String get activateInvalid =>
      'هذا الرابط غير صالح أو منتهي الصلاحية. اطلب رابطًا جديدًا من عيادتك.';

  @override
  String get activateWherePatient =>
      'افتح تطبيق EazyClinic للمرضى وسجّل الدخول.';

  @override
  String get activateWhereDoctor =>
      'سجّل الدخول عبر تطبيق EazyClinic للأطباء أو Doctor Workspace على الويب.';

  @override
  String get activateGoToSignIn => 'الانتقال إلى تسجيل الدخول';

  @override
  String get navClinicPlan => 'الخطة';

  @override
  String get navPlanRequests => 'طلبات الخطط';

  @override
  String get planDirectionUpgrade => 'ترقية';

  @override
  String get planDirectionDowngrade => 'تخفيض';

  @override
  String get planDirectionChange => 'تغيير';

  @override
  String get clinicPlanTitle => 'الخطة';

  @override
  String get clinicPlanSubtitle =>
      'ما تتضمنه خطتك، ومقدار ما تستخدمه منها، والخطط التي يمكنك الانتقال إليها.';

  @override
  String get clinicPlanRestricted =>
      'وصول عيادتك محدود حاليًا. لا يزال بإمكانك طلب خطة أخرى من هنا.';

  @override
  String clinicPlanPending(String plan, String date) {
    return 'أُرسل طلبك للانتقال إلى $plan في $date. سيراجعه فريق EazyClinic.';
  }

  @override
  String get clinicPlanWithdraw => 'سحب الطلب';

  @override
  String clinicPlanWithdrawConfirm(String plan) {
    return 'هل تريد سحب طلب الانتقال إلى $plan؟';
  }

  @override
  String get clinicPlanWithdrawn => 'تم سحب الطلب';

  @override
  String get clinicPlanCurrent => 'الخطة الحالية';

  @override
  String get clinicPlanNone =>
      'ليس لدى عيادتك خطة حاليًا. اختر واحدة أدناه وسيعدّها فريق EazyClinic.';

  @override
  String get clinicPlanNoPlanName => 'بلا خطة';

  @override
  String get clinicPlanUsage => 'الاستخدام';

  @override
  String get clinicPlanOthers => 'خطط أخرى';

  @override
  String get clinicPlanNoOthers => 'لا توجد خطط أخرى متاحة حاليًا.';

  @override
  String get clinicPlanRequestUpgrade => 'طلب الترقية';

  @override
  String get clinicPlanRequestDowngrade => 'طلب التخفيض';

  @override
  String get clinicPlanRequestChange => 'طلب هذه الخطة';

  @override
  String clinicPlanExceeds(String limits) {
    return 'أنت تستخدم بالفعل أكثر مما تسمح به هذه الخطة: $limits.';
  }

  @override
  String clinicPlanLoses(String features) {
    return 'غير مشمول في هذه الخطة: $features.';
  }

  @override
  String clinicPlanDialogTitle(String direction) {
    String _temp0 = intl.Intl.selectLogic(direction, {
      'upgrade': 'طلب ترقية',
      'downgrade': 'طلب تخفيض',
      'other': 'طلب تغيير الخطة',
    });
    return '$_temp0';
  }

  @override
  String clinicPlanDialogBody(String from, String to) {
    return 'سنطلب من فريق EazyClinic نقل عيادتك من $from إلى $to. لن يتغير شيء حتى يوافقوا.';
  }

  @override
  String get clinicPlanPaymentNote =>
      'تغيير الخطة لا يجدد اشتراكك ولا يدفع ثمنه. سيتواصل معك فريق EazyClinic بشأن أي دفعة.';

  @override
  String get clinicPlanNoteLabel => 'رسالة إلى فريق EazyClinic (اختياري)';

  @override
  String get clinicPlanSend => 'إرسال الطلب';

  @override
  String get clinicPlanSent => 'أُرسل الطلب إلى فريق EazyClinic';

  @override
  String get clinicPlanHistory => 'الطلبات';

  @override
  String get clinicPlanHistoryEmpty => 'لا توجد طلبات لتغيير الخطة بعد.';

  @override
  String clinicPlanFromTo(String from, String to) {
    return '$from ← $to';
  }

  @override
  String clinicPlanDecisionNote(String note) {
    return 'ملاحظة من فريق EazyClinic: $note';
  }

  @override
  String get clinicPlanViewPlans => 'عرض الخطط';

  @override
  String get planRequestsTitle => 'طلبات تغيير الخطة';

  @override
  String get planRequestsSubtitle =>
      'عيادات تطلب الانتقال إلى خطة أخرى. الموافقة تغيّر الخطة فورًا؛ ويُعالج الدفع بشكل منفصل.';

  @override
  String get planRequestsNounMany => 'طلبات';

  @override
  String get planRequestsNounOne => 'طلب';

  @override
  String get planRequestsEmptyTitle => 'لا توجد طلبات لتغيير الخطة';

  @override
  String get planRequestsEmptyMessage =>
      'تظهر هنا الطلبات التي ترسلها العيادات من صفحة الخطة.';

  @override
  String planRequestRowSemantic(String clinic, String status) {
    return 'طلب تغيير خطة من $clinic، $status';
  }

  @override
  String get planRequestChange => 'التغيير';

  @override
  String get planRequestRequestedBy => 'مقدم الطلب';

  @override
  String get planRequestSent => 'أُرسل';

  @override
  String planRequestDetailTitle(String clinic) {
    return '$clinic: تغيير الخطة';
  }

  @override
  String get planRequestApprove => 'موافقة';

  @override
  String get planRequestReject => 'رفض';

  @override
  String get planRequestApproveTitle => 'الموافقة على تغيير الخطة';

  @override
  String planRequestApproveBody(String clinic, String plan) {
    return 'تنتقل $clinic إلى $plan الآن. السعر والحدود والميزات تأتي من الخطة؛ وتبقى حالة الاشتراك وتواريخه كما هي.';
  }

  @override
  String get planRequestNoteForClinic => 'ملاحظة للعيادة (اختياري)';

  @override
  String get planRequestApproved => 'تم تغيير الخطة';

  @override
  String get planRequestRejectTitle => 'رفض تغيير الخطة';

  @override
  String get planRequestRejectMessage =>
      'سترى العيادة هذا السبب في صفحة الخطة.';

  @override
  String get planRequestRejected => 'تم رفض الطلب';

  @override
  String get planRequestPlanMoved => 'تغيّرت خطة العيادة منذ إرسال هذا الطلب.';

  @override
  String planRequestExceedsWarn(String limits) {
    return 'تستخدم العيادة أكثر مما تسمح به الخطة المطلوبة ($limits). الموافقة لا تحذف شيئًا، لكن تُرفض السجلات الجديدة من هذا النوع حتى يصبح الاستخدام ضمن الحد.';
  }

  @override
  String planRequestLosesWarn(String features) {
    return 'ستتوقف هذه الميزات عن العمل لدى العيادة: $features.';
  }

  @override
  String get planRequestDetails => 'الطلب';

  @override
  String get planRequestCurrentNow => 'الخطة الآن';

  @override
  String get planRequestRequested => 'الخطة المطلوبة';

  @override
  String get planRequestSubscription => 'الاشتراك';

  @override
  String get planRequestClinicNote => 'رسالة من العيادة';

  @override
  String get planRequestUsageNow => 'الاستخدام الحالي مقارنة بالخطة المطلوبة';

  @override
  String planRequestUsageOf(String used, String limit) {
    return '$used من $limit';
  }

  @override
  String get planRequestDecision => 'القرار';

  @override
  String get platformStatPlanRequests => 'طلبات خطط بانتظار القرار';

  @override
  String platformPlanRequestsWaiting(String count) {
    return 'بانتظار القرار: $count';
  }

  @override
  String get backAgainToExit => 'اضغط رجوع مرة أخرى للخروج';

  @override
  String get platformNavSectionClinics => 'العيادات';

  @override
  String get platformNavSectionPlans => 'الخطط والفوترة';

  @override
  String get platformNavSectionPlatform => 'المنصة';
}
