import 'package:serverpod/serverpod.dart';

import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../policies/media_visibility_policy.dart';
import '../models/home_feed_bundle.dart';
import '../repositories/home_feed_repository.dart';

class HomeFeedService {
  HomeFeedService({
    HomeFeedRepository? repository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  static const _sectionLimit = 12;

  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();
  final HomeFeedRepository _repository;
  final MediaVisibilityPolicy _visibilityPolicy;

  Future<HomeFeedDto> build(
      Session session, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _repository.loadUserContext(session);

    final activeTypes = await _repository.loadActiveTypes(session);
    if (activeTypes.isEmpty) {
      return const HomeFeedDto(sections: []);
    }

    final activeTypeIds = activeTypes
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    final typeTranslations = await _repository.loadTypeTranslations(
      session,
      activeTypeIds,
    );

    final typeById = <UuidValue, MediaType>{};
    for (final type in activeTypes) {
      final id = type.id;
      if (id == null) continue;
      typeById[id] = type;
    }

    final trendingItems = await _repository.loadTrendingItems(
      session,
      activeTypeIds,
      limit: _sectionLimit,
    );

    final newestByType = await _repository.loadNewestByType(
      session,
      activeTypes,
      limit: _sectionLimit,
    );

    final allMedia = <UuidValue, MediaItem>{};
    for (final item in trendingItems) {
      final itemId = item.id;
      if (itemId == null) continue;
      allMedia[itemId] = item;
    }
    for (final entry in newestByType.values) {
      for (final item in entry) {
        final itemId = item.id;
        if (itemId == null) continue;
        allMedia[itemId] = item;
      }
    }

    final bundle = await _repository.loadBundle(
      session,
      mediaItems: allMedia.values.toList(),
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final sections = <HomeSectionDto>[];

    final visibleTrending = trendingItems
        .where(
          (item) => _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      ),
    )
        .toList();

    final trendingCards = visibleTrending
        .map((item) => _toCardOrNull(item, locale, bundle, typeById))
        .whereType<HomeMediaCardDto>()
        .toList();

    if (trendingCards.isNotEmpty) {
      sections.add(
        HomeSectionDto(
          code: 'trending',
          title: _sectionTitleFor(locale, 'trending'),
          items: trendingCards,
        ),
      );
    }

    for (final type in activeTypes) {
      final typeId = type.id;
      if (typeId == null) continue;

      final items = newestByType[typeId];
      if (items == null || items.isEmpty) continue;

      final visibleItems = items
          .where(
            (item) => _visibilityPolicy.canView(
          item: item,
          userContext: userContext,
          bundle: bundle,
        ),
      )
          .toList();

      if (visibleItems.isEmpty) continue;

      final translatedTypeName = _pickMediaTypeTitle(
        locale: locale,
        code: type.code,
        rows: typeTranslations[typeId] ?? const [],
      );

      final cards = visibleItems
          .map((item) => _toCardOrNull(item, locale, bundle, typeById))
          .whereType<HomeMediaCardDto>()
          .toList();

      if (cards.isEmpty) continue;

      sections.add(
        HomeSectionDto(
          code: 'new_${type.code}',
          title: _sectionTitleFor(
            locale,
            'new_${type.code}',
            fallbackTypeName: translatedTypeName,
          ),
          items: cards,
        ),
      );
    }

    return HomeFeedDto(sections: sections);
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

  String _sectionTitleFor(
      String locale,
      String code, {
        String? fallbackTypeName,
      }) {
    final isRu = locale == 'ru';

    switch (code) {
      case 'trending':
        return isRu ? 'В тренде' : 'Trending';
      case 'new_movie':
        return isRu ? 'Новые фильмы' : 'New movies';
      case 'new_series':
        return isRu ? 'Новые сериалы' : 'New series';
      case 'new_game':
        return isRu ? 'Новые игры' : 'New games';
      case 'new_book':
        return isRu ? 'Новые книги' : 'New books';
      case 'new_anime':
        return isRu ? 'Новое аниме' : 'New anime';
      default:
        return fallbackTypeName ?? code;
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
}