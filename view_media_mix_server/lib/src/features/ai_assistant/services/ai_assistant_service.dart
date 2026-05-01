import 'package:serverpod/serverpod.dart';

import '../../../core/media/media_url_resolver.dart';
import '../../../endpoints/ai_similar_media_title_client.dart';
import '../../../generated/protocol.dart';
import '../../ai_settings/services/ai_key_cipher.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/ai_assistant_repository.dart';
import 'ai_assistant_llm_client.dart';
import 'ai_catalog_title_client.dart';

class AiAssistantService {
  AiAssistantService({
    AiAssistantRepository? repository,
    AiAssistantLlmClient? llmClient,
    AiSimilarMediaTitleClient? similarTitleClient,
    AiCatalogTitleClient? catalogTitleClient,
    AiKeyCipher? cipher,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const AiAssistantRepository(),
        _llmClient = llmClient ?? const AiAssistantLlmClient(),
        _similarTitleClient =
            similarTitleClient ?? const AiSimilarMediaTitleClient(),
        _catalogTitleClient =
            catalogTitleClient ?? const AiCatalogTitleClient(),
        _cipher = cipher ?? AiKeyCipher(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  static const _maxCandidatesForAi = 160;

  static const _catalogAiTitleLimit = 25;
  static const _catalogCandidateLoadLimit = 3000;
  static const _catalogTastePayloadLimit = 140;

  static const _similarAiTitleLimit = 15;
  static const _similarResultLimit = 5;
  static const _similarTitleCacheTtl = Duration(hours: 12);

  static final Map<String, _CachedSimilarTitles> _similarTitleCache = {};

  final AiAssistantRepository _repository;
  final AiAssistantLlmClient _llmClient;
  final AiSimilarMediaTitleClient _similarTitleClient;
  final AiCatalogTitleClient _catalogTitleClient;
  final AiKeyCipher _cipher;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;

  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<AiChatBootstrapDto> getBootstrap(
      Session session, {
        String? localeOverride,
      }) async {
    final profile = await _repository.requireCurrentProfile(session);
    final userProfileId = profile.id!;

    final lists = await _repository.loadUserLists(session, userProfileId);
    final ratings = await _repository.loadUserRatings(session, userProfileId);
    final states = await _repository.loadUserStates(session, userProfileId);

    final aiConfigs = await _repository.loadEnabledAiConfigs(
      session,
      userProfileId,
    );

    final favoritesCount = states
        .where((e) => e.isFavorite && !e.isHidden && e.mediaId != null)
        .length;

    final listItems = await _repository.loadUserListItems(
      session,
      lists.map((e) => e.id).whereType<UuidValue>().toSet(),
    );

    final countByListId = <UuidValue, int>{};

    for (final item in listItems) {
      final listId = item.listId;
      if (listId == null) continue;

      countByListId[listId] = (countByListId[listId] ?? 0) + 1;
    }

    final sources = <AiChatSourceDto>[
      AiChatSourceDto(
        id: 'favorites',
        code: 'favorites',
        title: _text(
          localeOverride,
          ru: 'Избранное',
          en: 'Favorites',
        ),
        count: favoritesCount,
      ),
      AiChatSourceDto(
        id: 'rated',
        code: 'rated',
        title: _text(
          localeOverride,
          ru: 'Оценённые',
          en: 'Rated',
        ),
        count: ratings.length,
      ),
      ...lists.where((e) => e.id != null).map(
            (list) => AiChatSourceDto(
          id: list.id.toString(),
          code: 'list:${list.id}',
          title: list.name,
          count: countByListId[list.id!] ?? 0,
        ),
      ),
    ];

    return AiChatBootstrapDto(
      sources: sources,
      hasEnabledProvider: aiConfigs.isNotEmpty,
    );
  }

  Future<AiChatResponse> chat(
      Session session,
      AiChatRequest input, {
        String? localeOverride,
      }) async {
    final profile = await _repository.requireCurrentProfile(session);
    final userProfileId = profile.id!;

    final message = input.message.trim();
    final requestedLimit = _resolveRequestedLimit(message, input.limit);
    final limit = requestedLimit.clamp(1, 15).toInt();

    final localeCode = _normalizeLocale(localeOverride) ??
        _normalizeLocale(profile.preferredLocale) ??
        'ru';

    if (message.isEmpty || message.length > 150) {
      throw AppApiException(
        code: 'invalid_ai_message',
        messageKey: 'error.ai.invalidMessage',
      );
    }

    final searchMode = _normalizeChatSearchMode(input.searchMode);

    final sourceCodes = input.sourceCodes
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    if (searchMode == 'library' && sourceCodes.isEmpty) {
      throw AppApiException(
        code: 'invalid_ai_sources',
        messageKey: 'error.ai.invalidSources',
      );
    }

    final config = await _resolveAiConfig(
      session,
      userProfileId: userProfileId,
      configId: input.providerConfigId,
    );

    final secretJson = _cipher.decryptJson(config.encryptedSecretJson);

    if (searchMode == 'catalog') {
      return _chatCatalogByTitles(
        session,
        userProfileId: userProfileId,
        config: config,
        secretJson: secretJson,
        message: message,
        localeCode: localeCode,
        limit: limit,
      );
    }

    return _chatLibrary(
      session,
      userProfileId: userProfileId,
      config: config,
      secretJson: secretJson,
      message: message,
      localeCode: localeCode,
      limit: limit,
      sourceCodes: sourceCodes,
    );
  }

  Future<AiChatResponse> _chatLibrary(
      Session session, {
        required UuidValue userProfileId,
        required AiProviderConfig config,
        required Map<String, String> secretJson,
        required String message,
        required String localeCode,
        required int limit,
        required List<String> sourceCodes,
      }) async {
    final collected = await _collectMediaIds(
      session,
      userProfileId: userProfileId,
      sourceCodes: sourceCodes,
    );

    final media = await _repository.loadMediaByIds(
      session,
      collected.mediaIds,
    );

    if (media.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _text(
          localeCode,
          ru: 'В выбранных источниках пока нет подходящих медиа.',
          en: 'There are no suitable media items in the selected sources yet.',
        ),
      );
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: media,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleMedia = media.where((item) {
      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();

    if (visibleMedia.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _text(
          localeCode,
          ru:
          'В выбранных источниках нет доступных медиа с учётом возрастных и контентных настроек.',
          en:
          'There are no available media items in the selected sources based on your age and content settings.',
        ),
      );
    }

    final ratings = await _repository.loadUserRatings(session, userProfileId);

    final userRatingByMediaId = <UuidValue, int>{};

    for (final rating in ratings) {
      final mediaId = rating.mediaId;
      if (mediaId == null) continue;

      userRatingByMediaId[mediaId] = rating.score;
    }

    final cards = await _mapCards(
      session,
      visibleMedia,
      localeCode: localeCode,
      userProfileId: userProfileId,
    );

    final cardById = {
      for (final card in cards) card.id: card,
    };

    final candidates = <_AiCandidate>[];

    for (final item in visibleMedia) {
      final mediaId = item.id;
      if (mediaId == null) continue;

      final card = cardById[mediaId.toString()];
      if (card == null) continue;

      candidates.add(
        _AiCandidate(
          mediaId: mediaId,
          card: card,
          userRating: userRatingByMediaId[mediaId],
          popularityScore: item.popularityScore,
          averageRating: item.averageRating,
          sourceCodes: collected.sourceCodesByMediaId[mediaId] ?? const {},
        ),
      );
    }

    if (candidates.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    final requestedMediaTypes = _inferRequestedMediaTypes(message);
    final wantsUnrated = _wantsUnrated(message);

    var filteredCandidates = candidates;

    if (requestedMediaTypes.isNotEmpty) {
      filteredCandidates = filteredCandidates
          .where(
            (candidate) => requestedMediaTypes.contains(
          candidate.card.mediaTypeCode,
        ),
      )
          .toList();
    }

    if (wantsUnrated) {
      filteredCandidates = filteredCandidates
          .where((candidate) => candidate.userRating == null)
          .toList();
    }

    if (filteredCandidates.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    filteredCandidates.sort((a, b) => b.rank.compareTo(a.rank));

    final limitedCandidates =
    filteredCandidates.take(_maxCandidatesForAi).toList();

    final availableMediaPayload = limitedCandidates
        .map((e) => e.toAiPayload())
        .toList(growable: false);

    late final List<AiLlmRecommendation> llmResult;

    try {
      llmResult = await _llmClient.recommend(
        config: config,
        secretJson: secretJson,
        userMessage: message,
        localeCode: localeCode,
        limit: limit,
        availableMedia: availableMediaPayload,
      );
    } on AppApiException catch (e) {
      if (_isAiProcessingFailure(e)) {
        return AiChatResponse(
          items: const [],
          usedSourceCodes: sourceCodes,
          answerText: _aiCouldNotProcessText(localeCode),
        );
      }

      rethrow;
    }

    if (llmResult.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    final candidateById = {
      for (final candidate in limitedCandidates)
        candidate.mediaId.toString(): candidate,
    };

    final resultItems = <AiChatResultItemDto>[];
    final seen = <String>{};

    for (final recommendation in llmResult) {
      if (!seen.add(recommendation.id)) continue;

      final candidate = candidateById[recommendation.id];
      if (candidate == null) continue;

      resultItems.add(
        AiChatResultItemDto(
          media: candidate.card,
          reason: recommendation.reason,
        ),
      );

      if (resultItems.length >= limit) break;
    }

    if (resultItems.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: sourceCodes,
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    return AiChatResponse(
      items: resultItems,
      usedSourceCodes: sourceCodes,
      answerText: _text(
        localeCode,
        ru: 'Я подобрал медиа из выбранных источников.',
        en: 'I picked media from the selected sources.',
      ),
    );
  }

  Future<AiChatResponse> _chatCatalogByTitles(
      Session session, {
        required UuidValue userProfileId,
        required AiProviderConfig config,
        required Map<String, String> secretJson,
        required String message,
        required String localeCode,
        required int limit,
      }) async {
    final activeTypes = await _homeRepository.loadActiveTypes(session);

    final requestedMediaTypes = _inferRequestedMediaTypes(message);

    final selectedTypes = requestedMediaTypes.isEmpty
        ? activeTypes
        : activeTypes
        .where((type) => requestedMediaTypes.contains(type.code))
        .toList();

    final selectedTypeIds =
    selectedTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final selectedTypeCodes = selectedTypes
        .map((e) => e.code.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    if (selectedTypeIds.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: const ['catalog'],
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    final userTasteMedia = await _buildUserTasteMediaPayload(
      session,
      userProfileId: userProfileId,
      localeCode: localeCode,
    );

    late final List<String> aiTitles;

    try {
      aiTitles = await _catalogTitleClient.generateCatalogTitles(
        config: config,
        secretJson: secretJson,
        userMessage: message,
        localeCode: localeCode,
        mediaTypeCodes: selectedTypeCodes,
        userTasteMedia: userTasteMedia,
        limit: _catalogAiTitleLimit,
      );
    } on AppApiException catch (e) {
      if (_isAiProcessingFailure(e)) {
        return AiChatResponse(
          items: const [],
          usedSourceCodes: const ['catalog'],
          answerText: _aiCouldNotProcessText(localeCode),
        );
      }

      rethrow;
    }

    final dedupedAiTitles = _dedupeTitles(aiTitles);

    if (dedupedAiTitles.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: const ['catalog'],
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    final candidates = await _repository.loadPublishedMediaByTypeIds(
      session,
      selectedTypeIds,
      limit: _catalogCandidateLoadLimit,
    );

    if (candidates.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: const ['catalog'],
        answerText: _aiCouldNotPickText(localeCode),
      );
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final states = await _repository.loadUserStates(
      session,
      userProfileId,
    );

    final stateByMediaId = {
      for (final state in states)
        if (state.mediaId != null) state.mediaId!: state,
    };

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: candidates,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleCandidates = candidates.where((item) {
      final itemId = item.id;
      if (itemId == null) return false;

      final state = stateByMediaId[itemId];

      if (state?.isHidden == true) return false;
      if (state?.excludeFromRecommendations == true) return false;

      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();

    if (visibleCandidates.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: const ['catalog'],
        answerText: _text(
          localeCode,
          ru:
          'В каталоге нет доступных медиа с учётом возрастных и контентных настроек.',
          en:
          'There are no available catalog items based on your age and content settings.',
        ),
      );
    }

    final visibleIds =
    visibleCandidates.map((e) => e.id).whereType<UuidValue>().toSet();

    final translations = await _repository.loadTranslations(
      session,
      visibleIds,
    );

    final matched = _matchCatalogTitlesToMedia(
      aiTitles: dedupedAiTitles,
      candidates: visibleCandidates,
      translations: translations,
    ).take(limit).toList();

    if (matched.isEmpty) {
      return AiChatResponse(
        items: const [],
        usedSourceCodes: const ['catalog'],
        answerText: _text(
          localeCode,
          ru:
          'AI предложил названия, но я не нашёл совпадений в каталоге. Попробуй уточнить запрос.',
          en:
          'AI suggested titles, but I could not find matches in the catalog. Try clarifying the request.',
        ),
      );
    }

    final cards = await _mapCards(
      session,
      matched,
      localeCode: localeCode,
      userProfileId: userProfileId,
    );

    final resultItems = cards
        .map(
          (card) => AiChatResultItemDto(
        media: card,
        reason: _text(
          localeCode,
          ru: userTasteMedia.isEmpty
              ? 'Нашёл это в каталоге по твоему запросу.'
              : 'Нашёл это в каталоге с учётом твоей библиотеки и оценок.',
          en: userTasteMedia.isEmpty
              ? 'I found this in the catalog based on your request.'
              : 'I found this in the catalog based on your library and ratings.',
        ),
      ),
    )
        .toList();

    return AiChatResponse(
      items: resultItems,
      usedSourceCodes: const ['catalog'],
      answerText: _text(
        localeCode,
        ru: userTasteMedia.isEmpty
            ? 'Я поискал по каталогу и нашёл совпадения.'
            : 'Я поискал по каталогу и учёл твою библиотеку, избранное и оценки.',
        en: userTasteMedia.isEmpty
            ? 'I searched the catalog and found matching items.'
            : 'I searched the catalog and used your library, favorites, and ratings as taste signals.',
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _buildUserTasteMediaPayload(
      Session session, {
        required UuidValue userProfileId,
        required String localeCode,
      }) async {
    final states = await _repository.loadUserStates(session, userProfileId);
    final ratings = await _repository.loadUserRatings(session, userProfileId);
    final lists = await _repository.loadUserLists(session, userProfileId);

    final listItems = await _repository.loadUserListItems(
      session,
      lists.map((e) => e.id).whereType<UuidValue>().toSet(),
    );

    final stateByMediaId = {
      for (final state in states)
        if (state.mediaId != null) state.mediaId!: state,
    };

    final userRatingByMediaId = <UuidValue, int>{};

    for (final rating in ratings) {
      final mediaId = rating.mediaId;
      if (mediaId == null) continue;

      userRatingByMediaId[mediaId] = rating.score;
    }

    final mediaIds = <UuidValue>{};
    final sourceCodesByMediaId = <UuidValue, Set<String>>{};

    void addSource({
      required UuidValue? mediaId,
      required String sourceCode,
    }) {
      if (mediaId == null) return;

      final state = stateByMediaId[mediaId];

      if (state?.isHidden == true) return;
      if (state?.excludeFromRecommendations == true) return;

      mediaIds.add(mediaId);
      sourceCodesByMediaId
          .putIfAbsent(mediaId, () => <String>{})
          .add(sourceCode);
    }

    for (final state in states) {
      if (!state.isFavorite) continue;
      if (state.isHidden) continue;

      addSource(
        mediaId: state.mediaId,
        sourceCode: 'favorites',
      );
    }

    for (final rating in ratings) {
      addSource(
        mediaId: rating.mediaId,
        sourceCode: 'rated',
      );
    }

    for (final item in listItems) {
      final listId = item.listId;
      if (listId == null) continue;

      addSource(
        mediaId: item.mediaId,
        sourceCode: 'list:$listId',
      );
    }

    if (mediaIds.isEmpty) {
      return const [];
    }

    final media = await _repository.loadMediaByIds(
      session,
      mediaIds,
    );

    if (media.isEmpty) {
      return const [];
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: media,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleMedia = media.where((item) {
      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();

    if (visibleMedia.isEmpty) {
      return const [];
    }

    final cards = await _mapCards(
      session,
      visibleMedia,
      localeCode: localeCode,
      userProfileId: userProfileId,
    );

    final cardById = {
      for (final card in cards) card.id: card,
    };

    final tasteItems = <_TasteItem>[];
    final seen = <UuidValue>{};

    for (final item in visibleMedia) {
      final mediaId = item.id;
      if (mediaId == null) continue;
      if (!seen.add(mediaId)) continue;

      final card = cardById[mediaId.toString()];
      if (card == null) continue;

      final sources = (sourceCodesByMediaId[mediaId] ?? const <String>{})
          .toList()
        ..sort();

      if (sources.isEmpty) continue;

      final userRating = userRatingByMediaId[mediaId];
      final isFavorite = stateByMediaId[mediaId]?.isFavorite ?? false;

      tasteItems.add(
        _TasteItem(
          mediaId: mediaId,
          title: card.title,
          mediaTypeCode: card.mediaTypeCode,
          genres: card.genres,
          averageRating: card.rating,
          popularityScore: item.popularityScore,
          userRating: userRating,
          isFavorite: isFavorite,
          sources: sources,
        ),
      );
    }

    tasteItems.sort((a, b) => b.rank.compareTo(a.rank));

    return tasteItems
        .take(_catalogTastePayloadLimit)
        .map((e) => e.toAiPayload())
        .toList(growable: false);
  }

  Future<List<HomeMediaCardDto>> getSimilarMedia(
      Session session, {
        required String mediaId,
        String? localeOverride,
      }) async {
    final profile = await _repository.requireCurrentProfile(session);
    final userProfileId = profile.id!;

    final localeCode = _normalizeLocale(localeOverride) ??
        _normalizeLocale(profile.preferredLocale) ??
        'ru';

    final sourceId = _parseMediaUuid(mediaId);

    final sourceItems = await _repository.loadMediaByIds(
      session,
      {sourceId},
    );

    if (sourceItems.isEmpty) {
      return const [];
    }

    final source = sourceItems.first;
    final sourceTypeId = source.mediaTypeId;

    if (sourceTypeId == null) {
      return const [];
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final sourceVisibilityBundle = await _homeRepository.loadBundle(
      session,
      mediaItems: [source],
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final canViewSource = _visibilityPolicy.canView(
      item: source,
      userContext: userContext,
      bundle: sourceVisibilityBundle,
    );

    if (!canViewSource) {
      return const [];
    }

    final config = await _repository.loadDefaultEnabledAiConfig(
      session,
      userProfileId,
    );

    if (config == null) {
      return const [];
    }

    final sourceCards = await _mapCards(
      session,
      [source],
      localeCode: localeCode,
      userProfileId: userProfileId,
    );

    if (sourceCards.isEmpty) {
      return const [];
    }

    final sourceCard = sourceCards.first;

    final sourceTranslations = await _repository.loadTranslations(
      session,
      {sourceId},
    );

    final sourceEnglishTitle = _pickMediaTitle(
      locale: 'en',
      defaultLocale: source.defaultLocale,
      rows: sourceTranslations,
    );

    final cacheKey = _similarTitleCacheKey(
      userProfileId: userProfileId,
      sourceId: sourceId,
      localeCode: localeCode,
      config: config,
    );

    var aiTitles = _readSimilarTitleCache(cacheKey);

    if (aiTitles == null) {
      final secretJson = _cipher.decryptJson(config.encryptedSecretJson);

      try {
        aiTitles = await _similarTitleClient.generateSimilarTitles(
          config: config,
          secretJson: secretJson,
          localeCode: localeCode,
          sourceMedia: {
            'id': sourceId.toString(),
            'title': sourceCard.title,
            'title_en': sourceEnglishTitle,
            'media_type': sourceCard.mediaTypeCode,
            'genres': sourceCard.genres,
            'average_rating': source.averageRating,
            'release_year': source.releaseYear,
          },
          excludedTitles: [
            sourceCard.title,
            sourceEnglishTitle,
            ...sourceTranslations.map((e) => e.title),
          ],
          limit: _similarAiTitleLimit,
        );

        _writeSimilarTitleCache(cacheKey, aiTitles);
      } on AppApiException {
        return const [];
      }
    }

    if (aiTitles.isEmpty) {
      return const [];
    }

    final candidates = await _repository.loadPublishedMediaByTypeIds(
      session,
      {sourceTypeId},
    );

    if (candidates.isEmpty) {
      return const [];
    }

    final states = await _repository.loadUserStates(
      session,
      userProfileId,
    );

    final stateByMediaId = {
      for (final state in states)
        if (state.mediaId != null) state.mediaId!: state,
    };

    final candidatesBundle = await _homeRepository.loadBundle(
      session,
      mediaItems: candidates,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleCandidates = candidates.where((item) {
      final itemId = item.id;
      if (itemId == null) return false;
      if (itemId == sourceId) return false;

      final state = stateByMediaId[itemId];

      if (state?.excludeFromRecommendations == true) {
        return false;
      }

      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: candidatesBundle,
      );
    }).toList();

    if (visibleCandidates.isEmpty) {
      return const [];
    }

    final visibleIds =
    visibleCandidates.map((e) => e.id).whereType<UuidValue>().toSet();

    final visibleTranslations = await _repository.loadTranslations(
      session,
      visibleIds,
    );

    final matched = _matchSimilarTitlesToMedia(
      aiTitles: aiTitles,
      candidates: visibleCandidates,
      translations: visibleTranslations,
    ).take(_similarResultLimit).toList();

    if (matched.isEmpty) {
      return const [];
    }

    return _mapCards(
      session,
      matched,
      localeCode: localeCode,
      userProfileId: userProfileId,
    );
  }

  Future<void> saveResultAsList(
      Session session,
      SaveAiChatResultRequest input,
      ) async {
    final profile = await _repository.requireCurrentProfile(session);

    final title = input.title.trim();

    if (title.length < 2 || title.length > 40) {
      throw AppApiException(
        code: 'invalid_list_name',
        messageKey: 'error.list.invalidName',
      );
    }

    final mediaIds = <UuidValue>[];

    for (final raw in input.mediaIds) {
      try {
        mediaIds.add(UuidValue.fromString(raw));
      } catch (_) {
        throw AppApiException(
          code: 'invalid_media_id',
          messageKey: 'error.media.invalidId',
        );
      }
    }

    if (mediaIds.isEmpty) {
      throw AppApiException(
        code: 'invalid_ai_result',
        messageKey: 'error.ai.invalidResult',
      );
    }

    final publishedMedia = await _repository.loadMediaByIds(
      session,
      mediaIds.toSet(),
    );

    final publishedIds =
    publishedMedia.map((e) => e.id).whereType<UuidValue>().toSet();

    final safeIds = mediaIds.where(publishedIds.contains).toList();

    if (safeIds.isEmpty) {
      throw AppApiException(
        code: 'invalid_ai_result',
        messageKey: 'error.ai.invalidResult',
      );
    }

    await _repository.createUserListWithItems(
      session,
      userProfileId: profile.id!,
      title: title,
      mediaIds: safeIds,
    );
  }

  UuidValue _parseMediaUuid(String raw) {
    try {
      return UuidValue.fromString(raw);
    } catch (_) {
      throw AppApiException(
        code: 'invalid_media_id',
        messageKey: 'error.media.invalidId',
      );
    }
  }

  String _normalizeChatSearchMode(String? raw) {
    final value = raw?.trim().toLowerCase();

    switch (value) {
      case 'catalog':
        return 'catalog';
      case 'library':
      default:
        return 'library';
    }
  }

  List<String> _dedupeTitles(List<String> titles) {
    final result = <String>[];
    final seen = <String>{};

    for (final title in titles) {
      final normalized = _normalizeTitleForMatch(title);
      if (normalized.isEmpty) continue;
      if (!seen.add(normalized)) continue;

      result.add(title.trim());
    }

    return result;
  }

  String _similarTitleCacheKey({
    required UuidValue userProfileId,
    required UuidValue sourceId,
    required String localeCode,
    required AiProviderConfig config,
  }) {
    return [
      userProfileId.toString(),
      sourceId.toString(),
      localeCode,
      config.id?.toString() ?? config.providerCode,
      config.modelCode,
      config.updatedAt.toIso8601String(),
    ].join('|');
  }

  List<String>? _readSimilarTitleCache(String key) {
    final cached = _similarTitleCache[key];
    if (cached == null) return null;

    final now = DateTime.now().toUtc();
    final expired = now.difference(cached.createdAt) > _similarTitleCacheTtl;

    if (expired) {
      _similarTitleCache.remove(key);
      return null;
    }

    return List.unmodifiable(cached.titles);
  }

  void _writeSimilarTitleCache(String key, List<String> titles) {
    final now = DateTime.now().toUtc();

    if (_similarTitleCache.length > 300) {
      _similarTitleCache.removeWhere((_, value) {
        return now.difference(value.createdAt) > _similarTitleCacheTtl;
      });

      if (_similarTitleCache.length > 300 && _similarTitleCache.isNotEmpty) {
        _similarTitleCache.remove(_similarTitleCache.keys.first);
      }
    }

    _similarTitleCache[key] = _CachedSimilarTitles(
      titles: List.unmodifiable(titles),
      createdAt: now,
    );
  }

  List<MediaItem> _matchCatalogTitlesToMedia({
    required List<String> aiTitles,
    required List<MediaItem> candidates,
    required List<MediaTranslation> translations,
  }) {
    final candidateById = {
      for (final item in candidates)
        if (item.id != null) item.id!: item,
    };

    final englishTitleMap = <String, MediaItem>{};
    final anyTitleMap = <String, MediaItem>{};

    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      final item = candidateById[mediaId];
      if (item == null) continue;

      final normalized = _normalizeTitleForMatch(row.title);
      if (normalized.isEmpty) continue;

      anyTitleMap.putIfAbsent(normalized, () => item);

      if (_sameLocale(row.locale, 'en')) {
        englishTitleMap.putIfAbsent(normalized, () => item);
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

    for (final title in aiTitles) {
      final normalized = _normalizeTitleForMatch(title);
      if (normalized.isEmpty) continue;

      final exact = englishTitleMap[normalized] ?? anyTitleMap[normalized];

      if (exact != null) {
        addItem(exact);
        continue;
      }

      if (normalized.length < 4) continue;

      MediaItem? fuzzy;

      for (final entry in englishTitleMap.entries) {
        final key = entry.key;

        if (key.contains(normalized) || normalized.contains(key)) {
          fuzzy = entry.value;
          break;
        }
      }

      fuzzy ??= (() {
        for (final entry in anyTitleMap.entries) {
          final key = entry.key;

          if (key.contains(normalized) || normalized.contains(key)) {
            return entry.value;
          }
        }

        return null;
      })();

      if (fuzzy != null) {
        addItem(fuzzy);
      }
    }

    return result;
  }

  List<MediaItem> _matchSimilarTitlesToMedia({
    required List<String> aiTitles,
    required List<MediaItem> candidates,
    required List<MediaTranslation> translations,
  }) {
    final candidateById = {
      for (final item in candidates)
        if (item.id != null) item.id!: item,
    };

    final englishTitleMap = <String, MediaItem>{};
    final anyTitleMap = <String, MediaItem>{};

    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      final item = candidateById[mediaId];
      if (item == null) continue;

      final normalized = _normalizeTitleForMatch(row.title);
      if (normalized.isEmpty) continue;

      anyTitleMap.putIfAbsent(normalized, () => item);

      if (_sameLocale(row.locale, 'en')) {
        englishTitleMap.putIfAbsent(normalized, () => item);
      }
    }

    final result = <MediaItem>[];
    final seen = <UuidValue>{};

    for (final title in aiTitles) {
      final normalized = _normalizeTitleForMatch(title);
      if (normalized.isEmpty) continue;

      final item = englishTitleMap[normalized] ?? anyTitleMap[normalized];
      final itemId = item?.id;

      if (item == null || itemId == null) continue;
      if (!seen.add(itemId)) continue;

      result.add(item);
    }

    return result;
  }

  String _normalizeTitleForMatch(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]+', unicode: true), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  Future<AiProviderConfig> _resolveAiConfig(
      Session session, {
        required UuidValue userProfileId,
        required String? configId,
      }) async {
    if (configId != null && configId.trim().isNotEmpty) {
      try {
        final id = UuidValue.fromString(configId);

        final config = await _repository.loadEnabledAiConfigById(
          session,
          userProfileId: userProfileId,
          configId: id,
        );

        if (config != null) return config;
      } catch (_) {
        throw AppApiException(
          code: 'invalid_ai_config_id',
          messageKey: 'error.ai.invalidConfigId',
        );
      }
    }

    final fallback = await _repository.loadDefaultEnabledAiConfig(
      session,
      userProfileId,
    );

    if (fallback == null) {
      throw AppApiException(
        code: 'ai_provider_missing',
        messageKey: 'error.ai.providerMissing',
      );
    }

    return fallback;
  }

  Future<_CollectedSources> _collectMediaIds(
      Session session, {
        required UuidValue userProfileId,
        required List<String> sourceCodes,
      }) async {
    final mediaIds = <UuidValue>{};
    final sourceCodesByMediaId = <UuidValue, Set<String>>{};

    void addMedia({
      required UuidValue mediaId,
      required String sourceCode,
    }) {
      mediaIds.add(mediaId);
      sourceCodesByMediaId
          .putIfAbsent(mediaId, () => <String>{})
          .add(sourceCode);
    }

    final states = await _repository.loadUserStates(session, userProfileId);
    final ratings = await _repository.loadUserRatings(session, userProfileId);
    final lists = await _repository.loadUserLists(session, userProfileId);

    final stateByMediaId = {
      for (final state in states)
        if (state.mediaId != null) state.mediaId!: state,
    };

    final listIdsByCode = {
      for (final list in lists)
        if (list.id != null) 'list:${list.id}': list.id!,
    };

    if (sourceCodes.contains('favorites')) {
      for (final state in states) {
        final mediaId = state.mediaId;
        if (mediaId == null) continue;

        if (state.isFavorite && !state.isHidden) {
          addMedia(
            mediaId: mediaId,
            sourceCode: 'favorites',
          );
        }
      }
    }

    if (sourceCodes.contains('rated')) {
      for (final rating in ratings) {
        final mediaId = rating.mediaId;
        if (mediaId == null) continue;

        final state = stateByMediaId[mediaId];
        if (state?.isHidden == true) continue;

        addMedia(
          mediaId: mediaId,
          sourceCode: 'rated',
        );
      }
    }

    final selectedListIds = sourceCodes
        .map((e) => listIdsByCode[e])
        .whereType<UuidValue>()
        .toSet();

    final listItems = await _repository.loadUserListItems(
      session,
      selectedListIds,
    );

    for (final item in listItems) {
      final mediaId = item.mediaId;
      final listId = item.listId;

      if (mediaId == null || listId == null) continue;

      final state = stateByMediaId[mediaId];
      if (state?.isHidden == true) continue;

      addMedia(
        mediaId: mediaId,
        sourceCode: 'list:$listId',
      );
    }

    return _CollectedSources(
      mediaIds: mediaIds,
      sourceCodesByMediaId: sourceCodesByMediaId,
    );
  }

  Future<List<HomeMediaCardDto>> _mapCards(
      Session session,
      List<MediaItem> items, {
        required String localeCode,
        required UuidValue userProfileId,
      }) async {
    final mediaIds = items.map((e) => e.id).whereType<UuidValue>().toSet();
    if (mediaIds.isEmpty) return const [];

    final translations = await _repository.loadTranslations(session, mediaIds);
    final frames = await _repository.loadFrames(session, mediaIds);
    final mediaGenres = await _repository.loadMediaGenres(session, mediaIds);

    final genreIds =
    mediaGenres.map((e) => e.genreId).whereType<UuidValue>().toSet();

    final genres = await _repository.loadGenres(session, genreIds);

    final genreTranslations = await _repository.loadGenreTranslations(
      session,
      genreIds,
    );

    final typeIds =
    items.map((e) => e.mediaTypeId).whereType<UuidValue>().toSet();

    final types = await _repository.loadMediaTypes(session, typeIds);
    final states = await _repository.loadUserStates(session, userProfileId);

    final translationsByMediaId = <UuidValue, List<MediaTranslation>>{};

    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      translationsByMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    final firstFrameByMediaId = <UuidValue, MediaFrame>{};

    for (final frame in frames) {
      final mediaId = frame.mediaId;
      if (mediaId == null) continue;

      firstFrameByMediaId.putIfAbsent(mediaId, () => frame);
    }

    final mediaGenresByMediaId = <UuidValue, List<MediaGenre>>{};

    for (final link in mediaGenres) {
      final mediaId = link.mediaId;
      if (mediaId == null) continue;

      mediaGenresByMediaId.putIfAbsent(mediaId, () => []).add(link);
    }

    final genreById = {
      for (final genre in genres)
        if (genre.id != null) genre.id!: genre,
    };

    final genreTranslationsByGenreId = <UuidValue, List<GenreTranslation>>{};

    for (final row in genreTranslations) {
      final genreId = row.genreId;
      if (genreId == null) continue;

      genreTranslationsByGenreId.putIfAbsent(genreId, () => []).add(row);
    }

    final typeById = {
      for (final type in types)
        if (type.id != null) type.id!: type,
    };

    final favoriteByMediaId = {
      for (final state in states)
        if (state.mediaId != null) state.mediaId!: state.isFavorite,
    };

    return items.where((e) => e.id != null).map((item) {
      final mediaId = item.id!;
      final mediaTypeId = item.mediaTypeId;

      final mediaTranslations = translationsByMediaId[mediaId] ?? const [];

      final title = _pickMediaTitle(
        locale: localeCode,
        defaultLocale: item.defaultLocale,
        rows: mediaTranslations,
      );

      final imageUrl = _mediaUrlResolver.resolve(
        item.posterUrl ?? firstFrameByMediaId[mediaId]?.imageUrl,
      ) ??
          '';

      final trailerUrl = _mediaUrlResolver.resolve(item.trailerUrl);

      final links = List<MediaGenre>.from(
        mediaGenresByMediaId[mediaId] ?? const [],
      )..sort((a, b) {
        final primaryCompare =
        (b.isPrimary ? 1 : 0).compareTo(a.isPrimary ? 1 : 0);

        if (primaryCompare != 0) return primaryCompare;

        return b.weight.compareTo(a.weight);
      });

      final genreTitles = <String>[];

      for (final link in links.take(3)) {
        final genreId = link.genreId;
        if (genreId == null) continue;

        final genre = genreById[genreId];
        final rows = genreTranslationsByGenreId[genreId] ?? const [];

        genreTitles.add(
          _pickGenreTitle(
            locale: localeCode,
            fallbackCode: genre?.code ?? '',
            rows: rows,
          ),
        );
      }

      final mediaTypeCode = mediaTypeId == null
          ? 'unknown'
          : typeById[mediaTypeId]?.code ?? 'unknown';

      return HomeMediaCardDto(
        id: mediaId.toString(),
        mediaTypeCode: mediaTypeCode,
        title: title,
        imageUrl: imageUrl,
        trailerUrl: trailerUrl,
        rating: item.averageRating,
        genres: genreTitles,
        isFavorite: favoriteByMediaId[mediaId] ?? false,
      );
    }).toList();
  }

  int _resolveRequestedLimit(String message, int inputLimit) {
    final explicit = _extractRequestedCount(message);
    if (explicit != null) return explicit;

    return inputLimit;
  }

  int? _extractRequestedCount(String message) {
    final normalized = message.toLowerCase();

    final digitMatch = RegExp(r'(^|\D)(1[0-5]|[1-9])(\D|$)').firstMatch(
      normalized,
    );

    if (digitMatch != null) {
      final value = int.tryParse(digitMatch.group(2) ?? '');
      if (value != null) return value;
    }

    final words = <String, int>{
      'one': 1,
      'single': 1,
      'two': 2,
      'three': 3,
      'four': 4,
      'five': 5,
      'six': 6,
      'seven': 7,
      'eight': 8,
      'nine': 9,
      'ten': 10,
      'один': 1,
      'одну': 1,
      'одно': 1,
      'одного': 1,
      'одна': 1,
      'два': 2,
      'две': 2,
      'двух': 2,
      'три': 3,
      'трех': 3,
      'трёх': 3,
      'четыре': 4,
      'пять': 5,
      'шесть': 6,
      'семь': 7,
      'восемь': 8,
      'девять': 9,
      'десять': 10,
    };

    for (final entry in words.entries) {
      final pattern = RegExp(
        '(^|[^a-zа-яё0-9])${RegExp.escape(entry.key)}([^a-zа-яё0-9]|\$)',
        caseSensitive: false,
      );

      if (pattern.hasMatch(normalized)) {
        return entry.value;
      }
    }

    return null;
  }

  Set<String> _inferRequestedMediaTypes(String message) {
    final normalized = message.toLowerCase();
    final result = <String>{};

    if (_containsAnyToken(normalized, const [
      'anime',
      'аниме',
    ])) {
      result.add('anime');
    }

    if (_containsAnyToken(normalized, const [
      'movie',
      'movies',
      'film',
      'films',
      'фильм',
      'фильмы',
      'фильмов',
      'кино',
    ])) {
      result.add('movie');
    }

    if (_containsAnyToken(normalized, const [
      'series',
      'show',
      'shows',
      'tv',
      'сериал',
      'сериалы',
      'сериалов',
    ])) {
      result.add('series');
    }

    if (_containsAnyToken(normalized, const [
      'game',
      'games',
      'игра',
      'игры',
      'игру',
      'игр',
      'поиграть',
      'поиграл',
      'поиграла',
    ])) {
      result.add('game');
    }

    if (_containsAnyToken(normalized, const [
      'book',
      'books',
      'книга',
      'книги',
      'книгу',
      'книг',
      'почитать',
    ])) {
      result.add('book');
    }

    return result;
  }

  bool _wantsUnrated(String message) {
    final normalized = message.toLowerCase();

    return normalized.contains('not rated') ||
        normalized.contains('unrated') ||
        normalized.contains('without rating') ||
        normalized.contains('не оценивал') ||
        normalized.contains('не оценивала') ||
        normalized.contains('не оценил') ||
        normalized.contains('не оценила') ||
        normalized.contains('не оцененные') ||
        normalized.contains('неоцененные') ||
        normalized.contains('неоценённые') ||
        normalized.contains('без оценки') ||
        normalized.contains('еще не оценил') ||
        normalized.contains('ещё не оценил') ||
        normalized.contains('еще не оценивал') ||
        normalized.contains('ещё не оценивал');
  }

  bool _containsAnyToken(String text, List<String> tokens) {
    for (final token in tokens) {
      final pattern = RegExp(
        '(^|[^a-zа-яё0-9])${RegExp.escape(token)}([^a-zа-яё0-9]|\$)',
        caseSensitive: false,
      );

      if (pattern.hasMatch(text)) {
        return true;
      }
    }

    return false;
  }

  bool _isAiProcessingFailure(AppApiException error) {
    return error.code == 'ai_provider_response_invalid' ||
        error.code == 'ai_provider_request_failed';
  }

  String _aiCouldNotProcessText(String? locale) {
    return _text(
      locale,
      ru:
      'AI не смог обработать ответ. Попробуй переформулировать запрос или выбрать другие источники.',
      en:
      'AI could not process the response. Try rephrasing your request or choosing other sources.',
    );
  }

  String _aiCouldNotPickText(String? locale) {
    return _text(
      locale,
      ru:
      'AI не смог подобрать подходящие медиа по этому запросу. Попробуй уточнить условие или выбрать больше источников.',
      en:
      'AI could not find suitable media for this request. Try clarifying the request or selecting more sources.',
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

  String? _normalizeLocale(String? value) {
    if (value == null) return null;

    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return null;

    return normalized.split(RegExp(r'[-_]')).first;
  }

  bool _sameLocale(String rowLocale, String targetLocale) {
    return _normalizeLocale(rowLocale) == _normalizeLocale(targetLocale);
  }

  String _text(
      String? locale, {
        required String ru,
        required String en,
      }) {
    return _normalizeLocale(locale) == 'en' ? en : ru;
  }
}

class _CollectedSources {
  const _CollectedSources({
    required this.mediaIds,
    required this.sourceCodesByMediaId,
  });

  final Set<UuidValue> mediaIds;
  final Map<UuidValue, Set<String>> sourceCodesByMediaId;
}

class _CachedSimilarTitles {
  const _CachedSimilarTitles({
    required this.titles,
    required this.createdAt,
  });

  final List<String> titles;
  final DateTime createdAt;
}

class _AiCandidate {
  const _AiCandidate({
    required this.mediaId,
    required this.card,
    required this.userRating,
    required this.popularityScore,
    required this.averageRating,
    required this.sourceCodes,
  });

  final UuidValue mediaId;
  final HomeMediaCardDto card;
  final int? userRating;
  final double popularityScore;
  final double averageRating;
  final Set<String> sourceCodes;

  double get rank {
    final ratingSignal = (userRating ?? 0) * 25.0;
    final averageSignal = averageRating * 8.0;
    final sourceSignal = sourceCodes.length * 5.0;

    return ratingSignal + averageSignal + popularityScore + sourceSignal;
  }

  Map<String, dynamic> toAiPayload() {
    final sources = sourceCodes.toList()..sort();

    return {
      'id': mediaId.toString(),
      'title': card.title,
      'media_type': card.mediaTypeCode,
      'genres': card.genres,
      'average_rating': card.rating,
      'user_rating': userRating,
      'sources': sources,
    };
  }
}

class _TasteItem {
  const _TasteItem({
    required this.mediaId,
    required this.title,
    required this.mediaTypeCode,
    required this.genres,
    required this.averageRating,
    required this.popularityScore,
    required this.userRating,
    required this.isFavorite,
    required this.sources,
  });

  final UuidValue mediaId;
  final String title;
  final String mediaTypeCode;
  final List<String> genres;
  final double averageRating;
  final double popularityScore;
  final int? userRating;
  final bool isFavorite;
  final List<String> sources;

  double get rank {
    final favoriteSignal = isFavorite ? 60.0 : 0.0;
    final ratingSignal = (userRating ?? 0) * 30.0;
    final sourceSignal = sources.length * 12.0;
    final averageSignal = averageRating * 5.0;

    return favoriteSignal +
        ratingSignal +
        sourceSignal +
        averageSignal +
        popularityScore;
  }

  Map<String, dynamic> toAiPayload() {
    return {
      'id': mediaId.toString(),
      'title': title,
      'media_type': mediaTypeCode,
      'genres': genres,
      'average_rating': averageRating,
      'user_rating': userRating,
      'is_favorite': isFavorite,
      'sources': sources,
    };
  }
}