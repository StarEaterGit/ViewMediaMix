import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../home/models/home_feed_bundle.dart';
import '../../home/models/home_user_context.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/profile_hub_repository.dart';
import 'user_profile_service.dart';

class ProfileHubService {
  ProfileHubService({
    ProfileHubRepository? repository,
    UserProfileService? userProfileService,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const ProfileHubRepository(),
        _userProfileService = userProfileService ?? UserProfileService(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  static const _defaultLimit = 20;

  final ProfileHubRepository _repository;
  final UserProfileService _userProfileService;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;
  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<ProfileOverviewDto> getOverview(Session session) async {
    final profile = await _userProfileService.getMyProfile(session);
    final profileId = profile.id;

    if (profileId == null) {
      throw AppApiException(
        code: AppErrorCodes.profileNotFound,
        messageKey: 'error.profile.notFound',
      );
    }

    final settings = await _repository.loadOrCreateSettings(session, profileId);

    return ProfileOverviewDto(
      profile: _userProfileService.toCurrentUserProfile(profile),
      settings: UserPreferencesDto(
        themeMode: settings.themeMode,
        interfaceLocale: settings.interfaceLocale,
        showSensitiveGenres: settings.showSensitiveGenres,
        recommendationAlgorithm: settings.recommendationAlgorithm,
      ),
      activity: ProfileActivityStatsDto(
        hiddenCount: await _repository.countHidden(session, profileId),
        historyCount: await _repository.countHistory(session, profileId),
        excludedCount: await _repository.countExcluded(session, profileId),
        favoritesCount: await _repository.countFavorites(session, profileId),
        ratedCount: await _repository.countRatings(session, profileId),
        listsCount: await _repository.countLists(session, profileId),
      ),
    );
  }

  Future<UserPreferencesDto> updateSettings(
      Session session,
      UpdateUserPreferencesRequest input,
      ) async {
    final profile = await _userProfileService.getMyProfile(session);
    final profileId = profile.id;

    if (profileId == null) {
      throw AppApiException(
        code: AppErrorCodes.profileNotFound,
        messageKey: 'error.profile.notFound',
      );
    }

    final existing = await _repository.loadOrCreateSettings(session, profileId);

    final themeMode = _validateThemeMode(input.themeMode);
    final interfaceLocale = _normalizeLocale(input.interfaceLocale) ?? 'ru';
    final recommendationAlgorithm = _validateRecommendationAlgorithm(
      input.recommendationAlgorithm,
    );

    final age = _calculateAge(profile.birthDate);
    final canUseSensitive = age != null && age >= 18;
    final showSensitiveGenres =
    canUseSensitive ? input.showSensitiveGenres : false;

    final saved = await _repository.saveSettings(
      session,
      settings: existing,
      themeMode: themeMode,
      interfaceLocale: interfaceLocale,
      showSensitiveGenres: showSensitiveGenres,
      recommendationAlgorithm: recommendationAlgorithm,
    );

    return UserPreferencesDto(
      themeMode: saved.themeMode,
      interfaceLocale: saved.interfaceLocale,
      showSensitiveGenres: saved.showSensitiveGenres,
      recommendationAlgorithm: saved.recommendationAlgorithm,
    );
  }

  Future<ProfileMediaPageDto> getHiddenItems(
      Session session, {
        String? localeOverride,
        int offset = 0,
        int limit = _defaultLimit,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;

    if (userProfileId == null) {
      return const ProfileMediaPageDto(items: [], nextOffset: null);
    }

    final orderedIds = await _repository.loadHiddenMediaIds(
      session,
      userProfileId,
    );

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
      ignoreHiddenFlag: true,
    );
  }

  Future<ProfileMediaPageDto> getHistoryItems(
      Session session, {
        String? localeOverride,
        int offset = 0,
        int limit = _defaultLimit,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;

    if (userProfileId == null) {
      return const ProfileMediaPageDto(items: [], nextOffset: null);
    }

    final orderedIds = await _repository.loadHistoryMediaIds(
      session,
      userProfileId,
    );

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
      ignoreHiddenFlag: true,
    );
  }

  Future<ProfileMediaPageDto> getExcludedItems(
      Session session, {
        String? localeOverride,
        int offset = 0,
        int limit = _defaultLimit,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;

    if (userProfileId == null) {
      return const ProfileMediaPageDto(items: [], nextOffset: null);
    }

    final orderedIds = await _repository.loadExcludedMediaIds(
      session,
      userProfileId,
    );

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
      ignoreHiddenFlag: true,
    );
  }

  Future<ProfileMediaPageDto> _buildPageFromOrderedMediaIds(
      Session session, {
        required String locale,
        required HomeUserContext userContext,
        required List<UuidValue> orderedMediaIds,
        required int offset,
        required int limit,
        required bool ignoreHiddenFlag,
      }) async {
    if (offset >= orderedMediaIds.length) {
      return const ProfileMediaPageDto(items: [], nextOffset: null);
    }

    final activeTypes = await _homeRepository.loadActiveTypes(session);

    final typeById = {
      for (final type in activeTypes)
        if (type.id != null) type.id!: type,
    };

    final cards = <HomeMediaCardDto>[];
    var scanOffset = offset;

    while (cards.length < limit && scanOffset < orderedMediaIds.length) {
      final slice = orderedMediaIds.skip(scanOffset).take(limit * 2).toList();
      if (slice.isEmpty) break;

      final mediaItems = await _repository.loadMediaItemsByIds(
        session,
        slice.toSet(),
      );

      final byId = {
        for (final item in mediaItems)
          if (item.id != null) item.id!: item,
      };

      final orderedItems = slice.map((id) => byId[id]).whereType<MediaItem>().toList();

      final bundle = await _homeRepository.loadBundle(
        session,
        mediaItems: orderedItems,
        userProfileId: userContext.userProfileId,
        userCountryCode: userContext.countryCode,
      );

      for (final item in orderedItems) {
        if (!_canAppearOnProfilePage(
          item: item,
          userContext: userContext,
          bundle: bundle,
          ignoreHiddenFlag: ignoreHiddenFlag,
        )) {
          continue;
        }

        final card = _toCardOrNull(item, locale, bundle, typeById);
        if (card != null) {
          cards.add(card);
        }

        if (cards.length >= limit) break;
      }

      scanOffset += slice.length;
    }

    final nextOffset = scanOffset < orderedMediaIds.length ? scanOffset : null;

    return ProfileMediaPageDto(
      items: cards,
      nextOffset: nextOffset,
    );
  }

  bool _canAppearOnProfilePage({
    required MediaItem item,
    required HomeUserContext userContext,
    required HomeFeedBundle bundle,
    required bool ignoreHiddenFlag,
  }) {
    final itemId = item.id;
    if (itemId == null) return false;

    if (!item.isPublished) return false;

    if (!ignoreHiddenFlag && bundle.hiddenByMediaId[itemId] == true) {
      return false;
    }

    final countryPolicy = bundle.countryPolicyByMediaId[itemId];
    if (countryPolicy?.isBlocked == true) {
      return false;
    }

    final effectiveMinAge =
        countryPolicy?.minAgeOverride ?? item.defaultAgeRatingMin;

    final userAge = _calculateAge(userContext.birthDate);
    if (effectiveMinAge > 0 && (userAge == null || userAge < effectiveMinAge)) {
      return false;
    }

    final links = bundle.mediaGenresByMediaId[itemId] ?? const [];
    final hasSensitiveGenre = links.any((link) {
      final genreId = link.genreId;
      if (genreId == null) return false;

      return bundle.genreById[genreId]?.isSensitiveGenre ?? false;
    });

    if (hasSensitiveGenre) {
      if (userAge == null || userAge < 18) return false;
      if (!userContext.showSensitiveGenres) return false;
    }

    return true;
  }

  HomeMediaCardDto? _toCardOrNull(
      MediaItem item,
      String locale,
      HomeFeedBundle bundle,
      Map<UuidValue, MediaType> typeById,
      ) {
    final itemId = item.id;
    final mediaTypeId = item.mediaTypeId;

    if (itemId == null || mediaTypeId == null) return null;

    final mediaTranslations = bundle.translationsByMediaId[itemId] ?? const [];

    final mediaTitle = _pickMediaTitle(
      locale: locale,
      defaultLocale: item.defaultLocale,
      rows: mediaTranslations,
    );

    final imageUrl = _mediaUrlResolver.resolve(
      item.posterUrl ?? bundle.firstFrameByMediaId[itemId]?.imageUrl,
    ) ??
        '';

    final trailerUrl = _mediaUrlResolver.resolve(item.trailerUrl);

    final links = List<MediaGenre>.from(
      bundle.mediaGenresByMediaId[itemId] ?? const [],
    )..sort((a, b) {
      final primaryCompare =
      (b.isPrimary ? 1 : 0).compareTo(a.isPrimary ? 1 : 0);
      if (primaryCompare != 0) return primaryCompare;

      return b.weight.compareTo(a.weight);
    });

    final genres = <String>[];

    for (final link in links.take(3)) {
      final genreId = link.genreId;
      if (genreId == null) continue;

      final genre = bundle.genreById[genreId];
      final translations = bundle.genreTranslationsByGenreId[genreId] ?? const [];

      genres.add(
        _pickGenreTitle(
          locale: locale,
          fallbackCode: genre?.code ?? '',
          rows: translations,
        ),
      );
    }

    return HomeMediaCardDto(
      id: itemId.toString(),
      mediaTypeCode: typeById[mediaTypeId]?.code ?? 'unknown',
      title: mediaTitle,
      imageUrl: imageUrl,
      trailerUrl: trailerUrl,
      rating: item.averageRating,
      genres: genres,
      isFavorite: bundle.favoritesByMediaId[itemId] ?? false,
    );
  }

  String _pickMediaTitle({
    required String locale,
    required String defaultLocale,
    required List<MediaTranslation> rows,
  }) {
    MediaTranslation? preferred;
    MediaTranslation? fallback;
    MediaTranslation? first;

    final normalizedDefaultLocale = _normalizeLocale(defaultLocale);

    for (final row in rows) {
      first ??= row;

      if (_sameLocale(row.locale, locale)) {
        preferred = row;
      }

      if (normalizedDefaultLocale != null &&
          _sameLocale(row.locale, normalizedDefaultLocale)) {
        fallback = row;
      }
    }

    return preferred?.title ?? fallback?.title ?? first?.title ?? 'Untitled';
  }

  String _pickGenreTitle({
    required String locale,
    required String fallbackCode,
    required List<GenreTranslation> rows,
  }) {
    GenreTranslation? preferred;
    GenreTranslation? first;

    for (final row in rows) {
      first ??= row;

      if (_sameLocale(row.locale, locale)) {
        preferred = row;
      }
    }

    return preferred?.name ?? first?.name ?? fallbackCode;
  }

  String _validateThemeMode(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'light':
        return 'light';
      case 'dark':
        return 'dark';
      case 'system':
      default:
        return 'system';
    }
  }

  String _validateRecommendationAlgorithm(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'popular':
      case 'popular_v1':
        return 'popular_v1';

      case 'ai':
      case 'ai_picks':
      case 'ai_picks_v1':
        return 'ai_picks_v1';

      case 'taste':
        return 'taste';

      case 'auto':
      default:
        return 'auto';
    }
  }

  String? _normalizeLocale(String? value) {
    if (value == null) return null;

    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return null;

    return normalized.split(RegExp(r'[-_]')).first;
  }

  bool _sameLocale(String rowLocale, String targetLocale) {
    return _normalizeLocale(rowLocale) == _normalizeLocale(targetLocale);
  }

  int? _calculateAge(DateTime? birthDate) {
    if (birthDate == null) return null;

    final now = DateTime.now().toUtc();
    var age = now.year - birthDate.year;

    final hadBirthdayThisYear = now.month > birthDate.month ||
        (now.month == birthDate.month && now.day >= birthDate.day);

    if (!hadBirthdayThisYear) {
      age -= 1;
    }

    return age;
  }
}