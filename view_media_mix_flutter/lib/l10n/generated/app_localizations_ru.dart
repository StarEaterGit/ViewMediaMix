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

  @override
  String get noMediaAvailable => 'Пока нет доступного медиа';

  @override
  String get mediaActionViewed => 'Отметить просмотренным';

  @override
  String get mediaActionViewedSubtitle =>
      'Добавить в историю и зафиксировать просмотр';

  @override
  String get mediaActionViewedDone => 'Медиа отмечено как просмотренное';

  @override
  String get mediaActionAddToList => 'Добавить в список';

  @override
  String get mediaActionAddToListSubtitle =>
      'Сохранить в один из ваших списков';

  @override
  String get mediaActionAddToListDone => 'Медиа добавлено в список';

  @override
  String get mediaActionRate => 'Оценить';

  @override
  String get mediaActionRateSubtitle => 'Поставить оценку от 1 до 5';

  @override
  String get mediaActionRateDone => 'Оценка сохранена';

  @override
  String get mediaActionClearRating => 'Убрать оценку';

  @override
  String get mediaActionHide => 'Скрыть';

  @override
  String get mediaActionHideSubtitle => 'Не показывать в каталоге и лентах';

  @override
  String get mediaActionHideDone => 'Медиа скрыто';

  @override
  String get mediaActionExclude => 'Не рекомендовать';

  @override
  String get mediaActionExcludeSubtitle => 'Больше не показывать в подборках';

  @override
  String get mediaActionExcludeDone => 'Медиа исключено из рекомендаций';

  @override
  String get librarySectionUserLists => 'Пользовательские списки';

  @override
  String get librarySectionUserListsSubtitle =>
      'Ваши собственные коллекции медиа';

  @override
  String get librarySectionRatings => 'Оценки';

  @override
  String get librarySectionRatingsSubtitle =>
      'Разделение по вашим оценкам от 1 до 5';

  @override
  String get librarySectionTypes => 'Типы';

  @override
  String get librarySectionTypesSubtitle => 'Группировка по типам медиа';

  @override
  String get libraryChooseSectionHint =>
      'Выберите раздел и откройте нужную группу.';

  @override
  String get libraryEmptyBucket => 'Здесь пока ничего нет.';

  @override
  String get libraryEmptyLists => 'У вас пока нет пользовательских списков.';

  @override
  String get libraryCreateListButton => 'Создать список';

  @override
  String get libraryCreateListTitle => 'Новый список';

  @override
  String get libraryRenameListTitle => 'Переименовать список';

  @override
  String get libraryListNameLabel => 'Название списка';

  @override
  String get libraryListCreated => 'Список создан';

  @override
  String get libraryListRenamed => 'Список переименован';

  @override
  String get libraryListDeleted => 'Список удалён';

  @override
  String get libraryDeleteListTitle => 'Удалить список?';

  @override
  String libraryDeleteListMessage(Object name) {
    return 'Список \"$name\" будет удалён без возможности восстановления.';
  }

  @override
  String get favoriteListTitle => 'Избранное';

  @override
  String get createButton => 'Создать';

  @override
  String get saveButton => 'Сохранить';

  @override
  String get renameButton => 'Переименовать';

  @override
  String get deleteButton => 'Удалить';

  @override
  String get cancelButton => 'Отмена';

  @override
  String get errorListInvalidName =>
      'Название списка должно быть от 2 до 40 символов.';

  @override
  String get errorListNameTaken => 'Список с таким названием уже существует.';

  @override
  String get errorListNotFound => 'Список не найден.';

  @override
  String get errorListInvalidId => 'Некорректный идентификатор списка.';

  @override
  String get mediaActionRemoveFromList => 'Удалить из списка';

  @override
  String mediaActionRemoveFromListSubtitle(Object listTitle) {
    return 'Убрать из списка «$listTitle»';
  }

  @override
  String get mediaActionRemoveFromListDone => 'Медиа удалено из списка';

  @override
  String get shareButton => 'Поделиться';

  @override
  String get ratingDragHint =>
      'Проведите по звёздам или нажмите на нужную оценку';

  @override
  String get ratingChooseHint => 'Выберите оценку';

  @override
  String get ratingSaveButton => 'Сохранить оценку';

  @override
  String get ratingValue1 => 'Очень слабо';

  @override
  String get ratingValue2 => 'Слабо';

  @override
  String get ratingValue3 => 'Нормально';

  @override
  String get ratingValue4 => 'Очень хорошо';

  @override
  String get ratingValue5 => 'Отлично';

  @override
  String get mediaDetailAboutTitle => 'Описание';

  @override
  String get mediaDetailSourcesTitle => 'Где посмотреть / источники';

  @override
  String get mediaDetailReadMore => 'Показать полностью';

  @override
  String get mediaDetailReadLess => 'Свернуть';

  @override
  String get mediaDetailNoDescription => 'Описание пока не добавлено.';

  @override
  String get mediaDetailOpenSourceButton => 'Открыть';

  @override
  String get mediaDetailOpenSourceFailed => 'Не удалось открыть ссылку.';

  @override
  String mediaDetailRatingsCount(Object count) {
    return '$count оценок';
  }

  @override
  String mediaDetailCommentsCount(Object count) {
    return '$count комментариев';
  }

  @override
  String mediaDetailAgeChip(Object age) {
    return '$age+';
  }

  @override
  String get mediaDetailMyRatingTitle => 'Ваша оценка';

  @override
  String get mediaDetailMyRatingHint =>
      'Нажмите на звезду, чтобы быстро поставить оценку';

  @override
  String get mediaDetailClearMyRating => 'Сбросить';

  @override
  String get mediaDetailRateButton => 'Открыть выбор оценки';

  @override
  String get mediaCommentsTitle => 'Комментарии';

  @override
  String get mediaCommentsEmpty => 'Пока никто не оставил комментарий.';

  @override
  String get mediaCommentFieldHint => 'Напишите комментарий…';

  @override
  String mediaCommentReplyingTo(Object name) {
    return 'Ответ для $name';
  }

  @override
  String get mediaCommentEditingLabel => 'Редактирование';

  @override
  String get mediaCommentSendButton => 'Отправить';

  @override
  String get mediaCommentSaveButton => 'Сохранить';

  @override
  String get mediaCommentReplyButton => 'Ответить';

  @override
  String get mediaCommentEditButton => 'Редактировать';

  @override
  String get mediaCommentDeleteButton => 'Удалить';

  @override
  String get mediaCommentDeleteConfirmTitle => 'Удалить комментарий?';

  @override
  String get mediaCommentDeleteConfirmMessage =>
      'Комментарий будет скрыт, но ветка обсуждения сохранится.';

  @override
  String get mediaCommentDeleted => 'Комментарий удалён';

  @override
  String get mediaCommentDeletedDone => 'Комментарий удалён';

  @override
  String get mediaCommentEditedLabel => 'изменено';

  @override
  String get mediaCommentSpoilerToggle => 'Есть спойлер';

  @override
  String get mediaCommentRevealSpoiler => 'Показать спойлер';

  @override
  String get errorCommentInvalidId => 'Некорректный идентификатор комментария.';

  @override
  String get errorCommentNotFound => 'Комментарий не найден.';

  @override
  String get errorCommentForbidden => 'У вас нет прав на это действие.';

  @override
  String get errorCommentInvalidBody =>
      'Комментарий должен быть от 1 до 2000 символов.';

  @override
  String mediaCommentShowReplies(Object count) {
    return 'Показать ответы ($count)';
  }

  @override
  String get mediaCommentHideReplies => 'Скрыть ответы';

  @override
  String get errorCommentReviewExists => 'Вы уже оставили отзыв на это медиа.';

  @override
  String get searchFieldHint => 'Поиск по названию, псевдониму, франшизе';

  @override
  String get searchFilterButton => 'Фильтры';

  @override
  String get searchSortPopular => 'Популярное';

  @override
  String get searchSortNewest => 'Новинки';

  @override
  String get searchSortRating => 'Рейтинг';

  @override
  String get searchEmptyTitle => 'Ничего не найдено';

  @override
  String get searchEmptySubtitle =>
      'Попробуйте изменить запрос или ослабить фильтры.';

  @override
  String get searchFiltersTitle => 'Фильтры';

  @override
  String get searchFiltersTypes => 'Типы медиа';

  @override
  String get searchFiltersGenres => 'Жанры';

  @override
  String get searchFiltersYears => 'Год выпуска';

  @override
  String get searchFiltersRating => 'Рейтинг не ниже';

  @override
  String get searchFiltersAge => 'Возрастное ограничение';

  @override
  String get searchApplyFilters => 'Применить';

  @override
  String get searchResetFilters => 'Сбросить';

  @override
  String get searchFilterAny => 'Любой';

  @override
  String get searchGenresFieldHint => 'Найти жанр';

  @override
  String searchFilterMinRatingChip(Object value) {
    return 'От $value';
  }

  @override
  String searchFilterAgeChip(Object age) {
    return 'До $age+';
  }

  @override
  String get profileAnonymousTitle => 'Пользователь';

  @override
  String get profileAvatarUpdated => 'Аватар обновлён';

  @override
  String get profileAvatarRemoved => 'Аватар удалён';

  @override
  String get profileChangeAvatar => 'Сменить аватар';

  @override
  String get profileRemoveAvatar => 'Удалить аватар';

  @override
  String profileAgeValue(Object age) {
    return '$age лет';
  }

  @override
  String get profileAccountSectionTitle => 'Аккаунт';

  @override
  String get profileAppSectionTitle => 'Приложение';

  @override
  String get profileAppSectionSubtitle =>
      'Тема и язык интерфейса для этого устройства и вашего профиля';

  @override
  String get profileThemeTitle => 'Тема';

  @override
  String get profileLanguageTitle => 'Язык интерфейса';

  @override
  String get profileContentSectionTitle => 'Контент и рекомендации';

  @override
  String get profileContentSectionSubtitle =>
      'Управление чувствительным контентом и персонализацией';

  @override
  String get profileSensitiveContentTitle => 'Чувствительный контент';

  @override
  String get profileSensitiveContentSubtitle =>
      'Показывать чувствительные жанры в каталоге и деталях';

  @override
  String get profileRecommendationAlgorithmTitle => 'Алгоритм рекомендаций';

  @override
  String get profileRecommendationAlgorithmSubtitle =>
      'Повлияет на будущую вкладку с подборками';

  @override
  String get profileRecommendationAlgorithmAuto => 'Авто';

  @override
  String get profileRecommendationAlgorithmPopular => 'По популярности';

  @override
  String get profileRecommendationAlgorithmTaste => 'По вкусовому профилю';

  @override
  String get profileHiddenTitle => 'Скрытые';

  @override
  String get profileHiddenSubtitle =>
      'Медиа, которое вы скрыли из каталога и лент';

  @override
  String get profileExcludedTitle => 'Исключено из рекомендаций';

  @override
  String get profileExcludedSubtitle =>
      'Эти медиа не будут попадать в подборки';

  @override
  String get profileHistoryTitle => 'История просмотров';

  @override
  String get profileHistorySubtitle =>
      'Недавно открытые и отмеченные как просмотренные медиа';

  @override
  String get profileActivitySectionTitle => 'Активность';

  @override
  String get profileActivitySectionSubtitle => 'Ваши следы в приложении';

  @override
  String get profileUnhideAction => 'Показать снова';

  @override
  String get profileIncludeInRecommendations => 'Вернуть в подборки';

  @override
  String get profileLogoutTitle => 'Выйти из аккаунта?';

  @override
  String get profileLogoutMessage => 'Вы сможете войти снова в любой момент.';

  @override
  String get profileLogoutTileSubtitle =>
      'Завершить текущую сессию на этом устройстве';

  @override
  String get recommendationAlgorithmLabel => 'Алгоритм';

  @override
  String get recommendationAllTypes => 'Все типы';

  @override
  String get recommendationRefreshButton => 'Обновить подборку';

  @override
  String get recommendationClearButton => 'Очистить';

  @override
  String get recommendationClearDone => 'Рекомендации очищены';

  @override
  String get recommendationEmptyTitle => 'Подборка закончилась';

  @override
  String get recommendationEmptySubtitle =>
      'Сейчас для выбранных типов больше нет рекомендаций.';

  @override
  String get recommendationReloadButton => 'Собрать заново';

  @override
  String get recommendationHintSwipeHorizontal =>
      'Горизонтальный свайп — перейти к следующей рекомендации';

  @override
  String get recommendationHintSwipeVertical =>
      'Вертикальный свайп — поставить оценку от 1 до 5 и сразу перейти дальше';

  @override
  String get recommendationCardSkip => 'Следующая';

  @override
  String get recommendationCardRate => 'Оценка';

  @override
  String get recommendationReasonPopular => 'Популярное';

  @override
  String get recommendationReasonHighRated => 'Высокий рейтинг';

  @override
  String get recommendationReasonNew => 'Новинка';

  @override
  String get errorRecommendationInvalidId =>
      'Некорректный идентификатор рекомендации.';

  @override
  String get errorRecommendationNotFound => 'Рекомендация не найдена.';

  @override
  String get recommendationTypesTitle => 'Типы для подборки';

  @override
  String get recommendationTypesSubtitle =>
      'Выберите, какие типы медиа включать в рекомендации';

  @override
  String get recommendationDebugClearTooltip => 'Очистить рекомендации';

  @override
  String get recommendationEmptyDebugHint =>
      'Для теста можно очистить рекомендации кнопкой справа снизу.';

  @override
  String get recommendationTypesOpenButton => 'Изменить типы';

  @override
  String get recommendationTypesSheetTitle => 'Типы для подборки';

  @override
  String get recommendationTypesSheetSubtitle =>
      'Можно выбрать несколько типов. Если ничего не отмечено — показываются все.';

  @override
  String get recommendationTypesApplyButton => 'Применить';

  @override
  String get recommendationTypesResetButton => 'Все типы';

  @override
  String get searchFilterYearFrom => 'От';

  @override
  String get searchFilterYearTo => 'До';

  @override
  String get searchFilterYearExactHint =>
      'Для точного выбора нажмите на значения';

  @override
  String get searchFilterPickYearTitle => 'Выберите год';

  @override
  String get profileCountryPickerHint => 'Выберите страну';

  @override
  String get profileBirthDateManualHint =>
      'Введите дату вручную в формате ДД.ММ.ГГГГ';

  @override
  String get appUnavailableTitle => 'Сервис временно недоступен';

  @override
  String get appUnavailableNetworkSubtitle =>
      'Не получается подключиться к серверу. Возможно, сейчас идут технические работы или соединение временно нестабильно.';

  @override
  String get appUnavailableGenericSubtitle =>
      'Во время запуска приложения что-то пошло не так. Попробуйте ещё раз немного позже.';

  @override
  String get appUnavailableHint => 'Мы уже стараемся всё восстановить.';

  @override
  String get errorServiceUnavailable =>
      'Сервис временно недоступен. Попробуйте ещё раз немного позже.';

  @override
  String get profileAiSectionTitle => 'AI-помощник';

  @override
  String get profileAiSectionSubtitle =>
      'Подключите провайдеров и модели для персональных AI-сценариев.';

  @override
  String get profileAiAddProvider => 'Добавить провайдера';

  @override
  String get profileAiEmptyTitle => 'Пока ничего не подключено';

  @override
  String get profileAiEmptySubtitle =>
      'Добавьте OpenRouter, OpenAI, YandexGPT или другой провайдер, чтобы использовать AI в рекомендациях и списках.';

  @override
  String get profileAiProviderLabel => 'Провайдер';

  @override
  String get profileAiModelLabel => 'Модель';

  @override
  String get profileAiApiKeyLabel => 'API key';

  @override
  String get profileAiBaseUrlLabel => 'Base URL';

  @override
  String get profileAiFolderIdLabel => 'Folder ID';

  @override
  String get profileAiAdditionalInstructionsLabel =>
      'Дополнительные инструкции';

  @override
  String get profileAiEnabledLabel => 'Включено';

  @override
  String get profileAiDefaultLabel => 'Использовать по умолчанию';

  @override
  String get profileAiSaveButton => 'Сохранить конфиг';

  @override
  String get profileAiDeleteButton => 'Удалить конфиг';

  @override
  String get profileAiTestButton => 'Проверить подключение';

  @override
  String get profileAiConfigured => 'Настроено';

  @override
  String get profileAiNotConfigured => 'Не настроено';

  @override
  String get profileAiSecretHint =>
      'Секреты хранятся безопасно и не отображаются после сохранения.';

  @override
  String get errorAiInvalidProvider => 'Некорректный AI-провайдер.';

  @override
  String get errorAiInvalidModel => 'Некорректная AI-модель.';

  @override
  String get errorAiInvalidSecret => 'Проверьте API-ключ AI-провайдера.';

  @override
  String get errorAiConfigNotFound => 'AI-конфигурация не найдена.';

  @override
  String get errorAiProviderNotConfigured => 'AI-провайдер не настроен.';

  @override
  String get errorAiTestFailed => 'Не удалось проверить AI-подключение.';

  @override
  String get profileAiConnectionModeServerProxy => 'Через сервер';

  @override
  String get profileAiConnectionModeDirect => 'Напрямую';

  @override
  String get profileAiServerRegionLabel => 'Регион сервера';

  @override
  String get profileAiAdditionalInstructionsHint =>
      'Например: учитывать только мои списки и не повторять уже предложенное';

  @override
  String get profileAiDisabledLabel => 'Отключено';

  @override
  String get errorAiProviderUnsupported =>
      'Этот AI-провайдер пока не поддерживается.';

  @override
  String get errorAiInvalidConfigId =>
      'Некорректный идентификатор AI-конфигурации.';

  @override
  String get errorAiInvalidMessage =>
      'Сообщение для AI должно быть от 1 до 150 символов.';

  @override
  String get errorAiInvalidSources =>
      'Выберите хотя бы один источник для анализа.';

  @override
  String get errorAiInvalidResult => 'AI-подборку не удалось сохранить.';

  @override
  String get errorAiProviderMissing =>
      'Сначала подключите AI-провайдера в профиле.';

  @override
  String get errorAiProviderRequestFailed =>
      'Не удалось получить ответ от AI-провайдера. Проверьте ключ или попробуйте позже.';

  @override
  String get errorAiProviderResponseInvalid =>
      'AI вернул некорректный ответ. Попробуйте изменить запрос.';

  @override
  String get errorAiProviderNotImplemented =>
      'Этот AI-провайдер пока не поддерживается для чата.';

  @override
  String get aiAssistantTitle => 'AI помощник';

  @override
  String get aiAssistantSubtitle => 'Работает с твоими списками';

  @override
  String get aiAssistantWelcomeMessage =>
      'Выбери источники, провайдера AI и напиши запрос. Например: «посоветуй мне какое аниме пересмотреть».';

  @override
  String get aiAssistantLoadingProviders => 'Загружаем провайдеры...';

  @override
  String get aiAssistantLoadingSources => 'Загружаем источники...';

  @override
  String get aiAssistantDefaultProvider => 'По умолчанию';

  @override
  String get aiAssistantDisabled => 'Отключён';

  @override
  String get aiAssistantServerRegion => 'Сервер';

  @override
  String get aiAssistantNoProviderTitle => 'AI провайдер не подключён';

  @override
  String get aiAssistantNoProviderSubtitle => 'Добавь API ключ в профиле';

  @override
  String get aiAssistantNoProviderSnackbar =>
      'Сначала подключи AI провайдера в профиле.';

  @override
  String get aiAssistantProviderSheetTitle => 'Выбор AI провайдера';

  @override
  String get aiAssistantProviderSheetSubtitle =>
      'Выбери подключенный провайдер, через который будет выполнен запрос.';

  @override
  String get aiAssistantSourcesTitle => 'Источники анализа';

  @override
  String get aiAssistantNoSourcesSelected => 'Источники не выбраны';

  @override
  String get aiAssistantSourcesSheetTitle => 'Выбор источников';

  @override
  String get aiAssistantSourcesSheetSubtitle =>
      'AI будет учитывать выбранные списки и оценки. Дубли отфильтрует сервер.';

  @override
  String get aiAssistantSourcesSearchHint => 'Найти список или источник';

  @override
  String get aiAssistantRecommendedSources => 'Рекомендуемые';

  @override
  String get aiAssistantClear => 'Очистить';

  @override
  String get aiAssistantCancel => 'Отмена';

  @override
  String get aiAssistantApply => 'Готово';

  @override
  String get aiAssistantSourcesNotFound => 'Ничего не найдено';

  @override
  String get aiAssistantEmptySourceSubtitle => 'Пока пусто';

  @override
  String get aiAssistantEmptyListSubtitle => 'Пустой список';

  @override
  String get aiAssistantNoRatingsSubtitle => 'Пока нет оценок';

  @override
  String get aiAssistantRatedSourceTitle => 'Оценённые';

  @override
  String aiAssistantMediaCountSubtitle(int count) {
    return '$count медиа в списке';
  }

  @override
  String aiAssistantRatedSourceSubtitle(int count) {
    return '$count оценённых медиа, без дублей со списками';
  }

  @override
  String aiAssistantSelectedCount(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get aiAssistantConnectionModeServerProxy => 'Прокси сервер';

  @override
  String get aiAssistantConnectionModeDirect => 'Напрямую';

  @override
  String get aiAssistantSuggestionRewatch =>
      'Посоветуй какое медиа пересомтреть';

  @override
  String get aiAssistantSuggestionMovie => 'Подбери фильм на вечер';

  @override
  String get aiAssistantSuggestionEvening => 'Что посмотреть из моих списков?';

  @override
  String get aiAssistantInputHint =>
      'Например: посоветуй мне какое аниме пересмотреть';

  @override
  String get aiAssistantChooseSourcesFirst =>
      'Сначала выбери источники анализа.';

  @override
  String get aiAssistantProviderDisabled => 'Этот AI провайдер отключён.';

  @override
  String aiAssistantThinking(String providerTitle) {
    return '$providerTitle анализирует выбранные источники...';
  }

  @override
  String get aiAssistantDefaultRecommendationReason =>
      'Подходит по выбранным источникам и твоим оценкам.';

  @override
  String get aiAssistantSaveAsAiList => 'Сохранить как AI список';

  @override
  String get aiAssistantSaveSheetTitle => 'Сохранить подборку';

  @override
  String aiAssistantSaveSheetSubtitle(int count) {
    return '$count медиа будут добавлены в новый пользовательский список.';
  }

  @override
  String get aiAssistantListNameLabel => 'Название списка';

  @override
  String get aiAssistantSaveList => 'Сохранить список';

  @override
  String get aiAssistantAnimeListName => 'AI • Аниме к пересмотру';

  @override
  String get aiAssistantMovieListName => 'AI • Фильмы на вечер';

  @override
  String get aiAssistantDefaultListName => 'AI • Подборка';

  @override
  String aiAssistantSavedRealList(String name) {
    return 'Список «$name» создан.';
  }
}
