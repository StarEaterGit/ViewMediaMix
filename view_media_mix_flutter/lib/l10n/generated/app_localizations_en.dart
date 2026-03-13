// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ViewMediaMix';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue.';

  @override
  String get registrationTitle => 'Create account';

  @override
  String get registrationSubtitle =>
      'Start with your email and we will send a code.';

  @override
  String get verifyEmailTitle => 'Verify email';

  @override
  String get verifyEmailSubtitle => 'Enter the 6-digit code from your email.';

  @override
  String get createPasswordTitle => 'Create password';

  @override
  String get createPasswordSubtitle =>
      'Set a strong password for your account.';

  @override
  String get passwordResetTitle => 'Reset password';

  @override
  String get passwordResetSubtitle =>
      'Enter your email and we will send a reset code.';

  @override
  String get verifyCodeTitle => 'Check your code';

  @override
  String get verifyCodeSubtitle => 'Paste or type the 6-digit code.';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordSubtitle => 'Create a new password and continue.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get signInButton => 'Sign in';

  @override
  String get sendCodeButton => 'Send code';

  @override
  String get verifyCodeButton => 'Verify code';

  @override
  String get completeRegistrationButton => 'Complete registration';

  @override
  String get sendResetCodeButton => 'Send reset code';

  @override
  String get saveNewPasswordButton => 'Save new password';

  @override
  String get resendCodeButton => 'Resend code';

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get noAccountYet => 'No account yet?';

  @override
  String get createAccount => 'Create one';

  @override
  String get completeProfileTitle => 'Complete your profile';

  @override
  String get completeProfileSubtitle =>
      'This step is required before entering the app.';

  @override
  String get nicknameLabel => 'Nickname';

  @override
  String get nicknameHint => 'Only letters, numbers, dot and underscore';

  @override
  String get countryLabel => 'Country';

  @override
  String get birthDateLabel => 'Birth date';

  @override
  String get continueButton => 'Continue';

  @override
  String get avatarCanBeAddedLater =>
      'You can add an avatar later in profile settings.';

  @override
  String get fillAllFields => 'Please fill in all fields.';

  @override
  String get signOutButton => 'Sign out';

  @override
  String get themeSystem => 'System theme';

  @override
  String get themeLight => 'Light theme';

  @override
  String get themeDark => 'Dark theme';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorUnauthorized => 'You need to sign in again.';

  @override
  String get errorInvalidCredentials => 'Invalid email or password.';

  @override
  String get errorEmailAlreadyRegistered => 'This email is already registered.';

  @override
  String get errorInvalidVerificationCode => 'Invalid verification code.';

  @override
  String get errorVerificationExpired => 'The verification code has expired.';

  @override
  String get errorNicknameTaken => 'This nickname is already taken.';

  @override
  String get errorNicknameInvalid => 'Nickname format is invalid.';

  @override
  String get errorCountryInvalid => 'Country is invalid.';

  @override
  String get errorBirthDateInvalid => 'Birth date is invalid.';

  @override
  String get errorPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get homeScreenTitle => 'Home';

  @override
  String get homeTab => 'Home';

  @override
  String get searchTab => 'Search';

  @override
  String get recommendationsTab => 'Picks';

  @override
  String get listsTab => 'Lists';

  @override
  String get profileTab => 'Profile';

  @override
  String get homeSectionTrending => 'Trending now';

  @override
  String get homeSectionNewGames => 'New games';

  @override
  String get homeSectionNewMovies => 'New movies';

  @override
  String get homeSectionNewBooks => 'New books';

  @override
  String get homeSectionNewAnime => 'New anime';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonSubtitle =>
      'This screen is already reserved for future features.';

  @override
  String get retryButton => 'Retry';

  @override
  String get quickSettingsTitle => 'Quick settings';

  @override
  String get quickSettingsSubtitle =>
      'Temporarily available on the home screen. Later they will move to a dedicated tab.';

  @override
  String get noMediaAvailable => 'No media available yet';

  @override
  String get mediaActionViewed => 'Mark as viewed';

  @override
  String get mediaActionViewedSubtitle =>
      'Add to history and save viewing state';

  @override
  String get mediaActionViewedDone => 'Marked as viewed';

  @override
  String get mediaActionAddToList => 'Add to list';

  @override
  String get mediaActionAddToListSubtitle => 'Save to one of your lists';

  @override
  String get mediaActionAddToListDone => 'Added to list';

  @override
  String get mediaActionRate => 'Rate';

  @override
  String get mediaActionRateSubtitle => 'Set a rating from 1 to 5';

  @override
  String get mediaActionRateDone => 'Rating saved';

  @override
  String get mediaActionClearRating => 'Clear rating';

  @override
  String get mediaActionHide => 'Hide';

  @override
  String get mediaActionHideSubtitle => 'Remove from catalog and feeds';

  @override
  String get mediaActionHideDone => 'Media hidden';

  @override
  String get mediaActionExclude => 'Don\'t recommend';

  @override
  String get mediaActionExcludeSubtitle =>
      'Exclude from future recommendations';

  @override
  String get mediaActionExcludeDone => 'Excluded from recommendations';

  @override
  String get librarySectionUserLists => 'Your lists';

  @override
  String get librarySectionUserListsSubtitle =>
      'Custom collections you created';

  @override
  String get librarySectionRatings => 'Ratings';

  @override
  String get librarySectionRatingsSubtitle =>
      'Grouped by your ratings from 1 to 5';

  @override
  String get librarySectionTypes => 'Media types';

  @override
  String get librarySectionTypesSubtitle => 'Grouped by media type';

  @override
  String get libraryChooseSectionHint => 'Choose a section and open a group.';

  @override
  String get libraryEmptyBucket => 'Nothing here yet.';

  @override
  String get libraryEmptyLists => 'You don\'t have any custom lists yet.';

  @override
  String get libraryCreateListButton => 'Create list';

  @override
  String get libraryCreateListTitle => 'New list';

  @override
  String get libraryRenameListTitle => 'Rename list';

  @override
  String get libraryListNameLabel => 'List name';

  @override
  String get libraryListCreated => 'List created';

  @override
  String get libraryListRenamed => 'List renamed';

  @override
  String get libraryListDeleted => 'List deleted';

  @override
  String get libraryDeleteListTitle => 'Delete list?';

  @override
  String libraryDeleteListMessage(Object name) {
    return 'The list \"$name\" will be permanently deleted.';
  }

  @override
  String get favoriteListTitle => 'Favorites';

  @override
  String get createButton => 'Create';

  @override
  String get saveButton => 'Save';

  @override
  String get renameButton => 'Rename';

  @override
  String get deleteButton => 'Delete';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get errorListInvalidName =>
      'List name must be between 2 and 40 characters.';

  @override
  String get errorListNameTaken => 'A list with this name already exists.';

  @override
  String get errorListNotFound => 'List not found.';

  @override
  String get errorListInvalidId => 'Invalid list id.';

  @override
  String get mediaActionRemoveFromList => 'Remove from list';

  @override
  String mediaActionRemoveFromListSubtitle(Object listTitle) {
    return 'Remove from “$listTitle”';
  }

  @override
  String get mediaActionRemoveFromListDone => 'Removed from list';

  @override
  String get shareButton => 'Share';

  @override
  String get ratingDragHint =>
      'Drag across the stars or tap the score you want';

  @override
  String get ratingChooseHint => 'Choose a rating';

  @override
  String get ratingSaveButton => 'Save rating';

  @override
  String get ratingValue1 => 'Very weak';

  @override
  String get ratingValue2 => 'Weak';

  @override
  String get ratingValue3 => 'Okay';

  @override
  String get ratingValue4 => 'Very good';

  @override
  String get ratingValue5 => 'Excellent';

  @override
  String get mediaDetailAboutTitle => 'About';

  @override
  String get mediaDetailSourcesTitle => 'Where to watch / sources';

  @override
  String get mediaDetailReadMore => 'Read more';

  @override
  String get mediaDetailReadLess => 'Show less';

  @override
  String get mediaDetailNoDescription => 'Description is not available yet.';

  @override
  String get mediaDetailOpenSourceButton => 'Open';

  @override
  String get mediaDetailOpenSourceFailed => 'Couldn\'t open the link.';

  @override
  String mediaDetailRatingsCount(Object count) {
    return '$count ratings';
  }

  @override
  String mediaDetailCommentsCount(Object count) {
    return '$count comments';
  }

  @override
  String mediaDetailAgeChip(Object age) {
    return '$age+';
  }

  @override
  String get mediaDetailMyRatingTitle => 'Your rating';

  @override
  String get mediaDetailMyRatingHint => 'Tap a star to rate this media quickly';

  @override
  String get mediaDetailClearMyRating => 'Clear';

  @override
  String get mediaDetailRateButton => 'Open rating picker';

  @override
  String get mediaCommentsTitle => 'Comments';

  @override
  String get mediaCommentsEmpty => 'No comments yet.';

  @override
  String get mediaCommentFieldHint => 'Write a comment…';

  @override
  String mediaCommentReplyingTo(Object name) {
    return 'Replying to $name';
  }

  @override
  String get mediaCommentEditingLabel => 'Editing';

  @override
  String get mediaCommentSendButton => 'Send';

  @override
  String get mediaCommentSaveButton => 'Save';

  @override
  String get mediaCommentReplyButton => 'Reply';

  @override
  String get mediaCommentEditButton => 'Edit';

  @override
  String get mediaCommentDeleteButton => 'Delete';

  @override
  String get mediaCommentDeleteConfirmTitle => 'Delete comment?';

  @override
  String get mediaCommentDeleteConfirmMessage =>
      'The comment will be hidden, but the discussion thread will remain.';

  @override
  String get mediaCommentDeleted => 'Comment deleted';

  @override
  String get mediaCommentDeletedDone => 'Comment deleted';

  @override
  String get mediaCommentEditedLabel => 'edited';

  @override
  String get mediaCommentSpoilerToggle => 'Contains spoiler';

  @override
  String get mediaCommentRevealSpoiler => 'Reveal spoiler';

  @override
  String get errorCommentInvalidId => 'Invalid comment id.';

  @override
  String get errorCommentNotFound => 'Comment not found.';

  @override
  String get errorCommentForbidden =>
      'You don\'t have permission for this action.';

  @override
  String get errorCommentInvalidBody =>
      'Comment must be between 1 and 2000 characters.';

  @override
  String mediaCommentShowReplies(Object count) {
    return 'Show replies ($count)';
  }

  @override
  String get mediaCommentHideReplies => 'Hide replies';

  @override
  String get errorCommentReviewExists =>
      'You have already posted a review for this media.';

  @override
  String get searchFieldHint => 'Search by title, alias, franchise';

  @override
  String get searchFilterButton => 'Filters';

  @override
  String get searchSortPopular => 'Popular';

  @override
  String get searchSortNewest => 'New';

  @override
  String get searchSortRating => 'Rating';

  @override
  String get searchEmptyTitle => 'Nothing found';

  @override
  String get searchEmptySubtitle =>
      'Try changing the query or relaxing filters.';

  @override
  String get searchFiltersTitle => 'Filters';

  @override
  String get searchFiltersTypes => 'Media types';

  @override
  String get searchFiltersGenres => 'Genres';

  @override
  String get searchFiltersYears => 'Release year';

  @override
  String get searchFiltersRating => 'Minimum rating';

  @override
  String get searchFiltersAge => 'Age restriction';

  @override
  String get searchApplyFilters => 'Apply';

  @override
  String get searchResetFilters => 'Reset';

  @override
  String get searchFilterAny => 'Any';

  @override
  String get searchGenresFieldHint => 'Find genre';

  @override
  String searchFilterMinRatingChip(Object value) {
    return 'From $value';
  }

  @override
  String searchFilterAgeChip(Object age) {
    return 'Up to $age+';
  }
}
