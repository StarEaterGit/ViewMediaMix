import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../home/models/home_feed_bundle.dart';
import '../../home/models/home_user_context.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/library_repository.dart';

class LibraryService {
  LibraryService({
    LibraryRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const LibraryRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  static const _defaultLimit = 20;

  final LibraryRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;
  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<LibraryOverviewDto> getOverview(
      Session session, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;
    if (userProfileId == null) {
      return const LibraryOverviewDto(
        userLists: [],
        ratings: [],
        mediaTypes: [],
      );
    }

    final favoriteStates = await _repository.loadFavoriteStates(
      session,
      userProfileId,
    );
    final userLists = await _repository.loadUserLists(session, userProfileId);
    final listIds = userLists.map((e) => e.id).whereType<UuidValue>().toSet();
    final listItems = await _repository.loadListItemsForLists(session, listIds);
    final ratings = await _repository.loadUserRatings(session, userProfileId);
    final states = await _repository.loadUserLibraryStates(session, userProfileId);

    final libraryMediaIds = <UuidValue>{};

    for (final item in listItems) {
      final mediaId = item.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }

    for (final rating in ratings) {
      final mediaId = rating.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }


    for (final state in states) {
      if (!state.isFavorite) continue;

      final mediaId = state.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }

    final mediaItems = await _repository.loadMediaItemsByIds(
      session,
      libraryMediaIds,
    );

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: mediaItems,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleMediaIds = <UuidValue>{};
    for (final item in mediaItems) {
      final itemId = item.id;
      if (itemId == null) continue;

      final visible = _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );

      if (visible) {
        visibleMediaIds.add(itemId);
      }
    }

    final favoritesCount = favoriteStates.where((e) {
      return e.mediaId != null && visibleMediaIds.contains(e.mediaId);
    }).length;

    final userListBuckets = <LibraryBucketDto>[
      if (favoritesCount > 0)
        LibraryBucketDto(
          id: 'favorites',
          code: 'favorites',
          title: _favoritesTitle(locale),
          count: favoritesCount,
        ),

      // ВАЖНО: пользовательские списки показываем даже если count == 0
      ...userLists
          .where((list) => list.id != null)
          .map((list) {
        final count = listItems.where((e) {
          return e.listId == list.id &&
              e.mediaId != null &&
              visibleMediaIds.contains(e.mediaId);
        }).length;

        return LibraryBucketDto(
          id: list.id.toString(),
          code: 'user_list',
          title: list.name,
          count: count,
        );
      }),
    ];

    final ratingBuckets = List.generate(5, (index) {
      final score = index + 1;
      final count = ratings.where((e) {
        return e.score == score &&
            e.mediaId != null &&
            visibleMediaIds.contains(e.mediaId);
      }).length;

      return LibraryBucketDto(
        id: score.toString(),
        code: 'rating_$score',
        title: score.toString(),
        count: count,
      );
    }).where((e) => e.count > 0).toList();

    final activeTypes = await _homeRepository.loadActiveTypes(session);
    final activeTypeIds =
    activeTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final typeTranslations = await _homeRepository.loadTypeTranslations(
      session,
      activeTypeIds,
    );

    final visibleItemsById = {
      for (final item in mediaItems)
        if (item.id != null && visibleMediaIds.contains(item.id)) item.id!: item,
    };

    final typeCountById = <UuidValue, int>{};
    for (final item in visibleItemsById.values) {
      final typeId = item.mediaTypeId;
      if (typeId == null) continue;
      typeCountById[typeId] = (typeCountById[typeId] ?? 0) + 1;
    }

    final mediaTypeBuckets = activeTypes
        .where((type) => type.id != null && (typeCountById[type.id!] ?? 0) > 0)
        .map((type) {
      final typeId = type.id!;
      final translated = _pickMediaTypeTitle(
        locale: locale,
        code: type.code,
        rows: typeTranslations[typeId] ?? const [],
      );

      return LibraryBucketDto(
        id: typeId.toString(),
        code: type.code,
        title: translated,
        count: typeCountById[typeId] ?? 0,
      );
    })
        .toList();

    return LibraryOverviewDto(
      userLists: userListBuckets,
      ratings: ratingBuckets,
      mediaTypes: mediaTypeBuckets,
    );
  }

  Future<LibraryMediaPageDto> getFavoritesItems(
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
      return const LibraryMediaPageDto(items: [], nextOffset: null);
    }

    final rows = await _repository.loadFavoriteStates(session, userProfileId);

    final orderedIds = rows
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toList();

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
    );
  }

  Future<String> getFavoritesShareText(
      Session session, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;
    if (userProfileId == null) {
      return _emptyShareText(locale, _favoritesTitle(locale));
    }

    final rows = await _repository.loadFavoriteStates(session, userProfileId);

    final orderedIds = rows
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toList();

    return _buildShareTextFromOrderedMediaIds(
      session,
      locale: locale,
      title: _favoritesTitle(locale),
      userContext: userContext,
      orderedMediaIds: orderedIds,
    );
  }

  Future<String> getUserListShareText(
      Session session,
      String listIdRaw, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);
    final userProfileId = userContext.userProfileId;
    if (userProfileId == null) {
      return _emptyShareText(locale, locale == 'ru' ? 'Список' : 'List');
    }

    final listId = _parseUuid(
      listIdRaw,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );

    final list = await _repository.loadOwnedListById(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    if (list == null) {
      throw AppApiException(
        code: AppErrorCodes.listNotFound,
        messageKey: 'error.list.notFound',
      );
    }

    final rows = await _repository.loadListItems(session, listId);

    final orderedIds = rows
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toList();

    return _buildShareTextFromOrderedMediaIds(
      session,
      locale: locale,
      title: list.name,
      userContext: userContext,
      orderedMediaIds: orderedIds,
    );
  }

  Future<String> _buildShareTextFromOrderedMediaIds(
      Session session, {
        required String locale,
        required String title,
        required HomeUserContext userContext,
        required List<UuidValue> orderedMediaIds,
      }) async {
    if (orderedMediaIds.isEmpty) {
      return _emptyShareText(locale, title);
    }

    final activeTypes = await _homeRepository.loadActiveTypes(session);
    final typeById = {
      for (final type in activeTypes)
        if (type.id != null) type.id!: type,
    };

    final activeTypeIds = activeTypes
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    final typeTranslations = await _homeRepository.loadTypeTranslations(
      session,
      activeTypeIds,
    );

    final mediaItems = await _repository.loadMediaItemsByIds(
      session,
      orderedMediaIds.toSet(),
    );

    final mediaById = {
      for (final item in mediaItems)
        if (item.id != null) item.id!: item,
    };

    final orderedItems = orderedMediaIds
        .map((id) => mediaById[id])
        .whereType<MediaItem>()
        .toList();

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: orderedItems,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final visibleItems = orderedItems.where((item) {
      return _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );
    }).toList();

    if (visibleItems.isEmpty) {
      return _emptyShareText(locale, title);
    }

    final buffer = StringBuffer()
      ..writeln(title)
      ..writeln('${_itemsLabel(locale)}: ${visibleItems.length}')
      ..writeln();

    for (var i = 0; i < visibleItems.length; i++) {
      final item = visibleItems[i];
      final itemId = item.id!;
      final mediaTypeId = item.mediaTypeId;

      final mediaTranslations = bundle.translationsByMediaId[itemId] ?? const [];
      final mediaTitle = _pickMediaTitle(
        locale: locale,
        defaultLocale: item.defaultLocale,
        rows: mediaTranslations,
      );

      final yearSuffix =
      item.releaseYear != null ? ' (${item.releaseYear})' : '';

      buffer.writeln('${i + 1}. $mediaTitle$yearSuffix');

      if (mediaTypeId != null) {
        final type = typeById[mediaTypeId];
        if (type != null) {
          final typeTitle = _pickMediaTypeTitle(
            locale: locale,
            code: type.code,
            rows: typeTranslations[mediaTypeId] ?? const [],
          );
          buffer.writeln('   ${_typeLabel(locale)}: $typeTitle');
        }
      }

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

      if (genres.isNotEmpty) {
        buffer.writeln('   ${_genresLabel(locale)}: ${genres.join(', ')}');
      }

      if (item.averageRating > 0) {
        buffer.writeln(
          '   ${_ratingLabel(locale)}: ${item.averageRating.toStringAsFixed(1)}/5',
        );
      }

      if (i != visibleItems.length - 1) {
        buffer.writeln();
      }
    }

    return buffer.toString().trimRight();
  }

  String _itemsLabel(String locale) {
    return locale == 'ru' ? 'Позиций' : 'Items';
  }

  String _typeLabel(String locale) {
    return locale == 'ru' ? 'Тип' : 'Type';
  }

  String _genresLabel(String locale) {
    return locale == 'ru' ? 'Жанры' : 'Genres';
  }

  String _ratingLabel(String locale) {
    return locale == 'ru' ? 'Рейтинг' : 'Rating';
  }

  String _emptyShareText(String locale, String title) {
    return locale == 'ru'
        ? '$title\n\nСписок пока пуст.'
        : '$title\n\nThis list is empty.';
  }

  Future<LibraryMediaPageDto> getUserListItems(
      Session session,
      String listIdRaw, {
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
      return const LibraryMediaPageDto(items: [], nextOffset: null);
    }

    final listId = _parseUuid(
      listIdRaw,
      code: AppErrorCodes.invalidListId,
      key: 'error.list.invalidId',
    );

    final list = await _repository.loadOwnedListById(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    if (list == null) {
      throw AppApiException(
        code: AppErrorCodes.listNotFound,
        messageKey: 'error.list.notFound',
      );
    }

    final rows = await _repository.loadListItems(session, listId);
    final orderedIds = rows
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toList();

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
    );
  }

  Future<LibraryMediaPageDto> getRatedItems(
      Session session,
      int score, {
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
      return const LibraryMediaPageDto(items: [], nextOffset: null);
    }

    if (score < 1 || score > 5) {
      throw AppApiException(
        code: AppErrorCodes.invalidRatingScore,
        messageKey: 'error.rating.invalidScore',
      );
    }

    final rows = await _repository.loadRatingsByScore(
      session,
      userProfileId: userProfileId,
      score: score,
    );

    final orderedIds = rows
        .map((e) => e.mediaId)
        .whereType<UuidValue>()
        .toList();

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
    );
  }

  Future<LibraryMediaPageDto> getItemsByType(
      Session session,
      String mediaTypeCode, {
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
      return const LibraryMediaPageDto(items: [], nextOffset: null);
    }

    final userLists = await _repository.loadUserLists(session, userProfileId);
    final listIds = userLists.map((e) => e.id).whereType<UuidValue>().toSet();
    final listItems = await _repository.loadListItemsForLists(session, listIds);
    final ratings = await _repository.loadUserRatings(session, userProfileId);
    final states = await _repository.loadUserLibraryStates(session, userProfileId);

    final libraryMediaIds = <UuidValue>{};

    for (final item in listItems) {
      final mediaId = item.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }

    for (final rating in ratings) {
      final mediaId = rating.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }

    for (final state in states) {
      if (!state.isFavorite) continue;

      final mediaId = state.mediaId;
      if (mediaId != null) {
        libraryMediaIds.add(mediaId);
      }
    }

    final mediaItems = await _repository.loadMediaItemsByIds(
      session,
      libraryMediaIds,
    );

    mediaItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final orderedIds = mediaItems
        .where((e) => e.mediaTypeId != null)
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toList();

    return _buildPageFromOrderedMediaIds(
      session,
      locale: locale,
      userContext: userContext,
      orderedMediaIds: orderedIds,
      offset: offset,
      limit: limit,
      mediaTypeCodeFilter: mediaTypeCode,
    );
  }

  Future<LibraryMediaPageDto> _buildPageFromOrderedMediaIds(
      Session session, {
        required String locale,
        required HomeUserContext userContext,
        required List<UuidValue> orderedMediaIds,
        required int offset,
        required int limit,
        String? mediaTypeCodeFilter,
      }) async {
    if (offset >= orderedMediaIds.length) {
      return const LibraryMediaPageDto(items: [], nextOffset: null);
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

      final orderedItems = slice
          .map((id) => byId[id])
          .whereType<MediaItem>()
          .toList();

      final bundle = await _homeRepository.loadBundle(
        session,
        mediaItems: orderedItems,
        userProfileId: userContext.userProfileId,
        userCountryCode: userContext.countryCode,
      );

      for (final item in orderedItems) {
        if (!_visibilityPolicy.canView(
          item: item,
          userContext: userContext,
          bundle: bundle,
        )) {
          continue;
        }

        if (mediaTypeCodeFilter != null) {
          final itemType = typeById[item.mediaTypeId]?.code;
          if (itemType != mediaTypeCodeFilter) {
            continue;
          }
        }

        final card = _toCardOrNull(item, locale, bundle, typeById);
        if (card != null) {
          cards.add(card);
        }

        if (cards.length >= limit) {
          break;
        }
      }

      scanOffset += slice.length;
    }

    final nextOffset = scanOffset < orderedMediaIds.length ? scanOffset : null;

    return LibraryMediaPageDto(
      items: cards,
      nextOffset: nextOffset,
    );
  }

  HomeMediaCardDto? _toCardOrNull(
      MediaItem item,
      String locale,
      HomeFeedBundle bundle,
      Map<UuidValue, MediaType> typeById,
      ) {
    final itemId = item.id;
    final mediaTypeId = item.mediaTypeId;

    if (itemId == null || mediaTypeId == null) {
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

    return HomeMediaCardDto(
      id: itemId.toString(),
      mediaTypeCode: mediaTypeCode,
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

  String _favoritesTitle(String locale) {
    return locale == 'ru' ? 'Избранное' : 'Favorites';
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