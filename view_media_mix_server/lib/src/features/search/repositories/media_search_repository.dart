import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/genre.dart';
import '../../../generated/catalog/genre_translation.dart';
import '../../../generated/catalog/media_alias.dart';
import '../../../generated/catalog/media_genre.dart';
import '../../../generated/catalog/media_item.dart';
import '../../../generated/catalog/media_translation.dart';
import '../../../generated/catalog/media_type.dart';
import '../../../generated/catalog/media_type_translation.dart';

class MediaSearchRepository {
  const MediaSearchRepository();

  Future<List<MediaType>> loadActiveMediaTypes(Session session) {
    return MediaType.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<List<MediaTypeTranslation>> loadMediaTypeTranslations(
      Session session,
      Set<UuidValue> mediaTypeIds,
      ) async {
    if (mediaTypeIds.isEmpty) return const [];

    return MediaTypeTranslation.db.find(
      session,
      where: (t) => t.mediaTypeId.inSet(mediaTypeIds),
    );
  }

  Future<List<Genre>> loadActiveGenres(Session session) {
    return Genre.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<List<GenreTranslation>> loadGenreTranslations(
      Session session,
      Set<UuidValue> genreIds,
      ) async {
    if (genreIds.isEmpty) return const [];

    return GenreTranslation.db.find(
      session,
      where: (t) => t.genreId.inSet(genreIds),
    );
  }

  Future<(int?, int?)> loadReleaseYearRange(Session session) async {
    final rows = await MediaItem.db.find(
      session,
      where: (t) => t.isPublished.equals(true),
    );

    final years = rows.map((e) => e.releaseYear).whereType<int>().toList()
      ..sort();

    if (years.isEmpty) return (null, null);
    return (years.first, years.last);
  }

  Future<List<MediaItem>> loadCandidateMedia(
      Session session, {
        required Set<UuidValue> mediaTypeIds,
        required String sortMode,
        required int limit,
      }) async {
    if (mediaTypeIds.isEmpty) return const [];

    switch (sortMode) {
      case 'rating':
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.isPublished.equals(true) & t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.averageRating,
          orderDescending: true,
          limit: limit,
        );

      case 'newest':
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.isPublished.equals(true) & t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.createdAt,
          orderDescending: true,
          limit: limit,
        );

      case 'popular':
      default:
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.isPublished.equals(true) & t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.popularityScore,
          orderDescending: true,
          limit: limit,
        );
    }
  }

  Future<List<MediaItem>> loadCandidateMediaByIds(
      Session session, {
        required Set<UuidValue> mediaIds,
        required Set<UuidValue> mediaTypeIds,
        required String sortMode,
        required int limit,
      }) async {
    if (mediaIds.isEmpty || mediaTypeIds.isEmpty) return const [];

    switch (sortMode) {
      case 'rating':
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.id.inSet(mediaIds) &
          t.isPublished.equals(true) &
          t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.averageRating,
          orderDescending: true,
          limit: limit,
        );

      case 'newest':
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.id.inSet(mediaIds) &
          t.isPublished.equals(true) &
          t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.createdAt,
          orderDescending: true,
          limit: limit,
        );

      case 'popular':
      default:
        return MediaItem.db.find(
          session,
          where: (t) =>
          t.id.inSet(mediaIds) &
          t.isPublished.equals(true) &
          t.mediaTypeId.inSet(mediaTypeIds),
          orderBy: (t) => t.popularityScore,
          orderDescending: true,
          limit: limit,
        );
    }
  }

  Future<Set<UuidValue>> loadMediaIdsByGenreIds(
      Session session, {
        required Set<UuidValue> genreIds,
        required int limit,
      }) async {
    if (genreIds.isEmpty) return <UuidValue>{};

    final rows = await MediaGenre.db.find(
      session,
      where: (t) => t.genreId.inSet(genreIds),
      orderBy: (t) => t.weight,
      orderDescending: true,
      limit: limit,
    );

    final result = <UuidValue>{};

    for (final row in rows) {
      final mediaId = row.mediaId;
      if (mediaId == null) continue;

      result.add(mediaId);
    }

    return result;
  }

  Future<Set<UuidValue>> searchMediaIdsByExactTexts(
      Session session, {
        required List<String> texts,
        int limitPerText = 40,
        int totalLimit = 700,
      }) async {
    if (texts.isEmpty) return <UuidValue>{};

    final result = <UuidValue>{};

    for (final raw in texts) {
      final text = _sanitizeExactTextQuery(raw);
      if (text.isEmpty) continue;

      final translationExactRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.equals(text),
        limit: limitPerText,
      );

      for (final row in translationExactRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }

      final aliasExactRows = await MediaAlias.db.find(
        session,
        where: (t) => t.isSearchable.equals(true) & t.alias.equals(text),
        limit: limitPerText,
      );

      for (final row in aliasExactRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }

      final translationCaseRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.ilike(text),
        limit: limitPerText,
      );

      for (final row in translationCaseRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }

      final aliasCaseRows = await MediaAlias.db.find(
        session,
        where: (t) => t.isSearchable.equals(true) & t.alias.ilike(text),
        limit: limitPerText,
      );

      for (final row in aliasCaseRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }
    }

    return result;
  }

  Future<Set<UuidValue>> searchMediaIdsByFuzzyTexts(
      Session session, {
        required List<String> texts,
        int limitPerText = 80,
        int totalLimit = 1200,
      }) async {
    if (texts.isEmpty) return <UuidValue>{};

    final result = <UuidValue>{};

    for (final raw in texts) {
      final text = _sanitizeFuzzyTextQuery(raw);
      if (text.length < 2) continue;

      final pattern = '%$text%';

      final translationRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.ilike(pattern),
        limit: limitPerText,
      );

      for (final row in translationRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }

      final aliasRows = await MediaAlias.db.find(
        session,
        where: (t) => t.isSearchable.equals(true) & t.alias.ilike(pattern),
        limit: limitPerText,
      );

      for (final row in aliasRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        result.add(mediaId);
        if (result.length >= totalLimit) return result;
      }
    }

    return result;
  }

  Future<List<MediaTranslation>> loadMediaTranslations(
      Session session,
      Set<UuidValue> mediaIds,
      ) async {
    if (mediaIds.isEmpty) return const [];

    return MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );
  }

  Future<List<MediaAlias>> loadMediaAliases(
      Session session,
      Set<UuidValue> mediaIds,
      ) async {
    if (mediaIds.isEmpty) return const [];

    return MediaAlias.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );
  }

  String _sanitizeExactTextQuery(String value) {
    return value
        .trim()
        .replaceAll('%', ' ')
        .replaceAll('_', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _sanitizeFuzzyTextQuery(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('%', ' ')
        .replaceAll('_', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}