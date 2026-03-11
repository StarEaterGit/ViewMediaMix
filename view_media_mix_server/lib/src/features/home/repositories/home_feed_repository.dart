import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';
import '../models/home_feed_bundle.dart';
import '../models/home_user_context.dart';

class HomeFeedRepository {
  const HomeFeedRepository();

  Future<HomeUserContext> loadUserContext(Session session) async {
    final userIdentifier = session.authenticated?.userIdentifier;
    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      return const HomeUserContext.empty();
    }

    final authUserId = UuidValue.fromString(userIdentifier);

    final profile = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (profile == null || profile.id == null) {
      return const HomeUserContext.empty();
    }

    final settings = await UserSettings.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
    );

    return HomeUserContext(
      userProfileId: profile.id,
      birthDate: profile.birthDate,
      countryCode: _normalizeCountryCode(profile.countryCode),
      showSensitiveGenres: settings?.showSensitiveGenres ?? false,
    );
  }

  Future<List<MediaType>> loadActiveTypes(Session session) {
    return MediaType.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<Map<UuidValue, List<MediaTypeTranslation>>> loadTypeTranslations(
      Session session,
      Set<UuidValue> mediaTypeIds,
      ) async {
    if (mediaTypeIds.isEmpty) return const {};

    final rows = await MediaTypeTranslation.db.find(
      session,
      where: (t) => t.mediaTypeId.inSet(mediaTypeIds),
    );

    final result = <UuidValue, List<MediaTypeTranslation>>{};
    for (final row in rows) {
      final mediaTypeId = row.mediaTypeId;
      if (mediaTypeId == null) continue;
      result.putIfAbsent(mediaTypeId, () => []).add(row);
    }

    return result;
  }

  Future<List<MediaItem>> loadTrendingItems(
      Session session,
      Set<UuidValue> mediaTypeIds, {
        required int limit,
      }) {
    if (mediaTypeIds.isEmpty) return Future.value(const []);

    return MediaItem.db.find(
      session,
      where: (t) =>
      t.isPublished.equals(true) & t.mediaTypeId.inSet(mediaTypeIds),
      orderBy: (t) => t.popularityScore,
      orderDescending: true,
      limit: limit,
    );
  }

  Future<Map<UuidValue, List<MediaItem>>> loadNewestByType(
      Session session,
      List<MediaType> activeTypes, {
        required int limit,
      }) async {
    final result = <UuidValue, List<MediaItem>>{};

    for (final type in activeTypes) {
      final typeId = type.id;
      if (typeId == null) continue;

      final items = await MediaItem.db.find(
        session,
        where: (t) =>
        t.isPublished.equals(true) & t.mediaTypeId.equals(typeId),
        orderBy: (t) => t.createdAt,
        orderDescending: true,
        limit: limit,
      );

      if (items.isNotEmpty) {
        result[typeId] = items;
      }
    }

    return result;
  }

  Future<HomeFeedBundle> loadBundle(
      Session session, {
        required List<MediaItem> mediaItems,
        required UuidValue? userProfileId,
        required String? userCountryCode,
      }) async {
    if (mediaItems.isEmpty) {
      return const HomeFeedBundle.empty();
    }

    final mediaIds = mediaItems
        .map((e) => e.id)
        .whereType<UuidValue>()
        .toSet();

    if (mediaIds.isEmpty) {
      return const HomeFeedBundle.empty();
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
    final hiddenByMediaId = <UuidValue, bool>{};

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
        hiddenByMediaId[mediaId] = state.isHidden;
      }
    }

    final countryPolicyByMediaId = <UuidValue, MediaCountryPolicy>{};
    if (userCountryCode != null && userCountryCode.isNotEmpty) {
      final policies = await MediaCountryPolicy.db.find(
        session,
        where: (t) =>
        t.mediaId.inSet(mediaIds) & t.countryCode.equals(userCountryCode),
      );

      for (final policy in policies) {
        final mediaId = policy.mediaId;
        if (mediaId == null) continue;
        countryPolicyByMediaId[mediaId] = policy;
      }
    }

    return HomeFeedBundle(
      translationsByMediaId: translationsByMediaId,
      firstFrameByMediaId: firstFrameByMediaId,
      mediaGenresByMediaId: mediaGenresByMediaId,
      genreById: genreById,
      genreTranslationsByGenreId: genreTranslationsByGenreId,
      favoritesByMediaId: favoritesByMediaId,
      hiddenByMediaId: hiddenByMediaId,
      countryPolicyByMediaId: countryPolicyByMediaId,
    );
  }

  String? _normalizeCountryCode(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toUpperCase();
    if (normalized.isEmpty) return null;
    return normalized;
  }
}