import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../ai_settings/services/ai_key_cipher.dart';
import '../../home/models/home_feed_bundle.dart';
import '../../home/models/home_user_context.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/recommendation_repository.dart';
import '../strategies/recommendation_strategy.dart';
import '../strategies/recommendation_strategy_registry.dart';
import 'ai_recommendation_title_client.dart';

class RecommendationService {
  RecommendationService({
    RecommendationRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
    RecommendationStrategyRegistry? strategyRegistry,
    AiRecommendationTitleClient? aiClient,
    AiKeyCipher? cipher,
  })  : _repository = repository ?? const RecommendationRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy(),
        _strategyRegistry =
            strategyRegistry ?? const RecommendationStrategyRegistry(),
        _aiClient = aiClient ?? const AiRecommendationTitleClient(),
        _cipher = cipher ?? AiKeyCipher();

  static const _maxFeedWindow = 120;
  static const _scanChunk = 20;
  static const _aiTitleLimit = 20;
  static const _aiMatchedLimit = 5;

  static const _aiFallbackProviderMissing =
      'ai_provider_missing_fallback_popular';

  static const _aiFallbackProviderFailed =
      'ai_provider_failed_fallback_popular';

  static const _aiFallbackNoMatches =
      'ai_no_matches_fallback_popular';

