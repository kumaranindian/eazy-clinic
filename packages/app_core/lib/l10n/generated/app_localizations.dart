import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('hi'),
    Locale('ta'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'EazyClinic'**
  String get appName;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select your country'**
  String get selectCountry;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @languageTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get languageTamil;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get languageSystem;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @errorStateTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorStateTitle;

  /// No description provided for @errorStateMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check your connection and try again.'**
  String get errorStateMessage;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createYourAccount;

  /// No description provided for @newToApp.
  ///
  /// In en, this message translates to:
  /// **'New to EazyClinic?'**
  String get newToApp;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPassword;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the Terms of Service and acknowledge the Privacy Policy.'**
  String get acceptTerms;

  /// No description provided for @mustAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms to continue.'**
  String get mustAcceptTerms;

  /// No description provided for @checkingSession.
  ///
  /// In en, this message translates to:
  /// **'Checking your session…'**
  String get checkingSession;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'You appear to be offline'**
  String get offlineTitle;

  /// No description provided for @cannotSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Cannot sign you in'**
  String get cannotSignInTitle;

  /// No description provided for @offlineMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get offlineMessage;

  /// No description provided for @sessionVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not verify your session. Please try again.'**
  String get sessionVerifyFailed;

  /// No description provided for @accountSuspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account suspended'**
  String get accountSuspendedTitle;

  /// No description provided for @accountSuspendedMessage.
  ///
  /// In en, this message translates to:
  /// **'This account has been suspended. Please contact EazyClinic support or your clinic administrator.'**
  String get accountSuspendedMessage;

  /// No description provided for @accountDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Account disabled'**
  String get accountDisabledTitle;

  /// No description provided for @accountDisabledMessage.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled. Please contact EazyClinic support.'**
  String get accountDisabledMessage;

  /// No description provided for @accessUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Access not available'**
  String get accessUnavailableTitle;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verificationSentGeneric.
  ///
  /// In en, this message translates to:
  /// **'We sent you a verification link.'**
  String get verificationSentGeneric;

  /// No description provided for @verificationSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to {email}.'**
  String verificationSentTo(String email);

  /// No description provided for @verifyEmailInstructions.
  ///
  /// In en, this message translates to:
  /// **'Open the link in that email, then come back and continue. You will get access once your email is verified.'**
  String get verifyEmailInstructions;

  /// No description provided for @resendVerification.
  ///
  /// In en, this message translates to:
  /// **'Resend verification email'**
  String get resendVerification;

  /// No description provided for @verificationResent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent.'**
  String get verificationResent;

  /// No description provided for @emailNotVerifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Your email isn\'t verified yet. Please open the link we sent, then try again.'**
  String get emailNotVerifiedYet;

  /// No description provided for @verificationEmailSentTo.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent to {email}.'**
  String verificationEmailSentTo(String email);

  /// No description provided for @resendVerificationIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String resendVerificationIn(int seconds);

  /// No description provided for @checkYourEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkYourEmailTitle;

  /// No description provided for @resetLinkInfo.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, a password reset link has been sent. Check your inbox and spam folder. The link expires after a short time.'**
  String get resetLinkInfo;

  /// No description provided for @verifiedMyEmail.
  ///
  /// In en, this message translates to:
  /// **'I\'ve verified my email'**
  String get verifiedMyEmail;

  /// No description provided for @useDifferentEmail.
  ///
  /// In en, this message translates to:
  /// **'Use a different email'**
  String get useDifferentEmail;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required.'**
  String validationRequired(String field);

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get validationEmail;

  /// No description provided for @validationPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get validationPhone;

  /// No description provided for @validationPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get validationPasswordLength;

  /// No description provided for @validationPasswordMix.
  ///
  /// In en, this message translates to:
  /// **'Password must contain letters and numbers.'**
  String get validationPasswordMix;

  /// No description provided for @validationTooShort.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at least {min} characters.'**
  String validationTooShort(String field, int min);

  /// No description provided for @validationTooLong.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at most {max} characters.'**
  String validationTooLong(String field, int max);

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required.'**
  String get passwordRequired;

  /// No description provided for @confirmPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password.'**
  String get confirmPasswordPrompt;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server. Check your connection and try again.'**
  String get errorNetwork;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'The email or password is incorrect. Please try again.'**
  String get authInvalidCredentials;

  /// No description provided for @authAccountDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled. Please contact support.'**
  String get authAccountDisabled;

  /// No description provided for @authEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account with this email may already exist. Try signing in or resetting your password.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Please choose a stronger password (8+ characters with letters and numbers).'**
  String get authWeakPassword;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get authInvalidEmail;

  /// No description provided for @authTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a few minutes and try again.'**
  String get authTooManyRequests;

  /// No description provided for @authRequiresRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'For your security, please sign in again to continue.'**
  String get authRequiresRecentLogin;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get navAppointments;

  /// No description provided for @navPatients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get navPatients;

  /// No description provided for @navBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get navBilling;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get navQueue;

  /// No description provided for @navFollowups.
  ///
  /// In en, this message translates to:
  /// **'Follow-ups'**
  String get navFollowups;

  /// No description provided for @navNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @navRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get navRecords;

  /// No description provided for @navClinics.
  ///
  /// In en, this message translates to:
  /// **'Clinics'**
  String get navClinics;

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @navBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get navBranches;

  /// No description provided for @navLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get navLaboratory;

  /// No description provided for @bookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book appointment'**
  String get bookAppointment;

  /// No description provided for @myAppointments.
  ///
  /// In en, this message translates to:
  /// **'My appointments'**
  String get myAppointments;

  /// No description provided for @prescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get prescriptions;

  /// No description provided for @labReports.
  ///
  /// In en, this message translates to:
  /// **'Lab reports'**
  String get labReports;

  /// No description provided for @upcomingAppointment.
  ///
  /// In en, this message translates to:
  /// **'Upcoming appointment'**
  String get upcomingAppointment;

  /// No description provided for @noAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments yet'**
  String get noAppointments;

  /// No description provided for @statusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get statusBooked;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get statusCheckedIn;

  /// No description provided for @statusInConsultation.
  ///
  /// In en, this message translates to:
  /// **'In consultation'**
  String get statusInConsultation;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusNoShow.
  ///
  /// In en, this message translates to:
  /// **'No show'**
  String get statusNoShow;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusFinalized.
  ///
  /// In en, this message translates to:
  /// **'Finalized'**
  String get statusFinalized;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get statusPaid;

  /// No description provided for @statusPartiallyPaid.
  ///
  /// In en, this message translates to:
  /// **'Partially paid'**
  String get statusPartiallyPaid;

  /// No description provided for @statusOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get statusOutstanding;

  /// No description provided for @statusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get statusRefunded;

  /// No description provided for @appointmentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No appointments} =1{1 appointment} other{{count} appointments}}'**
  String appointmentsCount(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String minutesAgo(int count);

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled'**
  String get statusRescheduled;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusWaiting;

  /// No description provided for @statusCalled.
  ///
  /// In en, this message translates to:
  /// **'Called'**
  String get statusCalled;

  /// No description provided for @statusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get statusSkipped;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get statusInactive;

  /// No description provided for @statusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get statusSuspended;

  /// No description provided for @statusDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Deactivated'**
  String get statusDeactivated;

  /// No description provided for @statusInvited.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get statusInvited;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get statusRevoked;

  /// No description provided for @statusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get statusExpired;

  /// No description provided for @statusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get statusVerified;

  /// No description provided for @statusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get statusUnverified;

  /// No description provided for @statusVerificationPending.
  ///
  /// In en, this message translates to:
  /// **'Verification pending'**
  String get statusVerificationPending;

  /// No description provided for @statusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get statusUnderReview;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get statusSubmitted;

  /// No description provided for @statusAdditionalInformationRequired.
  ///
  /// In en, this message translates to:
  /// **'Additional information required'**
  String get statusAdditionalInformationRequired;

  /// No description provided for @statusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusWithdrawn;

  /// No description provided for @statusProvisioning.
  ///
  /// In en, this message translates to:
  /// **'Provisioning'**
  String get statusProvisioning;

  /// No description provided for @statusTrial.
  ///
  /// In en, this message translates to:
  /// **'Trial'**
  String get statusTrial;

  /// No description provided for @statusPastDue.
  ///
  /// In en, this message translates to:
  /// **'Past due'**
  String get statusPastDue;

  /// No description provided for @statusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get statusClosed;

  /// No description provided for @statusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statusArchived;

  /// No description provided for @statusMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged'**
  String get statusMerged;

  /// No description provided for @statusPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get statusPublished;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusPermanentlyFailed.
  ///
  /// In en, this message translates to:
  /// **'Permanently failed'**
  String get statusPermanentlyFailed;

  /// No description provided for @statusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get statusProcessing;

  /// No description provided for @statusQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get statusQueued;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get statusSent;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusRetryScheduled.
  ///
  /// In en, this message translates to:
  /// **'Retry scheduled'**
  String get statusRetryScheduled;

  /// No description provided for @statusConfigurationRequired.
  ///
  /// In en, this message translates to:
  /// **'Configuration required'**
  String get statusConfigurationRequired;

  /// No description provided for @statusIntent.
  ///
  /// In en, this message translates to:
  /// **'Intent'**
  String get statusIntent;

  /// No description provided for @statusAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Authorized'**
  String get statusAuthorized;

  /// No description provided for @statusCaptured.
  ///
  /// In en, this message translates to:
  /// **'Captured'**
  String get statusCaptured;

  /// No description provided for @statusPartiallyRefunded.
  ///
  /// In en, this message translates to:
  /// **'Partially refunded'**
  String get statusPartiallyRefunded;

  /// No description provided for @statusDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get statusDisputed;

  /// No description provided for @statusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusOverdue;

  /// No description provided for @statusRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get statusRequested;

  /// No description provided for @statusSamplePending.
  ///
  /// In en, this message translates to:
  /// **'Sample pending'**
  String get statusSamplePending;

  /// No description provided for @statusSampleCollected.
  ///
  /// In en, this message translates to:
  /// **'Sample collected'**
  String get statusSampleCollected;

  /// No description provided for @statusRecollectionRequired.
  ///
  /// In en, this message translates to:
  /// **'Recollection required'**
  String get statusRecollectionRequired;

  /// No description provided for @statusResultEntered.
  ///
  /// In en, this message translates to:
  /// **'Result entered'**
  String get statusResultEntered;

  /// No description provided for @statusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusOpen;

  /// No description provided for @statusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get statusResolved;

  /// No description provided for @statusNotAssessed.
  ///
  /// In en, this message translates to:
  /// **'Not assessed'**
  String get statusNotAssessed;

  /// No description provided for @statusPendingEvidence.
  ///
  /// In en, this message translates to:
  /// **'Pending evidence'**
  String get statusPendingEvidence;

  /// No description provided for @statusNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Not applicable'**
  String get statusNotApplicable;

  /// No description provided for @statusMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get statusMonthly;

  /// No description provided for @statusYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get statusYearly;

  /// No description provided for @statusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statusReady;

  /// No description provided for @statusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get statusScheduled;

  /// No description provided for @statusAmended.
  ///
  /// In en, this message translates to:
  /// **'Amended'**
  String get statusAmended;

  /// No description provided for @statusSuperseded.
  ///
  /// In en, this message translates to:
  /// **'Superseded'**
  String get statusSuperseded;

  /// No description provided for @statusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get statusDisabled;

  /// No description provided for @statusRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get statusRemoved;

  /// No description provided for @statusVoided.
  ///
  /// In en, this message translates to:
  /// **'Voided'**
  String get statusVoided;

  /// No description provided for @statusLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get statusLinked;

  /// No description provided for @statusUnlinked.
  ///
  /// In en, this message translates to:
  /// **'Unlinked'**
  String get statusUnlinked;

  /// No description provided for @statusGranted.
  ///
  /// In en, this message translates to:
  /// **'Granted'**
  String get statusGranted;

  /// No description provided for @statusCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get statusCollected;

  /// No description provided for @statusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get statusReceived;

  /// No description provided for @statusIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get statusIssued;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In en, this message translates to:
  /// **'Super admin'**
  String get roleSuperAdmin;

  /// No description provided for @rolePlatformSupportAdmin.
  ///
  /// In en, this message translates to:
  /// **'Support admin'**
  String get rolePlatformSupportAdmin;

  /// No description provided for @roleClinicOwner.
  ///
  /// In en, this message translates to:
  /// **'Clinic owner'**
  String get roleClinicOwner;

  /// No description provided for @roleClinicAdmin.
  ///
  /// In en, this message translates to:
  /// **'Clinic admin'**
  String get roleClinicAdmin;

  /// No description provided for @roleDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get roleDoctor;

  /// No description provided for @roleReceptionist.
  ///
  /// In en, this message translates to:
  /// **'Receptionist'**
  String get roleReceptionist;

  /// No description provided for @roleNurse.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get roleNurse;

  /// No description provided for @roleAccountant.
  ///
  /// In en, this message translates to:
  /// **'Accountant'**
  String get roleAccountant;

  /// No description provided for @roleLabTechnician.
  ///
  /// In en, this message translates to:
  /// **'Lab technician'**
  String get roleLabTechnician;

  /// No description provided for @rolePharmacist.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist'**
  String get rolePharmacist;

  /// No description provided for @sexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get sexMale;

  /// No description provided for @sexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get sexFemale;

  /// No description provided for @sexOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sexOther;

  /// No description provided for @sexUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not stated'**
  String get sexUnknown;

  /// Patient age in whole years and sex, e.g. in patient lists.
  ///
  /// In en, this message translates to:
  /// **'{age} y · {sex}'**
  String ageSex(int age, String sex);

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{age} y'**
  String ageYears(int age);

  /// No description provided for @navLabOrders.
  ///
  /// In en, this message translates to:
  /// **'Lab orders'**
  String get navLabOrders;

  /// No description provided for @navLabTests.
  ///
  /// In en, this message translates to:
  /// **'Lab tests'**
  String get navLabTests;

  /// No description provided for @navExternalLabs.
  ///
  /// In en, this message translates to:
  /// **'External labs'**
  String get navExternalLabs;

  /// No description provided for @navInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get navInvoices;

  /// No description provided for @navPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navPayments;

  /// No description provided for @navRefunds.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get navRefunds;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navExpenses;

  /// No description provided for @navFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get navFinance;

  /// No description provided for @navFinanceReports.
  ///
  /// In en, this message translates to:
  /// **'Finance reports'**
  String get navFinanceReports;

  /// No description provided for @navDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get navDoctors;

  /// No description provided for @navStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get navStaff;

  /// No description provided for @navInvitations.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get navInvitations;

  /// No description provided for @navAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get navAvailability;

  /// No description provided for @navAppointmentTypes.
  ///
  /// In en, this message translates to:
  /// **'Appointment types'**
  String get navAppointmentTypes;

  /// No description provided for @navServicesCharges.
  ///
  /// In en, this message translates to:
  /// **'Services & charges'**
  String get navServicesCharges;

  /// No description provided for @navClinicSettings.
  ///
  /// In en, this message translates to:
  /// **'Clinic settings'**
  String get navClinicSettings;

  /// No description provided for @navRolesAccess.
  ///
  /// In en, this message translates to:
  /// **'Roles & access'**
  String get navRolesAccess;

  /// No description provided for @navCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance'**
  String get navCompliance;

  /// No description provided for @navNotificationAdmin.
  ///
  /// In en, this message translates to:
  /// **'Notification admin'**
  String get navNotificationAdmin;

  /// No description provided for @navSectionFrontDesk.
  ///
  /// In en, this message translates to:
  /// **'Front desk'**
  String get navSectionFrontDesk;

  /// No description provided for @navSectionLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get navSectionLaboratory;

  /// No description provided for @navSectionBillingFinance.
  ///
  /// In en, this message translates to:
  /// **'Billing & finance'**
  String get navSectionBillingFinance;

  /// No description provided for @navSectionInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navSectionInsights;

  /// No description provided for @navSectionPracticeSetup.
  ///
  /// In en, this message translates to:
  /// **'Practice setup'**
  String get navSectionPracticeSetup;

  /// No description provided for @navSectionAdministration.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get navSectionAdministration;

  /// No description provided for @crumbNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get crumbNew;

  /// No description provided for @crumbEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get crumbEdit;

  /// No description provided for @crumbImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get crumbImport;

  /// No description provided for @crumbDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get crumbDetails;

  /// No description provided for @crumbDoctorQueue.
  ///
  /// In en, this message translates to:
  /// **'Doctor queue'**
  String get crumbDoctorQueue;

  /// No description provided for @breadcrumbLabel.
  ///
  /// In en, this message translates to:
  /// **'Breadcrumb'**
  String get breadcrumbLabel;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get actionCreate;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// No description provided for @actionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get actionSearch;

  /// No description provided for @actionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// No description provided for @actionPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get actionPrevious;

  /// No description provided for @actionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get actionToday;

  /// No description provided for @actionRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get actionRefresh;

  /// No description provided for @actionClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get actionClearFilters;

  /// No description provided for @actionShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get actionShowAll;

  /// No description provided for @actionView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get actionView;

  /// No description provided for @actionOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get actionOpen;

  /// No description provided for @actionDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get actionDownload;

  /// No description provided for @actionUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get actionUpload;

  /// No description provided for @actionExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get actionExport;

  /// No description provided for @actionImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get actionImportCsv;

  /// No description provided for @actionSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get actionSubmit;

  /// No description provided for @actionApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get actionApply;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get actionYes;

  /// No description provided for @actionNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get actionNo;

  /// No description provided for @actionActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get actionActivate;

  /// No description provided for @actionDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get actionDeactivate;

  /// No description provided for @actionSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get actionSaveChanges;

  /// No description provided for @filterAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get filterAllStatuses;

  /// No description provided for @filterAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get filterAllBranches;

  /// No description provided for @filterAllDoctors.
  ///
  /// In en, this message translates to:
  /// **'All doctors'**
  String get filterAllDoctors;

  /// No description provided for @fieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get fieldStatus;

  /// No description provided for @fieldBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get fieldBranch;

  /// No description provided for @fieldDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get fieldDoctor;

  /// No description provided for @fieldPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get fieldPatient;

  /// No description provided for @fieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get fieldDate;

  /// No description provided for @fieldTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get fieldTime;

  /// No description provided for @fieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get fieldType;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get fieldPhone;

  /// No description provided for @fieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get fieldNotes;

  /// No description provided for @fieldReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get fieldReason;

  /// No description provided for @fieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get fieldAmount;

  /// No description provided for @fieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get fieldDescription;

  /// No description provided for @fieldOptional.
  ///
  /// In en, this message translates to:
  /// **'{label} (optional)'**
  String fieldOptional(String label);

  /// No description provided for @validationRequiredField.
  ///
  /// In en, this message translates to:
  /// **'{label} is required.'**
  String validationRequiredField(String label);

  /// No description provided for @emptyNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyNothingHere;

  /// No description provided for @unreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No unread} other{{count} unread}}'**
  String unreadCount(int count);

  /// No description provided for @rowsPerPage.
  ///
  /// In en, this message translates to:
  /// **'Rows per page'**
  String get rowsPerPage;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String pageOf(int page, int pages);

  /// Footer copyright line. {company} is the legal name, shown in Latin script.
  ///
  /// In en, this message translates to:
  /// **'© {year} {company}. All rights reserved.'**
  String footerCopyright(String year, String company);

  /// Footer brand line. {brand} is EazyClinic (never translated).
  ///
  /// In en, this message translates to:
  /// **'{brand} · You Care. We Manage.'**
  String footerTagline(String brand);

  /// No description provided for @noValue.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get noValue;

  /// No description provided for @shellLoadingClinic.
  ///
  /// In en, this message translates to:
  /// **'Loading your clinic…'**
  String get shellLoadingClinic;

  /// No description provided for @shellNoAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get shellNoAccessTitle;

  /// No description provided for @shellNoAccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your role has no sections yet.'**
  String get shellNoAccessMessage;

  /// No description provided for @shellReadOnlyBanner.
  ///
  /// In en, this message translates to:
  /// **'Your subscription payment is overdue. You can view information but cannot make changes until it is renewed.'**
  String get shellReadOnlyBanner;

  /// No description provided for @shellWritesDisabledBanner.
  ///
  /// In en, this message translates to:
  /// **'Changes are currently disabled for this clinic.'**
  String get shellWritesDisabledBanner;

  /// No description provided for @shellClinicWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Clinic workspace'**
  String get shellClinicWorkspace;

  /// No description provided for @shellAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get shellAccount;

  /// No description provided for @shellClinicProfile.
  ///
  /// In en, this message translates to:
  /// **'Clinic profile'**
  String get shellClinicProfile;

  /// No description provided for @navApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get navApplications;

  /// No description provided for @navTenants.
  ///
  /// In en, this message translates to:
  /// **'Tenants'**
  String get navTenants;

  /// No description provided for @navPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get navPlans;

  /// No description provided for @navSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get navSubscriptions;

  /// No description provided for @navCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get navCountries;

  /// No description provided for @navAdministrators.
  ///
  /// In en, this message translates to:
  /// **'Administrators'**
  String get navAdministrators;

  /// No description provided for @navAuditLog.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get navAuditLog;

  /// No description provided for @platformAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform admin'**
  String get platformAdminTitle;

  /// No description provided for @platformNoRole.
  ///
  /// In en, this message translates to:
  /// **'No role'**
  String get platformNoRole;

  /// No description provided for @platformNoAccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your platform role has no sections.'**
  String get platformNoAccessMessage;

  /// No description provided for @platformSupportAdminLong.
  ///
  /// In en, this message translates to:
  /// **'Platform support admin'**
  String get platformSupportAdminLong;

  /// No description provided for @platformOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform overview'**
  String get platformOverviewTitle;

  /// No description provided for @platformOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Counts are read from live data. Updated {time}.'**
  String platformOverviewSubtitle(String time);

  /// No description provided for @platformStatsClinics.
  ///
  /// In en, this message translates to:
  /// **'Clinics'**
  String get platformStatsClinics;

  /// No description provided for @platformStatRegisteredClinics.
  ///
  /// In en, this message translates to:
  /// **'Registered clinics'**
  String get platformStatRegisteredClinics;

  /// No description provided for @platformStatActiveClinics.
  ///
  /// In en, this message translates to:
  /// **'Active clinics'**
  String get platformStatActiveClinics;

  /// No description provided for @platformStatsApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get platformStatsApplications;

  /// No description provided for @platformStatPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get platformStatPendingReview;

  /// No description provided for @platformStatInfoRequested.
  ///
  /// In en, this message translates to:
  /// **'Info requested'**
  String get platformStatInfoRequested;

  /// No description provided for @platformStatsSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get platformStatsSubscriptions;

  /// No description provided for @platformStatTrials.
  ///
  /// In en, this message translates to:
  /// **'Trials'**
  String get platformStatTrials;

  /// No description provided for @platformPlanDistribution.
  ///
  /// In en, this message translates to:
  /// **'Subscription plan distribution'**
  String get platformPlanDistribution;

  /// No description provided for @platformNoPlansYet.
  ///
  /// In en, this message translates to:
  /// **'No plans yet.'**
  String get platformNoPlansYet;

  /// Trailing count in the plan distribution list.
  ///
  /// In en, this message translates to:
  /// **'{count} subscriptions'**
  String platformSubscriptionsCount(String count);

  /// No description provided for @platformMrrTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly recurring revenue'**
  String get platformMrrTitle;

  /// No description provided for @platformMrrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available yet: online billing is not enabled, so there is no reliable revenue data.'**
  String get platformMrrUnavailable;

  /// No description provided for @platformRecentApplications.
  ///
  /// In en, this message translates to:
  /// **'Recent clinic applications'**
  String get platformRecentApplications;

  /// No description provided for @platformViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get platformViewAll;

  /// No description provided for @platformNoApplicationsYet.
  ///
  /// In en, this message translates to:
  /// **'No applications yet.'**
  String get platformNoApplicationsYet;

  /// No description provided for @platformRecentlyApproved.
  ///
  /// In en, this message translates to:
  /// **'Recently approved clinics'**
  String get platformRecentlyApproved;

  /// No description provided for @platformNoApprovedYet.
  ///
  /// In en, this message translates to:
  /// **'No approved clinics yet.'**
  String get platformNoApprovedYet;

  /// No description provided for @platformRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent platform activity'**
  String get platformRecentActivity;

  /// No description provided for @platformNoActivityYet.
  ///
  /// In en, this message translates to:
  /// **'No activity yet.'**
  String get platformNoActivityYet;

  /// No description provided for @platformActorSystem.
  ///
  /// In en, this message translates to:
  /// **'system'**
  String get platformActorSystem;

  /// No description provided for @adminsTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform administrators'**
  String get adminsTitle;

  /// No description provided for @adminsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People who can run the {brand} platform. Support admins can read; super admins can change things.'**
  String adminsSubtitle(String brand);

  /// No description provided for @adminsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add administrator'**
  String get adminsAdd;

  /// No description provided for @adminsAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a platform administrator'**
  String get adminsAddTitle;

  /// No description provided for @adminsGrantRole.
  ///
  /// In en, this message translates to:
  /// **'Grant role'**
  String get adminsGrantRole;

  /// No description provided for @adminsAddNote.
  ///
  /// In en, this message translates to:
  /// **'The person must already have signed up and verified their e-mail address.'**
  String get adminsAddNote;

  /// No description provided for @fieldEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'E-mail address'**
  String get fieldEmailAddress;

  /// No description provided for @fieldRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get fieldRole;

  /// No description provided for @adminsRoleGranted.
  ///
  /// In en, this message translates to:
  /// **'Role granted'**
  String get adminsRoleGranted;

  /// No description provided for @adminsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} as administrator'**
  String adminsRemoveTitle(String name);

  /// No description provided for @adminsRemoveRole.
  ///
  /// In en, this message translates to:
  /// **'Remove role'**
  String get adminsRemoveRole;

  /// No description provided for @adminsRemoveNote.
  ///
  /// In en, this message translates to:
  /// **'They keep their account but lose all platform access at once.'**
  String get adminsRemoveNote;

  /// No description provided for @adminsRoleRemoved.
  ///
  /// In en, this message translates to:
  /// **'Role removed'**
  String get adminsRoleRemoved;

  /// No description provided for @applicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic applications'**
  String get applicationsTitle;

  /// No description provided for @applicationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review clinics that want to join {brand}.'**
  String applicationsSubtitle(String brand);

  /// No description provided for @applicationsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search clinic name or application ID'**
  String get applicationsSearchHint;

  /// No description provided for @applicationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No applications found'**
  String get applicationsEmptyTitle;

  /// No description provided for @applicationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Applications appear here when a clinic submits its registration.'**
  String get applicationsEmptyMessage;

  /// No description provided for @applicationHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Application {id} · submitted {date}'**
  String applicationHeaderSubtitle(String id, String date);

  /// No description provided for @applicationStartReview.
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get applicationStartReview;

  /// No description provided for @applicationReviewStarted.
  ///
  /// In en, this message translates to:
  /// **'Review started.'**
  String get applicationReviewStarted;

  /// No description provided for @applicationRequestInfo.
  ///
  /// In en, this message translates to:
  /// **'Request information'**
  String get applicationRequestInfo;

  /// No description provided for @applicationRequestInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Request additional information'**
  String get applicationRequestInfoTitle;

  /// No description provided for @applicationRequestInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'The applicant will see this message and can respond.'**
  String get applicationRequestInfoMessage;

  /// No description provided for @applicationSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get applicationSendRequest;

  /// No description provided for @fieldMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get fieldMessage;

  /// No description provided for @applicationInfoRequested.
  ///
  /// In en, this message translates to:
  /// **'Information requested.'**
  String get applicationInfoRequested;

  /// No description provided for @applicationReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get applicationReject;

  /// No description provided for @applicationRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject application'**
  String get applicationRejectTitle;

  /// No description provided for @applicationRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'The applicant will see the reason. This cannot be undone.'**
  String get applicationRejectMessage;

  /// No description provided for @applicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected.'**
  String get applicationRejected;

  /// No description provided for @applicationApproveEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Approve…'**
  String get applicationApproveEllipsis;

  /// No description provided for @applicationInfoRequestedBanner.
  ///
  /// In en, this message translates to:
  /// **'Information requested: {message}'**
  String applicationInfoRequestedBanner(String message);

  /// No description provided for @applicationDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note: {note}'**
  String applicationDecisionNote(String note);

  /// No description provided for @applicationTenantSection.
  ///
  /// In en, this message translates to:
  /// **'Tenant'**
  String get applicationTenantSection;

  /// No description provided for @applicationOpenTenant.
  ///
  /// In en, this message translates to:
  /// **'Open tenant {id}'**
  String applicationOpenTenant(String id);

  /// No description provided for @applicationClinicSection.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get applicationClinicSection;

  /// No description provided for @fieldRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get fieldRegistrationNumber;

  /// No description provided for @fieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// No description provided for @fieldWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get fieldWebsite;

  /// No description provided for @fieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get fieldAddress;

  /// No description provided for @fieldAddressLine1.
  ///
  /// In en, this message translates to:
  /// **'Line 1'**
  String get fieldAddressLine1;

  /// No description provided for @fieldAddressLine2.
  ///
  /// In en, this message translates to:
  /// **'Line 2'**
  String get fieldAddressLine2;

  /// No description provided for @fieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get fieldCity;

  /// No description provided for @fieldState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get fieldState;

  /// No description provided for @fieldCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get fieldCountry;

  /// No description provided for @fieldPostalCode.
  ///
  /// In en, this message translates to:
  /// **'PIN / postal code'**
  String get fieldPostalCode;

  /// No description provided for @applicationApplicantSection.
  ///
  /// In en, this message translates to:
  /// **'Applicant / owner'**
  String get applicationApplicantSection;

  /// No description provided for @fieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fieldFullName;

  /// No description provided for @fieldDesignation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get fieldDesignation;

  /// No description provided for @applicationSignedInApplicant.
  ///
  /// In en, this message translates to:
  /// **'Signed-in applicant'**
  String get applicationSignedInApplicant;

  /// No description provided for @applicationExpectedUsage.
  ///
  /// In en, this message translates to:
  /// **'Expected usage'**
  String get applicationExpectedUsage;

  /// No description provided for @applicationPatientsPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Patients per month'**
  String get applicationPatientsPerMonth;

  /// No description provided for @applicationPreferredPlan.
  ///
  /// In en, this message translates to:
  /// **'Preferred plan'**
  String get applicationPreferredPlan;

  /// No description provided for @applicationStatusHistory.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get applicationStatusHistory;

  /// No description provided for @applicationInternalNotes.
  ///
  /// In en, this message translates to:
  /// **'Internal notes (not visible to the applicant)'**
  String get applicationInternalNotes;

  /// No description provided for @applicationAddNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Add internal note'**
  String get applicationAddNoteTitle;

  /// No description provided for @applicationAddNoteMessage.
  ///
  /// In en, this message translates to:
  /// **'Only platform staff can see this.'**
  String get applicationAddNoteMessage;

  /// No description provided for @applicationAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get applicationAddNote;

  /// No description provided for @fieldNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get fieldNote;

  /// No description provided for @applicationNoteAdded.
  ///
  /// In en, this message translates to:
  /// **'Note added.'**
  String get applicationNoteAdded;

  /// No description provided for @applicationNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes.'**
  String get applicationNoNotes;

  /// No description provided for @applicationApprovedActive.
  ///
  /// In en, this message translates to:
  /// **'Application approved. The clinic is active.'**
  String get applicationApprovedActive;

  /// No description provided for @applicationApprovedProvisioningFailed.
  ///
  /// In en, this message translates to:
  /// **'Approved, but provisioning did not finish. Open the tenant and retry provisioning.'**
  String get applicationApprovedProvisioningFailed;

  /// No description provided for @applicationApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this clinic?'**
  String get applicationApproveTitle;

  /// No description provided for @fieldOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get fieldOwner;

  /// No description provided for @fieldOwnerEmail.
  ///
  /// In en, this message translates to:
  /// **'Owner email'**
  String get fieldOwnerEmail;

  /// No description provided for @fieldOwnerPhone.
  ///
  /// In en, this message translates to:
  /// **'Owner phone'**
  String get fieldOwnerPhone;

  /// No description provided for @applicationRequestedPlan.
  ///
  /// In en, this message translates to:
  /// **'Requested plan'**
  String get applicationRequestedPlan;

  /// No description provided for @valueNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get valueNone;

  /// No description provided for @applicationApproveInfo.
  ///
  /// In en, this message translates to:
  /// **'Approving creates a new clinic (tenant) and makes the applicant its owner. The clinic becomes active once setup completes. This is recorded in the audit log.'**
  String get applicationApproveInfo;

  /// No description provided for @applicationPlansLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load plans. You can approve without a subscription.'**
  String get applicationPlansLoadFailed;

  /// No description provided for @applicationInitialPlan.
  ///
  /// In en, this message translates to:
  /// **'Initial subscription plan (optional)'**
  String get applicationInitialPlan;

  /// No description provided for @applicationNoSubscriptionYet.
  ///
  /// In en, this message translates to:
  /// **'No subscription yet'**
  String get applicationNoSubscriptionYet;

  /// No description provided for @applicationStartTrial.
  ///
  /// In en, this message translates to:
  /// **'Start with a trial'**
  String get applicationStartTrial;

  /// No description provided for @fieldNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get fieldNoteOptional;

  /// No description provided for @applicationApproveCreate.
  ///
  /// In en, this message translates to:
  /// **'Approve and create clinic'**
  String get applicationApproveCreate;

  /// No description provided for @validationRequiredShort.
  ///
  /// In en, this message translates to:
  /// **'Required.'**
  String get validationRequiredShort;

  /// No description provided for @validationWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get validationWholeNumber;

  /// No description provided for @validationWholeNumberMax.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number up to {max}.'**
  String validationWholeNumberMax(int max);

  /// No description provided for @validationEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get validationEnterAmount;

  /// No description provided for @weekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySunday;

  /// No description provided for @hoursOpens.
  ///
  /// In en, this message translates to:
  /// **'Opens {time}'**
  String hoursOpens(String time);

  /// No description provided for @hoursCloses.
  ///
  /// In en, this message translates to:
  /// **'Closes {time}'**
  String hoursCloses(String time);

  /// No description provided for @hoursAddBreak.
  ///
  /// In en, this message translates to:
  /// **'Add break'**
  String get hoursAddBreak;

  /// No description provided for @hoursClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get hoursClosed;

  /// No description provided for @hoursOvernight.
  ///
  /// In en, this message translates to:
  /// **'Closes after midnight (overnight).'**
  String get hoursOvernight;

  /// No description provided for @hoursBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get hoursBreak;

  /// Between two time buttons of a break: '13:00 to 14:00'.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get hoursTo;

  /// No description provided for @hoursRemoveBreak.
  ///
  /// In en, this message translates to:
  /// **'Remove break'**
  String get hoursRemoveBreak;

  /// No description provided for @teamGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get teamGender;

  /// No description provided for @teamGenderUndisclosed.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get teamGenderUndisclosed;

  /// No description provided for @teamGenderHelper.
  ///
  /// In en, this message translates to:
  /// **'Sets the profile illustration. Other and \"Prefer not to say\" show the role emblem.'**
  String get teamGenderHelper;

  /// No description provided for @roleDescClinicOwner.
  ///
  /// In en, this message translates to:
  /// **'Owns the clinic account'**
  String get roleDescClinicOwner;

  /// No description provided for @roleDescClinicAdmin.
  ///
  /// In en, this message translates to:
  /// **'Runs the clinic, team and settings'**
  String get roleDescClinicAdmin;

  /// No description provided for @roleDescDoctor.
  ///
  /// In en, this message translates to:
  /// **'Consultations and prescriptions'**
  String get roleDescDoctor;

  /// No description provided for @roleDescReceptionist.
  ///
  /// In en, this message translates to:
  /// **'Front desk, appointments and queue'**
  String get roleDescReceptionist;

  /// No description provided for @roleDescNurse.
  ///
  /// In en, this message translates to:
  /// **'Vitals and patient care'**
  String get roleDescNurse;

  /// No description provided for @roleDescAccountant.
  ///
  /// In en, this message translates to:
  /// **'Invoices, payments and expenses'**
  String get roleDescAccountant;

  /// No description provided for @roleDescLabTechnician.
  ///
  /// In en, this message translates to:
  /// **'Lab orders and results'**
  String get roleDescLabTechnician;

  /// No description provided for @roleDescPharmacist.
  ///
  /// In en, this message translates to:
  /// **'Medicines and dispensing'**
  String get roleDescPharmacist;

  /// No description provided for @inviteCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitation created'**
  String get inviteCreatedTitle;

  /// No description provided for @inviteNotSentWarning.
  ///
  /// In en, this message translates to:
  /// **'No email or SMS was sent: delivery is not configured. Copy this link and send it to the invitee. It is shown only once and works for one person only.'**
  String get inviteNotSentWarning;

  /// No description provided for @inviteInvitee.
  ///
  /// In en, this message translates to:
  /// **'Invitee: {email}'**
  String inviteInvitee(String email);

  /// No description provided for @inviteExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String inviteExpires(String date);

  /// No description provided for @inviteSameEmail.
  ///
  /// In en, this message translates to:
  /// **'They must sign in (or register) with exactly this email address.'**
  String get inviteSameEmail;

  /// No description provided for @inviteLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get inviteLinkCopied;

  /// No description provided for @inviteCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get inviteCopyLink;

  /// No description provided for @navOpenMenu.
  ///
  /// In en, this message translates to:
  /// **'Open navigation menu'**
  String get navOpenMenu;

  /// No description provided for @navExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand navigation'**
  String get navExpand;

  /// No description provided for @navCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse navigation'**
  String get navCollapse;

  /// No description provided for @navMain.
  ///
  /// In en, this message translates to:
  /// **'Main navigation'**
  String get navMain;

  /// Screen-reader label of the logo. {brand} is EazyClinic (never translated).
  ///
  /// In en, this message translates to:
  /// **'{brand}. You Care. We Manage.'**
  String brandSemanticLabel(String brand);

  /// No description provided for @dateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get dateRangeLabel;

  /// No description provided for @dateAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get dateAnyTime;

  /// No description provided for @dateYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dateYesterday;

  /// No description provided for @dateLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get dateLast7Days;

  /// No description provided for @dateLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get dateLast30Days;

  /// No description provided for @dateThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get dateThisMonth;

  /// No description provided for @dateLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get dateLastMonth;

  /// No description provided for @dateLast12Months.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get dateLast12Months;

  /// No description provided for @dateCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Custom range…'**
  String get dateCustomRange;

  /// No description provided for @dateClear.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get dateClear;

  /// No description provided for @pageFirst.
  ///
  /// In en, this message translates to:
  /// **'First page'**
  String get pageFirst;

  /// No description provided for @pagePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get pagePrevious;

  /// No description provided for @pageNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get pageNext;

  /// No description provided for @pageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String pageNumber(int page);

  /// Default plural noun for list rows, used inside other sentences.
  ///
  /// In en, this message translates to:
  /// **'records'**
  String get listNounRecords;

  /// Default singular noun for a list row.
  ///
  /// In en, this message translates to:
  /// **'record'**
  String get listNounRecord;

  /// No description provided for @listShowingRange.
  ///
  /// In en, this message translates to:
  /// **'Showing {from}–{to} {noun}'**
  String listShowingRange(int from, int to, String noun);

  /// No description provided for @listShowingRangeOf.
  ///
  /// In en, this message translates to:
  /// **'Showing {from}–{to} of {total} {noun}'**
  String listShowingRangeOf(int from, int to, int total, String noun);

  /// No description provided for @listShowingFirst.
  ///
  /// In en, this message translates to:
  /// **'Showing the first {count} {noun}'**
  String listShowingFirst(int count, String noun);

  /// Number of rows in a list. {noun} plural and {nounOne} singular come from the caller.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 {nounOne}} other{{count} {noun}}}'**
  String listCount(int count, String noun, String nounOne);

  /// No description provided for @listNoMatching.
  ///
  /// In en, this message translates to:
  /// **'No matching {noun}'**
  String listNoMatching(String noun);

  /// No description provided for @listNoMatchingMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters. Widen the date range or clear the filters.'**
  String get listNoMatchingMessage;

  /// No description provided for @listNotCombined.
  ///
  /// In en, this message translates to:
  /// **'Not combined with the filter beside it'**
  String get listNotCombined;

  /// No description provided for @listDateOf.
  ///
  /// In en, this message translates to:
  /// **'Date of'**
  String get listDateOf;

  /// No description provided for @listLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get listLoadMore;

  /// No description provided for @listCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load this list'**
  String get listCouldNotLoad;

  /// No description provided for @commonNotPermitted.
  ///
  /// In en, this message translates to:
  /// **'Not permitted'**
  String get commonNotPermitted;

  /// No description provided for @commonCouldNotLoadPage.
  ///
  /// In en, this message translates to:
  /// **'Could not load this page'**
  String get commonCouldNotLoadPage;

  /// No description provided for @commonPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get commonPleaseTryAgain;

  /// No description provided for @commonSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get commonSomethingWentWrong;

  /// No description provided for @commonUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get commonUnlimited;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @relativeToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get relativeToday;

  /// No description provided for @relativeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get relativeTomorrow;

  /// No description provided for @relativeYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get relativeYesterday;

  /// No description provided for @relativeInDays.
  ///
  /// In en, this message translates to:
  /// **'in {days} days'**
  String relativeInDays(int days);

  /// No description provided for @relativeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago'**
  String relativeDaysAgo(int days);

  /// No description provided for @appFrameMyClinic.
  ///
  /// In en, this message translates to:
  /// **'My clinic'**
  String get appFrameMyClinic;

  /// No description provided for @appFrameApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get appFrameApplications;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// Label of a typed date field. YYYY-MM-DD is the input format and stays in Latin letters.
  ///
  /// In en, this message translates to:
  /// **'{label} (YYYY-MM-DD)'**
  String dialogDateFieldLabel(String label);

  /// No description provided for @dialogMoneyFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} ({currency})'**
  String dialogMoneyFieldLabel(String label, String currency);

  /// No description provided for @dialogDateFormatError.
  ///
  /// In en, this message translates to:
  /// **'Use the format YYYY-MM-DD.'**
  String get dialogDateFormatError;

  /// No description provided for @dialogAmountFormatError.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount like 1250.50.'**
  String get dialogAmountFormatError;

  /// No description provided for @fieldGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get fieldGender;

  /// No description provided for @patientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everyone registered at your clinic. Contact details are masked; open a record to see it in full.'**
  String get patientsSubtitle;

  /// No description provided for @patientsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, MRN, phone or e-mail'**
  String get patientsSearchHint;

  /// No description provided for @patientsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No patients found'**
  String get patientsEmptyTitle;

  /// No description provided for @patientsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Register a patient, or change the search and filters.'**
  String get patientsEmptyMessage;

  /// No description provided for @patientRegister.
  ///
  /// In en, this message translates to:
  /// **'Register patient'**
  String get patientRegister;

  /// No description provided for @patientsNoun.
  ///
  /// In en, this message translates to:
  /// **'patients'**
  String get patientsNoun;

  /// No description provided for @patientsNounOne.
  ///
  /// In en, this message translates to:
  /// **'patient'**
  String get patientsNounOne;

  /// No description provided for @patientColAgeSex.
  ///
  /// In en, this message translates to:
  /// **'Age / sex'**
  String get patientColAgeSex;

  /// No description provided for @patientDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get patientDateOfBirth;

  /// No description provided for @patientDobEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get patientDobEstimated;

  /// No description provided for @patientRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get patientRegistered;

  /// No description provided for @patientAppLinked.
  ///
  /// In en, this message translates to:
  /// **'App linked'**
  String get patientAppLinked;

  /// No description provided for @patientGenderUndisclosed.
  ///
  /// In en, this message translates to:
  /// **'Undisclosed'**
  String get patientGenderUndisclosed;

  /// Age of a baby under one year, abbreviated ("3 mo").
  ///
  /// In en, this message translates to:
  /// **'{months} mo'**
  String patientAgeMonths(int months);

  /// Estimated age in years (only the age was known).
  ///
  /// In en, this message translates to:
  /// **'~{age} y'**
  String patientAgeYearsApprox(int age);

  /// No description provided for @patientAgeAndSex.
  ///
  /// In en, this message translates to:
  /// **'{age} · {sex}'**
  String patientAgeAndSex(String age, String sex);

  /// No description provided for @patientRowSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, {mrn}, {status}'**
  String patientRowSemantics(String name, String mrn, String status);

  /// No description provided for @patientConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Registration needs the patient\'s consent. Ask them and tick the box only if they agree.'**
  String get patientConsentRequired;

  /// No description provided for @patientMaybeAlreadySaved.
  ///
  /// In en, this message translates to:
  /// **'This registration may already have been saved. Check the patient list before registering again.'**
  String get patientMaybeAlreadySaved;

  /// No description provided for @patientEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit patient'**
  String get patientEditTitle;

  /// No description provided for @patientEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Identity, MRN and branch cannot be changed here.'**
  String get patientEditSubtitle;

  /// No description provided for @patientRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The clinic ID and MRN are assigned automatically.'**
  String get patientRegisterSubtitle;

  /// No description provided for @patientPersonalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get patientPersonalDetails;

  /// No description provided for @patientChooseBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch.'**
  String get patientChooseBranch;

  /// No description provided for @patientPreferredName.
  ///
  /// In en, this message translates to:
  /// **'Preferred name'**
  String get patientPreferredName;

  /// No description provided for @patientAgeOnly.
  ///
  /// In en, this message translates to:
  /// **'Age only'**
  String get patientAgeOnly;

  /// No description provided for @patientAgeInYears.
  ///
  /// In en, this message translates to:
  /// **'Age in years'**
  String get patientAgeInYears;

  /// No description provided for @patientAgeHelper.
  ///
  /// In en, this message translates to:
  /// **'Saved as an estimated date of birth.'**
  String get patientAgeHelper;

  /// No description provided for @patientAgeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the age in whole years (0-125).'**
  String get patientAgeInvalid;

  /// No description provided for @patientDobFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (YYYY-MM-DD)'**
  String get patientDobFieldLabel;

  /// No description provided for @patientDobInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use the format YYYY-MM-DD, or choose \"Age only\".'**
  String get patientDobInvalid;

  /// No description provided for @patientChooseOne.
  ///
  /// In en, this message translates to:
  /// **'Choose one.'**
  String get patientChooseOne;

  /// No description provided for @patientBloodGroup.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get patientBloodGroup;

  /// No description provided for @patientBloodUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get patientBloodUnknown;

  /// No description provided for @patientOccupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get patientOccupation;

  /// No description provided for @patientContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get patientContact;

  /// No description provided for @patientPhoneOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number or an email address.'**
  String get patientPhoneOrEmail;

  /// No description provided for @patientAlternatePhone.
  ///
  /// In en, this message translates to:
  /// **'Alternate phone'**
  String get patientAlternatePhone;

  /// No description provided for @patientPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred language (e.g. en, hi)'**
  String get patientPreferredLanguage;

  /// No description provided for @patientPreferredContact.
  ///
  /// In en, this message translates to:
  /// **'Preferred contact method'**
  String get patientPreferredContact;

  /// No description provided for @patientContactSms.
  ///
  /// In en, this message translates to:
  /// **'Sms'**
  String get patientContactSms;

  /// No description provided for @patientContactWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp'**
  String get patientContactWhatsapp;

  /// No description provided for @patientAddressOptional.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get patientAddressOptional;

  /// No description provided for @patientAddressLine1.
  ///
  /// In en, this message translates to:
  /// **'Address line 1'**
  String get patientAddressLine1;

  /// No description provided for @patientAddressLine2.
  ///
  /// In en, this message translates to:
  /// **'Address line 2'**
  String get patientAddressLine2;

  /// No description provided for @patientCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get patientCity;

  /// No description provided for @patientState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get patientState;

  /// No description provided for @patientPostalCode.
  ///
  /// In en, this message translates to:
  /// **'PIN / postal code'**
  String get patientPostalCode;

  /// No description provided for @patientAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get patientAddress;

  /// No description provided for @patientPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get patientPin;

  /// No description provided for @patientValidationMinChars.
  ///
  /// In en, this message translates to:
  /// **'{label} must be at least {min} characters.'**
  String patientValidationMinChars(String label, int min);

  /// No description provided for @patientGuardianSection.
  ///
  /// In en, this message translates to:
  /// **'Guardian (for a minor)'**
  String get patientGuardianSection;

  /// No description provided for @patientGuardianInfo.
  ///
  /// In en, this message translates to:
  /// **'A minor needs a guardian. Verification is your attestation after seeing a document; a relationship label alone proves nothing.'**
  String get patientGuardianInfo;

  /// No description provided for @patientGuardianName.
  ///
  /// In en, this message translates to:
  /// **'Guardian name'**
  String get patientGuardianName;

  /// No description provided for @patientRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get patientRelationship;

  /// No description provided for @patientGuardianPhone.
  ///
  /// In en, this message translates to:
  /// **'Guardian phone'**
  String get patientGuardianPhone;

  /// No description provided for @patientDocumentSeen.
  ///
  /// In en, this message translates to:
  /// **'Document seen'**
  String get patientDocumentSeen;

  /// No description provided for @patientCheckGovernmentId.
  ///
  /// In en, this message translates to:
  /// **'Government id sighted'**
  String get patientCheckGovernmentId;

  /// No description provided for @patientCheckBirthCertificate.
  ///
  /// In en, this message translates to:
  /// **'Birth certificate sighted'**
  String get patientCheckBirthCertificate;

  /// No description provided for @patientCheckCourtOrder.
  ///
  /// In en, this message translates to:
  /// **'Court order sighted'**
  String get patientCheckCourtOrder;

  /// No description provided for @patientCheckOtherDocument.
  ///
  /// In en, this message translates to:
  /// **'Other document sighted'**
  String get patientCheckOtherDocument;

  /// No description provided for @patientCheckKnownInPerson.
  ///
  /// In en, this message translates to:
  /// **'Known patient in person'**
  String get patientCheckKnownInPerson;

  /// No description provided for @patientRestrictedNotes.
  ///
  /// In en, this message translates to:
  /// **'Restricted notes'**
  String get patientRestrictedNotes;

  /// No description provided for @patientRestrictedNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes visible to clinical staff only'**
  String get patientRestrictedNotesLabel;

  /// No description provided for @patientConsentSection.
  ///
  /// In en, this message translates to:
  /// **'Consent'**
  String get patientConsentSection;

  /// No description provided for @patientConsentHow.
  ///
  /// In en, this message translates to:
  /// **'How was it given?'**
  String get patientConsentHow;

  /// No description provided for @patientMethodInPersonSigned.
  ///
  /// In en, this message translates to:
  /// **'In person signed'**
  String get patientMethodInPersonSigned;

  /// No description provided for @patientMethodInPersonVerbal.
  ///
  /// In en, this message translates to:
  /// **'In person verbal'**
  String get patientMethodInPersonVerbal;

  /// No description provided for @patientMethodDigitalForm.
  ///
  /// In en, this message translates to:
  /// **'Digital form'**
  String get patientMethodDigitalForm;

  /// No description provided for @patientMethodPhoneRecorded.
  ///
  /// In en, this message translates to:
  /// **'Phone recorded'**
  String get patientMethodPhoneRecorded;

  /// No description provided for @patientConsentReference.
  ///
  /// In en, this message translates to:
  /// **'Form / reference number (optional)'**
  String get patientConsentReference;

  /// No description provided for @patientConsentByGuardian.
  ///
  /// In en, this message translates to:
  /// **'The verified guardian has given this consent'**
  String get patientConsentByGuardian;

  /// No description provided for @patientConsentByPatient.
  ///
  /// In en, this message translates to:
  /// **'The patient has given this consent'**
  String get patientConsentByPatient;

  /// No description provided for @patientConsentLeaveUnticked.
  ///
  /// In en, this message translates to:
  /// **'Leave unticked unless they clearly agreed.'**
  String get patientConsentLeaveUnticked;

  /// No description provided for @patientConsentDefaultText.
  ///
  /// In en, this message translates to:
  /// **'I agree that this clinic may collect, store and use my personal and medical information to provide my care.'**
  String get patientConsentDefaultText;

  /// No description provided for @patientDuplicateTitle.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicate patients'**
  String get patientDuplicateTitle;

  /// No description provided for @patientDuplicateInfo.
  ///
  /// In en, this message translates to:
  /// **'Records are never merged automatically. Check these people; if this is a different person, say why and continue.'**
  String get patientDuplicateInfo;

  /// No description provided for @patientDuplicateMatch.
  ///
  /// In en, this message translates to:
  /// **'{birth} · {phone} · {level, select, high{High match} medium{Medium match} low{Low match} other{Possible match}} ({reasons})'**
  String patientDuplicateMatch(
    String birth,
    String phone,
    String level,
    String reasons,
  );

  /// No description provided for @patientMatchNameBirth.
  ///
  /// In en, this message translates to:
  /// **'Name and birth date'**
  String get patientMatchNameBirth;

  /// No description provided for @patientMatchPhoneAddress.
  ///
  /// In en, this message translates to:
  /// **'Phone and address'**
  String get patientMatchPhoneAddress;

  /// No description provided for @patientDuplicateWhy.
  ///
  /// In en, this message translates to:
  /// **'Why is this a different person?'**
  String get patientDuplicateWhy;

  /// No description provided for @patientGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get patientGoBack;

  /// No description provided for @patientDifferentPerson.
  ///
  /// In en, this message translates to:
  /// **'Different person, continue'**
  String get patientDifferentPerson;

  /// Separator between items of a short inline list.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listSeparator;

  /// No description provided for @patientAgeEstimated.
  ///
  /// In en, this message translates to:
  /// **'Age estimated'**
  String get patientAgeEstimated;

  /// No description provided for @patientAboutYearsEstimated.
  ///
  /// In en, this message translates to:
  /// **'{age, plural, =1{About 1 year (estimated DOB)} other{About {age} years (estimated DOB)}}'**
  String patientAboutYearsEstimated(int age);

  /// No description provided for @teamSearchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get teamSearchByName;

  /// No description provided for @teamSpeciality.
  ///
  /// In en, this message translates to:
  /// **'Speciality'**
  String get teamSpeciality;

  /// No description provided for @teamRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get teamRole;

  /// No description provided for @teamDesignation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get teamDesignation;

  /// No description provided for @teamDepartment.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get teamDepartment;

  /// No description provided for @teamDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get teamDateOfBirth;

  /// No description provided for @teamDateOfBirthIso.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (YYYY-MM-DD)'**
  String get teamDateOfBirthIso;

  /// No description provided for @teamNoBranchYet.
  ///
  /// In en, this message translates to:
  /// **'No branch yet'**
  String get teamNoBranchYet;

  /// No description provided for @teamLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get teamLogin;

  /// No description provided for @teamAccountNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get teamAccountNone;

  /// No description provided for @teamInviteToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Invite to sign in'**
  String get teamInviteToSignIn;

  /// No description provided for @teamInvitationPendingNote.
  ///
  /// In en, this message translates to:
  /// **'An invitation is pending. Manage it under Invitations.'**
  String get teamInvitationPendingNote;

  /// No description provided for @teamNoActiveBranches.
  ///
  /// In en, this message translates to:
  /// **'No active branches yet. You can assign branches later.'**
  String get teamNoActiveBranches;

  /// No description provided for @doctorsSubtitleAll.
  ///
  /// In en, this message translates to:
  /// **'All doctors you can see.'**
  String get doctorsSubtitleAll;

  /// No description provided for @doctorsSubtitleBranch.
  ///
  /// In en, this message translates to:
  /// **'Doctors assigned to the selected branch.'**
  String get doctorsSubtitleBranch;

  /// No description provided for @doctorsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No doctors found'**
  String get doctorsEmptyTitle;

  /// No description provided for @doctorsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a doctor profile, then assign them to a branch.'**
  String get doctorsEmptyMessage;

  /// No description provided for @doctorAdd.
  ///
  /// In en, this message translates to:
  /// **'Add doctor'**
  String get doctorAdd;

  /// No description provided for @doctorHasLogin.
  ///
  /// In en, this message translates to:
  /// **'Has login'**
  String get doctorHasLogin;

  /// No description provided for @doctorProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor profile'**
  String get doctorProfileTitle;

  /// No description provided for @doctorDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate doctor?'**
  String get doctorDeactivateTitle;

  /// No description provided for @doctorDeactivateMessage.
  ///
  /// In en, this message translates to:
  /// **'The profile and assignment history are kept. This frees a doctor seat.'**
  String get doctorDeactivateMessage;

  /// No description provided for @doctorDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Doctor deactivated.'**
  String get doctorDeactivated;

  /// No description provided for @doctorActivated.
  ///
  /// In en, this message translates to:
  /// **'Doctor activated.'**
  String get doctorActivated;

  /// No description provided for @doctorRegShort.
  ///
  /// In en, this message translates to:
  /// **'Reg. {number}'**
  String doctorRegShort(String number);

  /// No description provided for @doctorProfessionalProfile.
  ///
  /// In en, this message translates to:
  /// **'Professional profile'**
  String get doctorProfessionalProfile;

  /// No description provided for @doctorQualifications.
  ///
  /// In en, this message translates to:
  /// **'Qualifications'**
  String get doctorQualifications;

  /// No description provided for @doctorRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get doctorRegistrationNumber;

  /// No description provided for @doctorRegistrationCouncil.
  ///
  /// In en, this message translates to:
  /// **'Registration council'**
  String get doctorRegistrationCouncil;

  /// No description provided for @doctorExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get doctorExperience;

  /// No description provided for @doctorYears.
  ///
  /// In en, this message translates to:
  /// **'{count} years'**
  String doctorYears(int count);

  /// No description provided for @doctorLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get doctorLanguages;

  /// No description provided for @doctorConsultationFee.
  ///
  /// In en, this message translates to:
  /// **'Consultation fee'**
  String get doctorConsultationFee;

  /// No description provided for @doctorAssignToBranch.
  ///
  /// In en, this message translates to:
  /// **'Assign to branch'**
  String get doctorAssignToBranch;

  /// No description provided for @doctorNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned to any branch.'**
  String get doctorNotAssigned;

  /// No description provided for @doctorBranchSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String doctorBranchSince(String date);

  /// No description provided for @doctorBranchSinceFee.
  ///
  /// In en, this message translates to:
  /// **'Since {date} · fee {fee}'**
  String doctorBranchSinceFee(String date, String fee);

  /// No description provided for @doctorRemoveFromBranch.
  ///
  /// In en, this message translates to:
  /// **'Remove from branch'**
  String get doctorRemoveFromBranch;

  /// No description provided for @doctorRemoveFromBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from branch?'**
  String get doctorRemoveFromBranchTitle;

  /// No description provided for @doctorRemoveFromBranchMessage.
  ///
  /// In en, this message translates to:
  /// **'The assignment is ended and kept in the history.'**
  String get doctorRemoveFromBranchMessage;

  /// No description provided for @doctorAssignmentEnded.
  ///
  /// In en, this message translates to:
  /// **'Assignment ended.'**
  String get doctorAssignmentEnded;

  /// No description provided for @doctorAssigned.
  ///
  /// In en, this message translates to:
  /// **'Doctor assigned.'**
  String get doctorAssigned;

  /// No description provided for @doctorBranchFeeOptional.
  ///
  /// In en, this message translates to:
  /// **'Branch consultation fee in {currency} (optional)'**
  String doctorBranchFeeOptional(String currency);

  /// No description provided for @doctorAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get doctorAssign;

  /// No description provided for @doctorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit doctor'**
  String get doctorEditTitle;

  /// No description provided for @doctorFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A doctor has one profile and can work at several branches. A login is created later through an invitation.'**
  String get doctorFormSubtitle;

  /// No description provided for @doctorNewPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'New doctor'**
  String get doctorNewPlaceholder;

  /// No description provided for @doctorQualificationsInput.
  ///
  /// In en, this message translates to:
  /// **'Qualifications (comma separated)'**
  String get doctorQualificationsInput;

  /// No description provided for @doctorSubSpeciality.
  ///
  /// In en, this message translates to:
  /// **'Sub-speciality'**
  String get doctorSubSpeciality;

  /// No description provided for @doctorYearsOfExperience.
  ///
  /// In en, this message translates to:
  /// **'Years of experience'**
  String get doctorYearsOfExperience;

  /// No description provided for @doctorLanguagesInput.
  ///
  /// In en, this message translates to:
  /// **'Languages (comma separated)'**
  String get doctorLanguagesInput;

  /// No description provided for @doctorDefaultFee.
  ///
  /// In en, this message translates to:
  /// **'Default consultation fee ({currency})'**
  String doctorDefaultFee(String currency);

  /// No description provided for @doctorBiography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get doctorBiography;

  /// No description provided for @doctorMedicalRegistration.
  ///
  /// In en, this message translates to:
  /// **'Medical registration'**
  String get doctorMedicalRegistration;

  /// No description provided for @doctorRegistrationCouncilState.
  ///
  /// In en, this message translates to:
  /// **'Registration council / state'**
  String get doctorRegistrationCouncilState;

  /// No description provided for @staffSubtitleAll.
  ///
  /// In en, this message translates to:
  /// **'People who work at your clinic.'**
  String get staffSubtitleAll;

  /// No description provided for @staffSubtitleBranch.
  ///
  /// In en, this message translates to:
  /// **'Staff of the selected branch.'**
  String get staffSubtitleBranch;

  /// No description provided for @staffEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No staff yet'**
  String get staffEmptyTitle;

  /// No description provided for @staffEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a staff member and invite them to sign in.'**
  String get staffEmptyMessage;

  /// No description provided for @staffAdd.
  ///
  /// In en, this message translates to:
  /// **'Add staff'**
  String get staffAdd;

  /// No description provided for @staffAccessConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The person keeps their EazyClinic account; only their access to this clinic changes.'**
  String get staffAccessConfirmMessage;

  /// No description provided for @staffProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff profile'**
  String get staffProfileTitle;

  /// No description provided for @staffSendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get staffSendInvitation;

  /// No description provided for @staffActivated.
  ///
  /// In en, this message translates to:
  /// **'Staff member activated.'**
  String get staffActivated;

  /// No description provided for @staffSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get staffSuspend;

  /// No description provided for @staffSuspended.
  ///
  /// In en, this message translates to:
  /// **'Staff member suspended.'**
  String get staffSuspended;

  /// No description provided for @staffSuspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend access?'**
  String get staffSuspendTitle;

  /// No description provided for @staffDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Staff member deactivated.'**
  String get staffDeactivated;

  /// No description provided for @staffDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate this person?'**
  String get staffDeactivateTitle;

  /// No description provided for @staffInvitationPendingUntil.
  ///
  /// In en, this message translates to:
  /// **'Invitation pending until {date}. Resend or revoke it from the Invitations page.'**
  String staffInvitationPendingUntil(String date);

  /// No description provided for @staffInvitationExpired.
  ///
  /// In en, this message translates to:
  /// **'The invitation has expired. Resend it from the Invitations page.'**
  String get staffInvitationExpired;

  /// No description provided for @staffJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get staffJoined;

  /// No description provided for @staffNotActivatedYet.
  ///
  /// In en, this message translates to:
  /// **'Not activated yet'**
  String get staffNotActivatedYet;

  /// No description provided for @staffAccessSection.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get staffAccessSection;

  /// No description provided for @staffEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit staff member'**
  String get staffEditTitle;

  /// No description provided for @staffAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add staff member'**
  String get staffAddTitle;

  /// No description provided for @staffFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'They get access only after accepting an invitation with this email address.'**
  String get staffFormSubtitle;

  /// No description provided for @staffChooseBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one branch, or all branches.'**
  String get staffChooseBranch;

  /// No description provided for @staffNewPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'New staff member'**
  String get staffNewPlaceholder;

  /// No description provided for @staffJoiningDateIso.
  ///
  /// In en, this message translates to:
  /// **'Joining date (YYYY-MM-DD)'**
  String get staffJoiningDateIso;

  /// No description provided for @staffRoleAndBranches.
  ///
  /// In en, this message translates to:
  /// **'Role and branches'**
  String get staffRoleAndBranches;

  /// No description provided for @staffAllBranchesAccess.
  ///
  /// In en, this message translates to:
  /// **'Access to all branches'**
  String get staffAllBranchesAccess;

  /// No description provided for @staffRoleChangedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Role and branches of an invited or active person are changed under Roles & access.'**
  String get staffRoleChangedElsewhere;

  /// No description provided for @staffInviteNow.
  ///
  /// In en, this message translates to:
  /// **'Create the invitation now'**
  String get staffInviteNow;

  /// No description provided for @staffInviteNowHelp.
  ///
  /// In en, this message translates to:
  /// **'Uses one staff seat of your plan.'**
  String get staffInviteNowHelp;

  /// No description provided for @invitationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Single-use links that let people join your clinic. Delivery by email/SMS is not set up: share links yourself.'**
  String get invitationsSubtitle;

  /// No description provided for @invitationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No invitations'**
  String get invitationsEmptyTitle;

  /// No description provided for @invitationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Invitations appear here when you invite staff or doctors.'**
  String get invitationsEmptyMessage;

  /// No description provided for @invitationKindStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get invitationKindStaff;

  /// No description provided for @invitationKindDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get invitationKindDoctor;

  /// No description provided for @invitationRowMeta.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {role} · expires {date}'**
  String invitationRowMeta(String kind, String role, String date);

  /// No description provided for @invitationResend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get invitationResend;

  /// No description provided for @invitationRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get invitationRevoke;

  /// No description provided for @invitationRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke invitation?'**
  String get invitationRevokeTitle;

  /// No description provided for @invitationRevokeMessage.
  ///
  /// In en, this message translates to:
  /// **'The link stops working immediately.'**
  String get invitationRevokeMessage;

  /// No description provided for @invitationRevoked.
  ///
  /// In en, this message translates to:
  /// **'Invitation revoked.'**
  String get invitationRevoked;

  /// No description provided for @finFindPatient.
  ///
  /// In en, this message translates to:
  /// **'Find patient'**
  String get finFindPatient;

  /// No description provided for @finChangePatient.
  ///
  /// In en, this message translates to:
  /// **'Change patient'**
  String get finChangePatient;

  /// No description provided for @finPatientSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Name, patient number or phone'**
  String get finPatientSearchLabel;

  /// No description provided for @finNoPatientsFound.
  ///
  /// In en, this message translates to:
  /// **'No patients found.'**
  String get finNoPatientsFound;

  /// No description provided for @finHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get finHistory;

  /// No description provided for @finApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get finApprove;

  /// No description provided for @finReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get finReject;

  /// No description provided for @finCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get finCategory;

  /// No description provided for @finPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get finPayment;

  /// No description provided for @finClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get finClinic;

  /// No description provided for @finCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get finCurrency;

  /// No description provided for @finFilterByStatus.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get finFilterByStatus;

  /// No description provided for @finDownloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get finDownloadPdf;

  /// No description provided for @finPdfDownloaded.
  ///
  /// In en, this message translates to:
  /// **'PDF downloaded'**
  String get finPdfDownloaded;

  /// No description provided for @finQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get finQuantity;

  /// No description provided for @finService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get finService;

  /// No description provided for @finUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get finUnitPrice;

  /// No description provided for @finReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get finReference;

  /// No description provided for @paymentMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentMethodCash;

  /// UPI payment method. English keeps the label tests expect.
  ///
  /// In en, this message translates to:
  /// **'Upi'**
  String get paymentMethodUpi;

  /// No description provided for @paymentMethodCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paymentMethodCard;

  /// No description provided for @paymentMethodBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get paymentMethodBankTransfer;

  /// No description provided for @paymentMethodCheque.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get paymentMethodCheque;

  /// No description provided for @paymentMethodOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get paymentMethodOnline;

  /// No description provided for @invoicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bills raised for patients. Amounts are calculated by the server.'**
  String get invoicesSubtitle;

  /// No description provided for @invoicesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Invoice number (INV-000001)'**
  String get invoicesSearchHint;

  /// No description provided for @invoicesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No invoices'**
  String get invoicesEmptyTitle;

  /// No description provided for @invoicesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Create an invoice to start billing.'**
  String get invoicesEmptyMessage;

  /// No description provided for @invoiceNew.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invoiceNew;

  /// No description provided for @invoiceDueOn.
  ///
  /// In en, this message translates to:
  /// **'due {date}'**
  String invoiceDueOn(String date);

  /// No description provided for @invoiceDueAmount.
  ///
  /// In en, this message translates to:
  /// **'Due {amount}'**
  String invoiceDueAmount(String amount);

  /// No description provided for @invoiceNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the patient, then add services on the next screen.'**
  String get invoiceNewSubtitle;

  /// No description provided for @invoiceLinkedToAppointment.
  ///
  /// In en, this message translates to:
  /// **'This invoice will be linked to the appointment you came from.'**
  String get invoiceLinkedToAppointment;

  /// No description provided for @invoiceCreateDraft.
  ///
  /// In en, this message translates to:
  /// **'Create draft'**
  String get invoiceCreateDraft;

  /// No description provided for @invoiceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Invoice updated.'**
  String get invoiceUpdated;

  /// No description provided for @invoiceTitleNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number}'**
  String invoiceTitleNumber(String number);

  /// No description provided for @invoiceDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Draft invoice'**
  String get invoiceDraftTitle;

  /// No description provided for @invoicePatientAccount.
  ///
  /// In en, this message translates to:
  /// **'Patient account'**
  String get invoicePatientAccount;

  /// No description provided for @invoiceOverdueSince.
  ///
  /// In en, this message translates to:
  /// **'Overdue since {date}. {amount} is outstanding.'**
  String invoiceOverdueSince(String date, String amount);

  /// No description provided for @invoiceDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice date'**
  String get invoiceDateLabel;

  /// No description provided for @invoiceDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get invoiceDueDateLabel;

  /// No description provided for @invoiceLines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get invoiceLines;

  /// No description provided for @invoiceAddService.
  ///
  /// In en, this message translates to:
  /// **'Add service'**
  String get invoiceAddService;

  /// No description provided for @invoiceCustomItem.
  ///
  /// In en, this message translates to:
  /// **'Custom item'**
  String get invoiceCustomItem;

  /// No description provided for @invoiceNoLines.
  ///
  /// In en, this message translates to:
  /// **'No lines yet. Add a service from the catalogue.'**
  String get invoiceNoLines;

  /// No description provided for @invoiceLineQuantity.
  ///
  /// In en, this message translates to:
  /// **'{quantity} × {price}'**
  String invoiceLineQuantity(String quantity, String price);

  /// No description provided for @invoiceLineDiscount.
  ///
  /// In en, this message translates to:
  /// **'discount {amount}'**
  String invoiceLineDiscount(String amount);

  /// No description provided for @invoiceLineTax.
  ///
  /// In en, this message translates to:
  /// **'tax {amount} ({rule})'**
  String invoiceLineTax(String amount, String rule);

  /// No description provided for @invoiceRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove line'**
  String get invoiceRemoveLine;

  /// No description provided for @invoiceTotals.
  ///
  /// In en, this message translates to:
  /// **'Totals'**
  String get invoiceTotals;

  /// No description provided for @invoiceDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get invoiceDiscount;

  /// No description provided for @invoiceSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get invoiceSubtotal;

  /// No description provided for @invoiceDiscounts.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get invoiceDiscounts;

  /// No description provided for @invoiceTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get invoiceTax;

  /// No description provided for @invoiceGrandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand total'**
  String get invoiceGrandTotal;

  /// No description provided for @invoiceDebitNotes.
  ///
  /// In en, this message translates to:
  /// **'Debit notes'**
  String get invoiceDebitNotes;

  /// No description provided for @invoiceCreditNotes.
  ///
  /// In en, this message translates to:
  /// **'Credit notes'**
  String get invoiceCreditNotes;

  /// No description provided for @invoiceFromAdvanceCredit.
  ///
  /// In en, this message translates to:
  /// **'From advance credit'**
  String get invoiceFromAdvanceCredit;

  /// No description provided for @invoiceAdjustments.
  ///
  /// In en, this message translates to:
  /// **'Adjustments'**
  String get invoiceAdjustments;

  /// No description provided for @invoiceCreditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit note'**
  String get invoiceCreditNote;

  /// No description provided for @invoiceDebitNote.
  ///
  /// In en, this message translates to:
  /// **'Debit note'**
  String get invoiceDebitNote;

  /// No description provided for @invoiceFinalize.
  ///
  /// In en, this message translates to:
  /// **'Finalize invoice'**
  String get invoiceFinalize;

  /// No description provided for @invoiceFinalizeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Finalize invoice?'**
  String get invoiceFinalizeConfirmTitle;

  /// No description provided for @invoiceFinalizeConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The prices and tax are fixed. Later changes need a credit or debit note.'**
  String get invoiceFinalizeConfirmBody;

  /// No description provided for @invoiceFinalizeAction.
  ///
  /// In en, this message translates to:
  /// **'Finalize'**
  String get invoiceFinalizeAction;

  /// No description provided for @invoiceFinalized.
  ///
  /// In en, this message translates to:
  /// **'Invoice finalized.'**
  String get invoiceFinalized;

  /// No description provided for @invoiceCreditDebitNote.
  ///
  /// In en, this message translates to:
  /// **'Credit / debit note'**
  String get invoiceCreditDebitNote;

  /// No description provided for @invoiceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel invoice'**
  String get invoiceCancel;

  /// No description provided for @invoiceCancelMessage.
  ///
  /// In en, this message translates to:
  /// **'A cancelled invoice stays on record with your reason.'**
  String get invoiceCancelMessage;

  /// No description provided for @invoiceCancelled.
  ///
  /// In en, this message translates to:
  /// **'Invoice cancelled.'**
  String get invoiceCancelled;

  /// No description provided for @invoiceCatalogueEmpty.
  ///
  /// In en, this message translates to:
  /// **'The service catalogue is empty. Add services first, or use a custom item.'**
  String get invoiceCatalogueEmpty;

  /// No description provided for @invoiceAddServiceNote.
  ///
  /// In en, this message translates to:
  /// **'The server applies the current catalogue price and tax.'**
  String get invoiceAddServiceNote;

  /// No description provided for @invoiceCustomItemNote.
  ///
  /// In en, this message translates to:
  /// **'For a one-off charge that is not in the catalogue.'**
  String get invoiceCustomItemNote;

  /// No description provided for @invoiceDiscountTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice discount'**
  String get invoiceDiscountTitle;

  /// No description provided for @invoiceDiscountNote.
  ///
  /// In en, this message translates to:
  /// **'Your role has a discount limit set by the clinic. Leave the value empty to remove the discount.'**
  String get invoiceDiscountNote;

  /// No description provided for @invoiceDiscountValue.
  ///
  /// In en, this message translates to:
  /// **'Value (percent, or rupees for fixed)'**
  String get invoiceDiscountValue;

  /// No description provided for @invoiceDiscountApplied.
  ///
  /// In en, this message translates to:
  /// **'Discount applied.'**
  String get invoiceDiscountApplied;

  /// No description provided for @discountTypePercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get discountTypePercent;

  /// No description provided for @discountTypeFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get discountTypeFixed;

  /// No description provided for @invoiceAdjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit or debit note'**
  String get invoiceAdjustTitle;

  /// No description provided for @invoiceAdjustNote.
  ///
  /// In en, this message translates to:
  /// **'A credit note reduces what is owed (never below zero). Money already paid is returned through a refund.'**
  String get invoiceAdjustNote;

  /// No description provided for @noteTypeCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get noteTypeCredit;

  /// No description provided for @noteTypeDebit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get noteTypeDebit;

  /// No description provided for @invoiceNoteRecorded.
  ///
  /// In en, this message translates to:
  /// **'Note recorded.'**
  String get invoiceNoteRecorded;

  /// No description provided for @invoiceField.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get invoiceField;

  /// No description provided for @paymentCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get paymentCollect;

  /// No description provided for @paymentCollectNote.
  ///
  /// In en, this message translates to:
  /// **'Record money you have actually received. {amount} is outstanding.'**
  String paymentCollectNote(String amount);

  /// No description provided for @paymentRecord.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get paymentRecord;

  /// No description provided for @paymentAmountReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get paymentAmountReceived;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get paymentMethod;

  /// No description provided for @paymentReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'Transaction reference (UPI / card / bank / cheque)'**
  String get paymentReferenceHint;

  /// No description provided for @paymentReference.
  ///
  /// In en, this message translates to:
  /// **'Transaction reference'**
  String get paymentReference;

  /// No description provided for @paymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded.'**
  String get paymentRecorded;

  /// No description provided for @paymentRecordAdvance.
  ///
  /// In en, this message translates to:
  /// **'Record advance'**
  String get paymentRecordAdvance;

  /// No description provided for @paymentAdvanceNote.
  ///
  /// In en, this message translates to:
  /// **'The amount is kept as credit for this patient and can be applied to invoices later.'**
  String get paymentAdvanceNote;

  /// No description provided for @paymentAdvanceRecorded.
  ///
  /// In en, this message translates to:
  /// **'Advance recorded.'**
  String get paymentAdvanceRecorded;

  /// No description provided for @paymentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Money received at the clinic.'**
  String get paymentsSubtitle;

  /// No description provided for @paymentsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search is by filter below'**
  String get paymentsSearchHint;

  /// No description provided for @paymentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No payments yet'**
  String get paymentsEmptyTitle;

  /// No description provided for @paymentsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Payments appear here once collected against an invoice or as an advance.'**
  String get paymentsEmptyMessage;

  /// No description provided for @paymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment {number}'**
  String paymentTitle(String number);

  /// No description provided for @paymentViewReceipt.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get paymentViewReceipt;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get paymentReceived;

  /// No description provided for @paymentReceivedBy.
  ///
  /// In en, this message translates to:
  /// **'Received by'**
  String get paymentReceivedBy;

  /// No description provided for @paymentAppliedToInvoices.
  ///
  /// In en, this message translates to:
  /// **'Applied to invoices'**
  String get paymentAppliedToInvoices;

  /// No description provided for @paymentAdvanceCredit.
  ///
  /// In en, this message translates to:
  /// **'Advance (credit)'**
  String get paymentAdvanceCredit;

  /// No description provided for @paymentAppliedTo.
  ///
  /// In en, this message translates to:
  /// **'Applied to'**
  String get paymentAppliedTo;

  /// No description provided for @paymentKeptAsAdvance.
  ///
  /// In en, this message translates to:
  /// **'Kept entirely as advance credit.'**
  String get paymentKeptAsAdvance;

  /// No description provided for @refundRequest.
  ///
  /// In en, this message translates to:
  /// **'Request refund'**
  String get refundRequest;

  /// No description provided for @refundRequestNote.
  ///
  /// In en, this message translates to:
  /// **'A refund needs approval, and is recorded only when the money is actually paid back.'**
  String get refundRequestNote;

  /// No description provided for @refundInvoiceAgainst.
  ///
  /// In en, this message translates to:
  /// **'Invoice to refund against'**
  String get refundInvoiceAgainst;

  /// No description provided for @refundAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount to refund'**
  String get refundAmount;

  /// No description provided for @refundRequested.
  ///
  /// In en, this message translates to:
  /// **'Refund requested.'**
  String get refundRequested;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt {number}'**
  String receiptTitle(String number);

  /// No description provided for @receiptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A copy of this receipt can be opened again at any time.'**
  String get receiptSubtitle;

  /// No description provided for @receiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt number'**
  String get receiptNumber;

  /// No description provided for @receiptBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance after this payment: {amount}'**
  String receiptBalanceAfter(String amount);

  /// No description provided for @receiptAdvanceKept.
  ///
  /// In en, this message translates to:
  /// **'Advance kept as credit'**
  String get receiptAdvanceKept;

  /// No description provided for @receiptPatientOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total outstanding for this patient now: {amount}'**
  String receiptPatientOutstanding(String amount);

  /// No description provided for @patientAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices, outstanding balance and advance credit.'**
  String get patientAccountSubtitle;

  /// No description provided for @patientNothingOwed.
  ///
  /// In en, this message translates to:
  /// **'Nothing is owed.'**
  String get patientNothingOwed;

  /// No description provided for @patientAdvanceCredit.
  ///
  /// In en, this message translates to:
  /// **'Advance credit'**
  String get patientAdvanceCredit;

  /// No description provided for @patientAvailableCredit.
  ///
  /// In en, this message translates to:
  /// **'Available credit'**
  String get patientAvailableCredit;

  /// No description provided for @patientApplyCreditToInvoice.
  ///
  /// In en, this message translates to:
  /// **'Apply credit to an invoice'**
  String get patientApplyCreditToInvoice;

  /// No description provided for @patientNoCreditHistory.
  ///
  /// In en, this message translates to:
  /// **'No credit history.'**
  String get patientNoCreditHistory;

  /// No description provided for @patientLedgerBalance.
  ///
  /// In en, this message translates to:
  /// **'balance {amount}'**
  String patientLedgerBalance(String amount);

  /// No description provided for @creditAdvanceIn.
  ///
  /// In en, this message translates to:
  /// **'Advance in'**
  String get creditAdvanceIn;

  /// No description provided for @creditApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get creditApplied;

  /// No description provided for @creditRefundOut.
  ///
  /// In en, this message translates to:
  /// **'Refund out'**
  String get creditRefundOut;

  /// No description provided for @patientNoOutstandingInvoice.
  ///
  /// In en, this message translates to:
  /// **'No invoice has an outstanding balance.'**
  String get patientNoOutstandingInvoice;

  /// No description provided for @patientInvoiceDueChoice.
  ///
  /// In en, this message translates to:
  /// **'{number} — {amount} due'**
  String patientInvoiceDueChoice(String number, String amount);

  /// No description provided for @patientApplyCredit.
  ///
  /// In en, this message translates to:
  /// **'Apply credit'**
  String get patientApplyCredit;

  /// No description provided for @patientApplyCreditNote.
  ///
  /// In en, this message translates to:
  /// **'The credit is applied oldest first; the server limits the amount to what is left.'**
  String get patientApplyCreditNote;

  /// No description provided for @patientCreditApplied.
  ///
  /// In en, this message translates to:
  /// **'Credit applied.'**
  String get patientCreditApplied;

  /// No description provided for @tenantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tenants'**
  String get tenantsTitle;

  /// No description provided for @tenantsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinics that have been approved on {brand}.'**
  String tenantsSubtitle(String brand);

  /// No description provided for @tenantsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search clinic name'**
  String get tenantsSearchHint;

  /// No description provided for @tenantsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No tenants found'**
  String get tenantsEmptyTitle;

  /// No description provided for @tenantsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tenants are created when a clinic application is approved.'**
  String get tenantsEmptyMessage;

  /// No description provided for @tenantHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tenant {id} · /{slug}'**
  String tenantHeaderSubtitle(String id, String slug);

  /// No description provided for @tenantRetryProvisioning.
  ///
  /// In en, this message translates to:
  /// **'Retry provisioning'**
  String get tenantRetryProvisioning;

  /// No description provided for @tenantProvisioningRetried.
  ///
  /// In en, this message translates to:
  /// **'Provisioning retried.'**
  String get tenantProvisioningRetried;

  /// No description provided for @tenantSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get tenantSuspend;

  /// No description provided for @tenantSuspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend clinic'**
  String get tenantSuspendTitle;

  /// No description provided for @tenantSuspendMessage.
  ///
  /// In en, this message translates to:
  /// **'The clinic loses access immediately. Its data is kept.'**
  String get tenantSuspendMessage;

  /// No description provided for @tenantSuspended.
  ///
  /// In en, this message translates to:
  /// **'Clinic suspended.'**
  String get tenantSuspended;

  /// No description provided for @tenantReactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get tenantReactivate;

  /// No description provided for @tenantReactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Reactivate clinic'**
  String get tenantReactivateTitle;

  /// No description provided for @tenantReactivateMessage.
  ///
  /// In en, this message translates to:
  /// **'Requires a valid subscription. Access is restored only if backend checks pass.'**
  String get tenantReactivateMessage;

  /// No description provided for @tenantReactivated.
  ///
  /// In en, this message translates to:
  /// **'Clinic reactivated.'**
  String get tenantReactivated;

  /// No description provided for @tenantClose.
  ///
  /// In en, this message translates to:
  /// **'Close clinic'**
  String get tenantClose;

  /// No description provided for @tenantCloseMessage.
  ///
  /// In en, this message translates to:
  /// **'Closing is final: the subscription is cancelled and the clinic cannot be reopened. No clinical or financial data is deleted.'**
  String get tenantCloseMessage;

  /// No description provided for @tenantClosePermanently.
  ///
  /// In en, this message translates to:
  /// **'Close clinic permanently'**
  String get tenantClosePermanently;

  /// No description provided for @tenantClosed.
  ///
  /// In en, this message translates to:
  /// **'Clinic closed.'**
  String get tenantClosed;

  /// No description provided for @tenantProvisioningFailed.
  ///
  /// In en, this message translates to:
  /// **'Provisioning failed ({error}). The clinic is not active yet. Retry when the cause is fixed.'**
  String tenantProvisioningFailed(String error);

  /// No description provided for @tenantLastStatusReason.
  ///
  /// In en, this message translates to:
  /// **'Last status reason: {reason}'**
  String tenantLastStatusReason(String reason);

  /// No description provided for @tenantOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tenantOverview;

  /// No description provided for @fieldTenantId.
  ///
  /// In en, this message translates to:
  /// **'Tenant ID'**
  String get fieldTenantId;

  /// No description provided for @fieldSlug.
  ///
  /// In en, this message translates to:
  /// **'Slug'**
  String get fieldSlug;

  /// No description provided for @fieldCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get fieldCreated;

  /// No description provided for @fieldApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get fieldApproved;

  /// No description provided for @fieldApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved by'**
  String get fieldApprovedBy;

  /// No description provided for @fieldOwnerAccountId.
  ///
  /// In en, this message translates to:
  /// **'Owner account ID'**
  String get fieldOwnerAccountId;

  /// No description provided for @tenantApplicationSection.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get tenantApplicationSection;

  /// No description provided for @tenantApplicationLink.
  ///
  /// In en, this message translates to:
  /// **'{id} ({status})'**
  String tenantApplicationLink(String id, String status);

  /// No description provided for @tenantSubscriptionSection.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get tenantSubscriptionSection;

  /// No description provided for @tenantAssignSubscription.
  ///
  /// In en, this message translates to:
  /// **'Assign subscription'**
  String get tenantAssignSubscription;

  /// No description provided for @tenantNoSubscription.
  ///
  /// In en, this message translates to:
  /// **'No subscription.'**
  String get tenantNoSubscription;

  /// No description provided for @fieldPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get fieldPlan;

  /// No description provided for @planNameVersion.
  ///
  /// In en, this message translates to:
  /// **'{name} (v{version})'**
  String planNameVersion(String name, String version);

  /// No description provided for @fieldPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get fieldPrice;

  /// Price with its billing interval (wire value monthly/yearly).
  ///
  /// In en, this message translates to:
  /// **'{interval, select, monthly{{price} / monthly} yearly{{price} / yearly} other{{price} / {interval}}}'**
  String pricePerInterval(String price, String interval);

  /// No description provided for @fieldEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get fieldEnds;

  /// No description provided for @tenantOpenSubscription.
  ///
  /// In en, this message translates to:
  /// **'Open subscription'**
  String get tenantOpenSubscription;

  /// No description provided for @tenantProvisioningSection.
  ///
  /// In en, this message translates to:
  /// **'Provisioning'**
  String get tenantProvisioningSection;

  /// No description provided for @fieldJobStatus.
  ///
  /// In en, this message translates to:
  /// **'Job status'**
  String get fieldJobStatus;

  /// No description provided for @fieldAttempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get fieldAttempts;

  /// No description provided for @fieldLastError.
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get fieldLastError;

  /// No description provided for @tenantAuditHistory.
  ///
  /// In en, this message translates to:
  /// **'Audit history'**
  String get tenantAuditHistory;

  /// No description provided for @tenantNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries.'**
  String get tenantNoEntries;

  /// No description provided for @tenantSubscriptionAssigned.
  ///
  /// In en, this message translates to:
  /// **'Subscription assigned.'**
  String get tenantSubscriptionAssigned;

  /// No description provided for @tenantStartAsTrial.
  ///
  /// In en, this message translates to:
  /// **'Start as a trial'**
  String get tenantStartAsTrial;

  /// No description provided for @actionAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get actionAssign;

  /// No description provided for @auditTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get auditTitle;

  /// No description provided for @auditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Append-only record of who did what, when and why. Entries cannot be edited or deleted.'**
  String get auditSubtitle;

  /// No description provided for @auditNounMany.
  ///
  /// In en, this message translates to:
  /// **'entries'**
  String get auditNounMany;

  /// No description provided for @auditNounOne.
  ///
  /// In en, this message translates to:
  /// **'entry'**
  String get auditNounOne;

  /// No description provided for @fieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get fieldCategory;

  /// No description provided for @auditAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get auditAllCategories;

  /// No description provided for @fieldAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get fieldAction;

  /// No description provided for @auditActionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. tenant.suspended'**
  String get auditActionHint;

  /// No description provided for @fieldActorUid.
  ///
  /// In en, this message translates to:
  /// **'Actor UID'**
  String get fieldActorUid;

  /// No description provided for @auditEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No audit entries'**
  String get auditEmptyTitle;

  /// No description provided for @auditEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Platform actions will be listed here as they happen.'**
  String get auditEmptyMessage;

  /// No description provided for @fieldWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get fieldWhen;

  /// No description provided for @fieldTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get fieldTarget;

  /// No description provided for @fieldClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get fieldClinic;

  /// No description provided for @auditPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get auditPlatform;

  /// No description provided for @fieldActor.
  ///
  /// In en, this message translates to:
  /// **'Actor'**
  String get fieldActor;

  /// No description provided for @auditActorSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get auditActorSystem;

  /// No description provided for @auditNothingRecorded.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded.'**
  String get auditNothingRecorded;

  /// No description provided for @auditEntry.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get auditEntry;

  /// No description provided for @fieldOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get fieldOutcome;

  /// No description provided for @fieldTargetId.
  ///
  /// In en, this message translates to:
  /// **'Target ID'**
  String get fieldTargetId;

  /// No description provided for @auditPlatformLevel.
  ///
  /// In en, this message translates to:
  /// **'Platform-level'**
  String get auditPlatformLevel;

  /// No description provided for @fieldActorRole.
  ///
  /// In en, this message translates to:
  /// **'Actor role'**
  String get fieldActorRole;

  /// No description provided for @fieldRequestId.
  ///
  /// In en, this message translates to:
  /// **'Request ID'**
  String get fieldRequestId;

  /// No description provided for @fieldEntryId.
  ///
  /// In en, this message translates to:
  /// **'Entry ID'**
  String get fieldEntryId;

  /// No description provided for @auditBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get auditBefore;

  /// No description provided for @auditAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get auditAfter;

  /// No description provided for @auditCatAppointmentType.
  ///
  /// In en, this message translates to:
  /// **'Appointment type'**
  String get auditCatAppointmentType;

  /// No description provided for @auditCatBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get auditCatBranch;

  /// No description provided for @auditCatClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get auditCatClinic;

  /// No description provided for @auditCatClinicApplication.
  ///
  /// In en, this message translates to:
  /// **'Clinic application'**
  String get auditCatClinicApplication;

  /// No description provided for @auditCatComplianceCredential.
  ///
  /// In en, this message translates to:
  /// **'Compliance credential'**
  String get auditCatComplianceCredential;

  /// No description provided for @auditCatComplianceEvidence.
  ///
  /// In en, this message translates to:
  /// **'Compliance evidence'**
  String get auditCatComplianceEvidence;

  /// No description provided for @auditCatComplianceItem.
  ///
  /// In en, this message translates to:
  /// **'Compliance item'**
  String get auditCatComplianceItem;

  /// No description provided for @auditCatComplianceProfile.
  ///
  /// In en, this message translates to:
  /// **'Compliance profile'**
  String get auditCatComplianceProfile;

  /// No description provided for @auditCatCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get auditCatCountry;

  /// No description provided for @auditCatDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get auditCatDoctor;

  /// No description provided for @auditCatDoctorAvailability.
  ///
  /// In en, this message translates to:
  /// **'Doctor availability'**
  String get auditCatDoctorAvailability;

  /// No description provided for @auditCatInvitation.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get auditCatInvitation;

  /// No description provided for @auditCatMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get auditCatMember;

  /// No description provided for @auditCatPaymentEligibility.
  ///
  /// In en, this message translates to:
  /// **'Payment eligibility'**
  String get auditCatPaymentEligibility;

  /// No description provided for @auditCatPlatformUser.
  ///
  /// In en, this message translates to:
  /// **'Platform user'**
  String get auditCatPlatformUser;

  /// No description provided for @auditCatRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get auditCatRole;

  /// No description provided for @auditCatScheduleException.
  ///
  /// In en, this message translates to:
  /// **'Schedule exception'**
  String get auditCatScheduleException;

  /// No description provided for @auditCatStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get auditCatStaff;

  /// No description provided for @auditCatSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get auditCatSubscription;

  /// No description provided for @auditCatSubscriptionPlan.
  ///
  /// In en, this message translates to:
  /// **'Subscription plan'**
  String get auditCatSubscriptionPlan;

  /// No description provided for @auditCatTaxPolicy.
  ///
  /// In en, this message translates to:
  /// **'Tax policy'**
  String get auditCatTaxPolicy;

  /// No description provided for @auditCatTenant.
  ///
  /// In en, this message translates to:
  /// **'Tenant'**
  String get auditCatTenant;

  /// A duration in minutes, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(Object minutes);

  /// No description provided for @validationWholeNumberRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from {min} to {max}.'**
  String validationWholeNumberRange(int min, int max);

  /// No description provided for @apptTypeAudienceSpecialitiesOnly.
  ///
  /// In en, this message translates to:
  /// **'{specialities} only'**
  String apptTypeAudienceSpecialitiesOnly(String specialities);

  /// No description provided for @apptTypeAudienceDoctorsOnly.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 doctor only} other{{count} doctors only}}'**
  String apptTypeAudienceDoctorsOnly(int count);

  /// No description provided for @apptTypeChooseSpeciality.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one speciality.'**
  String get apptTypeChooseSpeciality;

  /// No description provided for @apptTypeChooseDoctor.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one doctor.'**
  String get apptTypeChooseDoctor;

  /// No description provided for @apptTypeNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New appointment type'**
  String get apptTypeNewTitle;

  /// No description provided for @apptTypeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit appointment type'**
  String get apptTypeEditTitle;

  /// No description provided for @apptTypeDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get apptTypeDurationLabel;

  /// No description provided for @apptTypeBufferLabel.
  ///
  /// In en, this message translates to:
  /// **'Buffer after (minutes)'**
  String get apptTypeBufferLabel;

  /// No description provided for @apptTypeFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Default fee (paise, optional)'**
  String get apptTypeFeeLabel;

  /// No description provided for @apptTypeAvailableFor.
  ///
  /// In en, this message translates to:
  /// **'Available for'**
  String get apptTypeAvailableFor;

  /// No description provided for @apptTypeAudienceTheseSpecialities.
  ///
  /// In en, this message translates to:
  /// **'These specialities'**
  String get apptTypeAudienceTheseSpecialities;

  /// No description provided for @apptTypeAudienceTheseDoctors.
  ///
  /// In en, this message translates to:
  /// **'These doctors'**
  String get apptTypeAudienceTheseDoctors;

  /// No description provided for @apptTypeNoSpecialities.
  ///
  /// In en, this message translates to:
  /// **'No doctor has a speciality yet.'**
  String get apptTypeNoSpecialities;

  /// No description provided for @apptTypeAudienceNote.
  ///
  /// In en, this message translates to:
  /// **'Other doctors will not see this type when booking. Existing bookings are not changed.'**
  String get apptTypeAudienceNote;

  /// No description provided for @apptTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visit kinds with their duration and buffer. Slots are built from these.'**
  String get apptTypesSubtitle;

  /// No description provided for @apptTypesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No appointment types yet'**
  String get apptTypesEmptyTitle;

  /// No description provided for @apptTypesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a type such as \"General consultation\" before booking.'**
  String get apptTypesEmptyMessage;

  /// No description provided for @apptTypesNew.
  ///
  /// In en, this message translates to:
  /// **'New type'**
  String get apptTypesNew;

  /// No description provided for @apptTypeCreated.
  ///
  /// In en, this message translates to:
  /// **'Appointment type created.'**
  String get apptTypeCreated;

  /// No description provided for @apptTypeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Appointment type updated.'**
  String get apptTypeUpdated;

  /// No description provided for @apptTypeActivated.
  ///
  /// In en, this message translates to:
  /// **'Appointment type activated.'**
  String get apptTypeActivated;

  /// No description provided for @apptTypeDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Appointment type deactivated.'**
  String get apptTypeDeactivated;

  /// No description provided for @apptTypeDurationWithBuffer.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min + {buffer} min buffer'**
  String apptTypeDurationWithBuffer(Object minutes, Object buffer);

  /// No description provided for @schedTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor availability'**
  String get schedTitle;

  /// No description provided for @schedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly hours per branch, leave, holidays and special days.'**
  String get schedSubtitle;

  /// No description provided for @schedSaved.
  ///
  /// In en, this message translates to:
  /// **'Schedule saved.'**
  String get schedSaved;

  /// No description provided for @schedSavedShort.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get schedSavedShort;

  /// No description provided for @schedChooseBranchFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch first.'**
  String get schedChooseBranchFirst;

  /// No description provided for @schedChooseBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch.'**
  String get schedChooseBranch;

  /// No description provided for @schedBranchHolidayTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch holiday or closure'**
  String get schedBranchHolidayTitle;

  /// No description provided for @schedDoctorLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor leave or special hours'**
  String get schedDoctorLeaveTitle;

  /// No description provided for @schedExceptionNote.
  ///
  /// In en, this message translates to:
  /// **'Existing appointments in the period are not cancelled: they are listed so you can reschedule or cancel them yourself.'**
  String get schedExceptionNote;

  /// No description provided for @schedFirstDay.
  ///
  /// In en, this message translates to:
  /// **'First day'**
  String get schedFirstDay;

  /// No description provided for @schedLastDayOptional.
  ///
  /// In en, this message translates to:
  /// **'Last day (optional)'**
  String get schedLastDayOptional;

  /// No description provided for @schedOnlyFrom.
  ///
  /// In en, this message translates to:
  /// **'Only from (HH:MM, optional)'**
  String get schedOnlyFrom;

  /// No description provided for @schedOnlyUntil.
  ///
  /// In en, this message translates to:
  /// **'Only until (HH:MM, optional)'**
  String get schedOnlyUntil;

  /// No description provided for @schedSpecialDayHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours for a special day (09:00-13:00)'**
  String get schedSpecialDayHours;

  /// No description provided for @schedAffectedTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 appointment needs attention} other{{count} appointments need attention}}'**
  String schedAffectedTitle(int count);

  /// No description provided for @schedAffectedMessage.
  ///
  /// In en, this message translates to:
  /// **'They are still booked. Open each one to reschedule or cancel it.'**
  String get schedAffectedMessage;

  /// No description provided for @schedLoadingDoctors.
  ///
  /// In en, this message translates to:
  /// **'Loading doctors…'**
  String get schedLoadingDoctors;

  /// No description provided for @schedDoctorsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Doctors could not be loaded.'**
  String get schedDoctorsLoadFailed;

  /// No description provided for @schedNoDoctorsYet.
  ///
  /// In en, this message translates to:
  /// **'No doctors yet.'**
  String get schedNoDoctorsYet;

  /// No description provided for @schedNoDoctorsAtBranch.
  ///
  /// In en, this message translates to:
  /// **'No doctors at this branch yet.'**
  String get schedNoDoctorsAtBranch;

  /// No description provided for @schedChooseDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor'**
  String get schedChooseDoctorTitle;

  /// No description provided for @schedChooseDoctorMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick a branch and a doctor to see or edit their schedule.'**
  String get schedChooseDoctorMessage;

  /// No description provided for @schedWeeklyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly schedules'**
  String get schedWeeklyTitle;

  /// No description provided for @schedNew.
  ///
  /// In en, this message translates to:
  /// **'New schedule'**
  String get schedNew;

  /// No description provided for @schedNone.
  ///
  /// In en, this message translates to:
  /// **'No schedule yet: this doctor cannot be booked.'**
  String get schedNone;

  /// No description provided for @schedFrom.
  ///
  /// In en, this message translates to:
  /// **'{branch} · from {from}'**
  String schedFrom(String branch, String from);

  /// No description provided for @schedFromTo.
  ///
  /// In en, this message translates to:
  /// **'{branch} · from {from} to {to}'**
  String schedFromTo(String branch, String from, String to);

  /// No description provided for @schedDayHours.
  ///
  /// In en, this message translates to:
  /// **'{day}: {hours}'**
  String schedDayHours(String day, String hours);

  /// No description provided for @schedClosed.
  ///
  /// In en, this message translates to:
  /// **'closed'**
  String get schedClosed;

  /// No description provided for @schedSessionsWithBreaks.
  ///
  /// In en, this message translates to:
  /// **'{sessions} (breaks {breaks})'**
  String schedSessionsWithBreaks(String sessions, String breaks);

  /// No description provided for @schedDefaults.
  ///
  /// In en, this message translates to:
  /// **'Default {duration} min, buffer {buffer} min, {perSlot} per slot · {timezone}'**
  String schedDefaults(
    Object duration,
    Object buffer,
    Object perSlot,
    String timezone,
  );

  /// No description provided for @schedEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End this schedule?'**
  String get schedEndTitle;

  /// No description provided for @schedEndMessage.
  ///
  /// In en, this message translates to:
  /// **'The doctor cannot be booked for these dates any more. The schedule is kept as history.'**
  String get schedEndMessage;

  /// No description provided for @schedEndAction.
  ///
  /// In en, this message translates to:
  /// **'End schedule'**
  String get schedEndAction;

  /// No description provided for @schedEnded.
  ///
  /// In en, this message translates to:
  /// **'Schedule ended.'**
  String get schedEnded;

  /// No description provided for @schedLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave and special days'**
  String get schedLeaveTitle;

  /// No description provided for @schedAddLeave.
  ///
  /// In en, this message translates to:
  /// **'Add leave'**
  String get schedAddLeave;

  /// No description provided for @schedHolidaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch holidays and closures'**
  String get schedHolidaysTitle;

  /// No description provided for @schedAddHoliday.
  ///
  /// In en, this message translates to:
  /// **'Add holiday'**
  String get schedAddHoliday;

  /// No description provided for @schedNothingUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Nothing upcoming.'**
  String get schedNothingUpcoming;

  /// No description provided for @schedExceptionDay.
  ///
  /// In en, this message translates to:
  /// **'{type}: {date}'**
  String schedExceptionDay(String type, String date);

  /// No description provided for @schedExceptionDays.
  ///
  /// In en, this message translates to:
  /// **'{type}: {start} to {end}'**
  String schedExceptionDays(String type, String start, String end);

  /// No description provided for @schedExceptionHours.
  ///
  /// In en, this message translates to:
  /// **'{text} ({hours})'**
  String schedExceptionHours(String text, String hours);

  /// No description provided for @schedDeclaredByDoctor.
  ///
  /// In en, this message translates to:
  /// **'declared by the doctor'**
  String get schedDeclaredByDoctor;

  /// No description provided for @schedCancelEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this entry?'**
  String get schedCancelEntryTitle;

  /// No description provided for @schedCancelEntryMessage.
  ///
  /// In en, this message translates to:
  /// **'The doctor becomes bookable again for these dates.'**
  String get schedCancelEntryMessage;

  /// No description provided for @schedCancelEntryAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel entry'**
  String get schedCancelEntryAction;

  /// No description provided for @schedEntryCancelled.
  ///
  /// In en, this message translates to:
  /// **'Entry cancelled.'**
  String get schedEntryCancelled;

  /// No description provided for @schedRangesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use 09:00-13:00, 17:00-20:00'**
  String get schedRangesInvalid;

  /// No description provided for @schedNewWeekly.
  ///
  /// In en, this message translates to:
  /// **'New weekly schedule'**
  String get schedNewWeekly;

  /// No description provided for @schedEditWeekly.
  ///
  /// In en, this message translates to:
  /// **'Edit weekly schedule'**
  String get schedEditWeekly;

  /// No description provided for @schedWeeklyHelp.
  ///
  /// In en, this message translates to:
  /// **'Write each day as time ranges, for example 09:00-13:00, 17:00-20:00. Leave a day empty when the doctor does not work. Times are in the branch time zone.'**
  String get schedWeeklyHelp;

  /// No description provided for @schedSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get schedSessions;

  /// No description provided for @schedBreaks.
  ///
  /// In en, this message translates to:
  /// **'Breaks'**
  String get schedBreaks;

  /// No description provided for @schedSlotMin.
  ///
  /// In en, this message translates to:
  /// **'Slot (min)'**
  String get schedSlotMin;

  /// No description provided for @schedBufferMin.
  ///
  /// In en, this message translates to:
  /// **'Buffer (min)'**
  String get schedBufferMin;

  /// No description provided for @schedPerSlot.
  ///
  /// In en, this message translates to:
  /// **'Per slot'**
  String get schedPerSlot;

  /// No description provided for @schedEffectiveFrom.
  ///
  /// In en, this message translates to:
  /// **'Effective from (YYYY-MM-DD)'**
  String get schedEffectiveFrom;

  /// No description provided for @schedUntilOptional.
  ///
  /// In en, this message translates to:
  /// **'Until (optional)'**
  String get schedUntilOptional;

  /// No description provided for @schedSaveSchedule.
  ///
  /// In en, this message translates to:
  /// **'Save schedule'**
  String get schedSaveSchedule;

  /// No description provided for @schedExceptionClinicHoliday.
  ///
  /// In en, this message translates to:
  /// **'Clinic holiday'**
  String get schedExceptionClinicHoliday;

  /// No description provided for @schedExceptionBranchClosure.
  ///
  /// In en, this message translates to:
  /// **'Branch closure'**
  String get schedExceptionBranchClosure;

  /// No description provided for @schedExceptionEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency unavailability'**
  String get schedExceptionEmergency;

  /// No description provided for @schedExceptionDoctorLeave.
  ///
  /// In en, this message translates to:
  /// **'Doctor leave'**
  String get schedExceptionDoctorLeave;

  /// No description provided for @schedExceptionPersonalLeave.
  ///
  /// In en, this message translates to:
  /// **'Personal leave'**
  String get schedExceptionPersonalLeave;

  /// No description provided for @schedExceptionSickLeave.
  ///
  /// In en, this message translates to:
  /// **'Sick leave'**
  String get schedExceptionSickLeave;

  /// No description provided for @schedExceptionSpecialDay.
  ///
  /// In en, this message translates to:
  /// **'Special working day'**
  String get schedExceptionSpecialDay;

  /// No description provided for @queueDoctorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s patients for one doctor: call, skip and complete.'**
  String get queueDoctorSubtitle;

  /// No description provided for @queueLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get queueLive;

  /// No description provided for @queueLiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'The page refreshes itself every few seconds.'**
  String get queueLiveTooltip;

  /// No description provided for @queueRefreshNow.
  ///
  /// In en, this message translates to:
  /// **'Refresh now'**
  String get queueRefreshNow;

  /// No description provided for @queueChooseDoctorMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick the branch and doctor whose queue you want to run.'**
  String get queueChooseDoctorMessage;

  /// No description provided for @queueNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-show'**
  String get queueNoShow;

  /// No description provided for @queueNowServing.
  ///
  /// In en, this message translates to:
  /// **'Now serving'**
  String get queueNowServing;

  /// No description provided for @queueNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get queueNext;

  /// No description provided for @queueCallNext.
  ///
  /// In en, this message translates to:
  /// **'Call next'**
  String get queueCallNext;

  /// No description provided for @queueNextCalled.
  ///
  /// In en, this message translates to:
  /// **'Next patient called.'**
  String get queueNextCalled;

  /// No description provided for @queueUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String queueUpdatedAt(String time);

  /// No description provided for @queueEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nobody checked in yet'**
  String get queueEmptyTitle;

  /// No description provided for @queueEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Patients appear here after check-in or as walk-ins.'**
  String get queueEmptyMessage;

  /// No description provided for @queuePosition.
  ///
  /// In en, this message translates to:
  /// **'Position {position}'**
  String queuePosition(Object position);

  /// No description provided for @queuePriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get queuePriority;

  /// No description provided for @queueReasonRecorded.
  ///
  /// In en, this message translates to:
  /// **'This is recorded in the queue history.'**
  String get queueReasonRecorded;

  /// No description provided for @queueActionCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get queueActionCall;

  /// No description provided for @queueActionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get queueActionSkip;

  /// No description provided for @queueActionRecall.
  ///
  /// In en, this message translates to:
  /// **'Recall'**
  String get queueActionRecall;

  /// No description provided for @queueActionStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get queueActionStart;

  /// No description provided for @queueActionRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get queueActionRestore;

  /// No description provided for @queueActionComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get queueActionComplete;

  /// No description provided for @queuePatientCalled.
  ///
  /// In en, this message translates to:
  /// **'Patient called.'**
  String get queuePatientCalled;

  /// No description provided for @queuePatientSkipped.
  ///
  /// In en, this message translates to:
  /// **'Patient skipped.'**
  String get queuePatientSkipped;

  /// No description provided for @queuePrioritySet.
  ///
  /// In en, this message translates to:
  /// **'Priority set.'**
  String get queuePrioritySet;

  /// No description provided for @queuePatientRecalled.
  ///
  /// In en, this message translates to:
  /// **'Patient recalled.'**
  String get queuePatientRecalled;

  /// No description provided for @queueConsultationStarted.
  ///
  /// In en, this message translates to:
  /// **'Consultation started.'**
  String get queueConsultationStarted;

  /// No description provided for @queuePatientRestored.
  ///
  /// In en, this message translates to:
  /// **'Patient back in the queue.'**
  String get queuePatientRestored;

  /// No description provided for @queueConsultationCompleted.
  ///
  /// In en, this message translates to:
  /// **'Consultation completed.'**
  String get queueConsultationCompleted;

  /// No description provided for @queueRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from the queue.'**
  String get queueRemoved;

  /// No description provided for @queueGivePriorityTitle.
  ///
  /// In en, this message translates to:
  /// **'Give priority?'**
  String get queueGivePriorityTitle;

  /// No description provided for @queueGivePriorityMessage.
  ///
  /// In en, this message translates to:
  /// **'Only for urgent cases. The reason is recorded.'**
  String get queueGivePriorityMessage;

  /// No description provided for @queueGivePriority.
  ///
  /// In en, this message translates to:
  /// **'Give priority'**
  String get queueGivePriority;

  /// No description provided for @queueRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from queue?'**
  String get queueRemoveTitle;

  /// No description provided for @queueOpenQueue.
  ///
  /// In en, this message translates to:
  /// **'Open queue'**
  String get queueOpenQueue;

  /// No description provided for @boardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s appointments for every doctor at the branch, as they happen.'**
  String get boardSubtitle;

  /// No description provided for @boardLiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'The board refreshes itself every few seconds.'**
  String get boardLiveTooltip;

  /// No description provided for @boardChooseBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch'**
  String get boardChooseBranchTitle;

  /// No description provided for @boardChooseBranchMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick a branch here or in the header to see its doctors and their patients today.'**
  String get boardChooseBranchMessage;

  /// No description provided for @boardTodayDate.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String boardTodayDate(String date);

  /// No description provided for @boardYetToArrive.
  ///
  /// In en, this message translates to:
  /// **'Yet to arrive'**
  String get boardYetToArrive;

  /// No description provided for @boardTotalSemantics.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count}'**
  String boardTotalSemantics(String label, String count);

  /// No description provided for @boardTruncated.
  ///
  /// In en, this message translates to:
  /// **'This branch has more appointments today than the board shows. Use Appointments for the full list.'**
  String get boardTruncated;

  /// No description provided for @boardNoDoctorsTitle.
  ///
  /// In en, this message translates to:
  /// **'No doctors at this branch'**
  String get boardNoDoctorsTitle;

  /// No description provided for @boardNoDoctorsMessage.
  ///
  /// In en, this message translates to:
  /// **'Assign doctors to the branch to see their appointments here.'**
  String get boardNoDoctorsMessage;

  /// No description provided for @boardDoctorCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 doctor} other{{count} doctors · scroll sideways to see each one}}'**
  String boardDoctorCount(int count);

  /// No description provided for @boardPreviousDoctors.
  ///
  /// In en, this message translates to:
  /// **'Previous doctors'**
  String get boardPreviousDoctors;

  /// No description provided for @boardMoreDoctors.
  ///
  /// In en, this message translates to:
  /// **'More doctors'**
  String get boardMoreDoctors;

  /// No description provided for @boardDoctorSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, {count, plural, =1{1 appointment today} other{{count} appointments today}}'**
  String boardDoctorSemantics(String name, int count);

  /// No description provided for @apptBookedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} booked'**
  String apptBookedCount(int count);

  /// No description provided for @boardWaitingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting'**
  String boardWaitingCount(int count);

  /// No description provided for @boardDoneCount.
  ///
  /// In en, this message translates to:
  /// **'{count} done'**
  String boardDoneCount(int count);

  /// No description provided for @boardNoAppointmentsToday.
  ///
  /// In en, this message translates to:
  /// **'No appointments today.'**
  String get boardNoAppointmentsToday;

  /// No description provided for @boardWaitingPosition.
  ///
  /// In en, this message translates to:
  /// **'Waiting · #{position}'**
  String boardWaitingPosition(Object position);

  /// No description provided for @boardLeftQueue.
  ///
  /// In en, this message translates to:
  /// **'Left queue'**
  String get boardLeftQueue;

  /// No description provided for @apptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar and list of bookings. Slots and conflicts come from the server.'**
  String get apptSubtitle;

  /// No description provided for @apptWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Walk-in'**
  String get apptWalkIn;

  /// No description provided for @apptViewDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get apptViewDay;

  /// No description provided for @apptViewWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get apptViewWeek;

  /// No description provided for @apptViewMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get apptViewMonth;

  /// No description provided for @apptViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get apptViewList;

  /// No description provided for @apptRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String apptRangeLabel(String from, String to);

  /// No description provided for @apptSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search patient, MRN or reference'**
  String get apptSearchLabel;

  /// No description provided for @apptAttentionNote.
  ///
  /// In en, this message translates to:
  /// **'Showing upcoming bookings that clash with leave or a holiday. Reschedule or cancel each one.'**
  String get apptAttentionNote;

  /// No description provided for @apptRangeTruncated.
  ///
  /// In en, this message translates to:
  /// **'Showing the first {count} bookings. Narrow the range or filter by doctor to see the rest.'**
  String apptRangeTruncated(int count);

  /// No description provided for @apptNoAvailabilityInfo.
  ///
  /// In en, this message translates to:
  /// **'No availability information.'**
  String get apptNoAvailabilityInfo;

  /// No description provided for @apptNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get apptNotAvailable;

  /// No description provided for @apptNotAvailableDot.
  ///
  /// In en, this message translates to:
  /// **'Not available.'**
  String get apptNotAvailableDot;

  /// No description provided for @apptWorking.
  ///
  /// In en, this message translates to:
  /// **'Working: {ranges}'**
  String apptWorking(String ranges);

  /// No description provided for @apptBreaksLine.
  ///
  /// In en, this message translates to:
  /// **'Breaks: {ranges}'**
  String apptBreaksLine(String ranges);

  /// No description provided for @apptBlockedLine.
  ///
  /// In en, this message translates to:
  /// **'Blocked: {ranges}'**
  String apptBlockedLine(String ranges);

  /// No description provided for @apptNoOpenSlots.
  ///
  /// In en, this message translates to:
  /// **'No open slots.'**
  String get apptNoOpenSlots;

  /// No description provided for @apptNoAppointmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'No appointments'**
  String get apptNoAppointmentsTitle;

  /// No description provided for @apptNoAppointmentsMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing is booked for this period and filters.'**
  String get apptNoAppointmentsMessage;

  /// No description provided for @apptToken.
  ///
  /// In en, this message translates to:
  /// **'token {token}'**
  String apptToken(String token);

  /// No description provided for @apptNeedsAttentionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Needs attention: the doctor is unavailable'**
  String get apptNeedsAttentionTooltip;

  /// No description provided for @apptOverlapTooltip.
  ///
  /// In en, this message translates to:
  /// **'Overlaps another appointment of this doctor'**
  String get apptOverlapTooltip;

  /// No description provided for @apptWeekRowStatus.
  ///
  /// In en, this message translates to:
  /// **'{line} ({status})'**
  String apptWeekRowStatus(String line, String status);

  /// No description provided for @apptPickerSelected.
  ///
  /// In en, this message translates to:
  /// **'Patient: {name} · {mrn}'**
  String apptPickerSelected(String name, String mrn);

  /// No description provided for @apptFindPatient.
  ///
  /// In en, this message translates to:
  /// **'Find patient (name, MRN or phone)'**
  String get apptFindPatient;

  /// No description provided for @apptChangePatient.
  ///
  /// In en, this message translates to:
  /// **'Change patient'**
  String get apptChangePatient;

  /// No description provided for @apptSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get apptSearching;

  /// No description provided for @apptSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search failed.'**
  String get apptSearchFailed;

  /// No description provided for @apptNoPatientFound.
  ///
  /// In en, this message translates to:
  /// **'No patient found.'**
  String get apptNoPatientFound;

  /// No description provided for @apptRegisterNewPatient.
  ///
  /// In en, this message translates to:
  /// **'Register a new patient'**
  String get apptRegisterNewPatient;

  /// No description provided for @apptNoFreeTimesToday.
  ///
  /// In en, this message translates to:
  /// **'No free times are left today, so tomorrow is shown. Change the date to pick another day.'**
  String get apptNoFreeTimesToday;

  /// No description provided for @apptWalkInAdded.
  ///
  /// In en, this message translates to:
  /// **'Walk-in added'**
  String get apptWalkInAdded;

  /// No description provided for @apptTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get apptTokenLabel;

  /// No description provided for @apptSeenAround.
  ///
  /// In en, this message translates to:
  /// **'Seen around {time} by {doctor}'**
  String apptSeenAround(String time, String doctor);

  /// No description provided for @apptWalkInTitle.
  ///
  /// In en, this message translates to:
  /// **'Walk-in patient'**
  String get apptWalkInTitle;

  /// No description provided for @apptWalkInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds the patient to today\'s queue in the next free slot. A full day cannot be overbooked.'**
  String get apptWalkInSubtitle;

  /// No description provided for @apptBookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose who, with whom and when. Available times come from the server.'**
  String get apptBookSubtitle;

  /// No description provided for @apptStepPatient.
  ///
  /// In en, this message translates to:
  /// **'1. Patient'**
  String get apptStepPatient;

  /// No description provided for @apptStepBranchDoctorType.
  ///
  /// In en, this message translates to:
  /// **'2. Branch, doctor and type'**
  String get apptStepBranchDoctorType;

  /// No description provided for @apptStepDateTime.
  ///
  /// In en, this message translates to:
  /// **'3. Date and time'**
  String get apptStepDateTime;

  /// No description provided for @apptStepReview.
  ///
  /// In en, this message translates to:
  /// **'3. Review'**
  String get apptStepReview;

  /// No description provided for @apptStepReviewConfirm.
  ///
  /// In en, this message translates to:
  /// **'4. Review and confirm'**
  String get apptStepReviewConfirm;

  /// No description provided for @apptLoadingBranches.
  ///
  /// In en, this message translates to:
  /// **'Loading branches…'**
  String get apptLoadingBranches;

  /// No description provided for @apptBranchesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Branches could not be loaded.'**
  String get apptBranchesLoadFailed;

  /// No description provided for @apptNoActiveBranches.
  ///
  /// In en, this message translates to:
  /// **'No active branches yet.'**
  String get apptNoActiveBranches;

  /// No description provided for @apptAddBranch.
  ///
  /// In en, this message translates to:
  /// **'Add branch'**
  String get apptAddBranch;

  /// No description provided for @apptAddDoctor.
  ///
  /// In en, this message translates to:
  /// **'Add doctor'**
  String get apptAddDoctor;

  /// No description provided for @apptTypeField.
  ///
  /// In en, this message translates to:
  /// **'Appointment type'**
  String get apptTypeField;

  /// No description provided for @apptLoadingTypes.
  ///
  /// In en, this message translates to:
  /// **'Loading appointment types…'**
  String get apptLoadingTypes;

  /// No description provided for @apptTypesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Appointment types could not be loaded.'**
  String get apptTypesLoadFailed;

  /// No description provided for @apptNoTypesYet.
  ///
  /// In en, this message translates to:
  /// **'No appointment types yet.'**
  String get apptNoTypesYet;

  /// No description provided for @apptCreateType.
  ///
  /// In en, this message translates to:
  /// **'Create appointment type'**
  String get apptCreateType;

  /// No description provided for @apptTypeWithDuration.
  ///
  /// In en, this message translates to:
  /// **'{name} ({minutes} min)'**
  String apptTypeWithDuration(String name, Object minutes);

  /// No description provided for @apptChooseAllToSeeTimes.
  ///
  /// In en, this message translates to:
  /// **'Choose a patient, branch, doctor, type and date to see times.'**
  String get apptChooseAllToSeeTimes;

  /// No description provided for @apptNoFreeTimesOnDate.
  ///
  /// In en, this message translates to:
  /// **'No free times on this date.'**
  String get apptNoFreeTimesOnDate;

  /// No description provided for @apptReviewWalkIn.
  ///
  /// In en, this message translates to:
  /// **'{patient} will be added to today\'s queue.'**
  String apptReviewWalkIn(String patient);

  /// No description provided for @apptReviewBooking.
  ///
  /// In en, this message translates to:
  /// **'{patient} on {date} at {time}.'**
  String apptReviewBooking(String patient, String date, String time);

  /// No description provided for @apptCompleteSteps.
  ///
  /// In en, this message translates to:
  /// **'Complete the steps above.'**
  String get apptCompleteSteps;

  /// No description provided for @apptAddWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Add walk-in'**
  String get apptAddWalkIn;

  /// No description provided for @apptConfirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm booking'**
  String get apptConfirmBooking;

  /// No description provided for @apptCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment?'**
  String get apptCancelTitle;

  /// No description provided for @apptCancelCheckedInMessage.
  ///
  /// In en, this message translates to:
  /// **'The patient has checked in. Cancelling removes them from the queue.'**
  String get apptCancelCheckedInMessage;

  /// No description provided for @apptCancelMessage.
  ///
  /// In en, this message translates to:
  /// **'The slot becomes free again. The booking stays on record.'**
  String get apptCancelMessage;

  /// No description provided for @apptCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get apptCancelAction;

  /// No description provided for @apptCancelled.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled.'**
  String get apptCancelled;

  /// No description provided for @apptCreateInvoice.
  ///
  /// In en, this message translates to:
  /// **'Create invoice'**
  String get apptCreateInvoice;

  /// No description provided for @apptConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Appointment confirmed.'**
  String get apptConfirmed;

  /// No description provided for @apptCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get apptCheckIn;

  /// No description provided for @apptCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Patient checked in.'**
  String get apptCheckedIn;

  /// No description provided for @apptReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get apptReschedule;

  /// No description provided for @apptMarkNoShow.
  ///
  /// In en, this message translates to:
  /// **'Mark no-show'**
  String get apptMarkNoShow;

  /// No description provided for @apptMarkNoShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as no-show?'**
  String get apptMarkNoShowTitle;

  /// No description provided for @apptNoShowMessage.
  ///
  /// In en, this message translates to:
  /// **'The patient did not arrive. The slot is released.'**
  String get apptNoShowMessage;

  /// No description provided for @apptMarkedNoShow.
  ///
  /// In en, this message translates to:
  /// **'Marked as no-show.'**
  String get apptMarkedNoShow;

  /// No description provided for @apptCompleted.
  ///
  /// In en, this message translates to:
  /// **'Appointment completed.'**
  String get apptCompleted;

  /// No description provided for @apptDoctorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The doctor is unavailable at this time. Reschedule or cancel the appointment.'**
  String get apptDoctorUnavailable;

  /// No description provided for @apptSectionAppointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get apptSectionAppointment;

  /// No description provided for @apptReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get apptReference;

  /// No description provided for @apptWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get apptWhen;

  /// No description provided for @apptBookedVia.
  ///
  /// In en, this message translates to:
  /// **'Booked via'**
  String get apptBookedVia;

  /// No description provided for @apptRescheduledTo.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled to'**
  String get apptRescheduledTo;

  /// No description provided for @apptRescheduledFrom.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled from'**
  String get apptRescheduledFrom;

  /// No description provided for @apptRescheduledNote.
  ///
  /// In en, this message translates to:
  /// **'rescheduled'**
  String get apptRescheduledNote;

  /// No description provided for @apptHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get apptHistory;

  /// No description provided for @apptNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No history yet.'**
  String get apptNoHistory;

  /// No description provided for @apptRescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reschedule appointment'**
  String get apptRescheduleTitle;

  /// No description provided for @apptRescheduleNow.
  ///
  /// In en, this message translates to:
  /// **'Now: {date} {time} with {doctor}. The old booking is kept as history.'**
  String apptRescheduleNow(String date, String time, String doctor);

  /// No description provided for @apptDoctorNoTypes.
  ///
  /// In en, this message translates to:
  /// **'This doctor offers no appointment types.'**
  String get apptDoctorNoTypes;

  /// No description provided for @apptTypeNotOffered.
  ///
  /// In en, this message translates to:
  /// **'{type} is not offered by {doctor}. Choose another type for the new booking.'**
  String apptTypeNotOffered(String type, String doctor);

  /// No description provided for @apptCurrentType.
  ///
  /// In en, this message translates to:
  /// **'The current type'**
  String get apptCurrentType;

  /// No description provided for @apptLoadingTimes.
  ///
  /// In en, this message translates to:
  /// **'Loading times…'**
  String get apptLoadingTimes;

  /// No description provided for @apptTimesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load times.'**
  String get apptTimesLoadFailed;

  /// No description provided for @apptPatientTabIntro.
  ///
  /// In en, this message translates to:
  /// **'Visits and bookings at this clinic, newest first. No clinical notes are shown here.'**
  String get apptPatientTabIntro;

  /// No description provided for @apptBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get apptBook;

  /// No description provided for @apptPatientNoBookings.
  ///
  /// In en, this message translates to:
  /// **'This patient has no bookings yet.'**
  String get apptPatientNoBookings;

  /// No description provided for @apptSourceWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Walk in'**
  String get apptSourceWalkIn;

  /// No description provided for @apptSourcePatientApp.
  ///
  /// In en, this message translates to:
  /// **'Patient app'**
  String get apptSourcePatientApp;

  /// No description provided for @apptSourceClinicAdmin.
  ///
  /// In en, this message translates to:
  /// **'Clinic admin'**
  String get apptSourceClinicAdmin;

  /// No description provided for @apptSourceDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get apptSourceDoctor;

  /// No description provided for @apptSourceReception.
  ///
  /// In en, this message translates to:
  /// **'Reception'**
  String get apptSourceReception;

  /// No description provided for @apptSourceQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get apptSourceQueue;

  /// No description provided for @apptSourcePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get apptSourcePatient;

  /// No description provided for @apptSourceClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get apptSourceClinic;

  /// No description provided for @apptSourceSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get apptSourceSystem;

  /// No description provided for @accessTabMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get accessTabMembers;

  /// No description provided for @accessTabRoles.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get accessTabRoles;

  /// No description provided for @accessTabMatrix.
  ///
  /// In en, this message translates to:
  /// **'Permission matrix'**
  String get accessTabMatrix;

  /// No description provided for @accessRolesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each role starts from the standard permissions. The owner can add or remove permissions per role; the owner role itself cannot be changed.'**
  String get accessRolesSubtitle;

  /// No description provided for @accessCustomised.
  ///
  /// In en, this message translates to:
  /// **'Customised'**
  String get accessCustomised;

  /// No description provided for @accessYouCanAssign.
  ///
  /// In en, this message translates to:
  /// **'You can assign'**
  String get accessYouCanAssign;

  /// No description provided for @accessEditPermissions.
  ///
  /// In en, this message translates to:
  /// **'Edit permissions'**
  String get accessEditPermissions;

  /// No description provided for @accessRoleReset.
  ///
  /// In en, this message translates to:
  /// **'Role returned to the standard permissions'**
  String get accessRoleReset;

  /// No description provided for @accessPermissionsSaved.
  ///
  /// In en, this message translates to:
  /// **'Permissions saved'**
  String get accessPermissionsSaved;

  /// No description provided for @accessReasonMin.
  ///
  /// In en, this message translates to:
  /// **'Give a reason (at least 5 characters).'**
  String get accessReasonMin;

  /// No description provided for @accessPermissionsOf.
  ///
  /// In en, this message translates to:
  /// **'Permissions of {role}'**
  String accessPermissionsOf(String role);

  /// No description provided for @accessDialogNote.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to everyone with this role at once and are recorded. Clinical records can still only be written by a doctor.'**
  String get accessDialogNote;

  /// No description provided for @accessOwnerOnly.
  ///
  /// In en, this message translates to:
  /// **'Owner only'**
  String get accessOwnerOnly;

  /// No description provided for @accessAddedForClinic.
  ///
  /// In en, this message translates to:
  /// **'Added for this clinic'**
  String get accessAddedForClinic;

  /// No description provided for @accessRemovedForClinic.
  ///
  /// In en, this message translates to:
  /// **'Removed for this clinic'**
  String get accessRemovedForClinic;

  /// No description provided for @accessReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason for the change'**
  String get accessReasonLabel;

  /// No description provided for @accessUseStandard.
  ///
  /// In en, this message translates to:
  /// **'Use standard permissions'**
  String get accessUseStandard;

  /// No description provided for @accessMatrixSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What each role may do. Enforced by the server on every request.'**
  String get accessMatrixSubtitle;

  /// No description provided for @accessPermission.
  ///
  /// In en, this message translates to:
  /// **'Permission'**
  String get accessPermission;

  /// No description provided for @accessAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get accessAllowed;

  /// No description provided for @accessNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get accessNotAllowed;

  /// No description provided for @accessMembersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People with access to this clinic. Their Firebase account is separate: removing access here never deletes it.'**
  String get accessMembersSubtitle;

  /// No description provided for @accessMembersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No members'**
  String get accessMembersEmptyTitle;

  /// No description provided for @accessMembersEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Members appear here once invitations are accepted.'**
  String get accessMembersEmptyMessage;

  /// No description provided for @accessYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String accessYou(String name);

  /// No description provided for @accessBranchCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} branch(es)}}'**
  String accessBranchCount(int count);

  /// No description provided for @accessMemberMeta.
  ///
  /// In en, this message translates to:
  /// **'{role} · {branches}'**
  String accessMemberMeta(String role, String branches);

  /// No description provided for @accessChangeRole.
  ///
  /// In en, this message translates to:
  /// **'Change role'**
  String get accessChangeRole;

  /// No description provided for @accessRoleUpdated.
  ///
  /// In en, this message translates to:
  /// **'Role updated.'**
  String get accessRoleUpdated;

  /// No description provided for @accessBranchAccess.
  ///
  /// In en, this message translates to:
  /// **'Branch access'**
  String get accessBranchAccess;

  /// No description provided for @accessBranchAccessUpdated.
  ///
  /// In en, this message translates to:
  /// **'Branch access updated.'**
  String get accessBranchAccessUpdated;

  /// No description provided for @accessNewRole.
  ///
  /// In en, this message translates to:
  /// **'New role'**
  String get accessNewRole;

  /// No description provided for @refundsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests, approvals and payouts. A refund never edits the original payment.'**
  String get refundsSubtitle;

  /// No description provided for @refundsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No refunds'**
  String get refundsEmptyTitle;

  /// No description provided for @refundsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Refunds are requested from a payment.'**
  String get refundsEmptyMessage;

  /// No description provided for @refundAdvance.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get refundAdvance;

  /// No description provided for @refundTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund {amount}'**
  String refundTitle(String amount);

  /// No description provided for @refundAdvanceCredit.
  ///
  /// In en, this message translates to:
  /// **'advance credit'**
  String get refundAdvanceCredit;

  /// No description provided for @refundOriginalPayment.
  ///
  /// In en, this message translates to:
  /// **'Original payment'**
  String get refundOriginalPayment;

  /// No description provided for @refundRequestedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get refundRequestedAt;

  /// No description provided for @refundPaidBackBy.
  ///
  /// In en, this message translates to:
  /// **'Paid back by'**
  String get refundPaidBackBy;

  /// No description provided for @refundAttempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get refundAttempts;

  /// No description provided for @refundFailure.
  ///
  /// In en, this message translates to:
  /// **'Failure'**
  String get refundFailure;

  /// No description provided for @refundApproved.
  ///
  /// In en, this message translates to:
  /// **'Refund approved.'**
  String get refundApproved;

  /// No description provided for @refundAbandon.
  ///
  /// In en, this message translates to:
  /// **'Abandon refund'**
  String get refundAbandon;

  /// No description provided for @refundRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject refund'**
  String get refundRejectTitle;

  /// No description provided for @refundRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s payment stays as it is.'**
  String get refundRejectMessage;

  /// No description provided for @refundRejected.
  ///
  /// In en, this message translates to:
  /// **'Refund rejected.'**
  String get refundRejected;

  /// No description provided for @refundRetryPayout.
  ///
  /// In en, this message translates to:
  /// **'Retry payout'**
  String get refundRetryPayout;

  /// No description provided for @refundRecordPayout.
  ///
  /// In en, this message translates to:
  /// **'Record payout'**
  String get refundRecordPayout;

  /// No description provided for @refundRecordPayoutNote.
  ///
  /// In en, this message translates to:
  /// **'Record how the money was actually paid back.'**
  String get refundRecordPayoutNote;

  /// No description provided for @refundOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get refundOutcome;

  /// No description provided for @refundFailureReason.
  ///
  /// In en, this message translates to:
  /// **'Failure reason (if failed)'**
  String get refundFailureReason;

  /// No description provided for @refundUpdated.
  ///
  /// In en, this message translates to:
  /// **'Refund updated.'**
  String get refundUpdated;

  /// No description provided for @expensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic and branch spending with approval.'**
  String get expensesSubtitle;

  /// No description provided for @expensesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No expenses'**
  String get expensesEmptyTitle;

  /// No description provided for @expensesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add an expense to track clinic spending.'**
  String get expensesEmptyMessage;

  /// No description provided for @expenseNew.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get expenseNew;

  /// No description provided for @expenseCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get expenseCategories;

  /// No description provided for @expenseNoVendor.
  ///
  /// In en, this message translates to:
  /// **'no vendor'**
  String get expenseNoVendor;

  /// No description provided for @expenseAddCategoryFirst.
  ///
  /// In en, this message translates to:
  /// **'Add an expense category first.'**
  String get expenseAddCategoryFirst;

  /// No description provided for @expenseEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get expenseEdit;

  /// No description provided for @expenseVendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor / payee'**
  String get expenseVendor;

  /// No description provided for @expensePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get expensePaymentMethod;

  /// No description provided for @expenseReceiptRef.
  ///
  /// In en, this message translates to:
  /// **'Receipt / bill reference'**
  String get expenseReceiptRef;

  /// No description provided for @expenseSavedDraft.
  ///
  /// In en, this message translates to:
  /// **'Expense saved as a draft.'**
  String get expenseSavedDraft;

  /// No description provided for @expenseUpdated.
  ///
  /// In en, this message translates to:
  /// **'Expense updated.'**
  String get expenseUpdated;

  /// No description provided for @expenseClinicWide.
  ///
  /// In en, this message translates to:
  /// **'Clinic-wide'**
  String get expenseClinicWide;

  /// No description provided for @expenseReceiptReference.
  ///
  /// In en, this message translates to:
  /// **'Receipt reference'**
  String get expenseReceiptReference;

  /// No description provided for @expensePaidBy.
  ///
  /// In en, this message translates to:
  /// **'{date} by {method}'**
  String expensePaidBy(String date, String method);

  /// No description provided for @expenseSubmitForApproval.
  ///
  /// In en, this message translates to:
  /// **'Submit for approval'**
  String get expenseSubmitForApproval;

  /// No description provided for @expenseSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Expense submitted.'**
  String get expenseSubmitted;

  /// No description provided for @expenseApproved.
  ///
  /// In en, this message translates to:
  /// **'Expense approved.'**
  String get expenseApproved;

  /// No description provided for @expenseRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject expense'**
  String get expenseRejectTitle;

  /// No description provided for @expenseRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'The submitter will see your reason.'**
  String get expenseRejectMessage;

  /// No description provided for @expenseRejected.
  ///
  /// In en, this message translates to:
  /// **'Expense rejected.'**
  String get expenseRejected;

  /// No description provided for @expenseRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get expenseRecord;

  /// No description provided for @expenseCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense categories'**
  String get expenseCategoriesTitle;

  /// No description provided for @expenseCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rent, supplies, utilities and so on, as your clinic names them.'**
  String get expenseCategoriesSubtitle;

  /// No description provided for @expenseAddCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get expenseAddCategory;

  /// No description provided for @expenseCategoryAdded.
  ///
  /// In en, this message translates to:
  /// **'Category added.'**
  String get expenseCategoryAdded;

  /// No description provided for @expenseNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories'**
  String get expenseNoCategories;

  /// No description provided for @expenseNoCategoriesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the categories your clinic uses.'**
  String get expenseNoCategoriesMessage;

  /// No description provided for @financeAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of {date}. Collections are money received, not profit.'**
  String financeAsOf(String date);

  /// No description provided for @financePartialData.
  ///
  /// In en, this message translates to:
  /// **'Partial data: narrow the period'**
  String get financePartialData;

  /// No description provided for @financeCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get financeCollected;

  /// No description provided for @financeNetCollected.
  ///
  /// In en, this message translates to:
  /// **'Net collected'**
  String get financeNetCollected;

  /// No description provided for @financeLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get financeLast7Days;

  /// No description provided for @financeThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get financeThisMonth;

  /// No description provided for @financeInvoiced.
  ///
  /// In en, this message translates to:
  /// **'Invoiced'**
  String get financeInvoiced;

  /// No description provided for @financeExpensesApproved.
  ///
  /// In en, this message translates to:
  /// **'Expenses approved'**
  String get financeExpensesApproved;

  /// No description provided for @financeExpensesPaid.
  ///
  /// In en, this message translates to:
  /// **'Expenses paid'**
  String get financeExpensesPaid;

  /// No description provided for @financeOutstandingInvoices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Outstanding (1 invoice)} other{Outstanding ({count} invoices)}}'**
  String financeOutstandingInvoices(int count);

  /// No description provided for @financeOverdueInvoices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Overdue (1 invoice)} other{Overdue ({count} invoices)}}'**
  String financeOverdueInvoices(int count);

  /// No description provided for @financePaymentMethodsMonth.
  ///
  /// In en, this message translates to:
  /// **'Payment methods this month'**
  String get financePaymentMethodsMonth;

  /// No description provided for @financeNoPaymentsMonth.
  ///
  /// In en, this message translates to:
  /// **'No payments this month.'**
  String get financeNoPaymentsMonth;

  /// No description provided for @financeBranchWiseMonth.
  ///
  /// In en, this message translates to:
  /// **'Branch-wise this month'**
  String get financeBranchWiseMonth;

  /// No description provided for @financeNoActivityMonth.
  ///
  /// In en, this message translates to:
  /// **'No activity this month.'**
  String get financeNoActivityMonth;

  /// No description provided for @financeBranchLine.
  ///
  /// In en, this message translates to:
  /// **'Invoiced {invoiced} · refunded {refunded}'**
  String financeBranchLine(String invoiced, String refunded);

  /// No description provided for @financeDoctorRevenue.
  ///
  /// In en, this message translates to:
  /// **'Consultation revenue by doctor (billed)'**
  String get financeDoctorRevenue;

  /// No description provided for @financeNoConsultationLines.
  ///
  /// In en, this message translates to:
  /// **'No consultation lines billed this month.'**
  String get financeNoConsultationLines;

  /// No description provided for @financeConsultationCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 consultation} other{{count} consultations}}'**
  String financeConsultationCount(int count);

  /// No description provided for @financeOpenReports.
  ///
  /// In en, this message translates to:
  /// **'Open reports'**
  String get financeOpenReports;

  /// No description provided for @financeServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services and charges'**
  String get financeServicesTitle;

  /// No description provided for @financeServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prices and tax used when billing. Changing a price never alters a finalized invoice.'**
  String get financeServicesSubtitle;

  /// No description provided for @financeSearchServices.
  ///
  /// In en, this message translates to:
  /// **'Search services'**
  String get financeSearchServices;

  /// No description provided for @financeNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet'**
  String get financeNoServices;

  /// No description provided for @financeNoServicesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add consultation fees and other charges to start billing.'**
  String get financeNoServicesMessage;

  /// No description provided for @financeNewService.
  ///
  /// In en, this message translates to:
  /// **'New service'**
  String get financeNewService;

  /// No description provided for @financeEditService.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get financeEditService;

  /// No description provided for @financeTaxRules.
  ///
  /// In en, this message translates to:
  /// **'Tax rules'**
  String get financeTaxRules;

  /// No description provided for @financeServiceVersion.
  ///
  /// In en, this message translates to:
  /// **'version {version}'**
  String financeServiceVersion(String version);

  /// No description provided for @financePriceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price history'**
  String get financePriceHistory;

  /// No description provided for @financePriceVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version} · {amount}'**
  String financePriceVersion(String version, String amount);

  /// No description provided for @financeServiceAdded.
  ///
  /// In en, this message translates to:
  /// **'Service added.'**
  String get financeServiceAdded;

  /// No description provided for @financeServiceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Service updated.'**
  String get financeServiceUpdated;

  /// No description provided for @financeNoTaxExempt.
  ///
  /// In en, this message translates to:
  /// **'No tax (exempt)'**
  String get financeNoTaxExempt;

  /// No description provided for @financeCurrentRule.
  ///
  /// In en, this message translates to:
  /// **'Current rule'**
  String get financeCurrentRule;

  /// No description provided for @financeTaxConfigNote.
  ///
  /// In en, this message translates to:
  /// **'Tax rates are your clinic\'s configuration. Have your accountant confirm them.'**
  String get financeTaxConfigNote;

  /// No description provided for @financeDefaultPrice.
  ///
  /// In en, this message translates to:
  /// **'Default price'**
  String get financeDefaultPrice;

  /// No description provided for @financeAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount, e.g. 500 or 1250.50.'**
  String get financeAmountInvalid;

  /// No description provided for @financeTaxRule.
  ///
  /// In en, this message translates to:
  /// **'Tax rule'**
  String get financeTaxRule;

  /// No description provided for @financeLoadingTaxRules.
  ///
  /// In en, this message translates to:
  /// **'Loading tax rules…'**
  String get financeLoadingTaxRules;

  /// No description provided for @financeTaxRulesFailed.
  ///
  /// In en, this message translates to:
  /// **'Tax rules could not be loaded; the service can be saved without tax.'**
  String get financeTaxRulesFailed;

  /// No description provided for @serviceCategoryConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get serviceCategoryConsultation;

  /// No description provided for @serviceCategoryFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow up consultation'**
  String get serviceCategoryFollowUp;

  /// No description provided for @serviceCategoryRegistration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get serviceCategoryRegistration;

  /// No description provided for @serviceCategoryProcedure.
  ///
  /// In en, this message translates to:
  /// **'Procedure'**
  String get serviceCategoryProcedure;

  /// No description provided for @serviceCategoryDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get serviceCategoryDiagnostic;

  /// No description provided for @serviceCategoryLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get serviceCategoryLaboratory;

  /// No description provided for @serviceCategoryCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get serviceCategoryCustom;

  /// No description provided for @financeTaxRulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The product ships no tax rates. Enter the components your clinic charges and have them confirmed by your accountant or tax advisor.'**
  String get financeTaxRulesSubtitle;

  /// No description provided for @financeNewTaxRule.
  ///
  /// In en, this message translates to:
  /// **'New tax rule'**
  String get financeNewTaxRule;

  /// No description provided for @financeTaxRuleName.
  ///
  /// In en, this message translates to:
  /// **'Name (for example GST 18%)'**
  String get financeTaxRuleName;

  /// No description provided for @financeFirstComponentName.
  ///
  /// In en, this message translates to:
  /// **'First component name'**
  String get financeFirstComponentName;

  /// No description provided for @financeFirstComponentRate.
  ///
  /// In en, this message translates to:
  /// **'First component rate (%)'**
  String get financeFirstComponentRate;

  /// No description provided for @financeSecondComponentName.
  ///
  /// In en, this message translates to:
  /// **'Second component name (optional)'**
  String get financeSecondComponentName;

  /// No description provided for @financeSecondComponentRate.
  ///
  /// In en, this message translates to:
  /// **'Second component rate (%)'**
  String get financeSecondComponentRate;

  /// No description provided for @financePricesAre.
  ///
  /// In en, this message translates to:
  /// **'Prices are'**
  String get financePricesAre;

  /// No description provided for @taxModeExclusive.
  ///
  /// In en, this message translates to:
  /// **'Exclusive'**
  String get taxModeExclusive;

  /// No description provided for @taxModeInclusive.
  ///
  /// In en, this message translates to:
  /// **'Inclusive'**
  String get taxModeInclusive;

  /// No description provided for @financeRatesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter rates like 9 or 2.5.'**
  String get financeRatesInvalid;

  /// No description provided for @financeTaxRuleAdded.
  ///
  /// In en, this message translates to:
  /// **'Tax rule added.'**
  String get financeTaxRuleAdded;

  /// No description provided for @financeNoTaxRules.
  ///
  /// In en, this message translates to:
  /// **'No tax rules'**
  String get financeNoTaxRules;

  /// No description provided for @financeNoTaxRulesMessage.
  ///
  /// In en, this message translates to:
  /// **'Services are billed without tax until you add a rule.'**
  String get financeNoTaxRulesMessage;

  /// No description provided for @financePriceIncludesTax.
  ///
  /// In en, this message translates to:
  /// **'price includes tax'**
  String get financePriceIncludesTax;

  /// No description provided for @financeTaxAddedToPrice.
  ///
  /// In en, this message translates to:
  /// **'tax added to price'**
  String get financeTaxAddedToPrice;

  /// No description provided for @financeReportCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get financeReportCollections;

  /// No description provided for @financeReportBranchWise.
  ///
  /// In en, this message translates to:
  /// **'Branch-wise'**
  String get financeReportBranchWise;

  /// No description provided for @financeReportDoctorWise.
  ///
  /// In en, this message translates to:
  /// **'Doctor-wise'**
  String get financeReportDoctorWise;

  /// No description provided for @financeReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Aggregated by the server for the period you choose.'**
  String get financeReportsSubtitle;

  /// No description provided for @financeFromDate.
  ///
  /// In en, this message translates to:
  /// **'From (YYYY-MM-DD)'**
  String get financeFromDate;

  /// No description provided for @financeToDate.
  ///
  /// In en, this message translates to:
  /// **'To (YYYY-MM-DD)'**
  String get financeToDate;

  /// No description provided for @financeDatesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use dates like 2026-06-01.'**
  String get financeDatesInvalid;

  /// No description provided for @financeTooManyRecords.
  ///
  /// In en, this message translates to:
  /// **'Too many records for this period. Narrow the dates for complete figures.'**
  String get financeTooManyRecords;

  /// No description provided for @financeByMethod.
  ///
  /// In en, this message translates to:
  /// **'By method'**
  String get financeByMethod;

  /// No description provided for @financeByStatus.
  ///
  /// In en, this message translates to:
  /// **'By status'**
  String get financeByStatus;

  /// No description provided for @financeByCategory.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get financeByCategory;

  /// No description provided for @financeAgeing.
  ///
  /// In en, this message translates to:
  /// **'Ageing'**
  String get financeAgeing;

  /// No description provided for @financeNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records in this period.'**
  String get financeNoRecords;

  /// No description provided for @reportColPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get reportColPeriod;

  /// No description provided for @reportColInvoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice number'**
  String get reportColInvoiceNumber;

  /// No description provided for @reportColPatientName.
  ///
  /// In en, this message translates to:
  /// **'Patient name'**
  String get reportColPatientName;

  /// No description provided for @reportColPatientMrn.
  ///
  /// In en, this message translates to:
  /// **'Patient MRN'**
  String get reportColPatientMrn;

  /// No description provided for @reportColDaysOverdue.
  ///
  /// In en, this message translates to:
  /// **'Days overdue'**
  String get reportColDaysOverdue;

  /// No description provided for @reportColInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get reportColInvoices;

  /// No description provided for @reportColCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get reportColCurrent;

  /// No description provided for @reportColDays1to30.
  ///
  /// In en, this message translates to:
  /// **'1–30 days'**
  String get reportColDays1to30;

  /// No description provided for @reportColDays31to60.
  ///
  /// In en, this message translates to:
  /// **'31–60 days'**
  String get reportColDays31to60;

  /// No description provided for @reportColDays61to90.
  ///
  /// In en, this message translates to:
  /// **'61–90 days'**
  String get reportColDays61to90;

  /// No description provided for @reportColOver90.
  ///
  /// In en, this message translates to:
  /// **'Over 90 days'**
  String get reportColOver90;

  /// No description provided for @reportColApprovedAndPaid.
  ///
  /// In en, this message translates to:
  /// **'Approved and paid'**
  String get reportColApprovedAndPaid;

  /// No description provided for @reportColRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get reportColRevenue;

  /// No description provided for @reportColConsultations.
  ///
  /// In en, this message translates to:
  /// **'Consultations'**
  String get reportColConsultations;

  /// No description provided for @reportColAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get reportColAmountPaid;

  /// No description provided for @reportColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get reportColTotal;

  /// No description provided for @reportColBranchName.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get reportColBranchName;

  /// No description provided for @reportColDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get reportColDoctor;

  /// No description provided for @commonRequiredMinChars.
  ///
  /// In en, this message translates to:
  /// **'{label} is required (at least {min} characters).'**
  String commonRequiredMinChars(String label, int min);

  /// No description provided for @complianceStatusEvidenceNeeded.
  ///
  /// In en, this message translates to:
  /// **'Evidence needed'**
  String get complianceStatusEvidenceNeeded;

  /// No description provided for @complianceStatusEvidenceApproved.
  ///
  /// In en, this message translates to:
  /// **'Evidence approved'**
  String get complianceStatusEvidenceApproved;

  /// No description provided for @complianceReadinessUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a reviewer to confirm which registers apply to your clinic.'**
  String get complianceReadinessUnconfirmed;

  /// No description provided for @complianceReadinessAwaitingLegal.
  ///
  /// In en, this message translates to:
  /// **'The registers that apply have not been validated by counsel yet.'**
  String get complianceReadinessAwaitingLegal;

  /// No description provided for @complianceReadinessIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some requirements still need evidence or review.'**
  String get complianceReadinessIncomplete;

  /// No description provided for @complianceReadinessAllApproved.
  ///
  /// In en, this message translates to:
  /// **'All required evidence has been approved by a reviewer. This is not a certification and not legal advice.'**
  String get complianceReadinessAllApproved;

  /// No description provided for @complianceReadinessNoCountry.
  ///
  /// In en, this message translates to:
  /// **'Your clinic has no legal country yet. Contact support.'**
  String get complianceReadinessNoCountry;

  /// No description provided for @complianceValid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get complianceValid;

  /// No description provided for @complianceExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get complianceExpiringSoon;

  /// No description provided for @complianceNoEndDate.
  ///
  /// In en, this message translates to:
  /// **'No end date recorded'**
  String get complianceNoEndDate;

  /// No description provided for @complianceVerifiedByReviewer.
  ///
  /// In en, this message translates to:
  /// **'Verified by reviewer'**
  String get complianceVerifiedByReviewer;

  /// No description provided for @complianceRejectedByReviewer.
  ///
  /// In en, this message translates to:
  /// **'Rejected by reviewer'**
  String get complianceRejectedByReviewer;

  /// No description provided for @complianceNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get complianceNotVerified;

  /// No description provided for @complianceKindLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get complianceKindLicense;

  /// No description provided for @complianceKindRegistration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get complianceKindRegistration;

  /// No description provided for @complianceKindCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get complianceKindCertificate;

  /// No description provided for @complianceKindPolicy.
  ///
  /// In en, this message translates to:
  /// **'Policy'**
  String get complianceKindPolicy;

  /// No description provided for @complianceKindAssessment.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get complianceKindAssessment;

  /// No description provided for @complianceKindAgreement.
  ///
  /// In en, this message translates to:
  /// **'Agreement'**
  String get complianceKindAgreement;

  /// No description provided for @complianceKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get complianceKindOther;

  /// No description provided for @complianceKindFacilityLicense.
  ///
  /// In en, this message translates to:
  /// **'Facility license'**
  String get complianceKindFacilityLicense;

  /// No description provided for @complianceKindFacilityRegistration.
  ///
  /// In en, this message translates to:
  /// **'Facility registration'**
  String get complianceKindFacilityRegistration;

  /// No description provided for @complianceKindPractitionerRegistration.
  ///
  /// In en, this message translates to:
  /// **'Practitioner registration'**
  String get complianceKindPractitionerRegistration;

  /// No description provided for @complianceKindPractitionerLicense.
  ///
  /// In en, this message translates to:
  /// **'Practitioner license'**
  String get complianceKindPractitionerLicense;

  /// No description provided for @complianceSubjectFacility.
  ///
  /// In en, this message translates to:
  /// **'Facility'**
  String get complianceSubjectFacility;

  /// No description provided for @complianceSubjectPractitioner.
  ///
  /// In en, this message translates to:
  /// **'Practitioner'**
  String get complianceSubjectPractitioner;

  /// No description provided for @complianceSubjectPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get complianceSubjectPlatform;

  /// No description provided for @complianceCategoryStatutory.
  ///
  /// In en, this message translates to:
  /// **'Statutory'**
  String get complianceCategoryStatutory;

  /// No description provided for @complianceCategoryContractual.
  ///
  /// In en, this message translates to:
  /// **'Contractual'**
  String get complianceCategoryContractual;

  /// No description provided for @complianceCategoryPlatformControl.
  ///
  /// In en, this message translates to:
  /// **'Platform control'**
  String get complianceCategoryPlatformControl;

  /// No description provided for @complianceCategoryOptionalIntegration.
  ///
  /// In en, this message translates to:
  /// **'Optional integration'**
  String get complianceCategoryOptionalIntegration;

  /// No description provided for @complianceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Evidence for the registers that apply to your clinic. A platform reviewer approves evidence.'**
  String get complianceSubtitle;

  /// No description provided for @complianceNoRegistersForCountry.
  ///
  /// In en, this message translates to:
  /// **'No registers for your country yet'**
  String get complianceNoRegistersForCountry;

  /// No description provided for @complianceRegistersAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Registers appear here once your country has them.'**
  String get complianceRegistersAppearHere;

  /// No description provided for @complianceVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String complianceVersion(String version);

  /// No description provided for @complianceValidatedByCounsel.
  ///
  /// In en, this message translates to:
  /// **'Validated by counsel'**
  String get complianceValidatedByCounsel;

  /// No description provided for @complianceNotValidatedByCounsel.
  ///
  /// In en, this message translates to:
  /// **'Not validated by counsel'**
  String get complianceNotValidatedByCounsel;

  /// No description provided for @complianceAppliesToClinic.
  ///
  /// In en, this message translates to:
  /// **'Applies to your clinic'**
  String get complianceAppliesToClinic;

  /// No description provided for @complianceDoesNotApply.
  ///
  /// In en, this message translates to:
  /// **'Does not apply'**
  String get complianceDoesNotApply;

  /// No description provided for @complianceApplicabilityNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Applicability not confirmed'**
  String get complianceApplicabilityNotConfirmed;

  /// No description provided for @complianceRecordedNotApply.
  ///
  /// In en, this message translates to:
  /// **'A reviewer has recorded that this register does not apply.'**
  String get complianceRecordedNotApply;

  /// No description provided for @complianceMustConfirmApplies.
  ///
  /// In en, this message translates to:
  /// **'A reviewer must confirm that this register applies before you can add evidence.'**
  String get complianceMustConfirmApplies;

  /// No description provided for @complianceNeededBeforeGoLive.
  ///
  /// In en, this message translates to:
  /// **'Needed before go-live'**
  String get complianceNeededBeforeGoLive;

  /// No description provided for @complianceExpiredOn.
  ///
  /// In en, this message translates to:
  /// **'Expired on {date}'**
  String complianceExpiredOn(String date);

  /// No description provided for @complianceApprovalValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Approval valid until {date}'**
  String complianceApprovalValidUntil(String date);

  /// No description provided for @complianceValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String complianceValidUntil(String date);

  /// No description provided for @complianceRequirementChanged.
  ///
  /// In en, this message translates to:
  /// **'This requirement changed after it was approved. New evidence is needed.'**
  String get complianceRequirementChanged;

  /// No description provided for @complianceReviewerNote.
  ///
  /// In en, this message translates to:
  /// **'Reviewer note: {note}'**
  String complianceReviewerNote(String note);

  /// No description provided for @complianceUploadEvidence.
  ///
  /// In en, this message translates to:
  /// **'Upload evidence'**
  String get complianceUploadEvidence;

  /// No description provided for @complianceUploadNewEvidence.
  ///
  /// In en, this message translates to:
  /// **'Upload new evidence'**
  String get complianceUploadNewEvidence;

  /// No description provided for @complianceDownloadFile.
  ///
  /// In en, this message translates to:
  /// **'Download file'**
  String get complianceDownloadFile;

  /// No description provided for @complianceFileDownloaded.
  ///
  /// In en, this message translates to:
  /// **'File downloaded.'**
  String get complianceFileDownloaded;

  /// No description provided for @complianceEvidenceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Evidence submitted for review.'**
  String get complianceEvidenceSubmitted;

  /// No description provided for @complianceEnterExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Enter the expiry date.'**
  String get complianceEnterExpiryDate;

  /// No description provided for @complianceDateFormatHint.
  ///
  /// In en, this message translates to:
  /// **'Use the format 2027-03-31.'**
  String get complianceDateFormatHint;

  /// No description provided for @complianceDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get complianceDocumentType;

  /// No description provided for @complianceFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get complianceFieldTitle;

  /// No description provided for @complianceEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get complianceEnterTitle;

  /// No description provided for @complianceDocumentNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Document number (optional)'**
  String get complianceDocumentNumberOptional;

  /// No description provided for @complianceValidUntilField.
  ///
  /// In en, this message translates to:
  /// **'Valid until (YYYY-MM-DD)'**
  String get complianceValidUntilField;

  /// No description provided for @complianceValidUntilOptionalField.
  ///
  /// In en, this message translates to:
  /// **'Valid until (optional, YYYY-MM-DD)'**
  String get complianceValidUntilOptionalField;

  /// No description provided for @complianceChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get complianceChooseFile;

  /// No description provided for @complianceChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get complianceChangeFile;

  /// No description provided for @complianceFileTypesHint.
  ///
  /// In en, this message translates to:
  /// **'PDF, PNG or JPEG, up to 3 MB'**
  String get complianceFileTypesHint;

  /// No description provided for @complianceChooseAFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file.'**
  String get complianceChooseAFile;

  /// No description provided for @complianceCredentialsAndLicences.
  ///
  /// In en, this message translates to:
  /// **'Credentials and licences'**
  String get complianceCredentialsAndLicences;

  /// No description provided for @complianceValidCount.
  ///
  /// In en, this message translates to:
  /// **'Valid: {count}'**
  String complianceValidCount(String count);

  /// No description provided for @complianceExpiringSoonCount.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon: {count}'**
  String complianceExpiringSoonCount(String count);

  /// No description provided for @complianceExpiredCount.
  ///
  /// In en, this message translates to:
  /// **'Expired: {count}'**
  String complianceExpiredCount(String count);

  /// No description provided for @complianceNotVerifiedCount.
  ///
  /// In en, this message translates to:
  /// **'Not verified: {count}'**
  String complianceNotVerifiedCount(String count);

  /// No description provided for @complianceAddCredential.
  ///
  /// In en, this message translates to:
  /// **'Add credential'**
  String get complianceAddCredential;

  /// No description provided for @complianceCredentialSaved.
  ///
  /// In en, this message translates to:
  /// **'Credential saved.'**
  String get complianceCredentialSaved;

  /// No description provided for @complianceNoCredentialsYet.
  ///
  /// In en, this message translates to:
  /// **'No credentials recorded yet.'**
  String get complianceNoCredentialsYet;

  /// No description provided for @complianceNoCredentials.
  ///
  /// In en, this message translates to:
  /// **'No credentials recorded.'**
  String get complianceNoCredentials;

  /// No description provided for @complianceCredentialLine.
  ///
  /// In en, this message translates to:
  /// **'{authority} · No. {number}'**
  String complianceCredentialLine(String authority, String number);

  /// No description provided for @complianceCredentialLineValid.
  ///
  /// In en, this message translates to:
  /// **'{authority} · No. {number} · valid until {date}'**
  String complianceCredentialLineValid(
    String authority,
    String number,
    String date,
  );

  /// No description provided for @complianceAttachDocument.
  ///
  /// In en, this message translates to:
  /// **'Attach document'**
  String get complianceAttachDocument;

  /// No description provided for @complianceDocumentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Document submitted for review.'**
  String get complianceDocumentSubmitted;

  /// No description provided for @complianceArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get complianceArchive;

  /// No description provided for @complianceArchiveCredentialTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive this credential?'**
  String get complianceArchiveCredentialTitle;

  /// No description provided for @complianceArchiveCredentialMessage.
  ///
  /// In en, this message translates to:
  /// **'It will no longer be tracked or raise expiry alerts.'**
  String get complianceArchiveCredentialMessage;

  /// No description provided for @complianceCredentialArchived.
  ///
  /// In en, this message translates to:
  /// **'Credential archived.'**
  String get complianceCredentialArchived;

  /// No description provided for @complianceEnterName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get complianceEnterName;

  /// No description provided for @complianceEnterAuthorityCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the authority code.'**
  String get complianceEnterAuthorityCode;

  /// No description provided for @complianceEnterAuthorityName.
  ///
  /// In en, this message translates to:
  /// **'Enter the authority name.'**
  String get complianceEnterAuthorityName;

  /// No description provided for @complianceEnterNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter the number.'**
  String get complianceEnterNumber;

  /// No description provided for @complianceAppliesTo.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get complianceAppliesTo;

  /// No description provided for @complianceFacilityName.
  ///
  /// In en, this message translates to:
  /// **'Facility name'**
  String get complianceFacilityName;

  /// No description provided for @compliancePractitionerName.
  ///
  /// In en, this message translates to:
  /// **'Practitioner name'**
  String get compliancePractitionerName;

  /// No description provided for @complianceAuthorityCodeField.
  ///
  /// In en, this message translates to:
  /// **'Authority code (e.g. DHA, NMC)'**
  String get complianceAuthorityCodeField;

  /// No description provided for @complianceIssuingAuthority.
  ///
  /// In en, this message translates to:
  /// **'Issuing authority'**
  String get complianceIssuingAuthority;

  /// No description provided for @complianceLicenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Licence or registration number'**
  String get complianceLicenceNumber;

  /// No description provided for @complianceRegistersTitle.
  ///
  /// In en, this message translates to:
  /// **'Compliance registers'**
  String get complianceRegistersTitle;

  /// No description provided for @complianceRegistersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Country, jurisdiction and authority registers, and the evidence clinics submit against them.'**
  String get complianceRegistersSubtitle;

  /// No description provided for @complianceSeedBaseline.
  ///
  /// In en, this message translates to:
  /// **'Seed baseline registers'**
  String get complianceSeedBaseline;

  /// No description provided for @complianceSeedDone.
  ///
  /// In en, this message translates to:
  /// **'Baseline registers checked. Existing registers were not changed.'**
  String get complianceSeedDone;

  /// No description provided for @complianceEvidenceWaiting.
  ///
  /// In en, this message translates to:
  /// **'Evidence waiting for review'**
  String get complianceEvidenceWaiting;

  /// No description provided for @complianceNothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing is waiting for review.'**
  String get complianceNothingWaiting;

  /// No description provided for @complianceCredentialDocument.
  ///
  /// In en, this message translates to:
  /// **'Credential document'**
  String get complianceCredentialDocument;

  /// No description provided for @complianceQueueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic {clinic} · submitted {when}'**
  String complianceQueueSubtitle(String clinic, String when);

  /// No description provided for @complianceReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get complianceReview;

  /// No description provided for @complianceRegisters.
  ///
  /// In en, this message translates to:
  /// **'Registers'**
  String get complianceRegisters;

  /// No description provided for @complianceNoRegistersYet.
  ///
  /// In en, this message translates to:
  /// **'No registers yet'**
  String get complianceNoRegistersYet;

  /// No description provided for @complianceSeedToStart.
  ///
  /// In en, this message translates to:
  /// **'Seed the baseline registers to start.'**
  String get complianceSeedToStart;

  /// No description provided for @complianceRequirementsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{authority} · {count} requirements}}'**
  String complianceRequirementsCount(int count, String authority);

  /// No description provided for @complianceClinicTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic compliance'**
  String get complianceClinicTitle;

  /// No description provided for @complianceApplicabilityMessage.
  ///
  /// In en, this message translates to:
  /// **'This decides whether the register applies to this clinic. It is recorded with your reason.'**
  String get complianceApplicabilityMessage;

  /// No description provided for @complianceApplicabilityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Applicability updated.'**
  String get complianceApplicabilityUpdated;

  /// No description provided for @complianceApplies.
  ///
  /// In en, this message translates to:
  /// **'Applies'**
  String get complianceApplies;

  /// No description provided for @complianceNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get complianceNotConfirmed;

  /// No description provided for @complianceConfirmApplies.
  ///
  /// In en, this message translates to:
  /// **'Confirm it applies'**
  String get complianceConfirmApplies;

  /// No description provided for @complianceConfirmAppliesTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm that this register applies?'**
  String get complianceConfirmAppliesTitle;

  /// No description provided for @complianceMarkNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Mark not applicable'**
  String get complianceMarkNotApplicable;

  /// No description provided for @complianceMarkRegisterNaTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this register not applicable?'**
  String get complianceMarkRegisterNaTitle;

  /// No description provided for @complianceResetUnknown.
  ///
  /// In en, this message translates to:
  /// **'Reset to unknown'**
  String get complianceResetUnknown;

  /// No description provided for @complianceResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset applicability?'**
  String get complianceResetTitle;

  /// No description provided for @complianceRejectEvidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this evidence?'**
  String get complianceRejectEvidenceTitle;

  /// No description provided for @complianceRejectEvidenceMessage.
  ///
  /// In en, this message translates to:
  /// **'The clinic will see your reason and can upload new evidence.'**
  String get complianceRejectEvidenceMessage;

  /// No description provided for @complianceReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get complianceReject;

  /// No description provided for @complianceApproveEvidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this evidence?'**
  String get complianceApproveEvidenceTitle;

  /// No description provided for @complianceApproveEvidenceMessage.
  ///
  /// In en, this message translates to:
  /// **'Only approve after you have checked the document. The approval expires with the document.'**
  String get complianceApproveEvidenceMessage;

  /// No description provided for @complianceApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get complianceApprove;

  /// No description provided for @complianceEvidenceApproved.
  ///
  /// In en, this message translates to:
  /// **'Evidence approved.'**
  String get complianceEvidenceApproved;

  /// No description provided for @complianceEvidenceRejected.
  ///
  /// In en, this message translates to:
  /// **'Evidence rejected.'**
  String get complianceEvidenceRejected;

  /// No description provided for @complianceRecordedWithReason.
  ///
  /// In en, this message translates to:
  /// **'This is recorded with your reason.'**
  String get complianceRecordedWithReason;

  /// No description provided for @complianceRequirementUpdated.
  ///
  /// In en, this message translates to:
  /// **'Requirement updated.'**
  String get complianceRequirementUpdated;

  /// No description provided for @complianceMarkRequirementNaTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this requirement not applicable?'**
  String get complianceMarkRequirementNaTitle;

  /// No description provided for @complianceAskEvidenceAgain.
  ///
  /// In en, this message translates to:
  /// **'Ask for evidence again'**
  String get complianceAskEvidenceAgain;

  /// No description provided for @complianceReopenTitle.
  ///
  /// In en, this message translates to:
  /// **'Reopen this requirement?'**
  String get complianceReopenTitle;

  /// No description provided for @complianceCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get complianceCredentials;

  /// No description provided for @complianceVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get complianceVerify;

  /// No description provided for @complianceCredentialVerified.
  ///
  /// In en, this message translates to:
  /// **'Credential verified.'**
  String get complianceCredentialVerified;

  /// No description provided for @complianceRejectCredentialTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this credential?'**
  String get complianceRejectCredentialTitle;

  /// No description provided for @complianceRejectCredentialMessage.
  ///
  /// In en, this message translates to:
  /// **'The clinic will see your reason.'**
  String get complianceRejectCredentialMessage;

  /// No description provided for @complianceCredentialRejected.
  ///
  /// In en, this message translates to:
  /// **'Credential rejected.'**
  String get complianceCredentialRejected;

  /// No description provided for @planNoTrial.
  ///
  /// In en, this message translates to:
  /// **'No trial'**
  String get planNoTrial;

  /// No description provided for @planTrialDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String planTrialDays(int count);

  /// No description provided for @planDoctorsLimit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 doctor} other{{count} doctors}}'**
  String planDoctorsLimit(int count);

  /// No description provided for @planBranchesLimit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 branch} other{{count} branches}}'**
  String planBranchesLimit(int count);

  /// No description provided for @planStaffLimit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 staff} other{{count} staff}}'**
  String planStaffLimit(int count);

  /// No description provided for @planPatientsLimit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 patient} other{{count} patients}}'**
  String planPatientsLimit(int count);

  /// No description provided for @planUnlimitedDoctors.
  ///
  /// In en, this message translates to:
  /// **'Unlimited doctors'**
  String get planUnlimitedDoctors;

  /// No description provided for @planUnlimitedBranches.
  ///
  /// In en, this message translates to:
  /// **'Unlimited branches'**
  String get planUnlimitedBranches;

  /// No description provided for @planUnlimitedStaff.
  ///
  /// In en, this message translates to:
  /// **'Unlimited staff'**
  String get planUnlimitedStaff;

  /// No description provided for @planUnlimitedPatients.
  ///
  /// In en, this message translates to:
  /// **'Unlimited patients'**
  String get planUnlimitedPatients;

  /// No description provided for @planUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get planUnlimited;

  /// No description provided for @planLimitMaxBranches.
  ///
  /// In en, this message translates to:
  /// **'Max branches'**
  String get planLimitMaxBranches;

  /// No description provided for @planLimitMaxDoctors.
  ///
  /// In en, this message translates to:
  /// **'Max doctors'**
  String get planLimitMaxDoctors;

  /// No description provided for @planLimitMaxStaff.
  ///
  /// In en, this message translates to:
  /// **'Max staff'**
  String get planLimitMaxStaff;

  /// No description provided for @planLimitMaxPatients.
  ///
  /// In en, this message translates to:
  /// **'Max patients'**
  String get planLimitMaxPatients;

  /// No description provided for @planFeatureAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get planFeatureAppointments;

  /// No description provided for @planFeaturePatientManagement.
  ///
  /// In en, this message translates to:
  /// **'Patient management'**
  String get planFeaturePatientManagement;

  /// No description provided for @planFeatureDoctorWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Doctor workspace'**
  String get planFeatureDoctorWorkspace;

  /// No description provided for @planFeaturePrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get planFeaturePrescriptions;

  /// No description provided for @planFeatureBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get planFeatureBilling;

  /// No description provided for @planFeatureReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get planFeatureReports;

  /// No description provided for @planFeatureLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get planFeatureLaboratory;

  /// No description provided for @planFeaturePatientMobileApp.
  ///
  /// In en, this message translates to:
  /// **'Patient mobile app'**
  String get planFeaturePatientMobileApp;

  /// No description provided for @planFeatureMultipleBranches.
  ///
  /// In en, this message translates to:
  /// **'Multiple branches'**
  String get planFeatureMultipleBranches;

  /// No description provided for @planFeatureAdvancedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Advanced analytics'**
  String get planFeatureAdvancedAnalytics;

  /// No description provided for @planPerInterval.
  ///
  /// In en, this message translates to:
  /// **'{interval, select, monthly{per month} yearly{per year} other{per {interval}}}'**
  String planPerInterval(String interval);

  /// No description provided for @planPriceEveryInterval.
  ///
  /// In en, this message translates to:
  /// **'{interval, select, monthly{{price} per month} yearly{{price} per year} other{{price} per {interval}}}'**
  String planPriceEveryInterval(String price, String interval);

  /// No description provided for @planPricePerLabel.
  ///
  /// In en, this message translates to:
  /// **'{interval, select, monthly{Price per month} yearly{Price per year} other{Price per {interval}}}'**
  String planPricePerLabel(String interval);

  /// No description provided for @countOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String countOfTotal(int count, int total);

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans'**
  String get plansTitle;

  /// No description provided for @plansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The plan catalogue: price, usage limits and included features. Limits are enforced by the backend.'**
  String get plansSubtitle;

  /// No description provided for @plansNounMany.
  ///
  /// In en, this message translates to:
  /// **'plans'**
  String get plansNounMany;

  /// No description provided for @plansNounOne.
  ///
  /// In en, this message translates to:
  /// **'plan'**
  String get plansNounOne;

  /// No description provided for @plansInCatalogue.
  ///
  /// In en, this message translates to:
  /// **'Plans in catalogue'**
  String get plansInCatalogue;

  /// No description provided for @plansActive.
  ///
  /// In en, this message translates to:
  /// **'Active plans'**
  String get plansActive;

  /// No description provided for @plansInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive plans'**
  String get plansInactive;

  /// No description provided for @plansLiveSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Live subscriptions'**
  String get plansLiveSubscriptions;

  /// No description provided for @fieldBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get fieldBilling;

  /// No description provided for @plansAllIntervals.
  ///
  /// In en, this message translates to:
  /// **'All intervals'**
  String get plansAllIntervals;

  /// No description provided for @plansEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No plans yet'**
  String get plansEmptyTitle;

  /// No description provided for @plansEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Create a plan, then activate it so tenants can be assigned to it.'**
  String get plansEmptyMessage;

  /// No description provided for @planNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get planNew;

  /// No description provided for @planRowSemantic.
  ///
  /// In en, this message translates to:
  /// **'Plan {name}, {status}'**
  String planRowSemantic(String name, String status);

  /// No description provided for @fieldTrial.
  ///
  /// In en, this message translates to:
  /// **'Trial'**
  String get fieldTrial;

  /// No description provided for @fieldLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits'**
  String get fieldLimits;

  /// No description provided for @fieldFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get fieldFeatures;

  /// No description provided for @fieldClinics.
  ///
  /// In en, this message translates to:
  /// **'Clinics'**
  String get fieldClinics;

  /// No description provided for @fieldUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get fieldUpdated;

  /// No description provided for @planVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String planVersionLabel(String version);

  /// No description provided for @planPricingSection.
  ///
  /// In en, this message translates to:
  /// **'Pricing and billing'**
  String get planPricingSection;

  /// No description provided for @fieldBillingInterval.
  ///
  /// In en, this message translates to:
  /// **'Billing interval'**
  String get fieldBillingInterval;

  /// No description provided for @fieldCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get fieldCurrency;

  /// No description provided for @fieldTrialPeriod.
  ///
  /// In en, this message translates to:
  /// **'Trial period'**
  String get fieldTrialPeriod;

  /// No description provided for @planUsageLimits.
  ///
  /// In en, this message translates to:
  /// **'Usage limits'**
  String get planUsageLimits;

  /// No description provided for @planIncludedCount.
  ///
  /// In en, this message translates to:
  /// **'Included ({count})'**
  String planIncludedCount(int count);

  /// No description provided for @planNoFeatures.
  ///
  /// In en, this message translates to:
  /// **'No features included.'**
  String get planNoFeatures;

  /// No description provided for @planNotIncludedCount.
  ///
  /// In en, this message translates to:
  /// **'Not included ({count})'**
  String planNotIncludedCount(int count);

  /// No description provided for @planRecordSection.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get planRecordSection;

  /// No description provided for @fieldPlanId.
  ///
  /// In en, this message translates to:
  /// **'Plan ID'**
  String get fieldPlanId;

  /// No description provided for @fieldVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get fieldVersion;

  /// No description provided for @fieldLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get fieldLastUpdated;

  /// No description provided for @planIdSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan {id}'**
  String planIdSubtitle(String id);

  /// No description provided for @planDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate plan?'**
  String get planDeactivateTitle;

  /// No description provided for @planDeactivateMessage.
  ///
  /// In en, this message translates to:
  /// **'New subscriptions can no longer use this plan. Plans with live subscriptions cannot be deactivated.'**
  String get planDeactivateMessage;

  /// No description provided for @planDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Plan deactivated.'**
  String get planDeactivated;

  /// No description provided for @planActivated.
  ///
  /// In en, this message translates to:
  /// **'Plan activated.'**
  String get planActivated;

  /// No description provided for @planClinicsOnPlan.
  ///
  /// In en, this message translates to:
  /// **'Clinics on this plan'**
  String get planClinicsOnPlan;

  /// No description provided for @planFeaturesIncluded.
  ///
  /// In en, this message translates to:
  /// **'Features included'**
  String get planFeaturesIncluded;

  /// No description provided for @planNoLiveSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'No live subscriptions use this plan.'**
  String get planNoLiveSubscriptions;

  /// No description provided for @planClinicSemantic.
  ///
  /// In en, this message translates to:
  /// **'Clinic {name}'**
  String planClinicSemantic(String name);

  /// No description provided for @fieldSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get fieldSubscription;

  /// No description provided for @planIncluded.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get planIncluded;

  /// No description provided for @planNotIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get planNotIncluded;

  /// No description provided for @planWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number (0 or more).'**
  String get planWholeNumber;

  /// No description provided for @planPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount in rupees, e.g. 999.00.'**
  String get planPriceInvalid;

  /// No description provided for @formFixFields.
  ///
  /// In en, this message translates to:
  /// **'Some fields need attention. Check the form above.'**
  String get formFixFields;

  /// No description provided for @planSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The plan could not be saved. Check the plan list before trying again.'**
  String get planSaveFailed;

  /// No description provided for @planEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get planEdit;

  /// No description provided for @planEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Saving creates a new plan version. Existing subscriptions keep the terms they were assigned with.'**
  String get planEditSubtitle;

  /// No description provided for @planNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New plans start inactive. Activate the plan when it is ready to be assigned.'**
  String get planNewSubtitle;

  /// No description provided for @planDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Plan details'**
  String get planDetailsSection;

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get planName;

  /// No description provided for @planNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name (2–80 characters).'**
  String get planNameInvalid;

  /// No description provided for @planDescriptionHelper.
  ///
  /// In en, this message translates to:
  /// **'Shown to platform admins when assigning plans.'**
  String get planDescriptionHelper;

  /// No description provided for @planPriceField.
  ///
  /// In en, this message translates to:
  /// **'Price ({currency})'**
  String planPriceField(String currency);

  /// No description provided for @planTrialDaysField.
  ///
  /// In en, this message translates to:
  /// **'Trial (days)'**
  String get planTrialDaysField;

  /// No description provided for @planTrialHelper.
  ///
  /// In en, this message translates to:
  /// **'0 for no trial.'**
  String get planTrialHelper;

  /// No description provided for @planLimitsHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave a limit empty for unlimited.'**
  String get planLimitsHelp;

  /// No description provided for @planCreate.
  ///
  /// In en, this message translates to:
  /// **'Create plan'**
  String get planCreate;

  /// No description provided for @labFlagLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get labFlagLow;

  /// No description provided for @labFlagHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get labFlagHigh;

  /// No description provided for @labFlagAbnormal.
  ///
  /// In en, this message translates to:
  /// **'Abnormal'**
  String get labFlagAbnormal;

  /// No description provided for @labFlagCriticalLow.
  ///
  /// In en, this message translates to:
  /// **'Critical low'**
  String get labFlagCriticalLow;

  /// No description provided for @labFlagCriticalHigh.
  ///
  /// In en, this message translates to:
  /// **'Critical high'**
  String get labFlagCriticalHigh;

  /// No description provided for @labFlagCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get labFlagCritical;

  /// No description provided for @labFlagUnitMismatch.
  ///
  /// In en, this message translates to:
  /// **'Unit differs from range'**
  String get labFlagUnitMismatch;

  /// No description provided for @labFlagNoRange.
  ///
  /// In en, this message translates to:
  /// **'No reference range'**
  String get labFlagNoRange;

  /// No description provided for @labFlagNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get labFlagNormal;

  /// No description provided for @labTileOrdersToday.
  ///
  /// In en, this message translates to:
  /// **'Orders today'**
  String get labTileOrdersToday;

  /// No description provided for @labTileOpenOrders.
  ///
  /// In en, this message translates to:
  /// **'Open orders'**
  String get labTileOpenOrders;

  /// No description provided for @labTileSamplesToCollect.
  ///
  /// In en, this message translates to:
  /// **'Samples to collect'**
  String get labTileSamplesToCollect;

  /// No description provided for @labTileInProcessing.
  ///
  /// In en, this message translates to:
  /// **'In processing'**
  String get labTileInProcessing;

  /// No description provided for @labTileAwaitingVerification.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verification'**
  String get labTileAwaitingVerification;

  /// No description provided for @labTileReportsPublished.
  ///
  /// In en, this message translates to:
  /// **'Reports published'**
  String get labTileReportsPublished;

  /// No description provided for @labTileRecollections.
  ///
  /// In en, this message translates to:
  /// **'Recollections needed'**
  String get labTileRecollections;

  /// No description provided for @labTileSamplesRejected.
  ///
  /// In en, this message translates to:
  /// **'Samples rejected'**
  String get labTileSamplesRejected;

  /// No description provided for @labTileUrgentOpen.
  ///
  /// In en, this message translates to:
  /// **'Urgent or emergency open'**
  String get labTileUrgentOpen;

  /// No description provided for @labDashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live counts from laboratory orders and samples.'**
  String get labDashboardSubtitle;

  /// No description provided for @labTruncated.
  ///
  /// In en, this message translates to:
  /// **'Very many orders match; figures cover the most recent ones only.'**
  String get labTruncated;

  /// No description provided for @labDefinitions.
  ///
  /// In en, this message translates to:
  /// **'Definitions'**
  String get labDefinitions;

  /// No description provided for @labOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Laboratory orders'**
  String get labOrdersTitle;

  /// No description provided for @labOrdersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests from doctors and the laboratory desk.'**
  String get labOrdersSubtitle;

  /// No description provided for @labOrderSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Order number (exact)'**
  String get labOrderSearchHint;

  /// No description provided for @labPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get labPriority;

  /// No description provided for @labOrdersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No laboratory orders'**
  String get labOrdersEmptyTitle;

  /// No description provided for @labOrdersEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Orders appear here when a doctor or the desk requests tests.'**
  String get labOrdersEmptyMessage;

  /// No description provided for @labNewOrder.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get labNewOrder;

  /// No description provided for @labPriorityRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get labPriorityRoutine;

  /// No description provided for @labPriorityUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get labPriorityUrgent;

  /// No description provided for @labPriorityEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get labPriorityEmergency;

  /// No description provided for @labAddTestsFirst.
  ///
  /// In en, this message translates to:
  /// **'Add tests to the catalogue first.'**
  String get labAddTestsFirst;

  /// No description provided for @labNewOrderFor.
  ///
  /// In en, this message translates to:
  /// **'New order for {patient}'**
  String labNewOrderFor(String patient);

  /// No description provided for @labCreateOrder.
  ///
  /// In en, this message translates to:
  /// **'Create order'**
  String get labCreateOrder;

  /// No description provided for @labTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get labTest;

  /// No description provided for @labOrderCreated.
  ///
  /// In en, this message translates to:
  /// **'Order created'**
  String get labOrderCreated;

  /// No description provided for @labAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get labAccept;

  /// No description provided for @labRejectOrder.
  ///
  /// In en, this message translates to:
  /// **'Reject this order'**
  String get labRejectOrder;

  /// No description provided for @labAddSample.
  ///
  /// In en, this message translates to:
  /// **'Add sample'**
  String get labAddSample;

  /// No description provided for @labSampleAdded.
  ///
  /// In en, this message translates to:
  /// **'Sample added'**
  String get labSampleAdded;

  /// No description provided for @labVerifyResults.
  ///
  /// In en, this message translates to:
  /// **'Verify results'**
  String get labVerifyResults;

  /// No description provided for @labReturnForCorrection.
  ///
  /// In en, this message translates to:
  /// **'Return for correction'**
  String get labReturnForCorrection;

  /// No description provided for @labReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get labReturned;

  /// No description provided for @labPublishReport.
  ///
  /// In en, this message translates to:
  /// **'Publish report'**
  String get labPublishReport;

  /// No description provided for @labReportPublished.
  ///
  /// In en, this message translates to:
  /// **'Report published'**
  String get labReportPublished;

  /// No description provided for @labSubmitForVerification.
  ///
  /// In en, this message translates to:
  /// **'Submit for verification'**
  String get labSubmitForVerification;

  /// No description provided for @labSubmittedForVerification.
  ///
  /// In en, this message translates to:
  /// **'Submitted for verification'**
  String get labSubmittedForVerification;

  /// No description provided for @labUploadExternal.
  ///
  /// In en, this message translates to:
  /// **'Upload external report'**
  String get labUploadExternal;

  /// No description provided for @labCancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get labCancelOrder;

  /// No description provided for @labCancelThisOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order'**
  String get labCancelThisOrder;

  /// No description provided for @labOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get labOrderCancelled;

  /// No description provided for @labOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get labOrder;

  /// No description provided for @labRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get labRequestedBy;

  /// No description provided for @labDesk.
  ///
  /// In en, this message translates to:
  /// **'Laboratory desk'**
  String get labDesk;

  /// No description provided for @labCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get labCreated;

  /// No description provided for @labSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get labSource;

  /// No description provided for @labExternalLab.
  ///
  /// In en, this message translates to:
  /// **'External laboratory'**
  String get labExternalLab;

  /// No description provided for @labInHouseLab.
  ///
  /// In en, this message translates to:
  /// **'In-house laboratory'**
  String get labInHouseLab;

  /// No description provided for @labRejectedCancelled.
  ///
  /// In en, this message translates to:
  /// **'Rejected / cancelled'**
  String get labRejectedCancelled;

  /// No description provided for @labTests.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get labTests;

  /// No description provided for @labFastingRequired.
  ///
  /// In en, this message translates to:
  /// **'Fasting required'**
  String get labFastingRequired;

  /// No description provided for @labEnterResults.
  ///
  /// In en, this message translates to:
  /// **'Enter results'**
  String get labEnterResults;

  /// No description provided for @labSamples.
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get labSamples;

  /// No description provided for @labNoSamples.
  ///
  /// In en, this message translates to:
  /// **'No samples yet.'**
  String get labNoSamples;

  /// No description provided for @labReportUploaded.
  ///
  /// In en, this message translates to:
  /// **'Report uploaded. A colleague must review it before it is published.'**
  String get labReportUploaded;

  /// No description provided for @labResultsSavedDraft.
  ///
  /// In en, this message translates to:
  /// **'Results saved as a draft'**
  String get labResultsSavedDraft;

  /// No description provided for @labCollectSample.
  ///
  /// In en, this message translates to:
  /// **'Collect sample {number}'**
  String labCollectSample(String number);

  /// No description provided for @labRecordCollection.
  ///
  /// In en, this message translates to:
  /// **'Record collection'**
  String get labRecordCollection;

  /// No description provided for @labCollectNote.
  ///
  /// In en, this message translates to:
  /// **'Check the patient\'s identity first: ask them to confirm their name and enter the patient number printed on their card.'**
  String get labCollectNote;

  /// No description provided for @labConfirmMrn.
  ///
  /// In en, this message translates to:
  /// **'Patient number (confirm identity)'**
  String get labConfirmMrn;

  /// No description provided for @labSampleLabel.
  ///
  /// In en, this message translates to:
  /// **'Sample label / barcode'**
  String get labSampleLabel;

  /// No description provided for @labSampleCollectedMsg.
  ///
  /// In en, this message translates to:
  /// **'Sample collected'**
  String get labSampleCollectedMsg;

  /// No description provided for @labRejectSampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject sample {number}'**
  String labRejectSampleTitle(String number);

  /// No description provided for @labRejectSample.
  ///
  /// In en, this message translates to:
  /// **'Reject sample'**
  String get labRejectSample;

  /// No description provided for @labSampleRejectedMsg.
  ///
  /// In en, this message translates to:
  /// **'Sample rejected. Recollection is required.'**
  String get labSampleRejectedMsg;

  /// No description provided for @labSampleLabelValue.
  ///
  /// In en, this message translates to:
  /// **'Label {identifier}'**
  String labSampleLabelValue(String identifier);

  /// No description provided for @labSampleCollectedAt.
  ///
  /// In en, this message translates to:
  /// **'Collected {date}'**
  String labSampleCollectedAt(String date);

  /// No description provided for @labCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get labCollect;

  /// No description provided for @labRecollectionRequested.
  ///
  /// In en, this message translates to:
  /// **'Recollection requested'**
  String get labRecollectionRequested;

  /// No description provided for @labRequestRecollection.
  ///
  /// In en, this message translates to:
  /// **'Request recollection'**
  String get labRequestRecollection;

  /// No description provided for @labMustBeNumber.
  ///
  /// In en, this message translates to:
  /// **'{name} must be a number.'**
  String labMustBeNumber(String name);

  /// No description provided for @labEnterOneValue.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one value.'**
  String get labEnterOneValue;

  /// No description provided for @labResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Results: {test}'**
  String labResultsTitle(String test);

  /// No description provided for @labSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get labSaveDraft;

  /// No description provided for @labResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get labResults;

  /// No description provided for @labAmend.
  ///
  /// In en, this message translates to:
  /// **'Amend'**
  String get labAmend;

  /// No description provided for @labAmendedRevision.
  ///
  /// In en, this message translates to:
  /// **'Amended: revision {revision}. {reason}'**
  String labAmendedRevision(String revision, String reason);

  /// No description provided for @labNoRangeConfigured.
  ///
  /// In en, this message translates to:
  /// **'No reference range configured'**
  String get labNoRangeConfigured;

  /// No description provided for @labRangeUpTo.
  ///
  /// In en, this message translates to:
  /// **'up to {high}'**
  String labRangeUpTo(String high);

  /// No description provided for @labRangeFrom.
  ///
  /// In en, this message translates to:
  /// **'from {low}'**
  String labRangeFrom(String low);

  /// No description provided for @labReferenceRange.
  ///
  /// In en, this message translates to:
  /// **'Reference {range}'**
  String labReferenceRange(String range);

  /// No description provided for @labReferenceRangeWithSource.
  ///
  /// In en, this message translates to:
  /// **'Reference {range} ({source})'**
  String labReferenceRangeWithSource(String range, String source);

  /// No description provided for @labAmendWhy.
  ///
  /// In en, this message translates to:
  /// **'Why is this being amended?'**
  String get labAmendWhy;

  /// No description provided for @labAmendNote.
  ///
  /// In en, this message translates to:
  /// **'The previous values are kept. The amended results must be verified by someone else before the report is republished.'**
  String get labAmendNote;

  /// No description provided for @labAmendmentSaved.
  ///
  /// In en, this message translates to:
  /// **'Amendment saved. Verification is required.'**
  String get labAmendmentSaved;

  /// No description provided for @labReportVersion.
  ///
  /// In en, this message translates to:
  /// **'{number} · version {version}'**
  String labReportVersion(String number, String version);

  /// No description provided for @labNotReviewed.
  ///
  /// In en, this message translates to:
  /// **'Not yet reviewed by this clinic'**
  String get labNotReviewed;

  /// No description provided for @labPublishedAt.
  ///
  /// In en, this message translates to:
  /// **'Published {date}'**
  String labPublishedAt(String date);

  /// No description provided for @labReportDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Report downloaded'**
  String get labReportDownloaded;

  /// No description provided for @labTestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Laboratory tests'**
  String get labTestsTitle;

  /// No description provided for @labTestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The catalogue. Reference ranges are set by this clinic and always carry their source.'**
  String get labTestsSubtitle;

  /// No description provided for @labTestSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Test name'**
  String get labTestSearchHint;

  /// No description provided for @labNoTests.
  ///
  /// In en, this message translates to:
  /// **'No tests yet'**
  String get labNoTests;

  /// No description provided for @labNoTestsMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the tests your laboratory offers.'**
  String get labNoTestsMessage;

  /// No description provided for @labAddTest.
  ///
  /// In en, this message translates to:
  /// **'Add test'**
  String get labAddTest;

  /// No description provided for @labTurnaroundHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String labTurnaroundHours(String hours);

  /// No description provided for @labCategoryHematology.
  ///
  /// In en, this message translates to:
  /// **'Hematology'**
  String get labCategoryHematology;

  /// No description provided for @labCategoryBiochemistry.
  ///
  /// In en, this message translates to:
  /// **'Biochemistry'**
  String get labCategoryBiochemistry;

  /// No description provided for @labCategoryClinicalPathology.
  ///
  /// In en, this message translates to:
  /// **'Clinical pathology'**
  String get labCategoryClinicalPathology;

  /// No description provided for @labCategoryMicrobiology.
  ///
  /// In en, this message translates to:
  /// **'Microbiology'**
  String get labCategoryMicrobiology;

  /// No description provided for @labCategorySerology.
  ///
  /// In en, this message translates to:
  /// **'Serology'**
  String get labCategorySerology;

  /// No description provided for @labCategoryImmunology.
  ///
  /// In en, this message translates to:
  /// **'Immunology'**
  String get labCategoryImmunology;

  /// No description provided for @labCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get labCategoryOther;

  /// No description provided for @labSampleBlood.
  ///
  /// In en, this message translates to:
  /// **'Blood'**
  String get labSampleBlood;

  /// No description provided for @labSampleSerum.
  ///
  /// In en, this message translates to:
  /// **'Serum'**
  String get labSampleSerum;

  /// No description provided for @labSamplePlasma.
  ///
  /// In en, this message translates to:
  /// **'Plasma'**
  String get labSamplePlasma;

  /// No description provided for @labSampleUrine.
  ///
  /// In en, this message translates to:
  /// **'Urine'**
  String get labSampleUrine;

  /// No description provided for @labSampleStool.
  ///
  /// In en, this message translates to:
  /// **'Stool'**
  String get labSampleStool;

  /// No description provided for @labSampleSwab.
  ///
  /// In en, this message translates to:
  /// **'Swab'**
  String get labSampleSwab;

  /// No description provided for @labSampleSputum.
  ///
  /// In en, this message translates to:
  /// **'Sputum'**
  String get labSampleSputum;

  /// No description provided for @labSampleTissue.
  ///
  /// In en, this message translates to:
  /// **'Tissue'**
  String get labSampleTissue;

  /// No description provided for @labSampleCsf.
  ///
  /// In en, this message translates to:
  /// **'CSF'**
  String get labSampleCsf;

  /// No description provided for @labAddTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a laboratory test'**
  String get labAddTestTitle;

  /// No description provided for @labAddTestNote.
  ///
  /// In en, this message translates to:
  /// **'This form adds a test with one measured value. Use the reference range fields only with figures approved by your laboratory.'**
  String get labAddTestNote;

  /// No description provided for @labCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get labCode;

  /// No description provided for @labSampleType.
  ///
  /// In en, this message translates to:
  /// **'Sample type'**
  String get labSampleType;

  /// No description provided for @labTurnaround.
  ///
  /// In en, this message translates to:
  /// **'Turnaround (hours)'**
  String get labTurnaround;

  /// No description provided for @labPrice.
  ///
  /// In en, this message translates to:
  /// **'Price ({currency})'**
  String labPrice(String currency);

  /// No description provided for @labMeasuredValueName.
  ///
  /// In en, this message translates to:
  /// **'Measured value name'**
  String get labMeasuredValueName;

  /// No description provided for @labUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get labUnit;

  /// No description provided for @labReferenceLow.
  ///
  /// In en, this message translates to:
  /// **'Reference low'**
  String get labReferenceLow;

  /// No description provided for @labReferenceHigh.
  ///
  /// In en, this message translates to:
  /// **'Reference high'**
  String get labReferenceHigh;

  /// No description provided for @labReferenceSource.
  ///
  /// In en, this message translates to:
  /// **'Reference source'**
  String get labReferenceSource;

  /// No description provided for @labTurnaroundWhole.
  ///
  /// In en, this message translates to:
  /// **'Turnaround must be a whole number.'**
  String get labTurnaroundWhole;

  /// No description provided for @labTestAdded.
  ///
  /// In en, this message translates to:
  /// **'Test added'**
  String get labTestAdded;

  /// No description provided for @labExternalTitle.
  ///
  /// In en, this message translates to:
  /// **'External laboratories'**
  String get labExternalTitle;

  /// No description provided for @labExternalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Laboratories that run tests this clinic does not. Their reports are labelled as external.'**
  String get labExternalSubtitle;

  /// No description provided for @labAddLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Add laboratory'**
  String get labAddLaboratory;

  /// No description provided for @labAddExternalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an external laboratory'**
  String get labAddExternalTitle;

  /// No description provided for @labContactPerson.
  ///
  /// In en, this message translates to:
  /// **'Contact person'**
  String get labContactPerson;

  /// No description provided for @labLaboratoryAdded.
  ///
  /// In en, this message translates to:
  /// **'Laboratory added'**
  String get labLaboratoryAdded;

  /// No description provided for @labNoExternal.
  ///
  /// In en, this message translates to:
  /// **'No external laboratories yet.'**
  String get labNoExternal;

  /// No description provided for @addressSection.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressSection;

  /// No description provided for @addressLine1.
  ///
  /// In en, this message translates to:
  /// **'Address line 1'**
  String get addressLine1;

  /// No description provided for @addressLine2.
  ///
  /// In en, this message translates to:
  /// **'Address line 2'**
  String get addressLine2;

  /// No description provided for @addressCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get addressCity;

  /// No description provided for @addressState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get addressState;

  /// No description provided for @addressPostalCode.
  ///
  /// In en, this message translates to:
  /// **'PIN / postal code'**
  String get addressPostalCode;

  /// No description provided for @addressPinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get addressPinCode;

  /// No description provided for @branchesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Locations of your clinic. Limits come from your subscription.'**
  String get branchesSubtitle;

  /// No description provided for @branchesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name or code'**
  String get branchesSearchHint;

  /// No description provided for @branchesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No branches yet'**
  String get branchesEmptyTitle;

  /// No description provided for @branchesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Create your first branch to start assigning doctors and staff.'**
  String get branchesEmptyMessage;

  /// No description provided for @branchNew.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get branchNew;

  /// No description provided for @branchCodeLine.
  ///
  /// In en, this message translates to:
  /// **'Code {code} · {id}'**
  String branchCodeLine(String code, String id);

  /// No description provided for @branchDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate branch?'**
  String get branchDeactivateTitle;

  /// No description provided for @branchDeactivateMessage.
  ///
  /// In en, this message translates to:
  /// **'The branch stays on record with its history but can no longer be used. A clinic needs at least one active branch.'**
  String get branchDeactivateMessage;

  /// No description provided for @branchDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Branch deactivated.'**
  String get branchDeactivated;

  /// No description provided for @branchActivated.
  ///
  /// In en, this message translates to:
  /// **'Branch activated.'**
  String get branchActivated;

  /// No description provided for @branchTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get branchTimeZone;

  /// No description provided for @branchClinicDefault.
  ///
  /// In en, this message translates to:
  /// **'Clinic default'**
  String get branchClinicDefault;

  /// No description provided for @branchOperatingHours.
  ///
  /// In en, this message translates to:
  /// **'Operating hours'**
  String get branchOperatingHours;

  /// No description provided for @branchUsesClinicHours.
  ///
  /// In en, this message translates to:
  /// **'Uses the clinic hours.'**
  String get branchUsesClinicHours;

  /// No description provided for @branchDoctorsCount.
  ///
  /// In en, this message translates to:
  /// **'Doctors ({count})'**
  String branchDoctorsCount(int count);

  /// No description provided for @branchNoDoctors.
  ///
  /// In en, this message translates to:
  /// **'No doctors assigned.'**
  String get branchNoDoctors;

  /// No description provided for @branchStaffCount.
  ///
  /// In en, this message translates to:
  /// **'Staff ({count})'**
  String branchStaffCount(int count);

  /// No description provided for @branchNoStaff.
  ///
  /// In en, this message translates to:
  /// **'No staff assigned.'**
  String get branchNoStaff;

  /// No description provided for @branchEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get branchEditTitle;

  /// No description provided for @branchName.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get branchName;

  /// No description provided for @branchCode.
  ///
  /// In en, this message translates to:
  /// **'Branch code'**
  String get branchCode;

  /// No description provided for @branchCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use 2–12 letters, digits or hyphens.'**
  String get branchCodeInvalid;

  /// No description provided for @branchOwnHours.
  ///
  /// In en, this message translates to:
  /// **'This branch has its own hours'**
  String get branchOwnHours;

  /// No description provided for @branchOwnHoursHelp.
  ///
  /// In en, this message translates to:
  /// **'Otherwise it follows the clinic hours.'**
  String get branchOwnHoursHelp;

  /// No description provided for @branchCreate.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get branchCreate;

  /// No description provided for @branchTypeMain.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get branchTypeMain;

  /// No description provided for @branchTypeSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get branchTypeSatellite;

  /// No description provided for @branchTypeClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get branchTypeClinic;

  /// No description provided for @branchTypeDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get branchTypeDiagnostic;

  /// No description provided for @branchTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get branchTypeOther;

  /// No description provided for @clinicTypeGeneralMedicine.
  ///
  /// In en, this message translates to:
  /// **'General medicine'**
  String get clinicTypeGeneralMedicine;

  /// No description provided for @clinicTypePaediatrics.
  ///
  /// In en, this message translates to:
  /// **'Paediatrics'**
  String get clinicTypePaediatrics;

  /// No description provided for @clinicTypeDentistry.
  ///
  /// In en, this message translates to:
  /// **'Dentistry'**
  String get clinicTypeDentistry;

  /// No description provided for @clinicTypeDermatology.
  ///
  /// In en, this message translates to:
  /// **'Dermatology'**
  String get clinicTypeDermatology;

  /// No description provided for @clinicTypeGynaecology.
  ///
  /// In en, this message translates to:
  /// **'Gynaecology'**
  String get clinicTypeGynaecology;

  /// No description provided for @clinicTypePhysiotherapy.
  ///
  /// In en, this message translates to:
  /// **'Physiotherapy'**
  String get clinicTypePhysiotherapy;

  /// No description provided for @clinicTypeMultiSpecialty.
  ///
  /// In en, this message translates to:
  /// **'Multi specialty'**
  String get clinicTypeMultiSpecialty;

  /// No description provided for @clinicTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get clinicTypeOther;

  /// No description provided for @clinicProfileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit clinic profile'**
  String get clinicProfileEditTitle;

  /// No description provided for @clinicProfileEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Identity, ownership and verification status cannot be edited here.'**
  String get clinicProfileEditSubtitle;

  /// No description provided for @clinicProfileLogoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Logo updated.'**
  String get clinicProfileLogoUpdated;

  /// No description provided for @clinicProfileLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get clinicProfileLogo;

  /// No description provided for @clinicProfileUploadLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload logo'**
  String get clinicProfileUploadLogo;

  /// No description provided for @clinicProfileChangeLogo.
  ///
  /// In en, this message translates to:
  /// **'Change logo'**
  String get clinicProfileChangeLogo;

  /// No description provided for @clinicProfileLogoHelp.
  ///
  /// In en, this message translates to:
  /// **'PNG, JPEG or WebP, up to 512 KB.'**
  String get clinicProfileLogoHelp;

  /// No description provided for @clinicProfileClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get clinicProfileClinic;

  /// No description provided for @clinicProfileName.
  ///
  /// In en, this message translates to:
  /// **'Clinic name'**
  String get clinicProfileName;

  /// No description provided for @clinicProfileSpecialities.
  ///
  /// In en, this message translates to:
  /// **'Specialities (comma separated)'**
  String get clinicProfileSpecialities;

  /// No description provided for @clinicProfileWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get clinicProfileWebsite;

  /// No description provided for @clinicProfileContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get clinicProfileContact;

  /// No description provided for @clinicProfileAltEmail.
  ///
  /// In en, this message translates to:
  /// **'Alternate email'**
  String get clinicProfileAltEmail;

  /// No description provided for @clinicProfileAltPhone.
  ///
  /// In en, this message translates to:
  /// **'Alternate phone'**
  String get clinicProfileAltPhone;

  /// No description provided for @settingsTimeZoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the clinic time zone.'**
  String get settingsTimeZoneRequired;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSaved;

  /// No description provided for @settingsSubtitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Regional settings and operating hours. Branches can override the hours.'**
  String get settingsSubtitleEdit;

  /// No description provided for @settingsSubtitleView.
  ///
  /// In en, this message translates to:
  /// **'You can view these settings; only clinic owners and admins can change them.'**
  String get settingsSubtitleView;

  /// No description provided for @settingsChooseTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Choose your clinic time zone. It is never assumed.'**
  String get settingsChooseTimeZone;

  /// No description provided for @settingsRegional.
  ///
  /// In en, this message translates to:
  /// **'Regional'**
  String get settingsRegional;

  /// No description provided for @settingsCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsCurrency;

  /// No description provided for @settingsCurrencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Set by the clinic\'s country.'**
  String get settingsCurrencyHelp;

  /// No description provided for @settingsDefaultAppointment.
  ///
  /// In en, this message translates to:
  /// **'Default appointment (minutes)'**
  String get settingsDefaultAppointment;

  /// No description provided for @settingsDefaultConsultation.
  ///
  /// In en, this message translates to:
  /// **'Default consultation (minutes)'**
  String get settingsDefaultConsultation;

  /// No description provided for @settingsDoctorPolicy.
  ///
  /// In en, this message translates to:
  /// **'Doctor policy'**
  String get settingsDoctorPolicy;

  /// No description provided for @settingsRequireRegistration.
  ///
  /// In en, this message translates to:
  /// **'Require a medical registration number for every doctor'**
  String get settingsRequireRegistration;

  /// No description provided for @settingsWeeklyHours.
  ///
  /// In en, this message translates to:
  /// **'Weekly operating hours'**
  String get settingsWeeklyHours;

  /// No description provided for @settingsHolidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get settingsHolidays;

  /// No description provided for @settingsAddHoliday.
  ///
  /// In en, this message translates to:
  /// **'Add holiday'**
  String get settingsAddHoliday;

  /// No description provided for @settingsNoHolidays.
  ///
  /// In en, this message translates to:
  /// **'No holidays.'**
  String get settingsNoHolidays;

  /// No description provided for @settingsHolidayName.
  ///
  /// In en, this message translates to:
  /// **'Holiday name'**
  String get settingsHolidayName;

  /// No description provided for @settingsHolidayNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Republic Day'**
  String get settingsHolidayNameHint;

  /// No description provided for @settingsRemoveHoliday.
  ///
  /// In en, this message translates to:
  /// **'Remove holiday'**
  String get settingsRemoveHoliday;

  /// No description provided for @settingsSpecialDays.
  ///
  /// In en, this message translates to:
  /// **'Special working days'**
  String get settingsSpecialDays;

  /// No description provided for @settingsAddDay.
  ///
  /// In en, this message translates to:
  /// **'Add day'**
  String get settingsAddDay;

  /// No description provided for @settingsNoSpecialDays.
  ///
  /// In en, this message translates to:
  /// **'None. Special days are one-off openings, e.g. a Sunday camp (10:00–13:00 by default).'**
  String get settingsNoSpecialDays;

  /// No description provided for @settingsRemoveSpecialDay.
  ///
  /// In en, this message translates to:
  /// **'Remove special day'**
  String get settingsRemoveSpecialDay;

  /// No description provided for @settingsSave.
  ///
  /// In en, this message translates to:
  /// **'Save settings'**
  String get settingsSave;

  /// No description provided for @languageNameEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// No description provided for @languageNameHi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get languageNameHi;

  /// No description provided for @languageNameMr.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get languageNameMr;

  /// No description provided for @languageNameTa.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get languageNameTa;

  /// No description provided for @languageNameTe.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get languageNameTe;

  /// No description provided for @languageNameBn.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get languageNameBn;

  /// No description provided for @languageNameGu.
  ///
  /// In en, this message translates to:
  /// **'Gujarati'**
  String get languageNameGu;

  /// No description provided for @languageNameKn.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get languageNameKn;

  /// No description provided for @languageNameMl.
  ///
  /// In en, this message translates to:
  /// **'Malayalam'**
  String get languageNameMl;

  /// No description provided for @languageNamePa.
  ///
  /// In en, this message translates to:
  /// **'Punjabi'**
  String get languageNamePa;

  /// No description provided for @patientTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get patientTabOverview;

  /// No description provided for @patientTabHistory.
  ///
  /// In en, this message translates to:
  /// **'Medical history'**
  String get patientTabHistory;

  /// No description provided for @patientTabAllergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get patientTabAllergies;

  /// No description provided for @patientTabMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get patientTabMedications;

  /// No description provided for @patientTabAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get patientTabAlerts;

  /// No description provided for @patientTabConsent.
  ///
  /// In en, this message translates to:
  /// **'Consent'**
  String get patientTabConsent;

  /// No description provided for @patientTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get patientTabDocuments;

  /// No description provided for @patientTabIdentity.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get patientTabIdentity;

  /// No description provided for @patientTabAudit.
  ///
  /// In en, this message translates to:
  /// **'Audit'**
  String get patientTabAudit;

  /// No description provided for @patientHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{mrn} · {birth} · {sex}'**
  String patientHeaderSubtitle(String mrn, String birth, String sex);

  /// No description provided for @patientBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get patientBilling;

  /// No description provided for @patientArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get patientArchive;

  /// No description provided for @patientActivated.
  ///
  /// In en, this message translates to:
  /// **'Patient activated.'**
  String get patientActivated;

  /// No description provided for @patientDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Patient deactivated.'**
  String get patientDeactivated;

  /// No description provided for @patientDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate patient?'**
  String get patientDeactivateTitle;

  /// No description provided for @patientDeactivateMessage.
  ///
  /// In en, this message translates to:
  /// **'The record and its history are kept.'**
  String get patientDeactivateMessage;

  /// No description provided for @patientArchived.
  ///
  /// In en, this message translates to:
  /// **'Patient archived.'**
  String get patientArchived;

  /// No description provided for @patientArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive patient?'**
  String get patientArchiveTitle;

  /// No description provided for @patientArchiveMessage.
  ///
  /// In en, this message translates to:
  /// **'Archived records stay on file but cannot be changed or reactivated.'**
  String get patientArchiveMessage;

  /// No description provided for @patientAlertLine.
  ///
  /// In en, this message translates to:
  /// **'{title}: {message}'**
  String patientAlertLine(String title, String message);

  /// No description provided for @patientNoAllergyInfo.
  ///
  /// In en, this message translates to:
  /// **'No allergy information recorded. This does not mean the patient has no known allergies.'**
  String get patientNoAllergyInfo;

  /// No description provided for @patientAllergyBanner.
  ///
  /// In en, this message translates to:
  /// **'Allergies: {list}'**
  String patientAllergyBanner(String list);

  /// No description provided for @patientAllergySevere.
  ///
  /// In en, this message translates to:
  /// **'{allergen} (severe)'**
  String patientAllergySevere(String allergen);

  /// No description provided for @patientAllergyUnverified.
  ///
  /// In en, this message translates to:
  /// **'{allergen} (unverified)'**
  String patientAllergyUnverified(String allergen);

  /// No description provided for @patientAllergySevereUnverified.
  ///
  /// In en, this message translates to:
  /// **'{allergen} (severe) (unverified)'**
  String patientAllergySevereUnverified(String allergen);

  /// No description provided for @patientPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get patientPersonalInformation;

  /// No description provided for @patientUnknownBranch.
  ///
  /// In en, this message translates to:
  /// **'Unknown branch'**
  String get patientUnknownBranch;

  /// No description provided for @patientClinicId.
  ///
  /// In en, this message translates to:
  /// **'Clinic ID'**
  String get patientClinicId;

  /// No description provided for @patientMobileApp.
  ///
  /// In en, this message translates to:
  /// **'Mobile app'**
  String get patientMobileApp;

  /// No description provided for @patientNotLinked.
  ///
  /// In en, this message translates to:
  /// **'Not linked'**
  String get patientNotLinked;

  /// No description provided for @patientLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get patientLastUpdated;

  /// No description provided for @patientContactAndAddress.
  ///
  /// In en, this message translates to:
  /// **'Contact and address'**
  String get patientContactAndAddress;

  /// No description provided for @patientLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get patientLanguage;

  /// No description provided for @patientPreferredContactShort.
  ///
  /// In en, this message translates to:
  /// **'Preferred contact'**
  String get patientPreferredContactShort;

  /// No description provided for @patientGuardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get patientGuardian;

  /// No description provided for @patientVerification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get patientVerification;

  /// No description provided for @patientVerifiedByStaff.
  ///
  /// In en, this message translates to:
  /// **'Verified by staff ({method})'**
  String patientVerifiedByStaff(String method);

  /// No description provided for @patientNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get patientNotVerified;

  /// No description provided for @patientEmergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get patientEmergencyContacts;

  /// No description provided for @patientNoEmergencyContact.
  ///
  /// In en, this message translates to:
  /// **'No emergency contact recorded.'**
  String get patientNoEmergencyContact;

  /// No description provided for @patientEmergencyContactName.
  ///
  /// In en, this message translates to:
  /// **'{name} ({relationship})'**
  String patientEmergencyContactName(String name, String relationship);

  /// No description provided for @patientEmergencyContactPreferred.
  ///
  /// In en, this message translates to:
  /// **'{name} ({relationship}) · preferred'**
  String patientEmergencyContactPreferred(String name, String relationship);

  /// No description provided for @patientAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get patientAddContact;

  /// No description provided for @patientReplaceMainContact.
  ///
  /// In en, this message translates to:
  /// **'Replace main contact'**
  String get patientReplaceMainContact;

  /// No description provided for @patientEmergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact'**
  String get patientEmergencyContact;

  /// No description provided for @patientEmergencyContactSaved.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact saved.'**
  String get patientEmergencyContactSaved;

  /// No description provided for @patientSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String patientSourceLabel(String source);

  /// No description provided for @patientVerifiedByClinician.
  ///
  /// In en, this message translates to:
  /// **'Verified by clinician'**
  String get patientVerifiedByClinician;

  /// No description provided for @patientRecordWhereFrom.
  ///
  /// In en, this message translates to:
  /// **'Where does this come from?'**
  String get patientRecordWhereFrom;

  /// No description provided for @patientRecordUpdateNote.
  ///
  /// In en, this message translates to:
  /// **'Changing this clears its clinician verification. The previous version is kept.'**
  String get patientRecordUpdateNote;

  /// No description provided for @patientUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated.'**
  String get patientUpdated;

  /// No description provided for @patientRecordLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this information'**
  String get patientRecordLoadError;

  /// No description provided for @patientNothingRecorded.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded yet'**
  String get patientNothingRecorded;

  /// No description provided for @patientMarkVerified.
  ///
  /// In en, this message translates to:
  /// **'Mark as verified'**
  String get patientMarkVerified;

  /// No description provided for @patientMarkedVerified.
  ///
  /// In en, this message translates to:
  /// **'Marked as verified.'**
  String get patientMarkedVerified;

  /// No description provided for @actionLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get actionLoadMore;

  /// No description provided for @patientHistoryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add history entry'**
  String get patientHistoryAdd;

  /// No description provided for @patientHistoryUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update history entry'**
  String get patientHistoryUpdate;

  /// No description provided for @patientHistoryAdded.
  ///
  /// In en, this message translates to:
  /// **'History entry added.'**
  String get patientHistoryAdded;

  /// No description provided for @patientHistoryNone.
  ///
  /// In en, this message translates to:
  /// **'No history entry has been recorded. This does not confirm that there is none.'**
  String get patientHistoryNone;

  /// No description provided for @patientHistoryIntro.
  ///
  /// In en, this message translates to:
  /// **'Conditions, surgeries, hospital stays, family and immunization history.'**
  String get patientHistoryIntro;

  /// No description provided for @patientHistoryRelative.
  ///
  /// In en, this message translates to:
  /// **'{category} · {relative}'**
  String patientHistoryRelative(String category, String relative);

  /// No description provided for @patientHistorySince.
  ///
  /// In en, this message translates to:
  /// **'{text} · since {date}'**
  String patientHistorySince(String text, String date);

  /// No description provided for @patientFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get patientFieldCategory;

  /// No description provided for @patientFieldConditionProcedure.
  ///
  /// In en, this message translates to:
  /// **'Condition / procedure / vaccine'**
  String get patientFieldConditionProcedure;

  /// No description provided for @patientFieldRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative (family history)'**
  String get patientFieldRelative;

  /// No description provided for @patientFieldOnsetDate.
  ///
  /// In en, this message translates to:
  /// **'Onset date'**
  String get patientFieldOnsetDate;

  /// No description provided for @patientFieldResolvedDate.
  ///
  /// In en, this message translates to:
  /// **'Resolved date'**
  String get patientFieldResolvedDate;

  /// No description provided for @patientFieldEventDate.
  ///
  /// In en, this message translates to:
  /// **'Procedure / vaccination date'**
  String get patientFieldEventDate;

  /// No description provided for @patientFieldProvider.
  ///
  /// In en, this message translates to:
  /// **'Hospital / surgeon / provider'**
  String get patientFieldProvider;

  /// No description provided for @patientAllergyAdd.
  ///
  /// In en, this message translates to:
  /// **'Add allergy'**
  String get patientAllergyAdd;

  /// No description provided for @patientAllergyUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update allergy'**
  String get patientAllergyUpdate;

  /// No description provided for @patientAllergyAdded.
  ///
  /// In en, this message translates to:
  /// **'Allergy added.'**
  String get patientAllergyAdded;

  /// No description provided for @patientAllergyNone.
  ///
  /// In en, this message translates to:
  /// **'No allergy has been recorded. This does not confirm that there is none.'**
  String get patientAllergyNone;

  /// No description provided for @patientAllergyNote.
  ///
  /// In en, this message translates to:
  /// **'New allergies stay \"unverified\" until a doctor verifies them.'**
  String get patientAllergyNote;

  /// No description provided for @patientAllergyIntro.
  ///
  /// In en, this message translates to:
  /// **'Absence of a record does not mean no known allergies.'**
  String get patientAllergyIntro;

  /// No description provided for @patientAllergySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{category} · severity {severity}'**
  String patientAllergySubtitle(String category, String severity);

  /// No description provided for @patientFieldAllergen.
  ///
  /// In en, this message translates to:
  /// **'Allergen'**
  String get patientFieldAllergen;

  /// No description provided for @patientFieldReaction.
  ///
  /// In en, this message translates to:
  /// **'Reaction'**
  String get patientFieldReaction;

  /// No description provided for @patientFieldSeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get patientFieldSeverity;

  /// No description provided for @patientMedicationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add medication'**
  String get patientMedicationAdd;

  /// No description provided for @patientMedicationUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update medication'**
  String get patientMedicationUpdate;

  /// No description provided for @patientMedicationAdded.
  ///
  /// In en, this message translates to:
  /// **'Medication added.'**
  String get patientMedicationAdded;

  /// No description provided for @patientMedicationNone.
  ///
  /// In en, this message translates to:
  /// **'No medication has been recorded. This does not confirm that there is none.'**
  String get patientMedicationNone;

  /// No description provided for @patientMedicationNote.
  ///
  /// In en, this message translates to:
  /// **'This is a history of medicines, not a prescription. Prescribing comes later.'**
  String get patientMedicationNote;

  /// No description provided for @patientMedicationIntro.
  ///
  /// In en, this message translates to:
  /// **'Medicines the patient has taken or is taking, as reported or recorded.'**
  String get patientMedicationIntro;

  /// No description provided for @patientFieldMedicine.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get patientFieldMedicine;

  /// No description provided for @patientFieldGenericName.
  ///
  /// In en, this message translates to:
  /// **'Generic name'**
  String get patientFieldGenericName;

  /// No description provided for @patientFieldStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get patientFieldStrength;

  /// No description provided for @patientFieldDosage.
  ///
  /// In en, this message translates to:
  /// **'Dosage'**
  String get patientFieldDosage;

  /// No description provided for @patientFieldRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get patientFieldRoute;

  /// No description provided for @patientFieldFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get patientFieldFrequency;

  /// No description provided for @patientFieldStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get patientFieldStartDate;

  /// No description provided for @patientFieldEndDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get patientFieldEndDate;

  /// No description provided for @patientFieldPrescriber.
  ///
  /// In en, this message translates to:
  /// **'Prescribed by'**
  String get patientFieldPrescriber;

  /// No description provided for @patientAlertAdd.
  ///
  /// In en, this message translates to:
  /// **'Add alert'**
  String get patientAlertAdd;

  /// No description provided for @patientAlertUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update alert'**
  String get patientAlertUpdate;

  /// No description provided for @patientAlertAdded.
  ///
  /// In en, this message translates to:
  /// **'Alert added.'**
  String get patientAlertAdded;

  /// No description provided for @patientAlertNone.
  ///
  /// In en, this message translates to:
  /// **'No alert has been recorded. This does not confirm that there is none.'**
  String get patientAlertNone;

  /// No description provided for @patientAlertNote.
  ///
  /// In en, this message translates to:
  /// **'Medical and allergy alerts can only be created by clinical staff.'**
  String get patientAlertNote;

  /// No description provided for @patientAlertIntro.
  ///
  /// In en, this message translates to:
  /// **'Important information shown at the top of the patient record.'**
  String get patientAlertIntro;

  /// No description provided for @patientFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get patientFieldTitle;

  /// No description provided for @patientFieldMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get patientFieldMessage;

  /// No description provided for @patientFieldPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get patientFieldPriority;

  /// No description provided for @patientThreeParts.
  ///
  /// In en, this message translates to:
  /// **'{a} · {b} · {c}'**
  String patientThreeParts(String a, String b, String c);

  /// No description provided for @patientConsentIntro.
  ///
  /// In en, this message translates to:
  /// **'Each consent is specific, recorded with who gave it, and can be withdrawn at any time.'**
  String get patientConsentIntro;

  /// No description provided for @patientRecordConsent.
  ///
  /// In en, this message translates to:
  /// **'Record consent'**
  String get patientRecordConsent;

  /// No description provided for @patientConsentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Consent recorded.'**
  String get patientConsentRecorded;

  /// No description provided for @patientConsentLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load consents'**
  String get patientConsentLoadError;

  /// No description provided for @patientNoConsent.
  ///
  /// In en, this message translates to:
  /// **'No consent recorded'**
  String get patientNoConsent;

  /// No description provided for @patientNoConsentMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing is assumed from silence.'**
  String get patientNoConsentMessage;

  /// No description provided for @patientConsentDecided.
  ///
  /// In en, this message translates to:
  /// **'Decided {when} · by {by} · {method} · text v{version}'**
  String patientConsentDecided(
    String when,
    String by,
    String method,
    String version,
  );

  /// No description provided for @patientConsentRevokedAt.
  ///
  /// In en, this message translates to:
  /// **'Revoked {when}: {reason}'**
  String patientConsentRevokedAt(String when, String reason);

  /// No description provided for @patientRevokeConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke consent?'**
  String get patientRevokeConsentTitle;

  /// No description provided for @patientRevokeConsentMessage.
  ///
  /// In en, this message translates to:
  /// **'New processing that depends on this consent stops. The original record is kept as evidence.'**
  String get patientRevokeConsentMessage;

  /// No description provided for @patientRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get patientRevoke;

  /// No description provided for @patientConsentRevoked.
  ///
  /// In en, this message translates to:
  /// **'Consent revoked.'**
  String get patientConsentRevoked;

  /// No description provided for @patientPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get patientPurpose;

  /// No description provided for @patientDescribePurpose.
  ///
  /// In en, this message translates to:
  /// **'Describe the purpose'**
  String get patientDescribePurpose;

  /// No description provided for @patientTheDecision.
  ///
  /// In en, this message translates to:
  /// **'The decision'**
  String get patientTheDecision;

  /// No description provided for @patientDecisionAgreed.
  ///
  /// In en, this message translates to:
  /// **'Agreed'**
  String get patientDecisionAgreed;

  /// No description provided for @patientDecisionDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get patientDecisionDeclined;

  /// No description provided for @patientMinorGuardianDecision.
  ///
  /// In en, this message translates to:
  /// **'This patient is a minor: the decision is recorded as given by the verified guardian.'**
  String get patientMinorGuardianDecision;

  /// No description provided for @patientRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get patientRecord;

  /// No description provided for @patientConsentDataProcessing.
  ///
  /// In en, this message translates to:
  /// **'Data processing'**
  String get patientConsentDataProcessing;

  /// No description provided for @patientConsentCommSms.
  ///
  /// In en, this message translates to:
  /// **'Communication sms'**
  String get patientConsentCommSms;

  /// No description provided for @patientConsentCommEmail.
  ///
  /// In en, this message translates to:
  /// **'Communication email'**
  String get patientConsentCommEmail;

  /// No description provided for @patientConsentCommWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Communication whatsapp'**
  String get patientConsentCommWhatsapp;

  /// No description provided for @patientConsentFamilyAccess.
  ///
  /// In en, this message translates to:
  /// **'Family access'**
  String get patientConsentFamilyAccess;

  /// No description provided for @patientConsentRecordSharing.
  ///
  /// In en, this message translates to:
  /// **'Record sharing'**
  String get patientConsentRecordSharing;

  /// No description provided for @patientConsentDocumentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Document processing'**
  String get patientConsentDocumentProcessing;

  /// No description provided for @patientConsentAccountLinking.
  ///
  /// In en, this message translates to:
  /// **'Account linking'**
  String get patientConsentAccountLinking;

  /// No description provided for @patientGrantorPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patientGrantorPatient;

  /// No description provided for @patientGrantorGuardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get patientGrantorGuardian;

  /// No description provided for @patientUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload {file}'**
  String patientUploadTitle(String file);

  /// No description provided for @patientUploadNote.
  ///
  /// In en, this message translates to:
  /// **'Needs the patient\'s document consent. Files are stored privately for this clinic only.'**
  String get patientUploadNote;

  /// No description provided for @patientDocumentName.
  ///
  /// In en, this message translates to:
  /// **'Document name'**
  String get patientDocumentName;

  /// No description provided for @patientFieldSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get patientFieldSource;

  /// No description provided for @patientFieldAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get patientFieldAccess;

  /// No description provided for @patientDocumentUploaded.
  ///
  /// In en, this message translates to:
  /// **'Document uploaded.'**
  String get patientDocumentUploaded;

  /// No description provided for @patientDocumentsIntro.
  ///
  /// In en, this message translates to:
  /// **'Reports and records for this clinic. Access is checked and logged every time.'**
  String get patientDocumentsIntro;

  /// No description provided for @patientUploadDocument.
  ///
  /// In en, this message translates to:
  /// **'Upload document'**
  String get patientUploadDocument;

  /// No description provided for @patientDocumentsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load documents'**
  String get patientDocumentsLoadError;

  /// No description provided for @patientNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents'**
  String get patientNoDocuments;

  /// No description provided for @patientNoDocumentsMessage.
  ///
  /// In en, this message translates to:
  /// **'Upload an external report or scanned record.'**
  String get patientNoDocumentsMessage;

  /// No description provided for @patientFileSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get patientFileSize;

  /// No description provided for @patientFileSizeKb.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String patientFileSizeKb(String size);

  /// No description provided for @patientUploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get patientUploaded;

  /// No description provided for @patientRemoveDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove document?'**
  String get patientRemoveDocumentTitle;

  /// No description provided for @patientRemoveDocumentMessage.
  ///
  /// In en, this message translates to:
  /// **'It is hidden from the list. The stored file is retained under the clinic\'s retention policy.'**
  String get patientRemoveDocumentMessage;

  /// No description provided for @patientDocumentRemoved.
  ///
  /// In en, this message translates to:
  /// **'Document removed.'**
  String get patientDocumentRemoved;

  /// No description provided for @patientRestricted.
  ///
  /// In en, this message translates to:
  /// **'Restricted'**
  String get patientRestricted;

  /// No description provided for @patientAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Patient account link'**
  String get patientAccountLink;

  /// No description provided for @patientLinkedToAccount.
  ///
  /// In en, this message translates to:
  /// **'Linked to a patient account'**
  String get patientLinkedToAccount;

  /// No description provided for @patientLinkingInfo.
  ///
  /// In en, this message translates to:
  /// **'Linking lets the patient see their own information at this clinic in the app. It never shares this record with another clinic, and a matching phone number or e-mail never links anything.'**
  String get patientLinkingInfo;

  /// No description provided for @patientIssueLinkCode.
  ///
  /// In en, this message translates to:
  /// **'Issue link code'**
  String get patientIssueLinkCode;

  /// No description provided for @patientIssueCode.
  ///
  /// In en, this message translates to:
  /// **'Issue code'**
  String get patientIssueCode;

  /// No description provided for @patientIssueCodeNote.
  ///
  /// In en, this message translates to:
  /// **'Check the patient\'s identity in person first. The patient enters the code in their app with a verified e-mail. It works once and expires in 24 hours.'**
  String get patientIssueCodeNote;

  /// No description provided for @patientHowIdentified.
  ///
  /// In en, this message translates to:
  /// **'How did you identify them?'**
  String get patientHowIdentified;

  /// No description provided for @patientConfirmIdentity.
  ///
  /// In en, this message translates to:
  /// **'Confirm identity check'**
  String get patientConfirmIdentity;

  /// No description provided for @patientConfirmIdentityMessage.
  ///
  /// In en, this message translates to:
  /// **'I have identified this patient in person and they asked to link their account.'**
  String get patientConfirmIdentityMessage;

  /// No description provided for @patientConfirmAndIssue.
  ///
  /// In en, this message translates to:
  /// **'Confirm and issue'**
  String get patientConfirmAndIssue;

  /// No description provided for @patientUnlinkAccount.
  ///
  /// In en, this message translates to:
  /// **'Unlink account'**
  String get patientUnlinkAccount;

  /// No description provided for @patientUnlinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink patient account?'**
  String get patientUnlinkTitle;

  /// No description provided for @patientUnlinkMessage.
  ///
  /// In en, this message translates to:
  /// **'The clinic keeps this record. The patient can be linked again later.'**
  String get patientUnlinkMessage;

  /// No description provided for @patientUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get patientUnlink;

  /// No description provided for @patientAccountUnlinked.
  ///
  /// In en, this message translates to:
  /// **'Account unlinked.'**
  String get patientAccountUnlinked;

  /// No description provided for @patientFamilyDependents.
  ///
  /// In en, this message translates to:
  /// **'Family and dependents'**
  String get patientFamilyDependents;

  /// No description provided for @patientFamilyInfo.
  ///
  /// In en, this message translates to:
  /// **'Family relationships belong to the patient\'s own account and are managed by the patient in the app. Clinics see no relationship details, and a relationship never gives access to this record.'**
  String get patientFamilyInfo;

  /// No description provided for @patientLinkCode.
  ///
  /// In en, this message translates to:
  /// **'Link code'**
  String get patientLinkCode;

  /// No description provided for @patientLinkCodeWarning.
  ///
  /// In en, this message translates to:
  /// **'Shown only once. Give it to the patient in person; do not send it by message.'**
  String get patientLinkCodeWarning;

  /// No description provided for @patientExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {when}'**
  String patientExpires(String when);

  /// No description provided for @actionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// No description provided for @patientAuditIntro.
  ///
  /// In en, this message translates to:
  /// **'Who did what, and when. Entries hold references only, never clinical content.'**
  String get patientAuditIntro;

  /// No description provided for @patientAuditLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the audit history'**
  String get patientAuditLoadError;

  /// No description provided for @patientNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries'**
  String get patientNoEntries;

  /// No description provided for @patientNothingRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded yet.'**
  String get patientNothingRecordedYet;

  /// No description provided for @patientTwoParts.
  ///
  /// In en, this message translates to:
  /// **'{a} · {b}'**
  String patientTwoParts(String a, String b);

  /// No description provided for @patientOptCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get patientOptCondition;

  /// No description provided for @patientOptChronicCondition.
  ///
  /// In en, this message translates to:
  /// **'Chronic condition'**
  String get patientOptChronicCondition;

  /// No description provided for @patientOptPreviousIllness.
  ///
  /// In en, this message translates to:
  /// **'Previous illness'**
  String get patientOptPreviousIllness;

  /// No description provided for @patientOptSurgery.
  ///
  /// In en, this message translates to:
  /// **'Surgery'**
  String get patientOptSurgery;

  /// No description provided for @patientOptHospitalization.
  ///
  /// In en, this message translates to:
  /// **'Hospitalization'**
  String get patientOptHospitalization;

  /// No description provided for @patientOptFamilyHistory.
  ///
  /// In en, this message translates to:
  /// **'Family history'**
  String get patientOptFamilyHistory;

  /// No description provided for @patientOptImmunization.
  ///
  /// In en, this message translates to:
  /// **'Immunization'**
  String get patientOptImmunization;

  /// No description provided for @patientOptLifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get patientOptLifestyle;

  /// No description provided for @patientOptEnteredInError.
  ///
  /// In en, this message translates to:
  /// **'Entered in error'**
  String get patientOptEnteredInError;

  /// No description provided for @patientOptDrug.
  ///
  /// In en, this message translates to:
  /// **'Drug'**
  String get patientOptDrug;

  /// No description provided for @patientOptFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get patientOptFood;

  /// No description provided for @patientOptEnvironmental.
  ///
  /// In en, this message translates to:
  /// **'Environmental'**
  String get patientOptEnvironmental;

  /// No description provided for @patientOptInsect.
  ///
  /// In en, this message translates to:
  /// **'Insect'**
  String get patientOptInsect;

  /// No description provided for @patientOptLatex.
  ///
  /// In en, this message translates to:
  /// **'Latex'**
  String get patientOptLatex;

  /// No description provided for @patientOptOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get patientOptOther;

  /// No description provided for @patientOptMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get patientOptMild;

  /// No description provided for @patientOptModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get patientOptModerate;

  /// No description provided for @patientOptSevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get patientOptSevere;

  /// No description provided for @patientOptUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get patientOptUnknown;

  /// No description provided for @patientOptCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get patientOptCurrent;

  /// No description provided for @patientOptDiscontinued.
  ///
  /// In en, this message translates to:
  /// **'Discontinued'**
  String get patientOptDiscontinued;

  /// No description provided for @patientOptMedical.
  ///
  /// In en, this message translates to:
  /// **'Medical'**
  String get patientOptMedical;

  /// No description provided for @patientOptAllergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get patientOptAllergy;

  /// No description provided for @patientOptSpecialAssistance.
  ///
  /// In en, this message translates to:
  /// **'Special assistance'**
  String get patientOptSpecialAssistance;

  /// No description provided for @patientOptCommunication.
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get patientOptCommunication;

  /// No description provided for @patientOptAdministrative.
  ///
  /// In en, this message translates to:
  /// **'Administrative'**
  String get patientOptAdministrative;

  /// No description provided for @patientOptInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get patientOptInfo;

  /// No description provided for @patientOptWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get patientOptWarning;

  /// No description provided for @patientOptCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get patientOptCritical;

  /// No description provided for @patientOptPatientReported.
  ///
  /// In en, this message translates to:
  /// **'Patient reported'**
  String get patientOptPatientReported;

  /// No description provided for @patientOptCaregiverReported.
  ///
  /// In en, this message translates to:
  /// **'Caregiver reported'**
  String get patientOptCaregiverReported;

  /// No description provided for @patientOptClinicRecorded.
  ///
  /// In en, this message translates to:
  /// **'Clinic recorded'**
  String get patientOptClinicRecorded;

  /// No description provided for @patientOptImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get patientOptImported;

  /// No description provided for @patientOptPreviousReport.
  ///
  /// In en, this message translates to:
  /// **'Previous report'**
  String get patientOptPreviousReport;

  /// No description provided for @patientOptLabReport.
  ///
  /// In en, this message translates to:
  /// **'Lab report'**
  String get patientOptLabReport;

  /// No description provided for @patientOptScannedRecord.
  ///
  /// In en, this message translates to:
  /// **'Scanned record'**
  String get patientOptScannedRecord;

  /// No description provided for @patientOptReferral.
  ///
  /// In en, this message translates to:
  /// **'Referral'**
  String get patientOptReferral;

  /// No description provided for @patientOptPatientPrescription.
  ///
  /// In en, this message translates to:
  /// **'Patient prescription'**
  String get patientOptPatientPrescription;

  /// No description provided for @patientOptPatientProvided.
  ///
  /// In en, this message translates to:
  /// **'Patient provided'**
  String get patientOptPatientProvided;

  /// No description provided for @patientOptExternalClinic.
  ///
  /// In en, this message translates to:
  /// **'External clinic'**
  String get patientOptExternalClinic;

  /// No description provided for @patientOptClinicScanned.
  ///
  /// In en, this message translates to:
  /// **'Clinic scanned'**
  String get patientOptClinicScanned;

  /// No description provided for @patientOptNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get patientOptNormal;

  /// No description provided for @complianceRegistersCount.
  ///
  /// In en, this message translates to:
  /// **'Registers: {count}'**
  String complianceRegistersCount(String count);

  /// No description provided for @complianceAwaitingLegalCount.
  ///
  /// In en, this message translates to:
  /// **'Awaiting legal validation: {count}'**
  String complianceAwaitingLegalCount(String count);

  /// No description provided for @complianceEvidenceAwaitingCount.
  ///
  /// In en, this message translates to:
  /// **'Evidence awaiting review: {count}'**
  String complianceEvidenceAwaitingCount(String count);

  /// No description provided for @complianceConfirmedApplicabilitiesCount.
  ///
  /// In en, this message translates to:
  /// **'Confirmed applicabilities: {count}'**
  String complianceConfirmedApplicabilitiesCount(String count);

  /// No description provided for @complianceClinicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic {clinic} · country {country}'**
  String complianceClinicSubtitle(String clinic, String country);

  /// No description provided for @complianceCountryNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'not assigned'**
  String get complianceCountryNotAssigned;

  /// No description provided for @complianceJurisdictionChip.
  ///
  /// In en, this message translates to:
  /// **'{country} · {jurisdiction}'**
  String complianceJurisdictionChip(String country, String jurisdiction);

  /// No description provided for @complianceQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'{requirement} · {register}'**
  String complianceQueueTitle(String requirement, String register);

  /// No description provided for @subscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsTitle;

  /// No description provided for @subscriptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each clinic\'s plan, term and status. Admin-managed; no online payments are connected yet.'**
  String get subscriptionsSubtitle;

  /// No description provided for @subscriptionsNounMany.
  ///
  /// In en, this message translates to:
  /// **'subscriptions'**
  String get subscriptionsNounMany;

  /// No description provided for @subscriptionsNounOne.
  ///
  /// In en, this message translates to:
  /// **'subscription'**
  String get subscriptionsNounOne;

  /// No description provided for @subscriptionsOnTrial.
  ///
  /// In en, this message translates to:
  /// **'On trial'**
  String get subscriptionsOnTrial;

  /// No description provided for @fieldDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get fieldDateRange;

  /// No description provided for @subscriptionsAllPlans.
  ///
  /// In en, this message translates to:
  /// **'All plans'**
  String get subscriptionsAllPlans;

  /// No description provided for @subscriptionsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions yet'**
  String get subscriptionsEmptyTitle;

  /// No description provided for @subscriptionsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Assign a plan to an approved clinic to create a subscription.'**
  String get subscriptionsEmptyMessage;

  /// No description provided for @subscriptionRowSemantic.
  ///
  /// In en, this message translates to:
  /// **'Subscription of {clinic}, {status}'**
  String subscriptionRowSemantic(String clinic, String status);

  /// No description provided for @fieldStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get fieldStarted;

  /// No description provided for @subscriptionLapsed.
  ///
  /// In en, this message translates to:
  /// **'Lapsed {when}'**
  String subscriptionLapsed(String when);

  /// No description provided for @subscriptionRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded: {status}'**
  String subscriptionRecorded(String status);

  /// No description provided for @subscriptionAuditNote.
  ///
  /// In en, this message translates to:
  /// **'This is recorded in the audit log.'**
  String get subscriptionAuditNote;

  /// No description provided for @subscriptionExtendTrial.
  ///
  /// In en, this message translates to:
  /// **'Extend trial'**
  String get subscriptionExtendTrial;

  /// No description provided for @subscriptionExtendTrialBy.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Extend trial by 1 day} other{Extend trial by {days} days}}'**
  String subscriptionExtendTrialBy(int days);

  /// No description provided for @subscriptionExtend.
  ///
  /// In en, this message translates to:
  /// **'Extend'**
  String get subscriptionExtend;

  /// No description provided for @subscriptionTrialExtended.
  ///
  /// In en, this message translates to:
  /// **'Trial extended.'**
  String get subscriptionTrialExtended;

  /// No description provided for @subscriptionRenew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get subscriptionRenew;

  /// No description provided for @subscriptionRenewed.
  ///
  /// In en, this message translates to:
  /// **'Subscription renewed.'**
  String get subscriptionRenewed;

  /// No description provided for @subscriptionMarkPastDue.
  ///
  /// In en, this message translates to:
  /// **'Mark past due'**
  String get subscriptionMarkPastDue;

  /// No description provided for @subscriptionMarkedPastDue.
  ///
  /// In en, this message translates to:
  /// **'Marked past due.'**
  String get subscriptionMarkedPastDue;

  /// No description provided for @subscriptionChangePlan.
  ///
  /// In en, this message translates to:
  /// **'Change plan'**
  String get subscriptionChangePlan;

  /// No description provided for @subscriptionPlanChanged.
  ///
  /// In en, this message translates to:
  /// **'Plan changed.'**
  String get subscriptionPlanChanged;

  /// No description provided for @subscriptionSuspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend subscription'**
  String get subscriptionSuspendTitle;

  /// No description provided for @subscriptionSuspended.
  ///
  /// In en, this message translates to:
  /// **'Subscription suspended.'**
  String get subscriptionSuspended;

  /// No description provided for @subscriptionCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get subscriptionCancelTitle;

  /// No description provided for @subscriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled.'**
  String get subscriptionCancelled;

  /// No description provided for @subscriptionTreatedExpired.
  ///
  /// In en, this message translates to:
  /// **'Recorded status is \"{status}\" but its end date has passed, so it is treated as expired. Renew it to restore access.'**
  String subscriptionTreatedExpired(String status);

  /// No description provided for @subscriptionTermsSection.
  ///
  /// In en, this message translates to:
  /// **'Terms (snapshot at assignment)'**
  String get subscriptionTermsSection;

  /// No description provided for @fieldTenant.
  ///
  /// In en, this message translates to:
  /// **'Tenant'**
  String get fieldTenant;

  /// No description provided for @fieldTrialEnds.
  ///
  /// In en, this message translates to:
  /// **'Trial ends'**
  String get fieldTrialEnds;

  /// No description provided for @fieldCancellationReason.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason'**
  String get fieldCancellationReason;

  /// No description provided for @fieldPreviousSubscription.
  ///
  /// In en, this message translates to:
  /// **'Previous subscription'**
  String get fieldPreviousSubscription;

  /// No description provided for @subscriptionOverridesTitle.
  ///
  /// In en, this message translates to:
  /// **'Entitlement overrides'**
  String get subscriptionOverridesTitle;

  /// No description provided for @subscriptionSaveOverrides.
  ///
  /// In en, this message translates to:
  /// **'Save entitlement overrides'**
  String get subscriptionSaveOverrides;

  /// No description provided for @subscriptionOverridesSaved.
  ///
  /// In en, this message translates to:
  /// **'Overrides saved.'**
  String get subscriptionOverridesSaved;

  /// No description provided for @subscriptionNoOverrides.
  ///
  /// In en, this message translates to:
  /// **'None. The plan defaults apply.'**
  String get subscriptionNoOverrides;

  /// No description provided for @valueEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get valueEnabled;

  /// No description provided for @valueDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get valueDisabled;

  /// No description provided for @subscriptionHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get subscriptionHistory;

  /// No description provided for @subscriptionDaysField.
  ///
  /// In en, this message translates to:
  /// **'Days (1–90)'**
  String get subscriptionDaysField;

  /// No description provided for @subscriptionDaysInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to 90.'**
  String get subscriptionDaysInvalid;

  /// No description provided for @subscriptionChooseNewPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose the new plan'**
  String get subscriptionChooseNewPlan;

  /// No description provided for @subscriptionPlanDefault.
  ///
  /// In en, this message translates to:
  /// **'Plan default'**
  String get subscriptionPlanDefault;

  /// No description provided for @importPluralPatients.
  ///
  /// In en, this message translates to:
  /// **'patients'**
  String get importPluralPatients;

  /// No description provided for @importPluralDoctors.
  ///
  /// In en, this message translates to:
  /// **'doctors'**
  String get importPluralDoctors;

  /// No description provided for @importPluralStaff.
  ///
  /// In en, this message translates to:
  /// **'staff members'**
  String get importPluralStaff;

  /// No description provided for @importPluralServices.
  ///
  /// In en, this message translates to:
  /// **'services'**
  String get importPluralServices;

  /// No description provided for @importPluralAppointmentTypes.
  ///
  /// In en, this message translates to:
  /// **'appointment types'**
  String get importPluralAppointmentTypes;

  /// No description provided for @importNounPatient.
  ///
  /// In en, this message translates to:
  /// **'patient'**
  String get importNounPatient;

  /// No description provided for @importNounDoctor.
  ///
  /// In en, this message translates to:
  /// **'doctor'**
  String get importNounDoctor;

  /// No description provided for @importNounStaff.
  ///
  /// In en, this message translates to:
  /// **'staff member'**
  String get importNounStaff;

  /// No description provided for @importNounService.
  ///
  /// In en, this message translates to:
  /// **'service'**
  String get importNounService;

  /// No description provided for @importNounAppointmentType.
  ///
  /// In en, this message translates to:
  /// **'appointment type'**
  String get importNounAppointmentType;

  /// No description provided for @importListStaff.
  ///
  /// In en, this message translates to:
  /// **'staff'**
  String get importListStaff;

  /// No description provided for @importListServices.
  ///
  /// In en, this message translates to:
  /// **'services and charges'**
  String get importListServices;

  /// No description provided for @importCountPatients.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 patient} other{{count} patients}}'**
  String importCountPatients(int count);

  /// No description provided for @importCountDoctors.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 doctor} other{{count} doctors}}'**
  String importCountDoctors(int count);

  /// No description provided for @importCountStaff.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 staff member} other{{count} staff members}}'**
  String importCountStaff(int count);

  /// No description provided for @importCountServices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 service} other{{count} services}}'**
  String importCountServices(int count);

  /// No description provided for @importCountAppointmentTypes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 appointment type} other{{count} appointment types}}'**
  String importCountAppointmentTypes(int count);

  /// No description provided for @importTemplateDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Template downloaded.'**
  String get importTemplateDownloaded;

  /// No description provided for @importReportDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Report downloaded.'**
  String get importReportDownloaded;

  /// No description provided for @importCouldNotSave.
  ///
  /// In en, this message translates to:
  /// **'The file could not be saved.'**
  String get importCouldNotSave;

  /// No description provided for @importNothingHereTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to import here'**
  String get importNothingHereTitle;

  /// No description provided for @importTypeMissing.
  ///
  /// In en, this message translates to:
  /// **'This import type does not exist.'**
  String get importTypeMissing;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import {plural}'**
  String importTitle(String plural);

  /// No description provided for @importSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add many {plural} at once from a CSV file. Every row is checked the same way as when you add one by hand.'**
  String importSubtitle(String plural);

  /// No description provided for @importBackTo.
  ///
  /// In en, this message translates to:
  /// **'Back to {list}'**
  String importBackTo(String list);

  /// No description provided for @importStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Download the template'**
  String get importStep1;

  /// Excel menu names stay in English: they are what users click.
  ///
  /// In en, this message translates to:
  /// **'Fill one row per {noun}, then save the file as CSV (in Excel: File → Save As → \"CSV UTF-8\"). Keep the header row. Rows starting with # are ignored. Dates are YYYY-MM-DD; separate several values in one cell with \";\".'**
  String importTemplateHelp(String noun);

  /// No description provided for @importSeats.
  ///
  /// In en, this message translates to:
  /// **'Your plan allows {limit} {plural}; {used} are in use. Rows beyond the limit are not imported.'**
  String importSeats(String limit, String plural, String used);

  /// No description provided for @importDownloadTemplate.
  ///
  /// In en, this message translates to:
  /// **'Download template'**
  String get importDownloadTemplate;

  /// No description provided for @importColumnGuide.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Column guide ({count} columns)}}'**
  String importColumnGuide(int count);

  /// No description provided for @importColColumn.
  ///
  /// In en, this message translates to:
  /// **'Column'**
  String get importColColumn;

  /// No description provided for @importColRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get importColRequired;

  /// No description provided for @importColWhatToEnter.
  ///
  /// In en, this message translates to:
  /// **'What to enter'**
  String get importColWhatToEnter;

  /// No description provided for @importValues.
  ///
  /// In en, this message translates to:
  /// **'Values: {values}.'**
  String importValues(String values);

  /// No description provided for @importBranchesYouCanUse.
  ///
  /// In en, this message translates to:
  /// **'Branches you can use: {list}.'**
  String importBranchesYouCanUse(String list);

  /// No description provided for @importStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Upload your file'**
  String get importStep2;

  /// No description provided for @importChooseCsv.
  ///
  /// In en, this message translates to:
  /// **'Choose CSV file'**
  String get importChooseCsv;

  /// No description provided for @importChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get importChooseAnother;

  /// No description provided for @importFileLine.
  ///
  /// In en, this message translates to:
  /// **'{name} · {count}'**
  String importFileLine(String name, String count);

  /// No description provided for @importCheckingRows.
  ///
  /// In en, this message translates to:
  /// **'Checking rows'**
  String get importCheckingRows;

  /// No description provided for @importProgress.
  ///
  /// In en, this message translates to:
  /// **'{label}: {done} of {total}'**
  String importProgress(String label, int done, int total);

  /// No description provided for @importStep3.
  ///
  /// In en, this message translates to:
  /// **'3. Review and import'**
  String get importStep3;

  /// No description provided for @importReadyCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ready to import'**
  String importReadyCount(int count);

  /// No description provided for @importNeedFixingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} need fixing'**
  String importNeedFixingCount(int count);

  /// No description provided for @importFixingHelp.
  ///
  /// In en, this message translates to:
  /// **'Rows that need fixing are not imported. Download them, correct the problems and import that file afterwards.'**
  String get importFixingHelp;

  /// No description provided for @importDownloadProblems.
  ///
  /// In en, this message translates to:
  /// **'Download rows that need fixing'**
  String get importDownloadProblems;

  /// No description provided for @importConsent.
  ///
  /// In en, this message translates to:
  /// **'I confirm that every patient in this file (or the guardian of a minor) agreed to the clinic processing their data, as recorded in the consent columns.'**
  String get importConsent;

  /// No description provided for @importNothingToImport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to import'**
  String get importNothingToImport;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import {count}'**
  String importAction(String count);

  /// No description provided for @importColLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get importColLine;

  /// No description provided for @importColProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get importColProblem;

  /// No description provided for @importShowingFirst.
  ///
  /// In en, this message translates to:
  /// **'Showing the first {shown}. The download has all {total}.'**
  String importShowingFirst(int shown, int total);

  /// No description provided for @importImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get importImporting;

  /// No description provided for @importFinished.
  ///
  /// In en, this message translates to:
  /// **'Import finished'**
  String get importFinished;

  /// No description provided for @importImportingRows.
  ///
  /// In en, this message translates to:
  /// **'Importing rows'**
  String get importImportingRows;

  /// No description provided for @importKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep this page open until the import finishes.'**
  String get importKeepOpen;

  /// No description provided for @importStopping.
  ///
  /// In en, this message translates to:
  /// **'Stopping after this part…'**
  String get importStopping;

  /// No description provided for @importStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get importStop;

  /// No description provided for @importSummaryImported.
  ///
  /// In en, this message translates to:
  /// **'{count} imported.'**
  String importSummaryImported(String count);

  /// No description provided for @importSummaryFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} could not be imported.'**
  String importSummaryFailed(int count);

  /// No description provided for @importSummarySkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} needed fixing and were skipped.'**
  String importSummarySkipped(int count);

  /// No description provided for @importSummaryNotSent.
  ///
  /// In en, this message translates to:
  /// **'{count} were not sent (stopped).'**
  String importSummaryNotSent(int count);

  /// No description provided for @importFailureKept.
  ///
  /// In en, this message translates to:
  /// **'{error} Rows imported so far are kept; the report below lists them.'**
  String importFailureKept(String error);

  /// No description provided for @importDownloadNotImported.
  ///
  /// In en, this message translates to:
  /// **'Download rows not imported'**
  String get importDownloadNotImported;

  /// No description provided for @importView.
  ///
  /// In en, this message translates to:
  /// **'View {plural}'**
  String importView(String plural);

  /// No description provided for @importAnother.
  ///
  /// In en, this message translates to:
  /// **'Import another file'**
  String get importAnother;

  /// No description provided for @importRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent imports'**
  String get importRecent;

  /// No description provided for @importColStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get importColStarted;

  /// No description provided for @importColFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get importColFile;

  /// No description provided for @importColBy.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get importColBy;

  /// No description provided for @importColImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get importColImported;

  /// No description provided for @importColNotImported.
  ///
  /// In en, this message translates to:
  /// **'Not imported'**
  String get importColNotImported;

  /// No description provided for @importStatusFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get importStatusFinished;

  /// No description provided for @importStatusNotFinished.
  ///
  /// In en, this message translates to:
  /// **'Not finished'**
  String get importStatusNotFinished;

  /// No description provided for @importErrNotCsv.
  ///
  /// In en, this message translates to:
  /// **'Choose a .csv file. In Excel use File → Save As → \"CSV UTF-8\".'**
  String get importErrNotCsv;

  /// No description provided for @importErrTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 2 MB. Split it into smaller files.'**
  String get importErrTooLarge;

  /// No description provided for @importErrUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read: {detail}'**
  String importErrUnreadable(String detail);

  /// No description provided for @importErrUnreadableLine.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read (line {line}): {detail}'**
  String importErrUnreadableLine(int line, String detail);

  /// No description provided for @importErrNoRows.
  ///
  /// In en, this message translates to:
  /// **'The file has no rows to import. Rows starting with # are ignored.'**
  String get importErrNoRows;

  /// No description provided for @importErrTooManyRows.
  ///
  /// In en, this message translates to:
  /// **'The file has {rows} rows; up to {max} can be imported at once. Split it into smaller files.'**
  String importErrTooManyRows(int rows, int max);

  /// No description provided for @importDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Same {columns} as line {line}.'**
  String importDuplicate(String columns, int line);

  /// No description provided for @commonAndJoin.
  ///
  /// In en, this message translates to:
  /// **'{first} and {second}'**
  String commonAndJoin(String first, String second);

  /// No description provided for @notifSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Messages for you about this clinic.'**
  String get notifSubtitle;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @notifAllMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'All marked as read'**
  String get notifAllMarkedRead;

  /// No description provided for @notifPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get notifPreferences;

  /// No description provided for @notifUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} unread}}'**
  String notifUnread(int count);

  /// No description provided for @notifUnreadCapped.
  ///
  /// In en, this message translates to:
  /// **'{count}+ unread'**
  String notifUnreadCapped(int count);

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notifEmptyTitle;

  /// No description provided for @notifEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'New messages about appointments, reports and the clinic appear here.'**
  String get notifEmptyMessage;

  /// No description provided for @notifDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get notifDismiss;

  /// No description provided for @notifDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get notifDismissed;

  /// No description provided for @notifPrefsSaved.
  ///
  /// In en, this message translates to:
  /// **'Preferences saved'**
  String get notifPrefsSaved;

  /// No description provided for @notifPrefsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get notifPrefsTitle;

  /// No description provided for @notifPrefsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Service messages always appear in your notification centre. You choose which ones also reach you as push, email, SMS or WhatsApp.'**
  String get notifPrefsSubtitle;

  /// No description provided for @notifChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get notifChannels;

  /// No description provided for @notifPush.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get notifPush;

  /// No description provided for @notifChannelSetupNote.
  ///
  /// In en, this message translates to:
  /// **'Used only if your clinic has set this channel up.'**
  String get notifChannelSetupNote;

  /// No description provided for @notifMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notifMessages;

  /// No description provided for @notifEssentialNote.
  ///
  /// In en, this message translates to:
  /// **'Service message: always shown in the app. This switch controls extra channels.'**
  String get notifEssentialNote;

  /// No description provided for @notifOptionalNote.
  ///
  /// In en, this message translates to:
  /// **'Optional. Sent only if you turn it on.'**
  String get notifOptionalNote;

  /// No description provided for @notifAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification administration'**
  String get notifAdminTitle;

  /// No description provided for @notifAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery monitoring, templates and channels for this clinic.'**
  String get notifAdminSubtitle;

  /// No description provided for @notifDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get notifDeliveries;

  /// No description provided for @notifTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get notifTemplates;

  /// No description provided for @notifHealthFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get notifHealthFailed;

  /// No description provided for @notifHealthRetryBacklog.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get notifHealthRetryBacklog;

  /// No description provided for @notifHealthConfigRequired.
  ///
  /// In en, this message translates to:
  /// **'Need configuration'**
  String get notifHealthConfigRequired;

  /// No description provided for @notifHealthEventsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Events waiting'**
  String get notifHealthEventsWaiting;

  /// No description provided for @notifSentMeaning.
  ///
  /// In en, this message translates to:
  /// **'\"Sent\" means the provider accepted the message. It does not confirm that the person received it.'**
  String get notifSentMeaning;

  /// No description provided for @notifFilterByStatus.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get notifFilterByStatus;

  /// No description provided for @notifDeliveriesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No deliveries'**
  String get notifDeliveriesEmptyTitle;

  /// No description provided for @notifDeliveriesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Deliveries appear when notifications are created.'**
  String get notifDeliveriesEmptyMessage;

  /// No description provided for @notifDeliveryMeta.
  ///
  /// In en, this message translates to:
  /// **'{when} · attempts {count}'**
  String notifDeliveryMeta(String when, int count);

  /// No description provided for @notifRetryTitle.
  ///
  /// In en, this message translates to:
  /// **'Retry this delivery?'**
  String get notifRetryTitle;

  /// No description provided for @notifRetryMessage.
  ///
  /// In en, this message translates to:
  /// **'The message is sent again to the same recipient. This is recorded in the audit trail.'**
  String get notifRetryMessage;

  /// No description provided for @notifRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get notifRetry;

  /// No description provided for @notifRetryStarted.
  ///
  /// In en, this message translates to:
  /// **'Retry started'**
  String get notifRetryStarted;

  /// No description provided for @notifNewTemplate.
  ///
  /// In en, this message translates to:
  /// **'New template'**
  String get notifNewTemplate;

  /// Tokens are the literal template variables, e.g. {{clinicName}}.
  ///
  /// In en, this message translates to:
  /// **'Use {clinicNameToken}, {doctorNameToken}, {dateToken} and {timeToken} where the event allows them. Never put clinical details in a message.'**
  String notifTemplateNote(
    String clinicNameToken,
    String doctorNameToken,
    String dateToken,
    String timeToken,
  );

  /// No description provided for @notifEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get notifEvent;

  /// No description provided for @notifChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get notifChannel;

  /// No description provided for @notifLanguageCode.
  ///
  /// In en, this message translates to:
  /// **'Language (2 letters)'**
  String get notifLanguageCode;

  /// No description provided for @notifSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get notifSubject;

  /// No description provided for @notifMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get notifMessage;

  /// No description provided for @notifTemplateCreated.
  ///
  /// In en, this message translates to:
  /// **'Template created'**
  String get notifTemplateCreated;

  /// No description provided for @notifTemplateBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built in · version {version}'**
  String notifTemplateBuiltIn(String version);

  /// No description provided for @notifTemplateClinic.
  ///
  /// In en, this message translates to:
  /// **'This clinic · version {version}'**
  String notifTemplateClinic(String version);

  /// No description provided for @notifPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get notifPreview;

  /// No description provided for @notifEditTemplate.
  ///
  /// In en, this message translates to:
  /// **'Edit template'**
  String get notifEditTemplate;

  /// No description provided for @notifEditTemplateNote.
  ///
  /// In en, this message translates to:
  /// **'Saving creates version {version}. Earlier versions are kept.'**
  String notifEditTemplateNote(int version);

  /// No description provided for @notifTemplateSaved.
  ///
  /// In en, this message translates to:
  /// **'Template saved'**
  String get notifTemplateSaved;

  /// No description provided for @notifChannelPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused: queued messages wait'**
  String get notifChannelPaused;

  /// No description provided for @notifChannelConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get notifChannelConfigured;

  /// No description provided for @notifChannelNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configuration required: no provider is set up for this environment'**
  String get notifChannelNotConfigured;

  /// No description provided for @notifChannelResumed.
  ///
  /// In en, this message translates to:
  /// **'Channel resumed'**
  String get notifChannelResumed;

  /// No description provided for @notifChannelPausedDone.
  ///
  /// In en, this message translates to:
  /// **'Channel paused'**
  String get notifChannelPausedDone;

  /// No description provided for @notifResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get notifResume;

  /// No description provided for @notifPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get notifPause;

  /// No description provided for @notifChannelInApp.
  ///
  /// In en, this message translates to:
  /// **'In app'**
  String get notifChannelInApp;

  /// No description provided for @notifChannelPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get notifChannelPush;

  /// No description provided for @notifChannelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get notifChannelEmail;

  /// No description provided for @notifChannelSms.
  ///
  /// In en, this message translates to:
  /// **'Sms'**
  String get notifChannelSms;

  /// No description provided for @notifChannelWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp'**
  String get notifChannelWhatsapp;

  /// No description provided for @notifEventAppointmentBooked.
  ///
  /// In en, this message translates to:
  /// **'Appointment booked'**
  String get notifEventAppointmentBooked;

  /// No description provided for @notifEventAppointmentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Appointment confirmed'**
  String get notifEventAppointmentConfirmed;

  /// No description provided for @notifEventAppointmentRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Appointment rescheduled'**
  String get notifEventAppointmentRescheduled;

  /// No description provided for @notifEventAppointmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled'**
  String get notifEventAppointmentCancelled;

  /// No description provided for @notifEventAppointmentReminder.
  ///
  /// In en, this message translates to:
  /// **'Appointment reminder'**
  String get notifEventAppointmentReminder;

  /// No description provided for @notifEventTokenGenerated.
  ///
  /// In en, this message translates to:
  /// **'Token generated'**
  String get notifEventTokenGenerated;

  /// No description provided for @notifEventDoctorCalling.
  ///
  /// In en, this message translates to:
  /// **'Doctor calling'**
  String get notifEventDoctorCalling;

  /// No description provided for @notifEventQueueChanged.
  ///
  /// In en, this message translates to:
  /// **'Queue changed'**
  String get notifEventQueueChanged;

  /// No description provided for @notifEventSummaryAvailable.
  ///
  /// In en, this message translates to:
  /// **'Summary available'**
  String get notifEventSummaryAvailable;

  /// No description provided for @notifEventPrescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'Prescription available'**
  String get notifEventPrescriptionAvailable;

  /// No description provided for @notifEventReportAvailable.
  ///
  /// In en, this message translates to:
  /// **'Report available'**
  String get notifEventReportAvailable;

  /// No description provided for @notifEventFollowupReminder.
  ///
  /// In en, this message translates to:
  /// **'Followup reminder'**
  String get notifEventFollowupReminder;

  /// No description provided for @notifEventInvoiceGenerated.
  ///
  /// In en, this message translates to:
  /// **'Invoice generated'**
  String get notifEventInvoiceGenerated;

  /// No description provided for @notifEventPaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get notifEventPaymentReceived;

  /// No description provided for @notifEventRefundStatus.
  ///
  /// In en, this message translates to:
  /// **'Refund status'**
  String get notifEventRefundStatus;

  /// No description provided for @notifEventLabSampleRejected.
  ///
  /// In en, this message translates to:
  /// **'Lab sample rejected'**
  String get notifEventLabSampleRejected;

  /// No description provided for @notifEventSecurityEvent.
  ///
  /// In en, this message translates to:
  /// **'Security event'**
  String get notifEventSecurityEvent;

  /// No description provided for @notifEventComplianceExpiry.
  ///
  /// In en, this message translates to:
  /// **'Compliance expiry'**
  String get notifEventComplianceExpiry;

  /// No description provided for @notifEventClinicAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Clinic announcement'**
  String get notifEventClinicAnnouncement;

  /// No description provided for @countryWarnNeverReviewed.
  ///
  /// In en, this message translates to:
  /// **'Not reviewed yet'**
  String get countryWarnNeverReviewed;

  /// No description provided for @countryWarnNoReviewSources.
  ///
  /// In en, this message translates to:
  /// **'No review sources recorded'**
  String get countryWarnNoReviewSources;

  /// No description provided for @countryWarnNoTimezone.
  ///
  /// In en, this message translates to:
  /// **'No suggested time zone'**
  String get countryWarnNoTimezone;

  /// No description provided for @countryWarnNoCurrencies.
  ///
  /// In en, this message translates to:
  /// **'No supported currencies listed'**
  String get countryWarnNoCurrencies;

  /// No description provided for @countryWarnPostalPattern.
  ///
  /// In en, this message translates to:
  /// **'Postal code required but no format set'**
  String get countryWarnPostalPattern;

  /// No description provided for @countryWarnNoNativeName.
  ///
  /// In en, this message translates to:
  /// **'No native-language name'**
  String get countryWarnNoNativeName;

  /// No description provided for @countryWarnInvalidProfile.
  ///
  /// In en, this message translates to:
  /// **'Stored profile is invalid and is hidden from onboarding'**
  String get countryWarnInvalidProfile;

  /// No description provided for @countriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get countriesTitle;

  /// No description provided for @countriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where new clinics can register. A clinic\'s legal country is fixed when it is approved and can only be corrected by an audited migration.'**
  String get countriesSubtitle;

  /// No description provided for @countriesBackfillReport.
  ///
  /// In en, this message translates to:
  /// **'Backfill report'**
  String get countriesBackfillReport;

  /// No description provided for @countriesSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed India and UAE'**
  String get countriesSeed;

  /// No description provided for @countriesSeeded.
  ///
  /// In en, this message translates to:
  /// **'Baseline profiles checked. Existing profiles were not changed.'**
  String get countriesSeeded;

  /// No description provided for @countriesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No countries yet'**
  String get countriesEmptyTitle;

  /// No description provided for @countriesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Seed the reviewed India and UAE profiles, or add a country through the API.'**
  String get countriesEmptyMessage;

  /// No description provided for @countryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Country updated.'**
  String get countryUpdated;

  /// No description provided for @countryNameCode.
  ///
  /// In en, this message translates to:
  /// **'{name} ({code})'**
  String countryNameCode(String name, String code);

  /// No description provided for @countryOnboardingOpen.
  ///
  /// In en, this message translates to:
  /// **'Onboarding open'**
  String get countryOnboardingOpen;

  /// No description provided for @countryOnboardingPaused.
  ///
  /// In en, this message translates to:
  /// **'Onboarding paused'**
  String get countryOnboardingPaused;

  /// No description provided for @countryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get countryInvalid;

  /// No description provided for @countryVersion.
  ///
  /// In en, this message translates to:
  /// **'version {version}'**
  String countryVersion(String version);

  /// No description provided for @countryActiveClinics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active clinic} other{{count} active clinics}}'**
  String countryActiveClinics(int count);

  /// No description provided for @countryPauseOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Pause onboarding'**
  String get countryPauseOnboarding;

  /// No description provided for @countryOpenOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Open onboarding'**
  String get countryOpenOnboarding;

  /// No description provided for @countryPauseOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause onboarding?'**
  String get countryPauseOnboardingTitle;

  /// No description provided for @countryOpenOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Open onboarding?'**
  String get countryOpenOnboardingTitle;

  /// No description provided for @countryPauseOnboardingMessage.
  ///
  /// In en, this message translates to:
  /// **'New clinics will not be able to choose this country. Existing clinics are not affected.'**
  String get countryPauseOnboardingMessage;

  /// No description provided for @countryOpenOnboardingMessage.
  ///
  /// In en, this message translates to:
  /// **'New clinics will be able to choose this country. The review date and sources must be recorded first.'**
  String get countryOpenOnboardingMessage;

  /// No description provided for @countryDisableBlocked.
  ///
  /// In en, this message translates to:
  /// **'Not allowed while clinics use this country.'**
  String get countryDisableBlocked;

  /// No description provided for @countryDisableHint.
  ///
  /// In en, this message translates to:
  /// **'Disable this country.'**
  String get countryDisableHint;

  /// No description provided for @countryDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get countryDisable;

  /// No description provided for @countryDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Disable {code}?'**
  String countryDisableTitle(String code);

  /// No description provided for @countryDisableMessage.
  ///
  /// In en, this message translates to:
  /// **'The country can no longer be used. No clinics use it.'**
  String get countryDisableMessage;

  /// No description provided for @backfillTitle.
  ///
  /// In en, this message translates to:
  /// **'Country backfill report'**
  String get backfillTitle;

  /// No description provided for @backfillSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Dry run: classifies clinics without a legal country from what the applicant entered. Nothing is changed until you assign a country to a clinic below.'**
  String get backfillSubtitle;

  /// No description provided for @backfillBack.
  ///
  /// In en, this message translates to:
  /// **'Back to countries'**
  String get backfillBack;

  /// No description provided for @backfillAlreadyAssigned.
  ///
  /// In en, this message translates to:
  /// **'Already assigned: {count}'**
  String backfillAlreadyAssigned(String count);

  /// No description provided for @backfillClass.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, verified{verified} ambiguous{ambiguous} unmapped{unmapped} other{{kind}}}'**
  String backfillClass(String kind);

  /// No description provided for @backfillClassCount.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, verified{verified: {count}} ambiguous{ambiguous: {count}} unmapped{unmapped: {count}} other{{kind}: {count}}}'**
  String backfillClassCount(String kind, String count);

  /// No description provided for @backfillNothingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to migrate'**
  String get backfillNothingTitle;

  /// No description provided for @backfillNothingMessage.
  ///
  /// In en, this message translates to:
  /// **'Every clinic already has a legal country.'**
  String get backfillNothingMessage;

  /// No description provided for @backfillCandidate.
  ///
  /// In en, this message translates to:
  /// **'Candidate: {code}'**
  String backfillCandidate(String code);

  /// No description provided for @backfillAssignCountry.
  ///
  /// In en, this message translates to:
  /// **'Assign country…'**
  String get backfillAssignCountry;

  /// No description provided for @backfillCountryAssigned.
  ///
  /// In en, this message translates to:
  /// **'Country assigned.'**
  String get backfillCountryAssigned;

  /// No description provided for @backfillAssignTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign country to {clinic}'**
  String backfillAssignTitle(String clinic);

  /// No description provided for @backfillAssignInfo.
  ///
  /// In en, this message translates to:
  /// **'This sets the clinic\'s legal country. It is audited and cannot be changed by the clinic.'**
  String get backfillAssignInfo;

  /// No description provided for @backfillChooseCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose a country.'**
  String get backfillChooseCountry;

  /// No description provided for @validationMin3Chars.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 3 characters.'**
  String get validationMin3Chars;

  /// No description provided for @applyClinicTypeGeneralMedicine.
  ///
  /// In en, this message translates to:
  /// **'General medicine'**
  String get applyClinicTypeGeneralMedicine;

  /// No description provided for @applyClinicTypePaediatrics.
  ///
  /// In en, this message translates to:
  /// **'Paediatrics'**
  String get applyClinicTypePaediatrics;

  /// No description provided for @applyClinicTypeDentistry.
  ///
  /// In en, this message translates to:
  /// **'Dentistry'**
  String get applyClinicTypeDentistry;

  /// No description provided for @applyClinicTypeDermatology.
  ///
  /// In en, this message translates to:
  /// **'Dermatology'**
  String get applyClinicTypeDermatology;

  /// No description provided for @applyClinicTypeGynaecology.
  ///
  /// In en, this message translates to:
  /// **'Gynaecology'**
  String get applyClinicTypeGynaecology;

  /// No description provided for @applyClinicTypePhysiotherapy.
  ///
  /// In en, this message translates to:
  /// **'Physiotherapy'**
  String get applyClinicTypePhysiotherapy;

  /// No description provided for @applyClinicTypeMultiSpecialty.
  ///
  /// In en, this message translates to:
  /// **'Multi specialty'**
  String get applyClinicTypeMultiSpecialty;

  /// No description provided for @applyClinicTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get applyClinicTypeOther;

  /// No description provided for @applyThisField.
  ///
  /// In en, this message translates to:
  /// **'This field'**
  String get applyThisField;

  /// No description provided for @applyPostalCodeLower.
  ///
  /// In en, this message translates to:
  /// **'postal code'**
  String get applyPostalCodeLower;

  /// No description provided for @applyEnterValidLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {label}.'**
  String applyEnterValidLabel(String label);

  /// No description provided for @applyUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a full http(s) address.'**
  String get applyUrlInvalid;

  /// No description provided for @applyLoadingCountries.
  ///
  /// In en, this message translates to:
  /// **'Loading countries…'**
  String get applyLoadingCountries;

  /// No description provided for @applyCountriesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load countries.'**
  String get applyCountriesLoadFailed;

  /// No description provided for @applyNoCountries.
  ///
  /// In en, this message translates to:
  /// **'Clinic registration is not open in any country yet. Please contact {brand} support.'**
  String applyNoCountries(String brand);

  /// No description provided for @applyTitle.
  ///
  /// In en, this message translates to:
  /// **'Register your clinic'**
  String get applyTitle;

  /// No description provided for @applySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your clinic. A platform administrator reviews every application. Submitting does not give access to any clinic yet.'**
  String get applySubtitle;

  /// No description provided for @applyMyApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get applyMyApplications;

  /// No description provided for @applyClinicName.
  ///
  /// In en, this message translates to:
  /// **'Clinic name'**
  String get applyClinicName;

  /// No description provided for @applyClinicType.
  ///
  /// In en, this message translates to:
  /// **'Clinic type / speciality'**
  String get applyClinicType;

  /// No description provided for @applyRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number (if any)'**
  String get applyRegistrationNumber;

  /// No description provided for @applyClinicEmail.
  ///
  /// In en, this message translates to:
  /// **'Clinic email'**
  String get applyClinicEmail;

  /// No description provided for @applyClinicPhone.
  ///
  /// In en, this message translates to:
  /// **'Clinic phone'**
  String get applyClinicPhone;

  /// No description provided for @applyWebsiteOptional.
  ///
  /// In en, this message translates to:
  /// **'Website (optional)'**
  String get applyWebsiteOptional;

  /// No description provided for @applyDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get applyDescriptionOptional;

  /// No description provided for @applyAddressLine1.
  ///
  /// In en, this message translates to:
  /// **'Address line 1'**
  String get applyAddressLine1;

  /// No description provided for @applyAddressLine2Optional.
  ///
  /// In en, this message translates to:
  /// **'Address line 2 (optional)'**
  String get applyAddressLine2Optional;

  /// No description provided for @fieldPostalCodeShort.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get fieldPostalCodeShort;

  /// No description provided for @applyMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get applyMobileNumber;

  /// No description provided for @applyDesignationOptional.
  ///
  /// In en, this message translates to:
  /// **'Professional designation (optional)'**
  String get applyDesignationOptional;

  /// No description provided for @applyNumberOfDoctors.
  ///
  /// In en, this message translates to:
  /// **'Number of doctors'**
  String get applyNumberOfDoctors;

  /// No description provided for @applyNumberOfStaff.
  ///
  /// In en, this message translates to:
  /// **'Number of staff'**
  String get applyNumberOfStaff;

  /// No description provided for @applySubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get applySubmit;

  /// No description provided for @reportKindQueues.
  ///
  /// In en, this message translates to:
  /// **'Queues'**
  String get reportKindQueues;

  /// No description provided for @reportKindConsultations.
  ///
  /// In en, this message translates to:
  /// **'Consultations'**
  String get reportKindConsultations;

  /// No description provided for @reportNotEnoughData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data'**
  String get reportNotEnoughData;

  /// No description provided for @reportFromIso.
  ///
  /// In en, this message translates to:
  /// **'From (YYYY-MM-DD)'**
  String get reportFromIso;

  /// No description provided for @reportToIso.
  ///
  /// In en, this message translates to:
  /// **'To (YYYY-MM-DD)'**
  String get reportToIso;

  /// No description provided for @reportDateFormatHint.
  ///
  /// In en, this message translates to:
  /// **'Use dates like {example}.'**
  String reportDateFormatHint(String example);

  /// No description provided for @reportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Figures computed from the clinic\'s own records for the period you choose.'**
  String get reportsSubtitle;

  /// No description provided for @reportFreshness.
  ///
  /// In en, this message translates to:
  /// **'Last updated {when} · period {from} to {to} ({timezone})'**
  String reportFreshness(String when, String from, String to, String timezone);

  /// No description provided for @reportLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {when}'**
  String reportLastUpdated(String when);

  /// No description provided for @reportNoShowRate.
  ///
  /// In en, this message translates to:
  /// **'No-show rate'**
  String get reportNoShowRate;

  /// No description provided for @reportQueueTokens.
  ///
  /// In en, this message translates to:
  /// **'Queue tokens'**
  String get reportQueueTokens;

  /// No description provided for @reportNewRegistrations.
  ///
  /// In en, this message translates to:
  /// **'New registrations'**
  String get reportNewRegistrations;

  /// No description provided for @reportActivePatients.
  ///
  /// In en, this message translates to:
  /// **'Active patients'**
  String get reportActivePatients;

  /// No description provided for @reportReportsPublished.
  ///
  /// In en, this message translates to:
  /// **'Reports published'**
  String get reportReportsPublished;

  /// No description provided for @reportGrossBilled.
  ///
  /// In en, this message translates to:
  /// **'Gross billed'**
  String get reportGrossBilled;

  /// No description provided for @reportOutstandingOnInvoices.
  ///
  /// In en, this message translates to:
  /// **'Outstanding on these invoices'**
  String get reportOutstandingOnInvoices;

  /// No description provided for @reportPerDay.
  ///
  /// In en, this message translates to:
  /// **'Appointments per day'**
  String get reportPerDay;

  /// No description provided for @reportOpen.
  ///
  /// In en, this message translates to:
  /// **'Open report'**
  String get reportOpen;

  /// No description provided for @reportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available for your role or plan.'**
  String get reportUnavailable;

  /// No description provided for @reportTruncated.
  ///
  /// In en, this message translates to:
  /// **'Too many records: these figures are incomplete.'**
  String get reportTruncated;

  /// No description provided for @reportPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period {from} to {to}'**
  String reportPeriod(String from, String to);

  /// No description provided for @reportAll.
  ///
  /// In en, this message translates to:
  /// **'All reports'**
  String get reportAll;

  /// No description provided for @reportExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportExportCsv;

  /// No description provided for @reportExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reportExportPdf;

  /// No description provided for @reportExportDownloadedExpiry.
  ///
  /// In en, this message translates to:
  /// **'Export downloaded. The file link expires in 6 hours.'**
  String get reportExportDownloadedExpiry;

  /// No description provided for @reportSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reportSummary;

  /// No description provided for @reportTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get reportTable;

  /// No description provided for @reportNoRows.
  ///
  /// In en, this message translates to:
  /// **'No records in this period.'**
  String get reportNoRows;

  /// No description provided for @reportHowCalculated.
  ///
  /// In en, this message translates to:
  /// **'How these figures are calculated'**
  String get reportHowCalculated;

  /// No description provided for @reportRecentExports.
  ///
  /// In en, this message translates to:
  /// **'Your recent exports'**
  String get reportRecentExports;

  /// No description provided for @reportNoExports.
  ///
  /// In en, this message translates to:
  /// **'No exports yet.'**
  String get reportNoExports;

  /// No description provided for @reportExportRows.
  ///
  /// In en, this message translates to:
  /// **'{when} · {count} rows'**
  String reportExportRows(String when, int count);

  /// No description provided for @reportExportDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Export downloaded'**
  String get reportExportDownloaded;

  /// No description provided for @dashGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get dashGoodMorning;

  /// No description provided for @dashGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get dashGoodAfternoon;

  /// No description provided for @dashGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get dashGoodEvening;

  /// No description provided for @dashGreetingName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String dashGreetingName(String greeting, String name);

  /// No description provided for @dashNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-show'**
  String get dashNoShow;

  /// No description provided for @dashWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Walk-in'**
  String get dashWalkIn;

  /// Chip on a booking: the time check-in opens.
  ///
  /// In en, this message translates to:
  /// **'Check-in {time}'**
  String dashCheckInAt(String time);

  /// No description provided for @dashWalkInToken.
  ///
  /// In en, this message translates to:
  /// **'Walk-in token {token}'**
  String dashWalkInToken(String token);

  /// No description provided for @dashOnDuty.
  ///
  /// In en, this message translates to:
  /// **'On duty'**
  String get dashOnDuty;

  /// No description provided for @dashOnLeave.
  ///
  /// In en, this message translates to:
  /// **'On leave'**
  String get dashOnLeave;

  /// No description provided for @dashNoHoursSet.
  ///
  /// In en, this message translates to:
  /// **'No hours set'**
  String get dashNoHoursSet;

  /// No description provided for @dashOffToday.
  ///
  /// In en, this message translates to:
  /// **'Off today'**
  String get dashOffToday;

  /// No description provided for @dashAway.
  ///
  /// In en, this message translates to:
  /// **'away {spans}'**
  String dashAway(String spans);

  /// No description provided for @dashClosureKind.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, clinic_holiday{Clinic holiday} branch_closure{Branch closed} emergency_unavailability{Closed (emergency)} sick_leave{sick leave} personal_leave{personal leave} other{leave}}'**
  String dashClosureKind(String kind);

  /// No description provided for @dashDoctorOnLeave.
  ///
  /// In en, this message translates to:
  /// **'{name} on {kind, select, sick_leave{sick leave} personal_leave{personal leave} other{leave}}'**
  String dashDoctorOnLeave(String name, String kind);

  /// No description provided for @dashDoctorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{name} unavailable'**
  String dashDoctorUnavailable(String name);

  /// No description provided for @dashWithTime.
  ///
  /// In en, this message translates to:
  /// **'{text} {from}–{to}'**
  String dashWithTime(String text, String from, String to);

  /// No description provided for @dashUntil.
  ///
  /// In en, this message translates to:
  /// **'{text} until {date}'**
  String dashUntil(String text, String date);

  /// No description provided for @dashSpecialHours.
  ///
  /// In en, this message translates to:
  /// **'{name}: special hours {spans}'**
  String dashSpecialHours(String name, String spans);

  /// No description provided for @dashChangedHours.
  ///
  /// In en, this message translates to:
  /// **'{name}: changed hours {spans}'**
  String dashChangedHours(String name, String spans);

  /// No description provided for @dashFullyBookedSuffix.
  ///
  /// In en, this message translates to:
  /// **'{text} · fully booked'**
  String dashFullyBookedSuffix(String text);

  /// No description provided for @dashFullyBooked.
  ///
  /// In en, this message translates to:
  /// **'Fully booked'**
  String get dashFullyBooked;

  /// No description provided for @dashADoctor.
  ///
  /// In en, this message translates to:
  /// **'A doctor'**
  String get dashADoctor;

  /// No description provided for @dashHoliday.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get dashHoliday;

  /// No description provided for @dashLeaveDay.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get dashLeaveDay;

  /// No description provided for @dashClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get dashClosed;

  /// No description provided for @dashVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic profile is not verified.'**
  String get dashVerifyTitle;

  /// No description provided for @dashVerifyText.
  ///
  /// In en, this message translates to:
  /// **'Check the details on your profile.'**
  String get dashVerifyText;

  /// No description provided for @dashVerifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get dashVerifyAction;

  /// No description provided for @dashHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 doctor can\'t be booked} other{{count} doctors can\'t be booked}}'**
  String dashHoursTitle(int count);

  /// No description provided for @dashHoursText.
  ///
  /// In en, this message translates to:
  /// **'— no weekly schedule.'**
  String get dashHoursText;

  /// No description provided for @dashHoursAction.
  ///
  /// In en, this message translates to:
  /// **'Set hours'**
  String get dashHoursAction;

  /// No description provided for @dashClashTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking clashes} other{{count} bookings clash}}'**
  String dashClashTitle(int count);

  /// No description provided for @dashClashText.
  ///
  /// In en, this message translates to:
  /// **'with leave or a holiday.'**
  String get dashClashText;

  /// No description provided for @dashReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get dashReview;

  /// No description provided for @dashDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 draft invoice} other{{count} draft invoices}}'**
  String dashDraftsTitle(int count);

  /// No description provided for @dashDraftsTitleCapped.
  ///
  /// In en, this message translates to:
  /// **'{count}+ draft invoices'**
  String dashDraftsTitleCapped(int count);

  /// No description provided for @dashDraftsText.
  ///
  /// In en, this message translates to:
  /// **'not finalised.'**
  String get dashDraftsText;

  /// No description provided for @dashLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get dashLoading;

  /// No description provided for @dashLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this'**
  String get dashLoadError;

  /// No description provided for @dashNoActiveBranch.
  ///
  /// In en, this message translates to:
  /// **'No active branch'**
  String get dashNoActiveBranch;

  /// No description provided for @dashNoActiveBranchMessage.
  ///
  /// In en, this message translates to:
  /// **'Add or activate a branch to see appointments, doctors and bookings here.'**
  String get dashNoActiveBranchMessage;

  /// No description provided for @dashAddBranch.
  ///
  /// In en, this message translates to:
  /// **'Add a branch'**
  String get dashAddBranch;

  /// No description provided for @dashWalkInButton.
  ///
  /// In en, this message translates to:
  /// **'Walk-in'**
  String get dashWalkInButton;

  /// No description provided for @dashNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get dashNeedsAttention;

  /// No description provided for @dashAppointmentsToday.
  ///
  /// In en, this message translates to:
  /// **'Appointments today'**
  String get dashAppointmentsToday;

  /// No description provided for @dashAppointmentsBreakdown.
  ///
  /// In en, this message translates to:
  /// **'{booked} booked · {walkIns} walk-in · {cancelled} cancelled'**
  String dashAppointmentsBreakdown(int booked, int walkIns, int cancelled);

  /// No description provided for @dashNextPatient.
  ///
  /// In en, this message translates to:
  /// **'Next patient'**
  String get dashNextPatient;

  /// No description provided for @dashNoMoreToday.
  ///
  /// In en, this message translates to:
  /// **'No more today'**
  String get dashNoMoreToday;

  /// No description provided for @dashWalkInsToday.
  ///
  /// In en, this message translates to:
  /// **'Walk-ins today'**
  String get dashWalkInsToday;

  /// No description provided for @dashNoWalkInsYet.
  ///
  /// In en, this message translates to:
  /// **'No walk-ins yet'**
  String get dashNoWalkInsYet;

  /// No description provided for @dashTokenSeenAround.
  ///
  /// In en, this message translates to:
  /// **'Token {token} · seen around {time}'**
  String dashTokenSeenAround(String token, String time);

  /// No description provided for @dashSeenAround.
  ///
  /// In en, this message translates to:
  /// **'seen around {time}'**
  String dashSeenAround(String time);

  /// No description provided for @dashCollectedToday.
  ///
  /// In en, this message translates to:
  /// **'Collected today'**
  String get dashCollectedToday;

  /// No description provided for @dashPaymentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment} other{{count} payments}}'**
  String dashPaymentsCount(int count);

  /// No description provided for @dashInvoicesInDraft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice in draft} other{{count} invoices in draft}}'**
  String dashInvoicesInDraft(int count);

  /// No description provided for @dashInvoicesInDraftCapped.
  ///
  /// In en, this message translates to:
  /// **'{count}+ invoices in draft'**
  String dashInvoicesInDraftCapped(int count);

  /// No description provided for @dashTodaysSchedule.
  ///
  /// In en, this message translates to:
  /// **'Today\'s schedule'**
  String get dashTodaysSchedule;

  /// No description provided for @dashOpenQueue.
  ///
  /// In en, this message translates to:
  /// **'Open queue'**
  String get dashOpenQueue;

  /// No description provided for @dashNoAppointmentsToday.
  ///
  /// In en, this message translates to:
  /// **'No appointments today'**
  String get dashNoAppointmentsToday;

  /// No description provided for @dashNoAppointmentsTodayMessage.
  ///
  /// In en, this message translates to:
  /// **'Bookings for this branch appear here as they come in.'**
  String get dashNoAppointmentsTodayMessage;

  /// No description provided for @dashShowingFirst.
  ///
  /// In en, this message translates to:
  /// **'Showing the first {count}. Open Appointments for the full day.'**
  String dashShowingFirst(int count);

  /// No description provided for @dashScheduleRowSemantics.
  ///
  /// In en, this message translates to:
  /// **'{time}, {name}, {detail}, {status}'**
  String dashScheduleRowSemantics(
    String time,
    String name,
    String detail,
    String status,
  );

  /// No description provided for @dashDoctorsToday.
  ///
  /// In en, this message translates to:
  /// **'Doctors today'**
  String get dashDoctorsToday;

  /// No description provided for @dashNoDoctorsAssigned.
  ///
  /// In en, this message translates to:
  /// **'No doctors are assigned to this branch.'**
  String get dashNoDoctorsAssigned;

  /// No description provided for @dashComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get dashComingUp;

  /// No description provided for @dashNothingComingUp.
  ///
  /// In en, this message translates to:
  /// **'No leave, holidays or full days in the next 7 days.'**
  String get dashNothingComingUp;

  /// No description provided for @dashBookingsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Bookings this week'**
  String get dashBookingsThisWeek;

  /// No description provided for @dashWeekTotal.
  ///
  /// In en, this message translates to:
  /// **'{range} · {count, plural, =1{1 appointment} other{{count} appointments}}'**
  String dashWeekTotal(String range, int count);

  /// No description provided for @dashDateRange.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String dashDateRange(String from, String to);

  /// No description provided for @dashDayRangeSameMonth.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to}'**
  String dashDayRangeSameMonth(String from, String to);

  /// No description provided for @dashBarSemantics.
  ///
  /// In en, this message translates to:
  /// **'{day}: {count, plural, =1{1 appointment} other{{count} appointments}}'**
  String dashBarSemantics(String day, int count);

  /// No description provided for @dashBarClosedSemantics.
  ///
  /// In en, this message translates to:
  /// **'{day}: {reason}'**
  String dashBarClosedSemantics(String day, String reason);

  /// No description provided for @dashBarFullyBooked.
  ///
  /// In en, this message translates to:
  /// **'{text}, fully booked'**
  String dashBarFullyBooked(String text);

  /// No description provided for @dashBarToday.
  ///
  /// In en, this message translates to:
  /// **'{text}, today'**
  String dashBarToday(String text);

  /// No description provided for @dashPlanAndClinic.
  ///
  /// In en, this message translates to:
  /// **'Plan & clinic'**
  String get dashPlanAndClinic;

  /// No description provided for @dashPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get dashPlan;

  /// No description provided for @dashClinicLogo.
  ///
  /// In en, this message translates to:
  /// **'Clinic logo'**
  String get dashClinicLogo;

  /// No description provided for @dashClinicIdLine.
  ///
  /// In en, this message translates to:
  /// **'Clinic ID {id}'**
  String dashClinicIdLine(String id);

  /// No description provided for @dashEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get dashEditProfile;

  /// No description provided for @dashUsageUnlimited.
  ///
  /// In en, this message translates to:
  /// **'{used} · Unlimited'**
  String dashUsageUnlimited(String used);

  /// No description provided for @dashUsageOf.
  ///
  /// In en, this message translates to:
  /// **'{used} / {limit}'**
  String dashUsageOf(String used, String limit);

  /// No description provided for @dashUsageSemantics.
  ///
  /// In en, this message translates to:
  /// **'{label}: {text}'**
  String dashUsageSemantics(String label, String text);

  /// No description provided for @dashUsageAtLimit.
  ///
  /// In en, this message translates to:
  /// **'{label}: {text}, at the limit'**
  String dashUsageAtLimit(String label, String text);

  /// No description provided for @myApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'My clinic applications'**
  String get myApplicationsTitle;

  /// No description provided for @myApplicationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No applications yet'**
  String get myApplicationsEmptyTitle;

  /// No description provided for @myApplicationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Register your clinic to get started.'**
  String get myApplicationsEmptyMessage;

  /// No description provided for @myApplicationsRegister.
  ///
  /// In en, this message translates to:
  /// **'Register a clinic'**
  String get myApplicationsRegister;

  /// No description provided for @myApplicationsRowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Submitted {date} · {id}'**
  String myApplicationsRowSubtitle(String date, String id);

  /// No description provided for @myApplicationIdSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Application {id}'**
  String myApplicationIdSubtitle(String id);

  /// No description provided for @myApplicationWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get myApplicationWithdraw;

  /// No description provided for @myApplicationWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw application?'**
  String get myApplicationWithdrawTitle;

  /// No description provided for @myApplicationWithdrawMessage.
  ///
  /// In en, this message translates to:
  /// **'You can submit a new application afterwards.'**
  String get myApplicationWithdrawMessage;

  /// No description provided for @myApplicationWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Application withdrawn.'**
  String get myApplicationWithdrawn;

  /// No description provided for @myApplicationApproved.
  ///
  /// In en, this message translates to:
  /// **'Your clinic has been approved. Sign out and back in if you do not see it yet.'**
  String get myApplicationApproved;

  /// No description provided for @myApplicationNotApproved.
  ///
  /// In en, this message translates to:
  /// **'Not approved: {reason}'**
  String myApplicationNotApproved(String reason);

  /// No description provided for @myApplicationNoReason.
  ///
  /// In en, this message translates to:
  /// **'no reason given'**
  String get myApplicationNoReason;

  /// No description provided for @myApplicationNeedInfo.
  ///
  /// In en, this message translates to:
  /// **'We need more information: {message}'**
  String myApplicationNeedInfo(String message);

  /// No description provided for @myApplicationWithTeam.
  ///
  /// In en, this message translates to:
  /// **'Your application is with the {brand} team. You will see the decision here.'**
  String myApplicationWithTeam(String brand);

  /// No description provided for @myApplicationRespond.
  ///
  /// In en, this message translates to:
  /// **'Respond'**
  String get myApplicationRespond;

  /// No description provided for @myApplicationRespondTitle.
  ///
  /// In en, this message translates to:
  /// **'Respond to the request'**
  String get myApplicationRespondTitle;

  /// No description provided for @myApplicationRespondMessage.
  ///
  /// In en, this message translates to:
  /// **'Your answer goes back to the reviewer and your application is re-submitted.'**
  String get myApplicationRespondMessage;

  /// No description provided for @myApplicationSendResponse.
  ///
  /// In en, this message translates to:
  /// **'Send response'**
  String get myApplicationSendResponse;

  /// No description provided for @myApplicationYourResponse.
  ///
  /// In en, this message translates to:
  /// **'Your response'**
  String get myApplicationYourResponse;

  /// No description provided for @myApplicationResponseSent.
  ///
  /// In en, this message translates to:
  /// **'Response sent.'**
  String get myApplicationResponseSent;

  /// No description provided for @fieldSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get fieldSubmitted;

  /// No description provided for @myApplicationProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get myApplicationProgress;

  /// No description provided for @inviteJoinClinic.
  ///
  /// In en, this message translates to:
  /// **'Join a clinic'**
  String get inviteJoinClinic;

  /// No description provided for @inviteLinkIncomplete.
  ///
  /// In en, this message translates to:
  /// **'This invitation link is incomplete. Ask the clinic to send it again.'**
  String get inviteLinkIncomplete;

  /// No description provided for @inviteSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'You are signed in as {email}. The invitation only works for the email address it was sent to.'**
  String inviteSignedInAs(String email);

  /// No description provided for @inviteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'your account'**
  String get inviteYourAccount;

  /// No description provided for @inviteAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get inviteAccept;

  /// No description provided for @inviteUseDifferentAccount.
  ///
  /// In en, this message translates to:
  /// **'Use a different account'**
  String get inviteUseDifferentAccount;

  /// No description provided for @clinicHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your clinic'**
  String get clinicHomeTitle;

  /// No description provided for @clinicHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic management modules will appear here as they are released.'**
  String get clinicHomeSubtitle;

  /// No description provided for @clinicHomeReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Your subscription payment is overdue. You can view existing information but cannot make changes until it is renewed.'**
  String get clinicHomeReadOnly;

  /// No description provided for @clinicHomeIncludedFeatures.
  ///
  /// In en, this message translates to:
  /// **'Included features'**
  String get clinicHomeIncludedFeatures;

  /// No description provided for @clinicHomeSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your clinic is suspended. Contact {brand} support.'**
  String clinicHomeSuspended(String brand);

  /// No description provided for @clinicHomeClosed.
  ///
  /// In en, this message translates to:
  /// **'Your clinic account is closed.'**
  String get clinicHomeClosed;

  /// No description provided for @clinicHomeProvisioning.
  ///
  /// In en, this message translates to:
  /// **'Your clinic is still being set up. Please check back shortly.'**
  String get clinicHomeProvisioning;

  /// No description provided for @clinicHomeExpired.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has expired. Contact {brand} to renew it.'**
  String clinicHomeExpired(String brand);

  /// No description provided for @clinicHomeCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your subscription was cancelled.'**
  String get clinicHomeCancelled;

  /// No description provided for @clinicHomeSubSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your subscription is suspended. Contact {brand} support.'**
  String clinicHomeSubSuspended(String brand);

  /// No description provided for @clinicHomeNoSubscription.
  ///
  /// In en, this message translates to:
  /// **'Your clinic does not have a subscription yet.'**
  String get clinicHomeNoSubscription;

  /// No description provided for @clinicHomeRestricted.
  ///
  /// In en, this message translates to:
  /// **'Access to your clinic is restricted. Contact {brand} support.'**
  String clinicHomeRestricted(String brand);

  /// No description provided for @foundationDescription.
  ///
  /// In en, this message translates to:
  /// **'Clinic Management Web'**
  String get foundationDescription;

  /// No description provided for @foundationEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment: {name}'**
  String foundationEnvironment(String name);

  /// No description provided for @foundationPhase0.
  ///
  /// In en, this message translates to:
  /// **'Phase 0 foundation'**
  String get foundationPhase0;

  /// No description provided for @foundationOpenDesignSystem.
  ///
  /// In en, this message translates to:
  /// **'Open design system'**
  String get foundationOpenDesignSystem;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @authClinicAudience.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your clinic'**
  String get authClinicAudience;

  /// Registration page note. {brand} is EazyClinic (not translated).
  ///
  /// In en, this message translates to:
  /// **'Creating an account does not give access to a clinic. Access is granted by your clinic or by {brand}.'**
  String authClinicRegistrationNote(String brand);

  /// No description provided for @authClinicDeniedHint.
  ///
  /// In en, this message translates to:
  /// **'Your account is signed in but has not been given access to a clinic yet. Ask your clinic administrator to invite you.'**
  String get authClinicDeniedHint;

  /// No description provided for @statusFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get statusFull;

  /// No description provided for @statusReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get statusReadOnly;

  /// No description provided for @statusBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get statusBlocked;

  /// No description provided for @validationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required.'**
  String get validationPhoneRequired;

  /// No description provided for @validationPhoneNotMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter a mobile number: messages cannot be sent to a landline.'**
  String get validationPhoneNotMobile;

  /// {example} is a sample international number, shown left to right.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number. For another country, start with + and the country code (e.g. {example}).'**
  String validationPhoneInvalid(String example);

  /// No description provided for @validationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required.'**
  String get validationEmailRequired;

  /// No description provided for @apptNewDateLabel.
  ///
  /// In en, this message translates to:
  /// **'New date'**
  String get apptNewDateLabel;

  /// No description provided for @pendingAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic access waiting for you'**
  String get pendingAccessTitle;

  /// No description provided for @pendingAccessStaffHint.
  ///
  /// In en, this message translates to:
  /// **'A clinic added this email to its team. Accept to start working there, or decline if you do not recognise it.'**
  String get pendingAccessStaffHint;

  /// No description provided for @pendingAccessPatientHint.
  ///
  /// In en, this message translates to:
  /// **'A clinic registered you as a patient with this email. Accept to see your visits, prescriptions and reports from that clinic.'**
  String get pendingAccessPatientHint;

  /// No description provided for @pendingAccessAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get pendingAccessAccept;

  /// No description provided for @pendingAccessDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get pendingAccessDecline;

  /// No description provided for @pendingAccessDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline this clinic?'**
  String get pendingAccessDeclineTitle;

  /// No description provided for @pendingAccessDeclineMessage.
  ///
  /// In en, this message translates to:
  /// **'{clinic} will not get access to your account. The clinic can invite you again later.'**
  String pendingAccessDeclineMessage(String clinic);

  /// No description provided for @pendingAccessAccepted.
  ///
  /// In en, this message translates to:
  /// **'You are now connected to {clinic}.'**
  String pendingAccessAccepted(String clinic);

  /// No description provided for @pendingAccessDeclined.
  ///
  /// In en, this message translates to:
  /// **'Invitation declined.'**
  String get pendingAccessDeclined;

  /// No description provided for @pendingAccessActionFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Please try again.'**
  String get pendingAccessActionFailed;

  /// No description provided for @pendingAccessLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not check for clinic invitations.'**
  String get pendingAccessLoadFailed;

  /// No description provided for @pendingAccessUnnamedClinic.
  ///
  /// In en, this message translates to:
  /// **'A clinic'**
  String get pendingAccessUnnamedClinic;

  /// No description provided for @pendingAccessAsPatient.
  ///
  /// In en, this message translates to:
  /// **'As a patient'**
  String get pendingAccessAsPatient;

  /// No description provided for @pendingAccessAsRole.
  ///
  /// In en, this message translates to:
  /// **'As {role}'**
  String pendingAccessAsRole(String role);

  /// No description provided for @firstTimeHere.
  ///
  /// In en, this message translates to:
  /// **'First time here?'**
  String get firstTimeHere;

  /// No description provided for @setYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Set your password'**
  String get setYourPassword;

  /// No description provided for @patientNoAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Your clinic gives you access'**
  String get patientNoAccessTitle;

  /// No description provided for @patientNoAccessMessage.
  ///
  /// In en, this message translates to:
  /// **'EazyClinic accounts for patients are created by your clinic. Ask the clinic to add your email and give you app access, then use the email they send to set your password.'**
  String get patientNoAccessMessage;

  /// No description provided for @inviteDeliveryEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We emailed {email} a link to set a password. They then sign in with this email.'**
  String inviteDeliveryEmailSent(String email);

  /// No description provided for @inviteDeliveryExistingLogin.
  ///
  /// In en, this message translates to:
  /// **'{email} already has an EazyClinic login, so nothing was emailed. After signing in they see this request and must accept it.'**
  String inviteDeliveryExistingLogin(String email);

  /// No description provided for @inviteDeliveryNotSent.
  ///
  /// In en, this message translates to:
  /// **'No email was sent. Copy the link below and share it with {email}.'**
  String inviteDeliveryNotSent(String email);

  /// No description provided for @inviteDeliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'The email to {email} could not be sent. Copy the link below and share it, or use Resend later.'**
  String inviteDeliveryFailed(String email);

  /// No description provided for @inviteLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'Activation link (works once, only for this email):'**
  String get inviteLinkHelp;

  /// No description provided for @giveAppAccess.
  ///
  /// In en, this message translates to:
  /// **'Give app access'**
  String get giveAppAccess;

  /// No description provided for @giveAppAccessHelp.
  ///
  /// In en, this message translates to:
  /// **'Creates a login for this email and emails a link to set the password.'**
  String get giveAppAccessHelp;

  /// No description provided for @patientGiveAppAccessHelp.
  ///
  /// In en, this message translates to:
  /// **'Lets the patient use the EazyClinic patient app with this email. Adults only.'**
  String get patientGiveAppAccessHelp;

  /// No description provided for @appAccessNotGiven.
  ///
  /// In en, this message translates to:
  /// **'Saved, but app access was not given: {reason}'**
  String appAccessNotGiven(String reason);

  /// No description provided for @appAccessSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'App access'**
  String get appAccessSectionTitle;

  /// No description provided for @appAccessNone.
  ///
  /// In en, this message translates to:
  /// **'This patient does not use the app yet.'**
  String get appAccessNone;

  /// No description provided for @appAccessPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the patient to set a password or accept.'**
  String get appAccessPending;

  /// No description provided for @appAccessLinked.
  ///
  /// In en, this message translates to:
  /// **'Connected to the patient app.'**
  String get appAccessLinked;

  /// No description provided for @appAccessExpired.
  ///
  /// In en, this message translates to:
  /// **'The activation link expired. Resend to create a new one.'**
  String get appAccessExpired;

  /// No description provided for @appAccessDeclined.
  ///
  /// In en, this message translates to:
  /// **'The patient declined the connection.'**
  String get appAccessDeclined;

  /// No description provided for @appAccessRevoked.
  ///
  /// In en, this message translates to:
  /// **'App access was withdrawn before it was used.'**
  String get appAccessRevoked;

  /// No description provided for @appAccessResend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get appAccessResend;

  /// No description provided for @appAccessRevoke.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get appAccessRevoke;

  /// No description provided for @appAccessRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw app access?'**
  String get appAccessRevokeTitle;

  /// No description provided for @appAccessRevokeMessage.
  ///
  /// In en, this message translates to:
  /// **'The activation link stops working. The patient record is not changed.'**
  String get appAccessRevokeMessage;

  /// No description provided for @appAccessRevokedToast.
  ///
  /// In en, this message translates to:
  /// **'App access withdrawn.'**
  String get appAccessRevokedToast;

  /// No description provided for @appAccessNeedsEmail.
  ///
  /// In en, this message translates to:
  /// **'Add an email address to give app access.'**
  String get appAccessNeedsEmail;

  /// No description provided for @activateTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your EazyClinic login'**
  String get activateTitle;

  /// No description provided for @activateFor.
  ///
  /// In en, this message translates to:
  /// **'{email} · {clinic}'**
  String activateFor(String email, String clinic);

  /// No description provided for @activateChoosePassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a password for this login.'**
  String get activateChoosePassword;

  /// No description provided for @activateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get activateSubmit;

  /// No description provided for @activateDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Password set'**
  String get activateDoneTitle;

  /// No description provided for @activateDone.
  ///
  /// In en, this message translates to:
  /// **'Sign in with {email}. The first time, we ask you to confirm your email address.'**
  String activateDone(String email);

  /// No description provided for @activateSignInExisting.
  ///
  /// In en, this message translates to:
  /// **'This login already has a password. Sign in with {email} to continue.'**
  String activateSignInExisting(String email);

  /// No description provided for @activateInvalid.
  ///
  /// In en, this message translates to:
  /// **'This link is invalid or has expired. Ask your clinic for a new one.'**
  String get activateInvalid;

  /// No description provided for @activateWherePatient.
  ///
  /// In en, this message translates to:
  /// **'Open the EazyClinic Patient app and sign in.'**
  String get activateWherePatient;

  /// No description provided for @activateWhereDoctor.
  ///
  /// In en, this message translates to:
  /// **'Sign in with the EazyClinic Doctor app or Doctor Workspace on the web.'**
  String get activateWhereDoctor;

  /// No description provided for @activateGoToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Go to sign in'**
  String get activateGoToSignIn;

  /// No description provided for @navClinicPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get navClinicPlan;

  /// No description provided for @navPlanRequests.
  ///
  /// In en, this message translates to:
  /// **'Plan requests'**
  String get navPlanRequests;

  /// No description provided for @planDirectionUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get planDirectionUpgrade;

  /// No description provided for @planDirectionDowngrade.
  ///
  /// In en, this message translates to:
  /// **'Downgrade'**
  String get planDirectionDowngrade;

  /// No description provided for @planDirectionChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get planDirectionChange;

  /// No description provided for @clinicPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get clinicPlanTitle;

  /// No description provided for @clinicPlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What your plan includes, how much of it you use, and the plans you can move to.'**
  String get clinicPlanSubtitle;

  /// No description provided for @clinicPlanRestricted.
  ///
  /// In en, this message translates to:
  /// **'Your clinic\'s access is limited right now. You can still ask for another plan here.'**
  String get clinicPlanRestricted;

  /// No description provided for @clinicPlanPending.
  ///
  /// In en, this message translates to:
  /// **'Your request to move to {plan} was sent on {date}. The EazyClinic team will review it.'**
  String clinicPlanPending(String plan, String date);

  /// No description provided for @clinicPlanWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get clinicPlanWithdraw;

  /// No description provided for @clinicPlanWithdrawConfirm.
  ///
  /// In en, this message translates to:
  /// **'Withdraw your request to move to {plan}?'**
  String clinicPlanWithdrawConfirm(String plan);

  /// No description provided for @clinicPlanWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn'**
  String get clinicPlanWithdrawn;

  /// No description provided for @clinicPlanCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get clinicPlanCurrent;

  /// No description provided for @clinicPlanNone.
  ///
  /// In en, this message translates to:
  /// **'Your clinic has no plan at the moment. Choose one below and the EazyClinic team will set it up.'**
  String get clinicPlanNone;

  /// No description provided for @clinicPlanNoPlanName.
  ///
  /// In en, this message translates to:
  /// **'No plan'**
  String get clinicPlanNoPlanName;

  /// No description provided for @clinicPlanUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get clinicPlanUsage;

  /// No description provided for @clinicPlanOthers.
  ///
  /// In en, this message translates to:
  /// **'Other plans'**
  String get clinicPlanOthers;

  /// No description provided for @clinicPlanNoOthers.
  ///
  /// In en, this message translates to:
  /// **'No other plans are available right now.'**
  String get clinicPlanNoOthers;

  /// No description provided for @clinicPlanRequestUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Request upgrade'**
  String get clinicPlanRequestUpgrade;

  /// No description provided for @clinicPlanRequestDowngrade.
  ///
  /// In en, this message translates to:
  /// **'Request downgrade'**
  String get clinicPlanRequestDowngrade;

  /// No description provided for @clinicPlanRequestChange.
  ///
  /// In en, this message translates to:
  /// **'Request this plan'**
  String get clinicPlanRequestChange;

  /// No description provided for @clinicPlanExceeds.
  ///
  /// In en, this message translates to:
  /// **'You already use more than this plan allows: {limits}.'**
  String clinicPlanExceeds(String limits);

  /// No description provided for @clinicPlanLoses.
  ///
  /// In en, this message translates to:
  /// **'Not included in this plan: {features}.'**
  String clinicPlanLoses(String features);

  /// No description provided for @clinicPlanDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'{direction, select, upgrade{Request an upgrade} downgrade{Request a downgrade} other{Request a plan change}}'**
  String clinicPlanDialogTitle(String direction);

  /// No description provided for @clinicPlanDialogBody.
  ///
  /// In en, this message translates to:
  /// **'We will ask the EazyClinic team to move your clinic from {from} to {to}. Nothing changes until they approve it.'**
  String clinicPlanDialogBody(String from, String to);

  /// No description provided for @clinicPlanPaymentNote.
  ///
  /// In en, this message translates to:
  /// **'A plan change does not renew or pay for your subscription. The EazyClinic team will contact you about any payment.'**
  String get clinicPlanPaymentNote;

  /// No description provided for @clinicPlanNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Message to the EazyClinic team (optional)'**
  String get clinicPlanNoteLabel;

  /// No description provided for @clinicPlanSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get clinicPlanSend;

  /// No description provided for @clinicPlanSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent to the EazyClinic team'**
  String get clinicPlanSent;

  /// No description provided for @clinicPlanHistory.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get clinicPlanHistory;

  /// No description provided for @clinicPlanHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No plan change requests yet.'**
  String get clinicPlanHistoryEmpty;

  /// No description provided for @clinicPlanFromTo.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String clinicPlanFromTo(String from, String to);

  /// No description provided for @clinicPlanDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Note from the EazyClinic team: {note}'**
  String clinicPlanDecisionNote(String note);

  /// No description provided for @clinicPlanViewPlans.
  ///
  /// In en, this message translates to:
  /// **'View plans'**
  String get clinicPlanViewPlans;

  /// No description provided for @planRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan change requests'**
  String get planRequestsTitle;

  /// No description provided for @planRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinics asking to move to another plan. Approving changes the plan at once; payment is handled separately.'**
  String get planRequestsSubtitle;

  /// No description provided for @planRequestsNounMany.
  ///
  /// In en, this message translates to:
  /// **'requests'**
  String get planRequestsNounMany;

  /// No description provided for @planRequestsNounOne.
  ///
  /// In en, this message translates to:
  /// **'request'**
  String get planRequestsNounOne;

  /// No description provided for @planRequestsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No plan change requests'**
  String get planRequestsEmptyTitle;

  /// No description provided for @planRequestsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Requests that clinics send from their Plan page appear here.'**
  String get planRequestsEmptyMessage;

  /// No description provided for @planRequestRowSemantic.
  ///
  /// In en, this message translates to:
  /// **'Plan change request from {clinic}, {status}'**
  String planRequestRowSemantic(String clinic, String status);

  /// No description provided for @planRequestChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get planRequestChange;

  /// No description provided for @planRequestRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get planRequestRequestedBy;

  /// No description provided for @planRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get planRequestSent;

  /// No description provided for @planRequestDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'{clinic}: plan change'**
  String planRequestDetailTitle(String clinic);

  /// No description provided for @planRequestApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get planRequestApprove;

  /// No description provided for @planRequestReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get planRequestReject;

  /// No description provided for @planRequestApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve plan change'**
  String get planRequestApproveTitle;

  /// No description provided for @planRequestApproveBody.
  ///
  /// In en, this message translates to:
  /// **'{clinic} moves to {plan} now. Price, limits and features come from the plan; the subscription\'s status and dates stay as they are.'**
  String planRequestApproveBody(String clinic, String plan);

  /// No description provided for @planRequestNoteForClinic.
  ///
  /// In en, this message translates to:
  /// **'Note for the clinic (optional)'**
  String get planRequestNoteForClinic;

  /// No description provided for @planRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Plan changed'**
  String get planRequestApproved;

  /// No description provided for @planRequestRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject plan change'**
  String get planRequestRejectTitle;

  /// No description provided for @planRequestRejectMessage.
  ///
  /// In en, this message translates to:
  /// **'The clinic sees this reason on its Plan page.'**
  String get planRequestRejectMessage;

  /// No description provided for @planRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get planRequestRejected;

  /// No description provided for @planRequestPlanMoved.
  ///
  /// In en, this message translates to:
  /// **'The clinic\'s plan has changed since this request was sent.'**
  String get planRequestPlanMoved;

  /// No description provided for @planRequestExceedsWarn.
  ///
  /// In en, this message translates to:
  /// **'The clinic uses more than the requested plan allows ({limits}). Approving removes nothing, but new records of that kind are refused until usage is within the limit.'**
  String planRequestExceedsWarn(String limits);

  /// No description provided for @planRequestLosesWarn.
  ///
  /// In en, this message translates to:
  /// **'These features stop working for the clinic: {features}.'**
  String planRequestLosesWarn(String features);

  /// No description provided for @planRequestDetails.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get planRequestDetails;

  /// No description provided for @planRequestCurrentNow.
  ///
  /// In en, this message translates to:
  /// **'Plan now'**
  String get planRequestCurrentNow;

  /// No description provided for @planRequestRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested plan'**
  String get planRequestRequested;

  /// No description provided for @planRequestSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get planRequestSubscription;

  /// No description provided for @planRequestClinicNote.
  ///
  /// In en, this message translates to:
  /// **'Message from the clinic'**
  String get planRequestClinicNote;

  /// No description provided for @planRequestUsageNow.
  ///
  /// In en, this message translates to:
  /// **'Usage now against the requested plan'**
  String get planRequestUsageNow;

  /// No description provided for @planRequestUsageOf.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit}'**
  String planRequestUsageOf(String used, String limit);

  /// No description provided for @planRequestDecision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get planRequestDecision;

  /// No description provided for @platformStatPlanRequests.
  ///
  /// In en, this message translates to:
  /// **'Plan requests waiting'**
  String get platformStatPlanRequests;

  /// No description provided for @platformPlanRequestsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a decision: {count}'**
  String platformPlanRequestsWaiting(String count);

  /// No description provided for @backAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get backAgainToExit;

  /// No description provided for @platformNavSectionClinics.
  ///
  /// In en, this message translates to:
  /// **'Clinics'**
  String get platformNavSectionClinics;

  /// No description provided for @platformNavSectionPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans & billing'**
  String get platformNavSectionPlans;

  /// No description provided for @platformNavSectionPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platformNavSectionPlatform;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'hi', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
