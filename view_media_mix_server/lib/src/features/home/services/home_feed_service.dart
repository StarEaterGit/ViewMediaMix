import 'package:serverpod/serverpod.dart';

import '../../../core/i18n/locale_resolver.dart';
import '../../../generated/protocol.dart';
import '../../../core/media/media_url_resolver.dart';

class HomeFeedService {
  HomeFeedService();

  static const _sectionLimit = 12;
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();
  final LocaleResolver _localeResolver = LocaleResolver();

  Future<HomeFeedDto> build(Session session) async {
    final locale = _localeResolver.resolve(session, fallback: 'ru');
    final userProfileId = await _resolveCurrentUserProfileId(session);
    final activeTypes = await MediaType.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.sortOrder,
    );

    if (activeTypes.isEmpty) {
      return const HomeFeedDto(sections: []);
    }

    final activeTypeIds = activeTypes
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    final typeTranslations = activeTypeIds.isEmpty
        ? const <MediaTypeTranslation>[]
        : await MediaTypeTranslation.db.find(
      session,
      where: (t) => t.mediaTypeId.inSet(activeTypeIds),
    );

    final typeTranslationByTypeId = <UuidValue, List<MediaTypeTranslation>>{};
    for (final row in typeTranslations) {
      final mediaTypeId = row.mediaTypeId;
      if (mediaTypeId == null) continue;
      typeTranslationByTypeId.putIfAbsent(mediaTypeId, () => []).add(row);
    }

    final typeById = <UuidValue, MediaType>{};
    for (final type in activeTypes) {
      final id = type.id;
      if (id == null) continue;
      typeById[id] = type;
    }

    final trendingItems = activeTypeIds.isEmpty
        ? const <MediaItem>[]
        : await MediaItem.db.find(
      session,
      where: (t) =>
      t.isPublished.equals(true) & t.mediaTypeId.inSet(activeTypeIds),
      orderBy: (t) => t.popularityScore,
      orderDescending: true,
      limit: _sectionLimit,
    );

    final newestByType = <UuidValue, List<MediaItem>>{};
    for (final type in activeTypes) {
      final typeId = type.id;
      if (typeId == null) continue;

      final items = await MediaItem.db.find(
        session,
        where: (t) =>
        t.isPublished.equals(true) & t.mediaTypeId.equals(typeId),
        orderBy: (t) => t.createdAt,
        orderDescending: true,
        limit: _sectionLimit,
      );

      if (items.isNotEmpty) {
        newestByType[typeId] = items;
      }
    }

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

    final bundle = await _loadBundle(
      session,
      locale: locale,
      mediaItems: allMedia.values.toList(),
      userProfileId: userProfileId,
    );

    final sections = <HomeSectionDto>[];

    final trendingCards = trendingItems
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

      final translatedTypeName = _pickMediaTypeTitle(
        locale: locale,
        code: type.code,
        rows: typeTranslationByTypeId[typeId] ?? const [],
      );

      final cards = items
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

  Future<_HomeFeedBundle> _loadBundle(
      Session session, {
        required String locale,
        required List<MediaItem> mediaItems,
        required UuidValue? userProfileId,
      }) async {
    if (mediaItems.isEmpty) {
      return const _HomeFeedBundle.empty();
    }

    final mediaIds = mediaItems
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    if (mediaIds.isEmpty) {
      return const _HomeFeedBundle.empty();
    }

    final translations = await MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );

