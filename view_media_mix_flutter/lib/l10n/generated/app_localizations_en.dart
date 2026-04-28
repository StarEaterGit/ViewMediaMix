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

  @override
  String get profileAnonymousTitle => 'User';

  @override
  String get profileAvatarUpdated => 'Avatar updated';

  @override
  String get profileAvatarRemoved => 'Avatar removed';

  @override
  String get profileChangeAvatar => 'Change avatar';

  @override
  String get profileRemoveAvatar => 'Remove avatar';

  @override
  String profileAgeValue(Object age) {
    return '$age years';
  }

  @override
  String get profileAccountSectionTitle => 'Account';

  @override
  String get profileAppSectionTitle => 'Application';

  @override
  String get profileAppSectionSubtitle =>
      'Theme and interface language for this device and your profile';

  @override
  String get profileThemeTitle => 'Theme';

  @override
  String get profileLanguageTitle => 'Interface language';

  @override
  String get profileContentSectionTitle => 'Content & recommendations';

  @override
  String get profileContentSectionSubtitle =>
      'Manage sensitive content and personalization';

  @override
  String get profileSensitiveContentTitle => 'Sensitive content';

  @override
  String get profileSensitiveContentSubtitle =>
      'Show sensitive genres in catalog and details';

  @override
  String get profileRecommendationAlgorithmTitle => 'Recommendation algorithm';

  @override
  String get profileRecommendationAlgorithmSubtitle =>
      'Will affect the future recommendations tab';

  @override
  String get profileRecommendationAlgorithmAuto => 'Auto';

  @override
  String get profileRecommendationAlgorithmPopular => 'Popular';

  @override
  String get profileRecommendationAlgorithmTaste => 'Taste profile';

  @override
  String get profileHiddenTitle => 'Hidden';

  @override
  String get profileHiddenSubtitle => 'Media hidden from catalog and feeds';

  @override
  String get profileExcludedTitle => 'Excluded from recommendations';

  @override
  String get profileExcludedSubtitle =>
      'These items will not appear in recommendations';

  @override
  String get profileHistoryTitle => 'Viewing history';

  @override
  String get profileHistorySubtitle => 'Recently opened and viewed media';

  @override
  String get profileActivitySectionTitle => 'Activity';

  @override
  String get profileActivitySectionSubtitle => 'Your app activity';

  @override
  String get profileUnhideAction => 'Show again';

  @override
  String get profileIncludeInRecommendations => 'Return to recommendations';

  @override
  String get profileLogoutTitle => 'Sign out?';

  @override
  String get profileLogoutMessage => 'You can sign back in at any time.';

  @override
  String get profileLogoutTileSubtitle =>
      'Sign out of the current session on this device';

  @override
  String get recommendationAlgorithmLabel => 'Algorithm';

  @override
  String get recommendationAllTypes => 'All types';

  @override
  String get recommendationRefreshButton => 'Refresh feed';

  @override
  String get recommendationClearButton => 'Clear';

  @override
  String get recommendationClearDone => 'Recommendations cleared';

  @override
  String get recommendationEmptyTitle => 'No more recommendations';

  @override
  String get recommendationEmptySubtitle =>
      'There are no more recommendations for the selected types right now.';

  @override
  String get recommendationReloadButton => 'Build again';

  @override
  String get recommendationHintSwipeHorizontal =>
      'Swipe horizontally to move to the next recommendation';

  @override
  String get recommendationHintSwipeVertical =>
      'Swipe vertically to rate from 1 to 5 and move on immediately';

  @override
  String get recommendationCardSkip => 'Next';

  @override
  String get recommendationCardRate => 'Rating';

  @override
  String get recommendationReasonPopular => 'Popular';

  @override
  String get recommendationReasonHighRated => 'Highly rated';

  @override
  String get recommendationReasonNew => 'New';

  @override
  String get errorRecommendationInvalidId => 'Invalid recommendation id.';

  @override
  String get errorRecommendationNotFound => 'Recommendation not found.';

  @override
  String get recommendationTypesTitle => 'Types for recommendations';

  @override
  String get recommendationTypesSubtitle =>
      'Choose which media types should appear in recommendations';

  @override
  String get recommendationDebugClearTooltip => 'Clear recommendations';

  @override
  String get recommendationEmptyDebugHint =>
      'For testing, you can clear recommendations with the button in the bottom-right corner.';

  @override
  String get recommendationTypesOpenButton => 'Choose types';

  @override
  String get recommendationTypesSheetTitle => 'Types for recommendations';

  @override
  String get recommendationTypesSheetSubtitle =>
      'You can choose multiple types. If none are selected, recommendations from all types will be shown.';

  @override
  String get recommendationTypesApplyButton => 'Apply';

  @override
  String get recommendationTypesResetButton => 'All types';

  @override
  String get searchFilterYearFrom => 'From';

  @override
  String get searchFilterYearTo => 'To';

  @override
  String get searchFilterYearExactHint =>
      'Tap the values to choose an exact year';

  @override
  String get searchFilterPickYearTitle => 'Choose a year';

  @override
  String get profileCountryPickerHint => 'Choose your country';

  @override
  String get profileBirthDateManualHint =>
      'Enter the date manually in DD.MM.YYYY format';

  @override
  String get appUnavailableTitle => 'Service temporarily unavailable';

  @override
  String get appUnavailableNetworkSubtitle =>
      'The app can\'t reach the server right now. There may be maintenance in progress or the connection is temporarily unstable.';

  @override
  String get appUnavailableGenericSubtitle =>
      'Something went wrong while starting the app. Please try again a little later.';

  @override
  String get appUnavailableHint =>
      'We’re already working to restore everything.';

  @override
  String get errorServiceUnavailable =>
      'Service is temporarily unavailable. Please try again a little later.';

  @override
  String get profileAiSectionTitle => 'AI assistant';

  @override
  String get profileAiSectionSubtitle =>
      'Connect providers and models for personal AI workflows.';

  @override
  String get profileAiAddProvider => 'Add provider';

  @override
  String get profileAiEmptyTitle => 'Nothing connected yet';

  @override
  String get profileAiEmptySubtitle =>
      'Add OpenRouter, OpenAI, YandexGPT, or another provider to use AI in recommendations and lists.';

  @override
  String get profileAiProviderLabel => 'Provider';

  @override
  String get profileAiModelLabel => 'Model';

  @override
  String get profileAiApiKeyLabel => 'API key';

  @override
  String get profileAiBaseUrlLabel => 'Base URL';

  @override
  String get profileAiFolderIdLabel => 'Folder ID';

  @override
  String get profileAiAdditionalInstructionsLabel => 'Additional instructions';

  @override
  String get profileAiEnabledLabel => 'Enabled';

  @override
  String get profileAiDefaultLabel => 'Use as default';

  @override
  String get profileAiSaveButton => 'Save config';

  @override
  String get profileAiDeleteButton => 'Delete config';

  @override
  String get profileAiTestButton => 'Test connection';

  @override
  String get profileAiConfigured => 'Configured';

  @override
  String get profileAiNotConfigured => 'Not configured';

  @override
  String get profileAiSecretHint =>
      'Secrets are stored securely and are not shown after saving.';

  @override
  String get errorAiInvalidProvider => 'Invalid AI provider.';

  @override
  String get errorAiInvalidModel => 'Invalid AI model.';

  @override
  String get errorAiInvalidSecret => 'Check the AI provider API key.';

  @override
  String get errorAiConfigNotFound => 'AI configuration was not found.';

  @override
  String get errorAiProviderNotConfigured => 'AI provider is not configured.';

  @override
  String get errorAiTestFailed => 'Failed to test AI connection.';

  @override
  String get profileAiConnectionModeServerProxy => 'Via server';

  @override
  String get profileAiConnectionModeDirect => 'Direct';

  @override
  String get profileAiServerRegionLabel => 'Server region';

  @override
  String get profileAiAdditionalInstructionsHint =>
      'For example: use only my selected lists and avoid repeating previous suggestions';

  @override
  String get profileAiDisabledLabel => 'Disabled';

  @override
  String get errorAiProviderUnsupported =>
      'This AI provider is not supported yet.';

  @override
  String get errorAiInvalidConfigId => 'Invalid AI configuration id.';

  @override
  String get errorAiInvalidMessage =>
      'AI message must be between 1 and 150 characters.';

  @override
  String get errorAiInvalidSources =>
      'Choose at least one source for analysis.';

  @override
  String get errorAiInvalidResult =>
      'Could not save the AI recommendation list.';

  @override
  String get errorAiProviderMissing =>
      'Connect an AI provider in your profile first.';

  @override
  String get errorAiProviderRequestFailed =>
      'Could not get a response from the AI provider. Check your key or try again later.';

  @override
  String get errorAiProviderResponseInvalid =>
      'AI returned an invalid response. Try changing your request.';

  @override
  String get errorAiProviderNotImplemented =>
      'This AI provider is not supported for chat yet.';

  @override
  String get aiAssistantTitle => 'AI assistant';

  @override
  String get aiAssistantSubtitle => 'Works with your lists';

  @override
  String get aiAssistantWelcomeMessage =>
      'Choose sources, an AI provider, and write a request. For example: “recommend anime to rewatch”.';

  @override
  String get aiAssistantLoadingProviders => 'Loading providers...';

  @override
  String get aiAssistantLoadingSources => 'Loading sources...';

  @override
  String get aiAssistantDefaultProvider => 'Default';

  @override
  String get aiAssistantDisabled => 'Disabled';

  @override
  String get aiAssistantServerRegion => 'Server';

  @override
  String get aiAssistantNoProviderTitle => 'AI provider is not connected';

  @override
  String get aiAssistantNoProviderSubtitle =>
      'Add an API key in profile settings';

  @override
  String get aiAssistantNoProviderSnackbar =>
      'Connect an AI provider in profile settings first.';

  @override
  String get aiAssistantProviderSheetTitle => 'Choose AI provider';

  @override
  String get aiAssistantProviderSheetSubtitle =>
      'Choose the connected provider that will handle the request.';

  @override
  String get aiAssistantSourcesTitle => 'Analysis sources';

  @override
  String get aiAssistantNoSourcesSelected => 'No sources selected';

  @override
  String get aiAssistantSourcesSheetTitle => 'Choose sources';

  @override
  String get aiAssistantSourcesSheetSubtitle =>
      'AI will use selected lists and ratings. The server will deduplicate items.';

  @override
  String get aiAssistantSourcesSearchHint => 'Search list or source';

  @override
  String get aiAssistantRecommendedSources => 'Recommended';

  @override
  String get aiAssistantClear => 'Clear';

  @override
  String get aiAssistantCancel => 'Cancel';

  @override
  String get aiAssistantApply => 'Done';

  @override
  String get aiAssistantSourcesNotFound => 'Nothing found';

  @override
  String get aiAssistantEmptySourceSubtitle => 'Empty for now';

  @override
  String get aiAssistantEmptyListSubtitle => 'Empty list';

  @override
  String get aiAssistantNoRatingsSubtitle => 'No ratings yet';

  @override
  String get aiAssistantRatedSourceTitle => 'Rated';

  @override
  String aiAssistantMediaCountSubtitle(int count) {
    return '$count media in list';
  }

  @override
  String aiAssistantRatedSourceSubtitle(int count) {
    return '$count rated media, deduplicated with lists';
  }

  @override
  String aiAssistantSelectedCount(int count) {
    return 'Selected: $count';
  }

  @override
  String get aiAssistantConnectionModeServerProxy => 'Server proxy';

  @override
  String get aiAssistantConnectionModeDirect => 'Direct';

  @override
  String get aiAssistantSuggestionRewatch => 'Recommend something to rewatch';

  @override
  String get aiAssistantSuggestionMovie => 'Pick a movie for tonight';

  @override
  String get aiAssistantSuggestionEvening =>
      'What should I watch from my lists?';

  @override
  String get aiAssistantInputHint => 'Example: recommend anime to rewatch';

  @override
  String get aiAssistantChooseSourcesFirst => 'Choose analysis sources first.';

  @override
  String get aiAssistantProviderDisabled => 'This AI provider is disabled.';

  @override
  String aiAssistantThinking(String providerTitle) {
    return '$providerTitle is analyzing selected sources...';
  }

  @override
  String get aiAssistantDefaultRecommendationReason =>
      'Matches your selected sources and ratings.';

  @override
  String get aiAssistantSaveAsAiList => 'Save as AI list';

  @override
  String get aiAssistantSaveSheetTitle => 'Save recommendation list';

  @override
  String aiAssistantSaveSheetSubtitle(int count) {
    return '$count media items will be added to a new user list.';
  }

  @override
  String get aiAssistantListNameLabel => 'List name';

  @override
  String get aiAssistantSaveList => 'Save list';

  @override
  String get aiAssistantAnimeListName => 'AI • Anime to rewatch';

  @override
  String get aiAssistantMovieListName => 'AI • Movies for tonight';

  @override
  String get aiAssistantDefaultListName => 'AI • Recommendations';

  @override
  String aiAssistantSavedRealList(String name) {
    return 'List \"$name\" was created.';
  }
}