  final RecommendationRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;
  final RecommendationStrategyRegistry _strategyRegistry;
  final AiRecommendationTitleClient _aiClient;
  final AiKeyCipher _cipher;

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
          (strategy) => RecommendationAlgorithmOptionDto(
        code: strategy.code,
        title: _algorithmTitle(locale, strategy.code),
      ),
    )
        .toList();

    final defaultStrategy = _strategyRegistry.resolve(
      settings?.recommendationAlgorithm,
    );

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
    String? fallbackNoticeCode;
    String? usedAlgorithmCode;

    if (!input.refresh) {
      batch = await _repository.loadLatestBatch(
        session,
        userProfileId: profile.id!,
        algorithm: strategy.code,
        algorithmVersion: strategy.version,
      );

      if (batch != null) {
        usedAlgorithmCode = batch.algorithm;
      }
    }

    if (batch == null || batch.id == null) {
      if (strategy.code == 'ai_picks_v1') {
        final generated = await _generateAiBatch(
          session,
          profile: profile,
          userContext: userContext,
          strategy: strategy,
          activeTypes: activeTypes,
          activeTypeIds: activeTypeIds,
          locale: locale,
        );

        batch = generated.batch;
        usedAlgorithmCode = generated.usedAlgorithmCode;
        fallbackNoticeCode = generated.fallbackNoticeCode;
      } else {
        batch = await _generatePopularBatch(
          session,
          profile: profile,
          userContext: userContext,
          strategy: strategy,
          activeTypeIds: activeTypeIds,
        );

        usedAlgorithmCode = batch.algorithm;
      }
    }

    final batchId = batch.id;

    if (batchId == null) {
      return RecommendationFeedDto(
        batchId: null,
        items: const [],
        nextOffset: null,
        usedAlgorithmCode: usedAlgorithmCode ?? strategy.code,
        fallbackNoticeCode: fallbackNoticeCode,
      );
    }

    usedAlgorithmCode ??= batch.algorithm;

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

    final limit = input.limit.clamp(1, 10).toInt();
    final totalRows = await _repository.countBatchRows(session, batchId);

    final collectedRows = <UserRecommendation>[];
    final collectedMedia = <MediaItem>[];

    var scanOffset = input.offset < 0 ? 0 : input.offset;

    while (collectedRows.length < limit && scanOffset < totalRows) {
      final rows = await _repository.loadBatchRows(
        session,
        batchId: batchId,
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

        if (!selectedTypeIds.contains(media.mediaTypeId!)) continue;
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
        batchId: batchId.toString(),
        items: const [],
        nextOffset: nextOffset,
        usedAlgorithmCode: usedAlgorithmCode,
        fallbackNoticeCode: fallbackNoticeCode,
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
      final dto = _toCardOrNull(
        row: collectedRows[i],
        item: collectedMedia[i],
        locale: locale,
        bundle: responseBundle,
        typeById: typeById,
      );

      if (dto != null) items.add(dto);
    }

    return RecommendationFeedDto(
      batchId: batchId.toString(),
      items: items,
      nextOffset: nextOffset,
      usedAlgorithmCode: usedAlgorithmCode,
      fallbackNoticeCode: fallbackNoticeCode,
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

  Future<RecommendationBatch> _generatePopularBatch(
      Session session, {
        required UserProfileExtra profile,
        required HomeUserContext userContext,
        required RecommendationStrategy strategy,
        required Set<UuidValue> activeTypeIds,
      }) async {
    final visible = await _loadVisibleRecommendationCandidates(
      session,
      profile: profile,
      userContext: userContext,
      activeTypeIds: activeTypeIds,
    );

    final scored = await strategy.score(
      session,
      candidates: visible,
    );

    return _saveBatch(
      session,
      profile: profile,
      strategy: strategy,
      entries: scored
          .take(_maxFeedWindow)
          .map(
            (entry) => _RecommendationRowSeed(
          mediaId: entry.item.id,
          score: entry.score,
          reasonCode: entry.reasonCode,
        ),
      )
          .toList(),
    );
  }

  Future<_GeneratedRecommendationBatch> _generateAiBatch(
      Session session, {
        required UserProfileExtra profile,
        required HomeUserContext userContext,
        required RecommendationStrategy strategy,
        required List<MediaType> activeTypes,
        required Set<UuidValue> activeTypeIds,
        required String locale,
      }) async {
    final visible = await _loadVisibleRecommendationCandidates(
      session,
      profile: profile,
      userContext: userContext,
      activeTypeIds: activeTypeIds,
    );

    if (visible.isEmpty) {
      final batch = await _saveBatch(
        session,
        profile: profile,
        strategy: strategy,
        entries: const [],
      );

      return _GeneratedRecommendationBatch(
        batch: batch,
        usedAlgorithmCode: strategy.code,
        fallbackNoticeCode: null,
      );
    }

    final config = await _repository.loadDefaultEnabledAiConfig(
      session,
      profile.id!,
    );

    if (config == null) {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackProviderMissing,
      );
    }

    final typeById = {
      for (final type in activeTypes)
        if (type.id != null) type.id!: type,
    };

    final allowedTypeCodes = activeTypes.map((e) => e.code).toSet();

    final userLists = await _repository.loadUserLists(session, profile.id!);
    final listItems = await _repository.loadUserListItems(
      session,
      userLists.map((e) => e.id).whereType<UuidValue>().toSet(),
    );

    final userRatings = await _repository.loadUserRatings(session, profile.id!);

    final existingRecommendations =
    await _repository.loadExistingRecommendationsForUser(
      session,
      profile.id!,
    );

    final userMediaIds = <UuidValue>{
      ...listItems.map((e) => e.mediaId).whereType<UuidValue>(),
      ...userRatings.map((e) => e.mediaId).whereType<UuidValue>(),
    };

    final existingRecommendedIds = existingRecommendations
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toSet();

    final userMedia = await _repository.loadMediaItemsByIds(
      session,
      userMediaIds,
    );

    final existingMedia = await _repository.loadMediaItemsByIds(
      session,
      existingRecommendedIds,
    );

    final userMediaTitles = await _titlesForMedia(
      session,
      mediaItems: userMedia,
      locale: locale,
    );

    final existingTitles = await _titlesForMedia(
      session,
      mediaItems: existingMedia,
      locale: locale,
    );

    final ratingByMediaId = {
      for (final rating in userRatings)
        if (rating.mediaId != null) rating.mediaId!: rating.score,
    };

    final userTastePayload = <Map<String, dynamic>>[];

    for (final item in userMedia) {
      final id = item.id;
      final typeId = item.mediaTypeId;
      if (id == null || typeId == null) continue;

      userTastePayload.add({
        'title': userMediaTitles[id] ?? 'Untitled',
        'media_type': typeById[typeId]?.code ?? 'unknown',
        'user_rating': ratingByMediaId[id],
      });
    }

    late final Map<String, String> secretJson;

    try {
      secretJson = _cipher.decryptJson(config.encryptedSecretJson);
    } catch (_) {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackProviderFailed,
      );
    }

    late final List<String> aiTitles;

    try {
      aiTitles = await _aiClient.generateTitles(
        config: config,
        secretJson: secretJson,
        localeCode: locale,
        mediaTypeCodes: allowedTypeCodes.toList()..sort(),
        userTasteMedia: userTastePayload.take(120).toList(),
        alreadyRecommendedTitles: existingTitles.values.toList(),
        limit: _aiTitleLimit,
      );
    } on AppApiException {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackProviderFailed,
      );
    } catch (_) {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackProviderFailed,
      );
    }

    if (aiTitles.isEmpty) {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackNoMatches,
      );
    }

    final allTitlesByMediaId = await _allTitlesForMedia(
      session,
      mediaItems: visible,
      locale: locale,
    );

    final matched = _matchAiTitlesToMedia(
      titles: aiTitles,
      candidates: visible,
      titlesByMediaId: allTitlesByMediaId,
    ).take(_aiMatchedLimit).toList();

    if (matched.isEmpty) {
      return _generateAiFallbackPopularBatch(
        session,
        profile: profile,
        strategy: strategy,
        visible: visible,
        fallbackNoticeCode: _aiFallbackNoMatches,
      );
    }

    final entries = <_RecommendationRowSeed>[];

    for (var i = 0; i < matched.length; i++) {
      entries.add(
        _RecommendationRowSeed(
          mediaId: matched[i].id,
          score: 1000.0 - i,
          reasonCode: 'ai_pick',
        ),
      );
    }

    final batch = await _saveBatch(
      session,
      profile: profile,
      strategy: strategy,
      entries: entries,
    );

    return _GeneratedRecommendationBatch(
      batch: batch,
      usedAlgorithmCode: strategy.code,
      fallbackNoticeCode: null,
    );
  }

  Future<_GeneratedRecommendationBatch> _generateAiFallbackPopularBatch(
      Session session, {
        required UserProfileExtra profile,
        required RecommendationStrategy strategy,
        required List<MediaItem> visible,
        required String fallbackNoticeCode,
      }) async {
    final fallbackStrategy = _strategyRegistry.resolve('popular_v1');

    final scored = await fallbackStrategy.score(
      session,
      candidates: visible,
    );

    final batch = await _saveBatch(
      session,
      profile: profile,
      strategy: strategy,
      entries: scored
          .take(_maxFeedWindow)
          .map(
            (entry) => _RecommendationRowSeed(
          mediaId: entry.item.id,
          score: entry.score,
          reasonCode: entry.reasonCode,
        ),
      )
          .toList(),
    );

    return _GeneratedRecommendationBatch(
      batch: batch,
      usedAlgorithmCode: fallbackStrategy.code,
      fallbackNoticeCode: fallbackNoticeCode,
    );
  }

  Future<List<MediaItem>> _loadVisibleRecommendationCandidates(
      Session session, {
        required UserProfileExtra profile,
        required HomeUserContext userContext,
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

    return prefiltered.where((item) {
      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();
  }

  Future<RecommendationBatch> _saveBatch(
      Session session, {
        required UserProfileExtra profile,
        required RecommendationStrategy strategy,
        required List<_RecommendationRowSeed> entries,
      }) async {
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

    if (batch.id == null || entries.isEmpty) return batch;

    final rows = <UserRecommendation>[];

    for (final entry in entries.take(_maxFeedWindow)) {
      final mediaId = entry.mediaId;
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

  Future<Map<UuidValue, String>> _titlesForMedia(
      Session session, {
        required List<MediaItem> mediaItems,
        required String locale,
      }) async {
    final mediaIds = mediaItems.map((e) => e.id).whereType<UuidValue>().toSet();
    if (mediaIds.isEmpty) return const {};

    final translations = await MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );

    final byMediaId = <UuidValue, List<MediaTranslation>>{};

    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      byMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    return {
      for (final item in mediaItems)
        if (item.id != null)
          item.id!: _pickMediaTitle(
            locale: locale,
            defaultLocale: item.defaultLocale,
            rows: byMediaId[item.id!] ?? const [],
          ),
    };
  }

  Future<Map<UuidValue, Set<String>>> _allTitlesForMedia(
      Session session, {
        required List<MediaItem> mediaItems,
        required String locale,
      }) async {
    final mediaIds = mediaItems.map((e) => e.id).whereType<UuidValue>().toSet();
    if (mediaIds.isEmpty) return const {};

    final translations = await MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );

    final byMediaId = <UuidValue, List<MediaTranslation>>{};

    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      byMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    final result = <UuidValue, Set<String>>{};

    for (final item in mediaItems) {
      final itemId = item.id;
      if (itemId == null) continue;

      final rows = byMediaId[itemId] ?? const <MediaTranslation>[];

      final titles = <String>{};

      final picked = _pickMediaTitle(
        locale: locale,
        defaultLocale: item.defaultLocale,
        rows: rows,
      );

      if (picked.trim().isNotEmpty && picked != 'Untitled') {
        titles.add(picked.trim());
      }

      for (final row in rows) {
        final title = row.title.trim();
        if (title.isNotEmpty) {
          titles.add(title);
        }
      }

      if (titles.isNotEmpty) {
        result[itemId] = titles;
      }
    }

    return result;
  }

  List<MediaItem> _matchAiTitlesToMedia({
    required List<String> titles,
    required List<MediaItem> candidates,
    required Map<UuidValue, Set<String>> titlesByMediaId,
  }) {
    final candidateById = {
      for (final item in candidates)
        if (item.id != null) item.id!: item,
    };

    final candidateByNormalizedTitle = <String, MediaItem>{};
    final normalizedTitlesByItem = <UuidValue, Set<String>>{};

    for (final item in candidates) {
      final id = item.id;
      if (id == null) continue;

      final itemTitles = titlesByMediaId[id] ?? const <String>{};
      final normalizedSet = <String>{};

      for (final title in itemTitles) {
        final normalized = _normalizeTitle(title);
        if (normalized.isEmpty) continue;

        normalizedSet.add(normalized);
        candidateByNormalizedTitle.putIfAbsent(normalized, () => item);
      }

      if (normalizedSet.isNotEmpty) {
        normalizedTitlesByItem[id] = normalizedSet;
      }
    }

    final result = <MediaItem>[];
    final seen = <UuidValue>{};

    void addItem(MediaItem item) {
      final id = item.id;
      if (id == null) return;
      if (!seen.add(id)) return;

      result.add(item);
    }

    for (final rawTitle in titles) {
      final normalized = _normalizeTitle(rawTitle);
      if (normalized.isEmpty) continue;

      final exact = candidateByNormalizedTitle[normalized];

      if (exact != null) {
        addItem(exact);
        continue;
      }

      if (normalized.length < 4) continue;

      MediaItem? fuzzy;

      for (final entry in normalizedTitlesByItem.entries) {
        for (final candidateTitle in entry.value) {
          if (candidateTitle.contains(normalized) ||
              normalized.contains(candidateTitle)) {
            fuzzy = candidateById[entry.key];
            break;
          }
        }

        if (fuzzy != null) break;
      }

      if (fuzzy != null) {
        addItem(fuzzy);
      }
    }

    return result;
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

    if (itemId == null || mediaTypeId == null || rowId == null) return null;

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

    return RecommendationCardDto(
      recommendationId: rowId.toString(),
      mediaId: itemId.toString(),
      mediaTypeCode: typeById[mediaTypeId]?.code ?? 'unknown',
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

  String _algorithmTitle(String locale, String code) {
    switch (code) {
      case 'popular_v1':
        return locale == 'ru' ? 'Популярное' : 'Popular';
      case 'ai_picks_v1':
        return locale == 'ru' ? 'AI подборка' : 'AI picks';
      default:
        return code;
    }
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

      if (_sameLocale(row.locale, locale)) preferred = row;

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
      if (_sameLocale(row.locale, locale)) preferred = row;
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
      if (_sameLocale(row.locale, locale)) preferred = row;
    }

    return preferred?.name ?? first?.name ?? code;
  }

  String _normalizeTitle(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]+', unicode: true), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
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

class _GeneratedRecommendationBatch {
  const _GeneratedRecommendationBatch({
    required this.batch,
    required this.usedAlgorithmCode,
    required this.fallbackNoticeCode,
  });

  final RecommendationBatch batch;
  final String usedAlgorithmCode;
  final String? fallbackNoticeCode;
}

class _RecommendationRowSeed {
  const _RecommendationRowSeed({
    required this.mediaId,
    required this.score,
    required this.reasonCode,
  });

  final UuidValue? mediaId;
  final double score;
  final String? reasonCode;
}