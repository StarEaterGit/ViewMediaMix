import 'package:serverpod/serverpod.dart';

import '../../../generated/catalog/genre.dart';
import '../../../generated/catalog/genre_translation.dart';
import '../../../generated/catalog/media_alias.dart';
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
}