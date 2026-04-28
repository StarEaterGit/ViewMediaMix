import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'ViewMediaMix'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue.'**
  String get loginSubtitle;

  /// No description provided for @registrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registrationTitle;

  /// No description provided for @registrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start with your email and we will send a code.'**
  String get registrationSubtitle;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your email.'**
  String get verifyEmailSubtitle;

  /// No description provided for @createPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get createPasswordTitle;

  /// No description provided for @createPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set a strong password for your account.'**
  String get createPasswordSubtitle;

  /// No description provided for @passwordResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get passwordResetTitle;

  /// No description provided for @passwordResetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we will send a reset code.'**
  String get passwordResetSubtitle;

  /// No description provided for @verifyCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your code'**
  String get verifyCodeTitle;

  /// No description provided for @verifyCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste or type the 6-digit code.'**
  String get verifyCodeSubtitle;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new password and continue.'**
  String get newPasswordSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInButton;

  /// No description provided for @sendCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCodeButton;

  /// No description provided for @verifyCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get verifyCodeButton;

  /// No description provided for @completeRegistrationButton.
  ///
  /// In en, this message translates to:
  /// **'Complete registration'**
  String get completeRegistrationButton;

  /// No description provided for @sendResetCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Send reset code'**
  String get sendResetCodeButton;

  /// No description provided for @saveNewPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Save new password'**
  String get saveNewPasswordButton;

  /// No description provided for @resendCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCodeButton;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToLogin;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountYet;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create one'**
  String get createAccount;

  /// No description provided for @completeProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get completeProfileTitle;

  /// No description provided for @completeProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This step is required before entering the app.'**
  String get completeProfileSubtitle;

  /// No description provided for @nicknameLabel.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nicknameLabel;

  /// No description provided for @nicknameHint.
  ///
  /// In en, this message translates to:
  /// **'Only letters, numbers, dot and underscore'**
  String get nicknameHint;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @birthDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get birthDateLabel;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @avatarCanBeAddedLater.
  ///
  /// In en, this message translates to:
  /// **'You can add an avatar later in profile settings.'**
  String get avatarCanBeAddedLater;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get fillAllFields;

  /// No description provided for @signOutButton.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOutButton;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System theme'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get themeDark;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'You need to sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get errorInvalidVerificationCode;

  /// No description provided for @errorVerificationExpired.
  ///
  /// In en, this message translates to:
  /// **'The verification code has expired.'**
  String get errorVerificationExpired;

  /// No description provided for @errorNicknameTaken.
  ///
  /// In en, this message translates to:
  /// **'This nickname is already taken.'**
  String get errorNicknameTaken;

  /// No description provided for @errorNicknameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Nickname format is invalid.'**
  String get errorNicknameInvalid;

  /// No description provided for @errorCountryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Country is invalid.'**
  String get errorCountryInvalid;

  /// No description provided for @errorBirthDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Birth date is invalid.'**
  String get errorBirthDateInvalid;

  /// No description provided for @errorPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get errorPasswordsDoNotMatch;

  /// No description provided for @homeScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeScreenTitle;

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @searchTab.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTab;

  /// No description provided for @recommendationsTab.
  ///
  /// In en, this message translates to:
  /// **'Picks'**
  String get recommendationsTab;

  /// No description provided for @listsTab.
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get listsTab;

  /// No description provided for @profileTab.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTab;

  /// No description provided for @homeSectionTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending now'**
  String get homeSectionTrending;

  /// No description provided for @homeSectionNewGames.
  ///
  /// In en, this message translates to:
  /// **'New games'**
  String get homeSectionNewGames;

  /// No description provided for @homeSectionNewMovies.
  ///
  /// In en, this message translates to:
  /// **'New movies'**
  String get homeSectionNewMovies;

  /// No description provided for @homeSectionNewBooks.
  ///
  /// In en, this message translates to:
  /// **'New books'**
  String get homeSectionNewBooks;

  /// No description provided for @homeSectionNewAnime.
  ///
  /// In en, this message translates to:
  /// **'New anime'**
  String get homeSectionNewAnime;

  /// No description provided for @comingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonTitle;

  /// No description provided for @comingSoonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This screen is already reserved for future features.'**
  String get comingSoonSubtitle;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @quickSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick settings'**
  String get quickSettingsTitle;

  /// No description provided for @quickSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Temporarily available on the home screen. Later they will move to a dedicated tab.'**
  String get quickSettingsSubtitle;

  /// No description provided for @noMediaAvailable.
  ///
  /// In en, this message translates to:
  /// **'No media available yet'**
  String get noMediaAvailable;

  /// No description provided for @mediaActionViewed.
  ///
  /// In en, this message translates to:
  /// **'Mark as viewed'**
  String get mediaActionViewed;

  /// No description provided for @mediaActionViewedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add to history and save viewing state'**
  String get mediaActionViewedSubtitle;

  /// No description provided for @mediaActionViewedDone.
  ///
  /// In en, this message translates to:
  /// **'Marked as viewed'**
  String get mediaActionViewedDone;

  /// No description provided for @mediaActionAddToList.
  ///
  /// In en, this message translates to:
  /// **'Add to list'**
  String get mediaActionAddToList;

  /// No description provided for @mediaActionAddToListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save to one of your lists'**
  String get mediaActionAddToListSubtitle;

  /// No description provided for @mediaActionAddToListDone.
  ///
  /// In en, this message translates to:
  /// **'Added to list'**
  String get mediaActionAddToListDone;

  /// No description provided for @mediaActionRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get mediaActionRate;

  /// No description provided for @mediaActionRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set a rating from 1 to 5'**
  String get mediaActionRateSubtitle;

  /// No description provided for @mediaActionRateDone.
  ///
  /// In en, this message translates to:
  /// **'Rating saved'**
  String get mediaActionRateDone;

  /// No description provided for @mediaActionClearRating.
  ///
  /// In en, this message translates to:
  /// **'Clear rating'**
  String get mediaActionClearRating;

  /// No description provided for @mediaActionHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get mediaActionHide;

  /// No description provided for @mediaActionHideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from catalog and feeds'**
  String get mediaActionHideSubtitle;

  /// No description provided for @mediaActionHideDone.
  ///
  /// In en, this message translates to:
  /// **'Media hidden'**
  String get mediaActionHideDone;

  /// No description provided for @mediaActionExclude.
  ///
  /// In en, this message translates to:
  /// **'Don\'t recommend'**
  String get mediaActionExclude;

  /// No description provided for @mediaActionExcludeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Exclude from future recommendations'**
  String get mediaActionExcludeSubtitle;

  /// No description provided for @mediaActionExcludeDone.
  ///
  /// In en, this message translates to:
  /// **'Excluded from recommendations'**
  String get mediaActionExcludeDone;

  /// No description provided for @librarySectionUserLists.
  ///
  /// In en, this message translates to:
  /// **'Your lists'**
  String get librarySectionUserLists;

  /// No description provided for @librarySectionUserListsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Custom collections you created'**
  String get librarySectionUserListsSubtitle;

  /// No description provided for @librarySectionRatings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get librarySectionRatings;

  /// No description provided for @librarySectionRatingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grouped by your ratings from 1 to 5'**
  String get librarySectionRatingsSubtitle;

  /// No description provided for @librarySectionTypes.
  ///
  /// In en, this message translates to:
  /// **'Media types'**
  String get librarySectionTypes;

  /// No description provided for @librarySectionTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grouped by media type'**
  String get librarySectionTypesSubtitle;

  /// No description provided for @libraryChooseSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a section and open a group.'**
  String get libraryChooseSectionHint;

  /// No description provided for @libraryEmptyBucket.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get libraryEmptyBucket;

  /// No description provided for @libraryEmptyLists.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any custom lists yet.'**
  String get libraryEmptyLists;

  /// No description provided for @libraryCreateListButton.
  ///
  /// In en, this message translates to:
  /// **'Create list'**
  String get libraryCreateListButton;

  /// No description provided for @libraryCreateListTitle.
  ///
  /// In en, this message translates to:
  /// **'New list'**
  String get libraryCreateListTitle;

  /// No description provided for @libraryRenameListTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename list'**
  String get libraryRenameListTitle;

  /// No description provided for @libraryListNameLabel.
  ///
  /// In en, this message translates to:
  /// **'List name'**
  String get libraryListNameLabel;

  /// No description provided for @libraryListCreated.
  ///
  /// In en, this message translates to:
  /// **'List created'**
  String get libraryListCreated;

  /// No description provided for @libraryListRenamed.
  ///
  /// In en, this message translates to:
  /// **'List renamed'**
  String get libraryListRenamed;

  /// No description provided for @libraryListDeleted.
  ///
  /// In en, this message translates to:
  /// **'List deleted'**
  String get libraryListDeleted;

  /// No description provided for @libraryDeleteListTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete list?'**
  String get libraryDeleteListTitle;

  /// No description provided for @libraryDeleteListMessage.
  ///
  /// In en, this message translates to:
  /// **'The list \"{name}\" will be permanently deleted.'**
  String libraryDeleteListMessage(Object name);

  /// No description provided for @favoriteListTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoriteListTitle;

  /// No description provided for @createButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createButton;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @renameButton.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @errorListInvalidName.
  ///
  /// In en, this message translates to:
  /// **'List name must be between 2 and 40 characters.'**
  String get errorListInvalidName;

  /// No description provided for @errorListNameTaken.
  ///
  /// In en, this message translates to:
  /// **'A list with this name already exists.'**
  String get errorListNameTaken;

  /// No description provided for @errorListNotFound.
  ///
  /// In en, this message translates to:
  /// **'List not found.'**
  String get errorListNotFound;

  /// No description provided for @errorListInvalidId.
  ///
  /// In en, this message translates to:
  /// **'Invalid list id.'**
  String get errorListInvalidId;

  /// No description provided for @mediaActionRemoveFromList.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get mediaActionRemoveFromList;

  /// No description provided for @mediaActionRemoveFromListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from “{listTitle}”'**
  String mediaActionRemoveFromListSubtitle(Object listTitle);

  /// No description provided for @mediaActionRemoveFromListDone.
  ///
  /// In en, this message translates to:
  /// **'Removed from list'**
  String get mediaActionRemoveFromListDone;

  /// No description provided for @shareButton.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButton;

  /// No description provided for @ratingDragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag across the stars or tap the score you want'**
  String get ratingDragHint;

  /// No description provided for @ratingChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a rating'**
  String get ratingChooseHint;

  /// No description provided for @ratingSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save rating'**
  String get ratingSaveButton;

  /// No description provided for @ratingValue1.
  ///
  /// In en, this message translates to:
  /// **'Very weak'**
  String get ratingValue1;

  /// No description provided for @ratingValue2.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get ratingValue2;

  /// No description provided for @ratingValue3.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get ratingValue3;

  /// No description provided for @ratingValue4.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get ratingValue4;

  /// No description provided for @ratingValue5.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ratingValue5;

  /// No description provided for @mediaDetailAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get mediaDetailAboutTitle;

  /// No description provided for @mediaDetailSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to watch / sources'**
  String get mediaDetailSourcesTitle;

  /// No description provided for @mediaDetailReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get mediaDetailReadMore;

  /// No description provided for @mediaDetailReadLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get mediaDetailReadLess;

  /// No description provided for @mediaDetailNoDescription.
  ///
  /// In en, this message translates to:
  /// **'Description is not available yet.'**
  String get mediaDetailNoDescription;

  /// No description provided for @mediaDetailOpenSourceButton.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get mediaDetailOpenSourceButton;

  /// No description provided for @mediaDetailOpenSourceFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link.'**
  String get mediaDetailOpenSourceFailed;

  /// No description provided for @mediaDetailRatingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ratings'**
  String mediaDetailRatingsCount(Object count);

  /// No description provided for @mediaDetailCommentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} comments'**
  String mediaDetailCommentsCount(Object count);

  /// No description provided for @mediaDetailAgeChip.
  ///
  /// In en, this message translates to:
  /// **'{age}+'**
  String mediaDetailAgeChip(Object age);

  /// No description provided for @mediaDetailMyRatingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get mediaDetailMyRatingTitle;

  /// No description provided for @mediaDetailMyRatingHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate this media quickly'**
  String get mediaDetailMyRatingHint;

  /// No description provided for @mediaDetailClearMyRating.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get mediaDetailClearMyRating;

  /// No description provided for @mediaDetailRateButton.
  ///
  /// In en, this message translates to:
  /// **'Open rating picker'**
  String get mediaDetailRateButton;

  /// No description provided for @mediaCommentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get mediaCommentsTitle;

  /// No description provided for @mediaCommentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get mediaCommentsEmpty;

  /// No description provided for @mediaCommentFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Write a comment…'**
  String get mediaCommentFieldHint;

  /// No description provided for @mediaCommentReplyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String mediaCommentReplyingTo(Object name);

  /// No description provided for @mediaCommentEditingLabel.
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get mediaCommentEditingLabel;

  /// No description provided for @mediaCommentSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get mediaCommentSendButton;

  /// No description provided for @mediaCommentSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get mediaCommentSaveButton;

  /// No description provided for @mediaCommentReplyButton.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get mediaCommentReplyButton;

  /// No description provided for @mediaCommentEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get mediaCommentEditButton;

  /// No description provided for @mediaCommentDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get mediaCommentDeleteButton;

  /// No description provided for @mediaCommentDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete comment?'**
  String get mediaCommentDeleteConfirmTitle;

  /// No description provided for @mediaCommentDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The comment will be hidden, but the discussion thread will remain.'**
  String get mediaCommentDeleteConfirmMessage;

  /// No description provided for @mediaCommentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted'**
  String get mediaCommentDeleted;

  /// No description provided for @mediaCommentDeletedDone.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted'**
  String get mediaCommentDeletedDone;

  /// No description provided for @mediaCommentEditedLabel.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get mediaCommentEditedLabel;

  /// No description provided for @mediaCommentSpoilerToggle.
  ///
  /// In en, this message translates to:
  /// **'Contains spoiler'**
  String get mediaCommentSpoilerToggle;

  /// No description provided for @mediaCommentRevealSpoiler.
  ///
  /// In en, this message translates to:
  /// **'Reveal spoiler'**
  String get mediaCommentRevealSpoiler;

  /// No description provided for @errorCommentInvalidId.
  ///
  /// In en, this message translates to:
  /// **'Invalid comment id.'**
  String get errorCommentInvalidId;

  /// No description provided for @errorCommentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Comment not found.'**
  String get errorCommentNotFound;

  /// No description provided for @errorCommentForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission for this action.'**
  String get errorCommentForbidden;

  /// No description provided for @errorCommentInvalidBody.
  ///
  /// In en, this message translates to:
  /// **'Comment must be between 1 and 2000 characters.'**
  String get errorCommentInvalidBody;

  /// No description provided for @mediaCommentShowReplies.
  ///
  /// In en, this message translates to:
  /// **'Show replies ({count})'**
  String mediaCommentShowReplies(Object count);

  /// No description provided for @mediaCommentHideReplies.
  ///
  /// In en, this message translates to:
  /// **'Hide replies'**
  String get mediaCommentHideReplies;

  /// No description provided for @errorCommentReviewExists.
  ///
  /// In en, this message translates to:
  /// **'You have already posted a review for this media.'**
  String get errorCommentReviewExists;

  /// No description provided for @searchFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title, alias, franchise'**
  String get searchFieldHint;

  /// No description provided for @searchFilterButton.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get searchFilterButton;

  /// No description provided for @searchSortPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get searchSortPopular;

  /// No description provided for @searchSortNewest.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get searchSortNewest;

  /// No description provided for @searchSortRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get searchSortRating;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try changing the query or relaxing filters.'**
  String get searchEmptySubtitle;

  /// No description provided for @searchFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get searchFiltersTitle;

  /// No description provided for @searchFiltersTypes.
  ///
  /// In en, this message translates to:
  /// **'Media types'**
  String get searchFiltersTypes;

  /// No description provided for @searchFiltersGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get searchFiltersGenres;

  /// No description provided for @searchFiltersYears.
  ///
  /// In en, this message translates to:
  /// **'Release year'**
  String get searchFiltersYears;

  /// No description provided for @searchFiltersRating.
  ///
  /// In en, this message translates to:
  /// **'Minimum rating'**
  String get searchFiltersRating;

  /// No description provided for @searchFiltersAge.
  ///
  /// In en, this message translates to:
  /// **'Age restriction'**
  String get searchFiltersAge;

  /// No description provided for @searchApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get searchApplyFilters;

  /// No description provided for @searchResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get searchResetFilters;

  /// No description provided for @searchFilterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get searchFilterAny;

  /// No description provided for @searchGenresFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Find genre'**
  String get searchGenresFieldHint;

  /// No description provided for @searchFilterMinRatingChip.
  ///
  /// In en, this message translates to:
  /// **'From {value}'**
  String searchFilterMinRatingChip(Object value);

  /// No description provided for @searchFilterAgeChip.
  ///
  /// In en, this message translates to:
  /// **'Up to {age}+'**
  String searchFilterAgeChip(Object age);

  /// No description provided for @profileAnonymousTitle.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get profileAnonymousTitle;

  /// No description provided for @profileAvatarUpdated.
  ///
  /// In en, this message translates to:
  /// **'Avatar updated'**
  String get profileAvatarUpdated;

  /// No description provided for @profileAvatarRemoved.
  ///
  /// In en, this message translates to:
  /// **'Avatar removed'**
  String get profileAvatarRemoved;

  /// No description provided for @profileChangeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get profileChangeAvatar;

  /// No description provided for @profileRemoveAvatar.
  ///
  /// In en, this message translates to:
  /// **'Remove avatar'**
  String get profileRemoveAvatar;

  /// No description provided for @profileAgeValue.
  ///
  /// In en, this message translates to:
  /// **'{age} years'**
  String profileAgeValue(Object age);

  /// No description provided for @profileAccountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccountSectionTitle;

  /// No description provided for @profileAppSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get profileAppSectionTitle;

  /// No description provided for @profileAppSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme and interface language for this device and your profile'**
  String get profileAppSectionSubtitle;

  /// No description provided for @profileThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileThemeTitle;

  /// No description provided for @profileLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Interface language'**
  String get profileLanguageTitle;

  /// No description provided for @profileContentSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Content & recommendations'**
  String get profileContentSectionTitle;

  /// No description provided for @profileContentSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage sensitive content and personalization'**
  String get profileContentSectionSubtitle;

  /// No description provided for @profileSensitiveContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensitive content'**
  String get profileSensitiveContentTitle;

  /// No description provided for @profileSensitiveContentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show sensitive genres in catalog and details'**
  String get profileSensitiveContentSubtitle;

  /// No description provided for @profileRecommendationAlgorithmTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommendation algorithm'**
  String get profileRecommendationAlgorithmTitle;

  /// No description provided for @profileRecommendationAlgorithmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Will affect the future recommendations tab'**
  String get profileRecommendationAlgorithmSubtitle;

  /// No description provided for @profileRecommendationAlgorithmAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get profileRecommendationAlgorithmAuto;

  /// No description provided for @profileRecommendationAlgorithmPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get profileRecommendationAlgorithmPopular;

  /// No description provided for @profileRecommendationAlgorithmTaste.
  ///
  /// In en, this message translates to:
  /// **'Taste profile'**
  String get profileRecommendationAlgorithmTaste;

  /// No description provided for @profileHiddenTitle.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get profileHiddenTitle;

  /// No description provided for @profileHiddenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Media hidden from catalog and feeds'**
  String get profileHiddenSubtitle;

  /// No description provided for @profileExcludedTitle.
  ///
  /// In en, this message translates to:
  /// **'Excluded from recommendations'**
  String get profileExcludedTitle;

  /// No description provided for @profileExcludedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'These items will not appear in recommendations'**
  String get profileExcludedSubtitle;

  /// No description provided for @profileHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Viewing history'**
  String get profileHistoryTitle;

  /// No description provided for @profileHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recently opened and viewed media'**
  String get profileHistorySubtitle;

  /// No description provided for @profileActivitySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get profileActivitySectionTitle;

  /// No description provided for @profileActivitySectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your app activity'**
  String get profileActivitySectionSubtitle;

  /// No description provided for @profileUnhideAction.
  ///
  /// In en, this message translates to:
  /// **'Show again'**
  String get profileUnhideAction;

  /// No description provided for @profileIncludeInRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Return to recommendations'**
  String get profileIncludeInRecommendations;

  /// No description provided for @profileLogoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get profileLogoutTitle;

  /// No description provided for @profileLogoutMessage.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in at any time.'**
  String get profileLogoutMessage;

  /// No description provided for @profileLogoutTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of the current session on this device'**
  String get profileLogoutTileSubtitle;

  /// No description provided for @recommendationAlgorithmLabel.
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get recommendationAlgorithmLabel;

  /// No description provided for @recommendationAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get recommendationAllTypes;

  /// No description provided for @recommendationRefreshButton.
  ///
  /// In en, this message translates to:
  /// **'Refresh feed'**
  String get recommendationRefreshButton;

  /// No description provided for @recommendationClearButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get recommendationClearButton;

  /// No description provided for @recommendationClearDone.
  ///
  /// In en, this message translates to:
  /// **'Recommendations cleared'**
  String get recommendationClearDone;

  /// No description provided for @recommendationEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No more recommendations'**
  String get recommendationEmptyTitle;

  /// No description provided for @recommendationEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'There are no more recommendations for the selected types right now.'**
  String get recommendationEmptySubtitle;

  /// No description provided for @recommendationReloadButton.
  ///
  /// In en, this message translates to:
  /// **'Build again'**
  String get recommendationReloadButton;

  /// No description provided for @recommendationHintSwipeHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Swipe horizontally to move to the next recommendation'**
  String get recommendationHintSwipeHorizontal;

  /// No description provided for @recommendationHintSwipeVertical.
  ///
  /// In en, this message translates to:
  /// **'Swipe vertically to rate from 1 to 5 and move on immediately'**
  String get recommendationHintSwipeVertical;

  /// No description provided for @recommendationCardSkip.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get recommendationCardSkip;

  /// No description provided for @recommendationCardRate.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get recommendationCardRate;

  /// No description provided for @recommendationReasonPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get recommendationReasonPopular;

  /// No description provided for @recommendationReasonHighRated.
  ///
  /// In en, this message translates to:
  /// **'Highly rated'**
  String get recommendationReasonHighRated;

  /// No description provided for @recommendationReasonNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get recommendationReasonNew;

  /// No description provided for @errorRecommendationInvalidId.
  ///
  /// In en, this message translates to:
  /// **'Invalid recommendation id.'**
  String get errorRecommendationInvalidId;

  /// No description provided for @errorRecommendationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Recommendation not found.'**
  String get errorRecommendationNotFound;

  /// No description provided for @recommendationTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'Types for recommendations'**
  String get recommendationTypesTitle;

  /// No description provided for @recommendationTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which media types should appear in recommendations'**
  String get recommendationTypesSubtitle;

  /// No description provided for @recommendationDebugClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear recommendations'**
  String get recommendationDebugClearTooltip;

  /// No description provided for @recommendationEmptyDebugHint.
  ///
  /// In en, this message translates to:
  /// **'For testing, you can clear recommendations with the button in the bottom-right corner.'**
  String get recommendationEmptyDebugHint;

  /// No description provided for @recommendationTypesOpenButton.
  ///
  /// In en, this message translates to:
  /// **'Choose types'**
  String get recommendationTypesOpenButton;

  /// No description provided for @recommendationTypesSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Types for recommendations'**
  String get recommendationTypesSheetTitle;

  /// No description provided for @recommendationTypesSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can choose multiple types. If none are selected, recommendations from all types will be shown.'**
  String get recommendationTypesSheetSubtitle;

  /// No description provided for @recommendationTypesApplyButton.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get recommendationTypesApplyButton;

  /// No description provided for @recommendationTypesResetButton.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get recommendationTypesResetButton;

  /// No description provided for @searchFilterYearFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get searchFilterYearFrom;

  /// No description provided for @searchFilterYearTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get searchFilterYearTo;

  /// No description provided for @searchFilterYearExactHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the values to choose an exact year'**
  String get searchFilterYearExactHint;

  /// No description provided for @searchFilterPickYearTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a year'**
  String get searchFilterPickYearTitle;

  /// No description provided for @profileCountryPickerHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your country'**
  String get profileCountryPickerHint;

  /// No description provided for @profileBirthDateManualHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the date manually in DD.MM.YYYY format'**
  String get profileBirthDateManualHint;

  /// No description provided for @appUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Service temporarily unavailable'**
  String get appUnavailableTitle;

  /// No description provided for @appUnavailableNetworkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The app can\'t reach the server right now. There may be maintenance in progress or the connection is temporarily unstable.'**
  String get appUnavailableNetworkSubtitle;

  /// No description provided for @appUnavailableGenericSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while starting the app. Please try again a little later.'**
  String get appUnavailableGenericSubtitle;

  /// No description provided for @appUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'We’re already working to restore everything.'**
  String get appUnavailableHint;

  /// No description provided for @errorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service is temporarily unavailable. Please try again a little later.'**
  String get errorServiceUnavailable;

  /// No description provided for @profileAiSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get profileAiSectionTitle;

  /// No description provided for @profileAiSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect providers and models for personal AI workflows.'**
  String get profileAiSectionSubtitle;

  /// No description provided for @profileAiAddProvider.
  ///
  /// In en, this message translates to:
  /// **'Add provider'**
  String get profileAiAddProvider;

  /// No description provided for @profileAiEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing connected yet'**
  String get profileAiEmptyTitle;

  /// No description provided for @profileAiEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add OpenRouter, OpenAI, YandexGPT, or another provider to use AI in recommendations and lists.'**
  String get profileAiEmptySubtitle;

  /// No description provided for @profileAiProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get profileAiProviderLabel;

  /// No description provided for @profileAiModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get profileAiModelLabel;

  /// No description provided for @profileAiApiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get profileAiApiKeyLabel;

  /// No description provided for @profileAiBaseUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Base URL'**
  String get profileAiBaseUrlLabel;

  /// No description provided for @profileAiFolderIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder ID'**
  String get profileAiFolderIdLabel;

  /// No description provided for @profileAiAdditionalInstructionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional instructions'**
  String get profileAiAdditionalInstructionsLabel;

  /// No description provided for @profileAiEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get profileAiEnabledLabel;

  /// No description provided for @profileAiDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Use as default'**
  String get profileAiDefaultLabel;

  /// No description provided for @profileAiSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save config'**
  String get profileAiSaveButton;

  /// No description provided for @profileAiDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete config'**
  String get profileAiDeleteButton;

  /// No description provided for @profileAiTestButton.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get profileAiTestButton;

  /// No description provided for @profileAiConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get profileAiConfigured;

  /// No description provided for @profileAiNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get profileAiNotConfigured;

  /// No description provided for @profileAiSecretHint.
  ///
  /// In en, this message translates to:
  /// **'Secrets are stored securely and are not shown after saving.'**
  String get profileAiSecretHint;

  /// No description provided for @errorAiInvalidProvider.
  ///
  /// In en, this message translates to:
  /// **'Invalid AI provider.'**
  String get errorAiInvalidProvider;

  /// No description provided for @errorAiInvalidModel.
  ///
  /// In en, this message translates to:
  /// **'Invalid AI model.'**
  String get errorAiInvalidModel;

  /// No description provided for @errorAiInvalidSecret.
  ///
  /// In en, this message translates to:
  /// **'Check the AI provider API key.'**
  String get errorAiInvalidSecret;

  /// No description provided for @errorAiConfigNotFound.
  ///
  /// In en, this message translates to:
  /// **'AI configuration was not found.'**
  String get errorAiConfigNotFound;

  /// No description provided for @errorAiProviderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'AI provider is not configured.'**
  String get errorAiProviderNotConfigured;

  /// No description provided for @errorAiTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to test AI connection.'**
  String get errorAiTestFailed;

  /// No description provided for @profileAiConnectionModeServerProxy.
  ///
  /// In en, this message translates to:
  /// **'Via server'**
  String get profileAiConnectionModeServerProxy;

  /// No description provided for @profileAiConnectionModeDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get profileAiConnectionModeDirect;

  /// No description provided for @profileAiServerRegionLabel.
  ///
  /// In en, this message translates to:
  /// **'Server region'**
  String get profileAiServerRegionLabel;

  /// No description provided for @profileAiAdditionalInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'For example: use only my selected lists and avoid repeating previous suggestions'**
  String get profileAiAdditionalInstructionsHint;

  /// No description provided for @profileAiDisabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get profileAiDisabledLabel;

  /// No description provided for @errorAiProviderUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This AI provider is not supported yet.'**
  String get errorAiProviderUnsupported;

  /// No description provided for @errorAiInvalidConfigId.
  ///
  /// In en, this message translates to:
  /// **'Invalid AI configuration id.'**
  String get errorAiInvalidConfigId;

  /// No description provided for @errorAiInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'AI message must be between 1 and 150 characters.'**
  String get errorAiInvalidMessage;

  /// No description provided for @errorAiInvalidSources.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one source for analysis.'**
  String get errorAiInvalidSources;

  /// No description provided for @errorAiInvalidResult.
  ///
  /// In en, this message translates to:
  /// **'Could not save the AI recommendation list.'**
  String get errorAiInvalidResult;

  /// No description provided for @errorAiProviderMissing.
  ///
  /// In en, this message translates to:
  /// **'Connect an AI provider in your profile first.'**
  String get errorAiProviderMissing;

  /// No description provided for @errorAiProviderRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get a response from the AI provider. Check your key or try again later.'**
  String get errorAiProviderRequestFailed;

  /// No description provided for @errorAiProviderResponseInvalid.
  ///
  /// In en, this message translates to:
  /// **'AI returned an invalid response. Try changing your request.'**
  String get errorAiProviderResponseInvalid;

  /// No description provided for @errorAiProviderNotImplemented.
  ///
  /// In en, this message translates to:
  /// **'This AI provider is not supported for chat yet.'**
  String get errorAiProviderNotImplemented;

  /// No description provided for @aiAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get aiAssistantTitle;

  /// No description provided for @aiAssistantSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Works with your lists'**
  String get aiAssistantSubtitle;

  /// No description provided for @aiAssistantWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose sources, an AI provider, and write a request. For example: “recommend anime to rewatch”.'**
  String get aiAssistantWelcomeMessage;

  /// No description provided for @aiAssistantLoadingProviders.
  ///
  /// In en, this message translates to:
  /// **'Loading providers...'**
  String get aiAssistantLoadingProviders;

  /// No description provided for @aiAssistantLoadingSources.
  ///
  /// In en, this message translates to:
  /// **'Loading sources...'**
  String get aiAssistantLoadingSources;

  /// No description provided for @aiAssistantDefaultProvider.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get aiAssistantDefaultProvider;

  /// No description provided for @aiAssistantDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get aiAssistantDisabled;

  /// No description provided for @aiAssistantServerRegion.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get aiAssistantServerRegion;

  /// No description provided for @aiAssistantNoProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'AI provider is not connected'**
  String get aiAssistantNoProviderTitle;

  /// No description provided for @aiAssistantNoProviderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add an API key in profile settings'**
  String get aiAssistantNoProviderSubtitle;

  /// No description provided for @aiAssistantNoProviderSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Connect an AI provider in profile settings first.'**
  String get aiAssistantNoProviderSnackbar;

  /// No description provided for @aiAssistantProviderSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose AI provider'**
  String get aiAssistantProviderSheetTitle;

  /// No description provided for @aiAssistantProviderSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the connected provider that will handle the request.'**
  String get aiAssistantProviderSheetSubtitle;

  /// No description provided for @aiAssistantSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Analysis sources'**
  String get aiAssistantSourcesTitle;

  /// No description provided for @aiAssistantNoSourcesSelected.
  ///
  /// In en, this message translates to:
  /// **'No sources selected'**
  String get aiAssistantNoSourcesSelected;

  /// No description provided for @aiAssistantSourcesSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose sources'**
  String get aiAssistantSourcesSheetTitle;

  /// No description provided for @aiAssistantSourcesSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'AI will use selected lists and ratings. The server will deduplicate items.'**
  String get aiAssistantSourcesSheetSubtitle;

  /// No description provided for @aiAssistantSourcesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search list or source'**
  String get aiAssistantSourcesSearchHint;

  /// No description provided for @aiAssistantRecommendedSources.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get aiAssistantRecommendedSources;

  /// No description provided for @aiAssistantClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get aiAssistantClear;

  /// No description provided for @aiAssistantCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get aiAssistantCancel;

  /// No description provided for @aiAssistantApply.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get aiAssistantApply;

  /// No description provided for @aiAssistantSourcesNotFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get aiAssistantSourcesNotFound;

  /// No description provided for @aiAssistantEmptySourceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Empty for now'**
  String get aiAssistantEmptySourceSubtitle;

  /// No description provided for @aiAssistantEmptyListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Empty list'**
  String get aiAssistantEmptyListSubtitle;

  /// No description provided for @aiAssistantNoRatingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get aiAssistantNoRatingsSubtitle;

  /// No description provided for @aiAssistantRatedSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Rated'**
  String get aiAssistantRatedSourceTitle;

  /// No description provided for @aiAssistantMediaCountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} media in list'**
  String aiAssistantMediaCountSubtitle(int count);

  /// No description provided for @aiAssistantRatedSourceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} rated media, deduplicated with lists'**
  String aiAssistantRatedSourceSubtitle(int count);

  /// No description provided for @aiAssistantSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'Selected: {count}'**
  String aiAssistantSelectedCount(int count);

  /// No description provided for @aiAssistantConnectionModeServerProxy.
  ///
  /// In en, this message translates to:
  /// **'Server proxy'**
  String get aiAssistantConnectionModeServerProxy;

  /// No description provided for @aiAssistantConnectionModeDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get aiAssistantConnectionModeDirect;

  /// No description provided for @aiAssistantSuggestionRewatch.
  ///
  /// In en, this message translates to:
  /// **'Recommend something to rewatch'**
  String get aiAssistantSuggestionRewatch;

  /// No description provided for @aiAssistantSuggestionMovie.
  ///
  /// In en, this message translates to:
  /// **'Pick a movie for tonight'**
  String get aiAssistantSuggestionMovie;

  /// No description provided for @aiAssistantSuggestionEvening.
  ///
  /// In en, this message translates to:
  /// **'What should I watch from my lists?'**
  String get aiAssistantSuggestionEvening;

  /// No description provided for @aiAssistantInputHint.
  ///
  /// In en, this message translates to:
  /// **'Example: recommend anime to rewatch'**
  String get aiAssistantInputHint;

  /// No description provided for @aiAssistantChooseSourcesFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose analysis sources first.'**
  String get aiAssistantChooseSourcesFirst;

  /// No description provided for @aiAssistantProviderDisabled.
  ///
  /// In en, this message translates to:
  /// **'This AI provider is disabled.'**
  String get aiAssistantProviderDisabled;

  /// No description provided for @aiAssistantThinking.
  ///
  /// In en, this message translates to:
  /// **'{providerTitle} is analyzing selected sources...'**
  String aiAssistantThinking(String providerTitle);

  /// No description provided for @aiAssistantDefaultRecommendationReason.
  ///
  /// In en, this message translates to:
  /// **'Matches your selected sources and ratings.'**
  String get aiAssistantDefaultRecommendationReason;

  /// No description provided for @aiAssistantSaveAsAiList.
  ///
  /// In en, this message translates to:
  /// **'Save as AI list'**
  String get aiAssistantSaveAsAiList;

  /// No description provided for @aiAssistantSaveSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Save recommendation list'**
  String get aiAssistantSaveSheetTitle;

  /// No description provided for @aiAssistantSaveSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} media items will be added to a new user list.'**
  String aiAssistantSaveSheetSubtitle(int count);

  /// No description provided for @aiAssistantListNameLabel.
  ///
  /// In en, this message translates to:
  /// **'List name'**
  String get aiAssistantListNameLabel;

  /// No description provided for @aiAssistantSaveList.
  ///
  /// In en, this message translates to:
  /// **'Save list'**
  String get aiAssistantSaveList;

  /// No description provided for @aiAssistantAnimeListName.
  ///
  /// In en, this message translates to:
  /// **'AI • Anime to rewatch'**
  String get aiAssistantAnimeListName;

  /// No description provided for @aiAssistantMovieListName.
  ///
  /// In en, this message translates to:
  /// **'AI • Movies for tonight'**
  String get aiAssistantMovieListName;

  /// No description provided for @aiAssistantDefaultListName.
  ///
  /// In en, this message translates to:
  /// **'AI • Recommendations'**
  String get aiAssistantDefaultListName;

  /// No description provided for @aiAssistantSavedRealList.
  ///
  /// In en, this message translates to:
  /// **'List \"{name}\" was created.'**
  String aiAssistantSavedRealList(String name);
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