    final translationsByMediaId = <UuidValue, List<MediaTranslation>>{};
    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;
      translationsByMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    final frames = await MediaFrame.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
      orderBy: (t) => t.sortOrder,
    );

    final firstFrameByMediaId = <UuidValue, MediaFrame>{};
    for (final frame in frames) {
      final mediaId = frame.mediaId;
      if (mediaId == null) continue;
      firstFrameByMediaId.putIfAbsent(mediaId, () => frame);
    }

    final mediaGenres = await MediaGenre.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );

    final mediaGenresByMediaId = <UuidValue, List<MediaGenre>>{};
    final genreIds = <UuidValue>{};

    for (final link in mediaGenres) {
      final mediaId = link.mediaId;
      final genreId = link.genreId;
      if (mediaId == null || genreId == null) continue;

      mediaGenresByMediaId.putIfAbsent(mediaId, () => []).add(link);
      genreIds.add(genreId);
    }

    final genres = genreIds.isEmpty
        ? const <Genre>[]
        : await Genre.db.find(
      session,
      where: (t) => t.id.inSet(genreIds),
    );

    final genreById = <UuidValue, Genre>{};
    for (final genre in genres) {
      final id = genre.id;
      if (id == null) continue;
      genreById[id] = genre;
    }

    final genreTranslations = genreIds.isEmpty
        ? const <GenreTranslation>[]
        : await GenreTranslation.db.find(
      session,
      where: (t) => t.genreId.inSet(genreIds),
    );

    final genreTranslationsByGenreId = <UuidValue, List<GenreTranslation>>{};
    for (final row in genreTranslations) {
      final genreId = row.genreId;
      if (genreId == null) continue;
      genreTranslationsByGenreId.putIfAbsent(genreId, () => []).add(row);
    }

    final favoritesByMediaId = <UuidValue, bool>{};
    if (userProfileId != null) {
      final states = await UserMediaState.db.find(
        session,
        where: (t) =>
        t.userProfileId.equals(userProfileId) & t.mediaId.inSet(mediaIds),
      );

      for (final state in states) {
        final mediaId = state.mediaId;
        if (mediaId == null) continue;
        favoritesByMediaId[mediaId] = state.isFavorite;
      }
    }

    return _HomeFeedBundle(
      translationsByMediaId: translationsByMediaId,
      firstFrameByMediaId: firstFrameByMediaId,
      mediaGenresByMediaId: mediaGenresByMediaId,
      genreById: genreById,
      genreTranslationsByGenreId: genreTranslationsByGenreId,
      favoritesByMediaId: favoritesByMediaId,
    );
  }

  HomeMediaCardDto? _toCardOrNull(
      MediaItem item,
      String locale,
      _HomeFeedBundle bundle,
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

    for (final row in rows) {
      first ??= row;
      if (row.locale == locale) preferred = row;
      if (row.locale == defaultLocale) fallback = row;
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
      if (row.locale == locale) preferred = row;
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
      if (row.locale == locale) preferred = row;
    }

    return preferred?.name ?? first?.name ?? code;
  }

  String _sectionTitleFor(
      String locale,
      String code, {
        String? fallbackTypeName,
      }) {
    final isRu = locale.startsWith('ru');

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

  Future<UuidValue?> _resolveCurrentUserProfileId(Session session) async {
    final userIdentifier = session.authenticated?.userIdentifier;
    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      return null;
    }

    final authUserId = UuidValue.fromString(userIdentifier);

    final profile = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    return profile?.id;
  }
}

class _HomeFeedBundle {
  const _HomeFeedBundle({
    required this.translationsByMediaId,
    required this.firstFrameByMediaId,
    required this.mediaGenresByMediaId,
    required this.genreById,
    required this.genreTranslationsByGenreId,
    required this.favoritesByMediaId,
  });

  const _HomeFeedBundle.empty()
      : translationsByMediaId = const {},
        firstFrameByMediaId = const {},
        mediaGenresByMediaId = const {},
        genreById = const {},
        genreTranslationsByGenreId = const {},
        favoritesByMediaId = const {};

  final Map<UuidValue, List<MediaTranslation>> translationsByMediaId;
  final Map<UuidValue, MediaFrame> firstFrameByMediaId;
  final Map<UuidValue, List<MediaGenre>> mediaGenresByMediaId;
  final Map<UuidValue, Genre> genreById;
  final Map<UuidValue, List<GenreTranslation>> genreTranslationsByGenreId;
  final Map<UuidValue, bool> favoritesByMediaId;
}