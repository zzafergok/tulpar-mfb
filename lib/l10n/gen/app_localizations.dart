import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TULPAR-MFB'**
  String get appTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Refine your digital experience with architectural precision. Manage your account, visual themes, and localization.'**
  String get settingsHeroBody;

  /// No description provided for @settingsAccountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccountSectionTitle;

  /// No description provided for @settingsProfileName.
  ///
  /// In en, this message translates to:
  /// **'Julian Sterling'**
  String get settingsProfileName;

  /// No description provided for @settingsProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Premium Member since 2023'**
  String get settingsProfileSubtitle;

  /// No description provided for @settingsSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security & Privacy'**
  String get settingsSecurityTitle;

  /// No description provided for @settingsSecuritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Core safety defaults remain active'**
  String get settingsSecuritySubtitle;

  /// No description provided for @settingsThemeVisionSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme & Vision'**
  String get settingsThemeVisionSectionTitle;

  /// No description provided for @settingsThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Switch between light and dark modes'**
  String get settingsThemeHint;

  /// No description provided for @settingsLocaleHint.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get settingsLocaleHint;

  /// No description provided for @settingsNotificationsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsSectionTitle;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts for curated arrivals'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsInformationSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get settingsInformationSectionTitle;

  /// No description provided for @settingsTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get settingsTermsTitle;

  /// No description provided for @settingsPrivacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicyTitle;

  /// No description provided for @settingsDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteAccountTitle;

  /// No description provided for @settingsDeleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get settingsDeleteAccountConfirmTitle;

  /// No description provided for @settingsDeleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This action is permanent and will completely delete your account and associated data.'**
  String get settingsDeleteAccountConfirmMessage;

  /// No description provided for @settingsDeleteAccountConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get settingsDeleteAccountConfirmAction;

  /// No description provided for @settingsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settingsCancel;

  /// No description provided for @permissionRationaleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get permissionRationaleConfirm;

  /// No description provided for @permissionRationaleCancel.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get permissionRationaleCancel;

  /// No description provided for @settingsVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsVersionTitle;

  /// No description provided for @settingsLatestLabel.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get settingsLatestLabel;

  /// No description provided for @settingsResetLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset local preferences'**
  String get settingsResetLabel;

  /// No description provided for @settingsRuntimeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Runtime controls'**
  String get settingsRuntimeSectionTitle;

  /// No description provided for @settingsRuntimeMessage.
  ///
  /// In en, this message translates to:
  /// **'Flavor, demo data, and logging remain app concerns so feature modules stay generic.'**
  String get settingsRuntimeMessage;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'A newer version of the app is required to continue. Please update from the store and reopen the application.'**
  String get updateRequiredMessage;

  /// No description provided for @updateButton.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateButton;

  /// No description provided for @themeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSectionTitle;

  /// No description provided for @localeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Locale'**
  String get localeSectionTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @localeEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get localeEnglish;

  /// No description provided for @localeTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get localeTurkish;

  /// No description provided for @authTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Flutter Template'**
  String get authTitle;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your progress across all your devices seamlessly.'**
  String get authSubtitle;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOut;

  /// No description provided for @authGuestUser.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get authGuestUser;

  /// No description provided for @authTermsNotice.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our Terms of Service and Privacy Policy'**
  String get authTermsNotice;

  /// No description provided for @onboardingSlideOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Precision in Every Detail'**
  String get onboardingSlideOneTitle;

  /// No description provided for @onboardingSlideOneDescription.
  ///
  /// In en, this message translates to:
  /// **'Experience a world-class interface designed for the speed of 2026.'**
  String get onboardingSlideOneDescription;

  /// No description provided for @onboardingSlideTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Warmth Meets Technology'**
  String get onboardingSlideTwoTitle;

  /// No description provided for @onboardingSlideTwoDescription.
  ///
  /// In en, this message translates to:
  /// **'A human-centric design language that breathes freely on your screen.'**
  String get onboardingSlideTwoDescription;

  /// No description provided for @onboardingSlideThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to Begin?'**
  String get onboardingSlideThreeTitle;

  /// No description provided for @onboardingSlideThreeDescription.
  ///
  /// In en, this message translates to:
  /// **'Start with a production-grade foundation that teams can extend with confidence.'**
  String get onboardingSlideThreeDescription;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get homeGreeting;

  /// No description provided for @homeRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Template User'**
  String get homeRoleLabel;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Flutter Template'**
  String get homeWelcomeTitle;

  /// No description provided for @homeWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'This is your simplified production-grade starting point. Localized and platform-aware.'**
  String get homeWelcomeMessage;

  /// No description provided for @homeGridSystemTitle.
  ///
  /// In en, this message translates to:
  /// **'4-Column Grid System'**
  String get homeGridSystemTitle;

  /// No description provided for @homeGridSpanLabel.
  ///
  /// In en, this message translates to:
  /// **'Span 2'**
  String get homeGridSpanLabel;

  /// No description provided for @homeViewComponents.
  ///
  /// In en, this message translates to:
  /// **'View Components'**
  String get homeViewComponents;

  /// No description provided for @settingsPreferencesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferencesSectionTitle;

  /// No description provided for @settingsSupportSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupportSectionTitle;

  /// No description provided for @settingsHelpCenterTitle.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get settingsHelpCenterTitle;

  /// No description provided for @settingsRateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get settingsRateAppTitle;

  /// No description provided for @settingsAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutTitle;

  /// No description provided for @settingsResetAppStateTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset App State'**
  String get settingsResetAppStateTitle;

  /// No description provided for @settingsClearPreferencesValue.
  ///
  /// In en, this message translates to:
  /// **'Clear prefs'**
  String get settingsClearPreferencesValue;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsSegmentAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsSegmentAll;

  /// No description provided for @notificationsSegmentUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsSegmentUnread;

  /// No description provided for @notificationsShowcaseNotice.
  ///
  /// In en, this message translates to:
  /// **'Showcase only: using static demo data'**
  String get notificationsShowcaseNotice;

  /// No description provided for @notificationsPersonAlex.
  ///
  /// In en, this message translates to:
  /// **'Alex Rivera'**
  String get notificationsPersonAlex;

  /// No description provided for @notificationsPersonSarah.
  ///
  /// In en, this message translates to:
  /// **'Sarah Chen'**
  String get notificationsPersonSarah;

  /// No description provided for @notificationsPersonMarcus.
  ///
  /// In en, this message translates to:
  /// **'Marcus T.'**
  String get notificationsPersonMarcus;

  /// No description provided for @notificationsItemOneAction.
  ///
  /// In en, this message translates to:
  /// **' liked your presentation'**
  String get notificationsItemOneAction;

  /// No description provided for @notificationsItemOneTime.
  ///
  /// In en, this message translates to:
  /// **'2M AGO'**
  String get notificationsItemOneTime;

  /// No description provided for @notificationsItemOneSubtext.
  ///
  /// In en, this message translates to:
  /// **'\"The template direction is looking strong...\"'**
  String get notificationsItemOneSubtext;

  /// No description provided for @notificationsItemTwoAction.
  ///
  /// In en, this message translates to:
  /// **' shared a new file with you'**
  String get notificationsItemTwoAction;

  /// No description provided for @notificationsItemTwoTime.
  ///
  /// In en, this message translates to:
  /// **'1H AGO'**
  String get notificationsItemTwoTime;

  /// No description provided for @notificationsItemTwoSubtext.
  ///
  /// In en, this message translates to:
  /// **'starter_guidelines_v2.fig'**
  String get notificationsItemTwoSubtext;

  /// No description provided for @notificationsItemThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Alert: '**
  String get notificationsItemThreeTitle;

  /// No description provided for @notificationsItemThreeAction.
  ///
  /// In en, this message translates to:
  /// **'New login from Safari on Mac'**
  String get notificationsItemThreeAction;

  /// No description provided for @notificationsItemThreeTime.
  ///
  /// In en, this message translates to:
  /// **'4H AGO'**
  String get notificationsItemThreeTime;

  /// No description provided for @notificationsItemThreeSubtext.
  ///
  /// In en, this message translates to:
  /// **'San Francisco, United States'**
  String get notificationsItemThreeSubtext;

  /// No description provided for @notificationsItemFourAction.
  ///
  /// In en, this message translates to:
  /// **' mentioned you in a comment'**
  String get notificationsItemFourAction;

  /// No description provided for @notificationsItemFourTime.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get notificationsItemFourTime;

  /// No description provided for @notificationsItemFourSubtext.
  ///
  /// In en, this message translates to:
  /// **'@template can we check the contrast here?'**
  String get notificationsItemFourSubtext;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve cleared your inbox. No new notifications to display at this time.'**
  String get notificationsEmptySubtitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @pullToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh'**
  String get pullToRefresh;

  /// No description provided for @enabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabledLabel;

  /// No description provided for @disabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabledLabel;

  /// No description provided for @flavorLabel.
  ///
  /// In en, this message translates to:
  /// **'Flavor'**
  String get flavorLabel;

  /// No description provided for @loggingLabel.
  ///
  /// In en, this message translates to:
  /// **'Logging'**
  String get loggingLabel;

  /// No description provided for @useDemoDataLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo data'**
  String get useDemoDataLabel;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @profileTabPosts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get profileTabPosts;

  /// No description provided for @profileTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get profileTabCompleted;

  /// No description provided for @profileTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get profileTabSaved;

  /// No description provided for @profileStatProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get profileStatProjects;

  /// No description provided for @profileStatActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get profileStatActivities;

  /// No description provided for @profileStatScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get profileStatScore;

  /// No description provided for @profilePlaceholderHandle.
  ///
  /// In en, this message translates to:
  /// **'@template_ops'**
  String get profilePlaceholderHandle;

  /// No description provided for @profilePlaceholderName.
  ///
  /// In en, this message translates to:
  /// **'Template Lead'**
  String get profilePlaceholderName;

  /// No description provided for @profileActivityOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode System Architecture'**
  String get profileActivityOneTitle;

  /// No description provided for @profileActivityOneTime.
  ///
  /// In en, this message translates to:
  /// **'2H AGO'**
  String get profileActivityOneTime;

  /// No description provided for @profileActivityOneDescription.
  ///
  /// In en, this message translates to:
  /// **'Refined the surface hierarchy for the template showcase.'**
  String get profileActivityOneDescription;

  /// No description provided for @profileActivityTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Bento Grid Optimization'**
  String get profileActivityTwoTitle;

  /// No description provided for @profileActivityTwoTime.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get profileActivityTwoTime;

  /// No description provided for @profileActivityTwoDescription.
  ///
  /// In en, this message translates to:
  /// **'Improved the aspect ratio responsiveness for mobile viewports.'**
  String get profileActivityTwoDescription;

  /// No description provided for @profileActivityThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Precision Typo Audit'**
  String get profileActivityThreeTitle;

  /// No description provided for @profileActivityThreeTime.
  ///
  /// In en, this message translates to:
  /// **'3D AGO'**
  String get profileActivityThreeTime;

  /// No description provided for @profileActivityThreeDescription.
  ///
  /// In en, this message translates to:
  /// **'Verified contrast ratios for monospaced text on all sunken surfaces.'**
  String get profileActivityThreeDescription;

  /// No description provided for @profileActivityFourTitle.
  ///
  /// In en, this message translates to:
  /// **'Ambient Occlusion Refactor'**
  String get profileActivityFourTitle;

  /// No description provided for @profileActivityFourTime.
  ///
  /// In en, this message translates to:
  /// **'1W AGO'**
  String get profileActivityFourTime;

  /// No description provided for @profileActivityFourDescription.
  ///
  /// In en, this message translates to:
  /// **'Replaced standard drop shadows with tinted accent blurs.'**
  String get profileActivityFourDescription;

  /// No description provided for @localeControllerUnsupportedWarning.
  ///
  /// In en, this message translates to:
  /// **'Unsupported locale \"{code}\" found. Falling back to \"{fallback}\".'**
  String localeControllerUnsupportedWarning(String code, String fallback);

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get paywallTitle;

  /// No description provided for @paywallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock all premium features and supercharge your experience.'**
  String get paywallSubtitle;

  /// No description provided for @paywallFeatureUnlimitedAccess.
  ///
  /// In en, this message translates to:
  /// **'Unlimited access to all features'**
  String get paywallFeatureUnlimitedAccess;

  /// No description provided for @paywallFeatureCloudSync.
  ///
  /// In en, this message translates to:
  /// **'Real-time cloud backup & synchronization'**
  String get paywallFeatureCloudSync;

  /// No description provided for @paywallFeaturePrioritySupport.
  ///
  /// In en, this message translates to:
  /// **'24/7 Priority support & early updates'**
  String get paywallFeaturePrioritySupport;

  /// No description provided for @paywallSubscribeButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get paywallSubscribeButton;

  /// No description provided for @paywallPurchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Subscription activated successfully!'**
  String get paywallPurchaseSuccess;

  /// No description provided for @paywallPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase could not be completed.'**
  String get paywallPurchaseFailed;

  /// No description provided for @paywallRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get paywallRestorePurchases;

  /// No description provided for @paywallRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored successfully.'**
  String get paywallRestoreSuccess;

  /// No description provided for @paywallRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'No active purchases found to restore.'**
  String get paywallRestoreFailed;

  /// No description provided for @paywallLegalNotice.
  ///
  /// In en, this message translates to:
  /// **'Subscription auto-renews unless cancelled. By continuing, you agree to our Terms and Privacy Policy.'**
  String get paywallLegalNotice;

  /// No description provided for @offlineBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Some features may be limited.'**
  String get offlineBannerMessage;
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
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
