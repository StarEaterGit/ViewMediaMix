import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../home/models/home_feed_bundle.dart';
import '../../home/models/home_user_context.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/recommendation_repository.dart';
import '../strategies/popular_recommendation_strategy.dart';
import '../strategies/recommendation_strategy.dart';
import '../strategies/recommendation_strategy_registry.dart';

class RecommendationService {
  RecommendationService({
    RecommendationRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
    RecommendationStrategyRegistry? strategyRegistry,
  })  : _repository = repository ?? const RecommendationRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy(),
        _strategyRegistry =
            strategyRegistry ?? const RecommendationStrategyRegistry();

  static const _maxFeedWindow = 120;
  static const _scanChunk = 20;

  final RecommendationRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;
  final RecommendationStrategyRegistry _strategyRegistry;
  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<RecommendationConfigDto> getConfig(
      Session session, {
        String? localeOverride,
      }) async {
    final locale = _resolveLocale(session, localeOverride);
    final profile = await _repository.requireCurrentProfile(session);
    final settings = await _repository.loadUserSettings(session, profile.id!);

    final activeTypes = await _homeRepository.loadActiveTypes(session);
    final typeIds = activeTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final translations = await _homeRepository.loadTypeTranslations(
      session,
      typeIds,
    );

    final mediaTypes = activeTypes
        .where((e) => e.id != null)
        .map(
          (type) => RecommendationFilterOptionDto(
        code: type.code,
        title: _pickMediaTypeTitle(
          locale: locale,
          code: type.code,
          rows: translations[type.id!] ?? const [],
        ),
      ),
    )
        .toList();

    final algorithms = _strategyRegistry.all
        .map(
          (e) => RecommendationAlgorithmOptionDto(
        code: e.code,
        title: _algorithmTitle(locale, e.code),
      ),
    )
        .toList();

    final defaultStrategy =
    _strategyRegistry.resolve(settings?.recommendationAlgorithm);

    return RecommendationConfigDto(
      algorithms: algorithms,
      mediaTypes: mediaTypes,
      defaultAlgorithm: defaultStrategy.code,
    );
  }

