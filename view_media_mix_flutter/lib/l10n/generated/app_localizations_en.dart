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
}
