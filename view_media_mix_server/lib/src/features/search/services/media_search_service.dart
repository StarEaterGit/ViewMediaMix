import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';
import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/media_search_repository.dart';

class MediaSearchService {
  MediaSearchService({
    MediaSearchRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const MediaSearchRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  final MediaSearchRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;

  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<MediaSearchFiltersDto> getFilters(
      Session session, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final userContext = await _homeRepository.loadUserContext(session);

    final mediaTypes = await _repository.loadActiveMediaTypes(session);
    final genres = await _repository.loadActiveGenres(session);

    final userAge = _calculateAge(userContext.birthDate);

    final visibleGenres = genres.where((genre) {
      if (!genre.isSensitiveGenre) return true;

      return userAge != null &&
          userAge >= 18 &&
          userContext.showSensitiveGenres;
    }).toList();

    final mediaTypeIds =
    mediaTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final genreIds =
    visibleGenres.map((e) => e.id).whereType<UuidValue>().toSet();

    final typeTranslations =
    await _repository.loadMediaTypeTranslations(session, mediaTypeIds);

    final genreTranslations =
    await _repository.loadGenreTranslations(session, genreIds);

    final typeTranslationsById = <UuidValue, List<MediaTypeTranslation>>{};
    for (final row in typeTranslations) {
      final mediaTypeId = row.mediaTypeId;
      if (mediaTypeId == null) continue;
      typeTranslationsById.putIfAbsent(mediaTypeId, () => []).add(row);
    }

    final genreTranslationsById = <UuidValue, List<GenreTranslation>>{};
    for (final row in genreTranslations) {
      final genreId = row.genreId;
      if (genreId == null) continue;
      genreTranslationsById.putIfAbsent(genreId, () => []).add(row);
    }

    final yearRange = await _repository.loadReleaseYearRange(session);

    return MediaSearchFiltersDto(
      mediaTypes: mediaTypes
          .where((e) => e.id != null)
          .map(
            (e) => MediaSearchFilterOptionDto(
          id: e.id.toString(),
          code: e.code,
          title: _pickMediaTypeTitle(
            locale: locale,
            fallbackCode: e.code,
            rows: typeTranslationsById[e.id!] ?? const [],
          ),
        ),
      )
          .toList(),
      genres: visibleGenres
          .where((e) => e.id != null)
          .map(
            (e) => MediaSearchFilterOptionDto(
          id: e.id.toString(),
          code: e.code,
          title: _pickGenreTitle(
            locale: locale,
            fallbackCode: e.code,
            rows: genreTranslationsById[e.id!] ?? const [],
          ),
        ),
      )
          .toList(),
      minReleaseYear: yearRange.$1,
      maxReleaseYear: yearRange.$2,
    );
  }

  Future<MediaSearchPageDto> search(
      Session session,
      MediaSearchRequest input, {
        String? localeOverride,
      }) async {
    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final normalizedQuery = _normalizeText(input.query);
    final sortMode = _normalizeSortMode(input.sortMode);
    final pageOffset = math.max(0, input.offset);
    final pageLimit = input.limit.clamp(1, 50);

    final activeTypes = await _repository.loadActiveMediaTypes(session);
    final activeGenres = await _repository.loadActiveGenres(session);

    final selectedTypeCodes = input.mediaTypeCodes
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet();

    final selectedGenreCodes = input.genreCodes
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet();

    final selectedTypes = selectedTypeCodes.isEmpty
        ? activeTypes
        : activeTypes.where((e) => selectedTypeCodes.contains(e.code)).toList();

    final selectedTypeIds =
    selectedTypes.map((e) => e.id).whereType<UuidValue>().toSet();

    final selectedGenreIds = activeGenres
        .where((e) => selectedGenreCodes.contains(e.code))
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    final fetchLimit = _candidateLimit(
      hasQuery: normalizedQuery.isNotEmpty,
      offset: pageOffset,
      limit: pageLimit,
    );

    final candidates = await _repository.loadCandidateMedia(
      session,
      mediaTypeIds: selectedTypeIds,
      sortMode: sortMode,
      limit: fetchLimit,
    );

    if (candidates.isEmpty) {
      return const MediaSearchPageDto(items: [], nextOffset: null);
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: candidates,
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final mediaIds = candidates.map((e) => e.id).whereType<UuidValue>().toSet();

    final translations =
    await _repository.loadMediaTranslations(session, mediaIds);

    final aliases = await _repository.loadMediaAliases(session, mediaIds);

    final translationsByMediaId = <UuidValue, List<MediaTranslation>>{};
    for (final row in translations) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;
      translationsByMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    final aliasesByMediaId = <UuidValue, List<MediaAlias>>{};
    for (final row in aliases) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;
      aliasesByMediaId.putIfAbsent(mediaId, () => []).add(row);
    }

    final typeById = <UuidValue, MediaType>{
      for (final type in activeTypes)
        if (type.id != null) type.id!: type,
    };

    final scored = <_ScoredMedia>[];

    for (final item in candidates) {
      final itemId = item.id;
      final mediaTypeId = item.mediaTypeId;

      if (itemId == null || mediaTypeId == null) continue;

      final canView = _visibilityPolicy.canView(
        item: item,
        userContext: userContext,
        bundle: bundle,
      );

      if (!canView) continue;

      final releaseYear = item.releaseYear;

      if (input.releaseYearFrom != null &&
          (releaseYear == null || releaseYear < input.releaseYearFrom!)) {
        continue;
      }

      if (input.releaseYearTo != null &&
          (releaseYear == null || releaseYear > input.releaseYearTo!)) {
        continue;
      }

      if (input.minRating != null && item.averageRating < input.minRating!) {
        continue;
      }

      final effectiveAge =
          bundle.countryPolicyByMediaId[itemId]?.minAgeOverride ??
              item.defaultAgeRatingMin;

      if (input.maxAgeRating != null && effectiveAge > input.maxAgeRating!) {
        continue;
      }

      if (selectedGenreIds.isNotEmpty) {
        final itemGenreIds = (bundle.mediaGenresByMediaId[itemId] ?? const [])
            .map((e) => e.genreId)
            .whereType<UuidValue>()
            .toSet();

        final hasSelectedGenre =
        itemGenreIds.any((genreId) => selectedGenreIds.contains(genreId));

        if (!hasSelectedGenre) continue;
      }

      final translationRows =
          translationsByMediaId[itemId] ?? const <MediaTranslation>[];

      final title = _pickMediaTitle(
        locale: locale,
        defaultLocale: item.defaultLocale,
        rows: translationRows,
      );

      final relevance = normalizedQuery.isEmpty
          ? 1.0
          : _searchScore(
        query: normalizedQuery,
        localizedTitle: title,
        translations: translationRows,
        aliases: (aliasesByMediaId[itemId] ?? const [])
            .where((e) => e.isSearchable)
            .toList(),
        locale: locale,
        defaultLocale: item.defaultLocale,
      );

      if (normalizedQuery.isNotEmpty && relevance < 0.42) {
        continue;
      }

      final genreTitles = <String>[];

      final mediaGenres = List<MediaGenre>.from(
        bundle.mediaGenresByMediaId[itemId] ?? const [],
      )..sort((a, b) {
        final primaryCompare =
        (b.isPrimary ? 1 : 0).compareTo(a.isPrimary ? 1 : 0);
        if (primaryCompare != 0) return primaryCompare;
        return b.weight.compareTo(a.weight);
      });

      for (final link in mediaGenres.take(3)) {
        final genreId = link.genreId;
        if (genreId == null) continue;

        final genre = bundle.genreById[genreId];
        final translations =
            bundle.genreTranslationsByGenreId[genreId] ?? const [];

        genreTitles.add(
          _pickGenreTitle(
            locale: locale,
            fallbackCode: genre?.code ?? '',
            rows: translations,
          ),
        );
      }

      scored.add(
        _ScoredMedia(
          item: item,
          title: title,
          relevance: relevance,
          genres: genreTitles,
          effectiveAge: effectiveAge,
          mediaTypeCode: typeById[mediaTypeId]?.code ?? 'unknown',
          imageUrl: _mediaUrlResolver.resolve(
            item.posterUrl ?? bundle.firstFrameByMediaId[itemId]?.imageUrl,
          ) ??
              '',
          trailerUrl: _mediaUrlResolver.resolve(item.trailerUrl),
          isFavorite: bundle.favoritesByMediaId[itemId] ?? false,
        ),
      );
    }

    scored.sort((a, b) {
      if (normalizedQuery.isNotEmpty) {
        final relevanceCompare = b.relevance.compareTo(a.relevance);
        if (relevanceCompare != 0) return relevanceCompare;
      }

      return _compareBySortMode(a.item, b.item, sortMode);
    });

    if (pageOffset >= scored.length) {
      return const MediaSearchPageDto(items: [], nextOffset: null);
    }

    final pageItems = scored
        .skip(pageOffset)
        .take(pageLimit)
        .map(
          (e) => MediaSearchItemDto(
        id: e.item.id.toString(),
        mediaTypeCode: e.mediaTypeCode,
        title: e.title,
        imageUrl: e.imageUrl,
        trailerUrl: e.trailerUrl,
        rating: e.item.averageRating,
        genres: e.genres,
        isFavorite: e.isFavorite,
        releaseYear: e.item.releaseYear,
        ageRatingMin: e.effectiveAge,
      ),
    )
        .toList();

    final nextOffset = pageOffset + pageItems.length < scored.length
        ? pageOffset + pageItems.length
        : null;

    return MediaSearchPageDto(
      items: pageItems,
      nextOffset: nextOffset,
    );
  }

  int? _calculateAge(DateTime? birthDate) {
    if (birthDate == null) return null;

    final now = DateTime.now().toUtc();
    int age = now.year - birthDate.year;

    final hadBirthdayThisYear = (now.month > birthDate.month) ||
        (now.month == birthDate.month && now.day >= birthDate.day);

    if (!hadBirthdayThisYear) {
      age -= 1;
    }

    return age;
  }

  int _candidateLimit({
    required bool hasQuery,
    required int offset,
    required int limit,
  }) {
    if (hasQuery) {
      return 5000;
    }

    return math.max(offset + limit + 80, 180).clamp(180, 500);
  }

  int _compareBySortMode(MediaItem a, MediaItem b, String sortMode) {
    switch (sortMode) {
      case 'rating':
        final ratingCompare = b.averageRating.compareTo(a.averageRating);
        if (ratingCompare != 0) return ratingCompare;
        return b.ratingsCount.compareTo(a.ratingsCount);

      case 'newest':
        final yearCompare = (b.releaseYear ?? 0).compareTo(a.releaseYear ?? 0);
        if (yearCompare != 0) return yearCompare;
        return b.createdAt.compareTo(a.createdAt);

      case 'popular':
      default:
        final popularityCompare =
        b.popularityScore.compareTo(a.popularityScore);
        if (popularityCompare != 0) return popularityCompare;
        return b.averageRating.compareTo(a.averageRating);
    }
  }

  double _searchScore({
    required String query,
    required String localizedTitle,
    required List<MediaTranslation> translations,
    required List<MediaAlias> aliases,
    required String locale,
    required String defaultLocale,
  }) {
    var best = 0.0;

    best = math.max(best, _singleTextScore(query, localizedTitle));

    for (final row in translations) {
      final score = _singleTextScore(query, row.title);

      if (_sameLocale(row.locale, locale)) {
        best = math.max(best, score);
      } else if (_sameLocale(row.locale, defaultLocale)) {
        best = math.max(best, score * 0.98);
      } else {
        best = math.max(best, score * 0.95);
      }
    }

    final searchableAliases = List<MediaAlias>.from(aliases)
      ..sort((a, b) {
        final priorityCompare = b.priority.compareTo(a.priority);
        if (priorityCompare != 0) return priorityCompare;

        final originalCompare =
        (b.isOriginal ? 1 : 0).compareTo(a.isOriginal ? 1 : 0);
        return originalCompare;
      });

    for (final alias in searchableAliases) {
      final aliasText = _normalizeText(alias.alias);
      if (aliasText.isEmpty) continue;

      var score = _singleTextScore(query, alias.alias);
      score *= 0.97;

      if (alias.isOriginal) {
        score += 0.02;
      }

      if (alias.priority > 0) {
        score += math.min(alias.priority * 0.01, 0.05);
      }

      if (aliasText == query) {
        score = math.max(score, 0.99);
      }

      if (aliasText.startsWith(query)) {
        score = math.max(score, 0.95);
      }

      best = math.max(best, score.clamp(0, 1));
    }

    return best.clamp(0, 1);
  }

  double _singleTextScore(String query, String rawText) {
    final text = _normalizeText(rawText);
    if (text.isEmpty) return 0;

    var best = 0.0;

    if (text == query) {
      best = math.max(best, 1.0);
    }

    if (text.startsWith(query)) {
      best = math.max(best, 0.96);
    }

    if (text.contains(query)) {
      best = math.max(best, 0.90);
    }

    final queryTokens = query.split(' ');
    final textTokens = text.split(' ');

    for (final queryToken in queryTokens) {
      for (final textToken in textTokens) {
        if (textToken.startsWith(queryToken)) {
          best = math.max(best, 0.84);
        }
      }
    }

    final dice = _diceCoefficient(query, text);
    best = math.max(best, dice * 0.78);

    final levenshteinScore =
        1 - (_levenshtein(query, text) / math.max(query.length, text.length));

    best = math.max(best, levenshteinScore * 0.72);

    return best;
  }

  double _diceCoefficient(String a, String b) {
    if (a == b) return 1;
    if (a.length < 2 || b.length < 2) return 0;

    final aBigrams = <String, int>{};

    for (var i = 0; i < a.length - 1; i++) {
      final pair = a.substring(i, i + 2);
      aBigrams[pair] = (aBigrams[pair] ?? 0) + 1;
    }

    var intersection = 0;

    for (var i = 0; i < b.length - 1; i++) {
      final pair = b.substring(i, i + 2);
      final count = aBigrams[pair] ?? 0;

      if (count > 0) {
        aBigrams[pair] = count - 1;
        intersection++;
      }
    }

    return (2 * intersection) / ((a.length - 1) + (b.length - 1));
  }

  int _levenshtein(String a, String b) {
    if (a.isEmpty) return b.length;
    if (b.isEmpty) return a.length;

    final previous = List<int>.generate(b.length + 1, (i) => i);
    final current = List<int>.filled(b.length + 1, 0);

    for (var i = 1; i <= a.length; i++) {
      current[0] = i;

      for (var j = 1; j <= b.length; j++) {
        final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;

        current[j] = math.min(
          math.min(current[j - 1] + 1, previous[j] + 1),
          previous[j - 1] + cost,
        );
      }

      for (var j = 0; j <= b.length; j++) {
        previous[j] = current[j];
      }
    }

    return previous[b.length];
  }

  String _normalizeSortMode(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'rating':
        return 'rating';
      case 'newest':
        return 'newest';
      case 'popular':
      default:
        return 'popular';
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
    required String fallbackCode,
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

    return preferred?.name ?? first?.name ?? fallbackCode;
  }

  String _normalizeText(String? value) {
    if (value == null) return '';

    return value
        .toLowerCase()
        .replaceAll(
      RegExp(r'[^\p{L}\p{N}\s]+', unicode: true),
      ' ',
    )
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
}

class _ScoredMedia {
  const _ScoredMedia({
    required this.item,
    required this.title,
    required this.relevance,
    required this.genres,
    required this.effectiveAge,
    required this.mediaTypeCode,
    required this.imageUrl,
    required this.trailerUrl,
    required this.isFavorite,
  });

  final MediaItem item;
  final String title;
  final double relevance;
  final List<String> genres;
  final int effectiveAge;
  final String mediaTypeCode;
  final String imageUrl;
  final String? trailerUrl;
  final bool isFavorite;
}