  Future<RecommendationFeedDto> getFeed(
      Session session,
      RecommendationFeedRequest input, {
        String? localeOverride,
      }) async {
    final locale = _resolveLocale(session, localeOverride);
    final profile = await _repository.requireCurrentProfile(session);
    final settings = await _repository.loadUserSettings(session, profile.id!);
    final userContext = await _homeRepository.loadUserContext(session);

    final strategy = _strategyRegistry.resolve(
      (input.algorithmCode?.trim().isNotEmpty ?? false)
          ? input.algorithmCode
          : settings?.recommendationAlgorithm,
    );

    final activeTypes = await _homeRepository.loadActiveTypes(session);
    final activeTypeIds =
    activeTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final typeById = <UuidValue, MediaType>{
      for (final type in activeTypes)
        if (type.id != null) type.id!: type,
    };

    final selectedTypeCodes = input.mediaTypeCodes
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet();

    final selectedTypeIds = selectedTypeCodes.isEmpty
        ? activeTypeIds
        : activeTypes
        .where((e) => selectedTypeCodes.contains(e.code))
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    RecommendationBatch? batch;
    if (!input.refresh) {
      batch = await _repository.loadLatestBatch(
        session,
        userProfileId: profile.id!,
        algorithm: strategy.code,
        algorithmVersion: strategy.version,
      );
    }

    if (batch == null || batch.id == null) {
      batch = await _generateBatch(
        session,
        profile: profile,
        userContext: userContext,
        strategy: strategy,
        activeTypeIds: activeTypeIds,
      );
    }

    final ratedMediaIds = await _repository.loadRatedMediaIds(
      session,
      profile.id!,
    );

    final listedMediaIds = await _repository.loadListedMediaIds(
      session,
      profile.id!,
    );

    final statesByMediaId = await _repository.loadUserStates(
      session,
      profile.id!,
    );

    final limit = input.limit.clamp(1, 10);
    final totalRows = await _repository.countBatchRows(session, batch.id!);

    final collectedRows = <UserRecommendation>[];
    final collectedMedia = <MediaItem>[];

    var scanOffset = input.offset < 0 ? 0 : input.offset;

    while (collectedRows.length < limit && scanOffset < totalRows) {
      final rows = await _repository.loadBatchRows(
        session,
        batchId: batch.id!,
        offset: scanOffset,
        limit: _scanChunk,
      );

      if (rows.isEmpty) break;

      scanOffset += rows.length;

      final mediaIds = rows.map((e) => e.mediaId).whereType<UuidValue>().toSet();

      final mediaItems = await _repository.loadMediaItemsByIds(
        session,
        mediaIds,
      );

      final mediaById = {
        for (final item in mediaItems)
          if (item.id != null) item.id!: item,
      };

      final bundle = await _homeRepository.loadBundle(
        session,
        mediaItems: mediaItems,
        userProfileId: userContext.userProfileId,
        userCountryCode: userContext.countryCode,
      );

      for (final row in rows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;
        if (row.dismissedAt != null) continue;

        final media = mediaById[mediaId];
        if (media == null || media.mediaTypeId == null || media.id == null) {
          continue;
        }

        if (!selectedTypeIds.contains(media.mediaTypeId!)) {
          continue;
        }

        if (ratedMediaIds.contains(media.id!)) continue;
        if (listedMediaIds.contains(media.id!)) continue;

        final state = statesByMediaId[media.id!];
        if (state?.isHidden == true) continue;
        if (state?.excludeFromRecommendations == true) continue;
        if (state?.isFavorite == true) continue;

        final canView = _visibilityPolicy.canView(
          item: media,
          userContext: userContext,
          bundle: bundle,
        );

        if (!canView) continue;

        collectedRows.add(row);
        collectedMedia.add(media);

        if (collectedRows.length >= limit) break;
      }
    }

    final nextOffset = scanOffset < totalRows ? scanOffset : null;

    if (collectedRows.isEmpty) {
      return RecommendationFeedDto(
        batchId: batch.id.toString(),
        items: const [],
        nextOffset: nextOffset,
      );
    }

    final responseBundle = await _homeRepository.loadBundle(
      session,
      mediaItems: collectedMedia,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final items = <RecommendationCardDto>[];

    for (var i = 0; i < collectedRows.length; i++) {
      final row = collectedRows[i];
      final media = collectedMedia[i];

      final dto = _toCardOrNull(
        row: row,
        item: media,
        locale: locale,
        bundle: responseBundle,
        typeById: typeById,
      );

      if (dto != null) {
        items.add(dto);
      }
    }

    return RecommendationFeedDto(
      batchId: batch.id.toString(),
      items: items,
      nextOffset: nextOffset,
    );
  }

  Future<void> dismiss(
      Session session,
      RecommendationSwipeRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);

    final recommendationId = _parseUuid(
      input.recommendationId,
      code: AppErrorCodes.invalidRecommendationId,
      key: 'error.recommendation.invalidId',
    );

    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    final row = await _repository.loadRecommendationById(
      session,
      recommendationId: recommendationId,
      userProfileId: profile.id!,
    );

    if (row == null || row.id == null || row.mediaId != mediaId) {
      throw AppApiException(
        code: AppErrorCodes.recommendationNotFound,
        messageKey: 'error.recommendation.notFound',
      );
    }

    final now = DateTime.now().toUtc();

    if (row.dismissedAt == null) {
      await _repository.updateRecommendation(
        session,
        row.copyWith(dismissedAt: now),
      );
    }

    await _repository.upsertRecommendationState(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      excludeFromRecommendations: true,
      recommendationConsumedAt: now,
    );
  }

  Future<void> rate(
      Session session,
      RecommendationRateRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);

    final recommendationId = _parseUuid(
      input.recommendationId,
      code: AppErrorCodes.invalidRecommendationId,
      key: 'error.recommendation.invalidId',
    );

    final mediaId = _parseUuid(
      input.mediaId,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    if (input.score < 1 || input.score > 5) {
      throw AppApiException(
        code: AppErrorCodes.invalidRatingScore,
        messageKey: 'error.rating.invalidScore',
      );
    }

    final row = await _repository.loadRecommendationById(
      session,
      recommendationId: recommendationId,
      userProfileId: profile.id!,
    );

    if (row == null || row.id == null || row.mediaId != mediaId) {
      throw AppApiException(
        code: AppErrorCodes.recommendationNotFound,
        messageKey: 'error.recommendation.notFound',
      );
    }

    final now = DateTime.now().toUtc();

    await _repository.setRating(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      score: input.score,
    );

    await _repository.updateRecommendation(
      session,
      row.copyWith(dismissedAt: now),
    );

    await _repository.upsertRecommendationState(
      session,
      userProfileId: profile.id!,
      mediaId: mediaId,
      excludeFromRecommendations: true,
      recommendationConsumedAt: now,
    );
  }

