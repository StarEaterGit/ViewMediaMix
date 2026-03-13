import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class MediaDetailRepository {
  const MediaDetailRepository();

  Future<MediaItem?> loadMedia(
      Session session,
      UuidValue mediaId,
      ) {
    return MediaItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(mediaId),
    );
  }
  Future<int> countRootComments(
      Session session,
      UuidValue mediaId,
      ) {
    return MediaComment.db.count(
      session,
      where: (t) =>
      t.mediaId.equals(mediaId) &
      t.parentCommentId.equals(null) &
      t.deletedAt.equals(null),
    );
  }
  Future<MediaType?> loadMediaType(
      Session session,
      UuidValue mediaTypeId,
      ) {
    return MediaType.db.findFirstRow(
      session,
      where: (t) => t.id.equals(mediaTypeId),
    );
  }

  Future<List<MediaTypeTranslation>> loadMediaTypeTranslations(
      Session session,
      UuidValue mediaTypeId,
      ) {
    return MediaTypeTranslation.db.find(
      session,
      where: (t) => t.mediaTypeId.equals(mediaTypeId),
    );
  }

  Future<List<MediaTranslation>> loadMediaTranslations(
      Session session,
      UuidValue mediaId,
      ) {
    return MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.equals(mediaId),
    );
  }

  Future<List<MediaAlias>> loadAliases(
      Session session,
      UuidValue mediaId,
      ) async {
    final rows = await MediaAlias.db.find(
      session,
      where: (t) => t.mediaId.equals(mediaId),
    );

    rows.sort((a, b) {
      final originalCompare = (b.isOriginal ? 1 : 0).compareTo(a.isOriginal ? 1 : 0);
      if (originalCompare != 0) return originalCompare;
      return a.priority.compareTo(b.priority);
    });

    return rows;
  }

  Future<List<MediaGenre>> loadMediaGenres(
      Session session,
      UuidValue mediaId,
      ) async {
    final rows = await MediaGenre.db.find(
      session,
      where: (t) => t.mediaId.equals(mediaId),
    );

    rows.sort((a, b) {
      final primaryCompare = (b.isPrimary ? 1 : 0).compareTo(a.isPrimary ? 1 : 0);
      if (primaryCompare != 0) return primaryCompare;
      return b.weight.compareTo(a.weight);
    });

    return rows;
  }

  Future<Map<UuidValue, Genre>> loadGenresByIds(
      Session session,
      Set<UuidValue> genreIds,
      ) async {
    if (genreIds.isEmpty) return const {};

    final rows = await Genre.db.find(
      session,
      where: (t) => t.id.inSet(genreIds),
    );

    return {
      for (final row in rows)
        if (row.id != null) row.id!: row,
    };
  }

  Future<Map<UuidValue, List<GenreTranslation>>> loadGenreTranslationsByIds(
      Session session,
      Set<UuidValue> genreIds,
      ) async {
    if (genreIds.isEmpty) return const {};

    final rows = await GenreTranslation.db.find(
      session,
      where: (t) => t.genreId.inSet(genreIds),
    );

    final result = <UuidValue, List<GenreTranslation>>{};
    for (final row in rows) {
      final genreId = row.genreId;
      if (genreId == null) continue;
      result.putIfAbsent(genreId, () => []).add(row);
    }
    return result;
  }

  Future<List<MediaExternalLink>> loadExternalLinks(
      Session session,
      UuidValue mediaId,
      ) async {
    final rows = await MediaExternalLink.db.find(
      session,
      where: (t) => t.mediaId.equals(mediaId),
    );

    rows.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return rows;
  }

  Future<Map<UuidValue, ExternalProvider>> loadProvidersByIds(
      Session session,
      Set<UuidValue> providerIds,
      ) async {
    if (providerIds.isEmpty) return const {};

    final rows = await ExternalProvider.db.find(
      session,
      where: (t) => t.id.inSet(providerIds),
    );

    return {
      for (final row in rows)
        if (row.id != null) row.id!: row,
    };
  }

  Future<Map<UuidValue, List<ExternalProviderTranslation>>> loadProviderTranslationsByIds(
      Session session,
      Set<UuidValue> providerIds,
      ) async {
    if (providerIds.isEmpty) return const {};

    final rows = await ExternalProviderTranslation.db.find(
      session,
      where: (t) => t.providerId.inSet(providerIds),
    );

    final result = <UuidValue, List<ExternalProviderTranslation>>{};
    for (final row in rows) {
      final providerId = row.providerId;
      if (providerId == null) continue;
      result.putIfAbsent(providerId, () => []).add(row);
    }
    return result;
  }

  Future<MediaRating?> loadMyRating(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue mediaId,
      }) {
    return MediaRating.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.mediaId.equals(mediaId),
    );
  }
}