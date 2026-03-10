// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ViewMediaMix';

  @override
  String get loginTitle => 'С возвращением';

  @override
  String get loginSubtitle => 'Войдите, чтобы продолжить.';

  @override
  String get registrationTitle => 'Создание аккаунта';

  @override
  String get registrationSubtitle => 'Начните с почты, и мы отправим код.';

  @override
  String get verifyEmailTitle => 'Подтверждение почты';

  @override
  String get verifyEmailSubtitle => 'Введите 6-значный код из письма.';

  @override
  String get createPasswordTitle => 'Создайте пароль';

  @override
  String get createPasswordSubtitle => 'Задайте надёжный пароль для аккаунта.';

  @override
  String get passwordResetTitle => 'Сброс пароля';

  @override
  String get passwordResetSubtitle =>
      'Введите почту, и мы отправим код сброса.';

  @override
  String get verifyCodeTitle => 'Проверьте код';

  @override
  String get verifyCodeSubtitle => 'Вставьте или введите 6-значный код.';

  @override
  String get newPasswordTitle => 'Новый пароль';

  @override
  String get newPasswordSubtitle => 'Создайте новый пароль и продолжайте.';

  @override
  String get emailLabel => 'Почта';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get newPasswordLabel => 'Новый пароль';

  @override
  String get confirmPasswordLabel => 'Повторите пароль';

  @override
  String get forgotPassword => 'Не помню пароль';

  @override
  String get signInButton => 'Войти';

  @override
  String get sendCodeButton => 'Отправить код';

  @override
  String get verifyCodeButton => 'Подтвердить код';

  @override
  String get completeRegistrationButton => 'Завершить регистрацию';

  @override
  String get sendResetCodeButton => 'Отправить код сброса';

  @override
  String get saveNewPasswordButton => 'Сохранить новый пароль';

  @override
  String get resendCodeButton => 'Отправить код ещё раз';

  @override
  String get backToLogin => 'Назад ко входу';

  @override
  String get orContinueWith => 'или продолжить через';

  @override
  String get noAccountYet => 'Ещё нет аккаунта?';

  @override
  String get createAccount => 'Создать';

  @override
  String get completeProfileTitle => 'Заполните профиль';

  @override
  String get completeProfileSubtitle =>
      'Этот шаг обязателен перед входом в приложение.';

  @override
  String get nicknameLabel => 'Никнейм';

  @override
  String get nicknameHint => 'Только буквы, цифры, точка и подчёркивание';

  @override
  String get countryLabel => 'Страна';

  @override
  String get birthDateLabel => 'Дата рождения';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get avatarCanBeAddedLater =>
      'Аватар можно будет добавить позже в настройках профиля.';

  @override
  String get fillAllFields => 'Пожалуйста, заполните все поля.';

  @override
  String get signOutButton => 'Выйти';

  @override
  String get themeSystem => 'Системная тема';

  @override
  String get themeLight => 'Светлая тема';

  @override
  String get themeDark => 'Тёмная тема';

  @override
  String get errorGeneric => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get errorUnauthorized => 'Нужно войти заново.';

  @override
  String get errorInvalidCredentials => 'Неверная почта или пароль.';

  @override
  String get errorEmailAlreadyRegistered => 'Эта почта уже зарегистрирована.';

  @override
  String get errorInvalidVerificationCode => 'Неверный код подтверждения.';

  @override
  String get errorVerificationExpired => 'Срок действия кода истёк.';

  @override
  String get errorNicknameTaken => 'Этот никнейм уже занят.';

  @override
  String get errorNicknameInvalid => 'Некорректный формат никнейма.';

  @override
  String get errorCountryInvalid => 'Некорректная страна.';

  @override
  String get errorBirthDateInvalid => 'Некорректная дата рождения.';

  @override
  String get errorPasswordsDoNotMatch => 'Пароли не совпадают.';

  @override
  String get homeScreenTitle => 'Главная';

  @override
  String get homeTab => 'Новинки';

  @override
  String get searchTab => 'Поиск';

  @override
  String get recommendationsTab => 'Подборки';

  @override
  String get listsTab => 'Списки';

  @override
  String get profileTab => 'Профиль';

  @override
  String get homeSectionTrending => 'В тренде';

  @override
  String get homeSectionNewGames => 'Новые игры';

  @override
  String get homeSectionNewMovies => 'Новые фильмы';

  @override
  String get homeSectionNewBooks => 'Новые книги';

  @override
  String get homeSectionNewAnime => 'Новое аниме';

  @override
  String get comingSoonTitle => 'Скоро здесь';

  @override
  String get comingSoonSubtitle => 'Экран уже зарезервирован под функционал.';

  @override
  String get retryButton => 'Повторить';

  @override
  String get quickSettingsTitle => 'Быстрые настройки';

  @override
  String get quickSettingsSubtitle =>
      'Временно доступны на главной. Позже перенесём их в отдельную вкладку.';
}