  Future<void> clearAll(Session session) async {
    final profile = await _repository.requireCurrentProfile(session);
    await _repository.clearRecommendationData(session, profile.id!);
  }

  Future<RecommendationBatch> _generateBatch(
      Session session, {
        required UserProfileExtra profile,
        required HomeUserContext userContext,
        required RecommendationStrategy strategy,
        required Set<UuidValue> activeTypeIds,
      }) async {
    final candidates = await _repository.loadPublishedCandidates(
      session,
      activeTypeIds: activeTypeIds,
    );

    final ratedMediaIds = await _repository.loadRatedMediaIds(
      session,
      profile.id!,
    );

    final listedMediaIds = await _repository.loadListedMediaIds(
      session,
      profile.id!,
    );

    final statesByMediaId = await _repository.loadUserStates(
      session,
      profile.id!,
    );

    final prefiltered = candidates.where((item) {
      final itemId = item.id;
      if (itemId == null) return false;

      if (ratedMediaIds.contains(itemId)) return false;
      if (listedMediaIds.contains(itemId)) return false;

      final state = statesByMediaId[itemId];
      if (state?.isHidden == true) return false;
      if (state?.excludeFromRecommendations == true) return false;
      if (state?.isFavorite == true) return false;

      return true;
    }).toList();

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: prefiltered,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visible = prefiltered.where((item) {
      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();

    final scored = await strategy.score(
      session,
      candidates: visible,
    );

    await _repository.deleteAllBatchesForUser(session, profile.id!);

    final now = DateTime.now().toUtc();

    final batch = await _repository.insertBatch(
      session,
      RecommendationBatch(
        userProfileId: profile.id!,
        algorithm: strategy.code,
        algorithmVersion: strategy.version,
        generatedAt: now,
      ),
    );

    if (batch.id == null || scored.isEmpty) {
      return batch;
    }

    final rows = <UserRecommendation>[];

    for (final entry in scored.take(_maxFeedWindow)) {
      final mediaId = entry.item.id;
      if (mediaId == null) continue;

      rows.add(
        UserRecommendation(
          batchId: batch.id!,
          userProfileId: profile.id!,
          mediaId: mediaId,
          algorithm: strategy.code,
          score: entry.score,
          reasonCode: entry.reasonCode,
          generatedAt: now,
          shownAt: null,
          clickedAt: null,
          dismissedAt: null,
        ),
      );
    }

    await _repository.insertRecommendationRows(session, rows);
    return batch;
  }

  RecommendationCardDto? _toCardOrNull({
    required UserRecommendation row,
    required MediaItem item,
    required String locale,
    required HomeFeedBundle bundle,
    required Map<UuidValue, MediaType> typeById,
  }) {
    final itemId = item.id;
    final mediaTypeId = item.mediaTypeId;
    final rowId = row.id;

    if (itemId == null || mediaTypeId == null || rowId == null) {
      return null;
    }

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
      final translations =
          bundle.genreTranslationsByGenreId[genreId] ?? const [];

      genres.add(
        _pickGenreTitle(
          locale: locale,
          fallbackCode: genre?.code ?? '',
          rows: translations,
        ),
      );
    }

    final mediaTypeCode = typeById[mediaTypeId]?.code ?? 'unknown';

    return RecommendationCardDto(
      recommendationId: rowId.toString(),
      mediaId: itemId.toString(),
      mediaTypeCode: mediaTypeCode,
      title: mediaTitle,
      imageUrl: imageUrl,
      trailerUrl: trailerUrl,
      rating: item.averageRating,
      genres: genres,
      isFavorite: bundle.favoritesByMediaId[itemId] ?? false,
      reasonCode: row.reasonCode,
    );
  }

  String _resolveLocale(Session session, String? localeOverride) {
    return _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';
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

  String _pickMediaTypeTitle({
    required String locale,
    required String code,
    required List<MediaTypeTranslation> rows,
  }) {
    MediaTypeTranslation? preferred;
    MediaTypeTranslation? first;

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) {
        preferred = row;
      }
    }

    return preferred?.name ?? first?.name ?? code;
  }

  String _algorithmTitle(String locale, String code) {
    switch (code) {
      case 'popular_v1':
        return locale == 'ru' ? 'Популярное' : 'Popular';
      default:
        return code;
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

  UuidValue _parseUuid(
      String raw, {
        required String code,
        required String key,
      }) {
    try {
      return UuidValue.fromString(raw);
    } catch (_) {
      throw AppApiException(
        code: code,
        messageKey: key,
      );
    }
  }
}