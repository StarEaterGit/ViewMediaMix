import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';

class RecommendationRepository {
  const RecommendationRepository();

  Future<UserProfileExtra> requireCurrentProfile(Session session) async {
    final userIdentifier = session.authenticated?.userIdentifier;
    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      throw AppApiException(
        code: AppErrorCodes.unauthorized,
        messageKey: 'error.auth.unauthorized',
      );
    }

    final authUserId = UuidValue.fromString(userIdentifier);

    final profile = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (profile == null || profile.id == null) {
      throw AppApiException(
        code: AppErrorCodes.unauthorized,
        messageKey: 'error.auth.unauthorized',
      );
    }

    return profile;
  }

  Future<UserSettings?> loadUserSettings(
      Session session,
      UuidValue userProfileId,
      ) {
    return UserSettings.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
  }

  Future<List<MediaItem>> loadPublishedCandidates(
      Session session, {
        required Set<UuidValue> activeTypeIds,
        int limit = 2000,
      }) {
    if (activeTypeIds.isEmpty) return Future.value(const []);

    return MediaItem.db.find(
      session,
      where: (t) =>
      t.isPublished.equals(true) & t.mediaTypeId.inSet(activeTypeIds),
      orderBy: (t) => t.popularityScore,
      orderDescending: true,
      limit: limit,
    );
  }

  Future<Set<UuidValue>> loadRatedMediaIds(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await MediaRating.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    return rows.map((e) => e.mediaId).whereType<UuidValue>().toSet();
  }

  Future<Set<UuidValue>> loadListedMediaIds(
      Session session,
      UuidValue userProfileId,
      ) async {
    final lists = await UserList.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    final listIds = lists.map((e) => e.id).whereType<UuidValue>().toSet();
    if (listIds.isEmpty) return const {};

    final items = await UserListItem.db.find(
      session,
      where: (t) => t.listId.inSet(listIds),
    );

    return items.map((e) => e.mediaId).whereType<UuidValue>().toSet();
  }

  Future<Map<UuidValue, UserMediaState>> loadUserStates(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    return {
      for (final row in rows)
        if (row.mediaId != null) row.mediaId!: row,
    };
  }

  Future<RecommendationBatch?> loadLatestBatch(
      Session session, {
        required UuidValue userProfileId,
        required String algorithm,
        required String algorithmVersion,
      }) {
    return RecommendationBatch.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.algorithm.equals(algorithm) &
      t.algorithmVersion.equals(algorithmVersion),
      orderBy: (t) => t.generatedAt,
      orderDescending: true,
    );
  }

  Future<RecommendationBatch> insertBatch(
      Session session,
      RecommendationBatch batch,
      ) {
    return RecommendationBatch.db.insertRow(session, batch);
  }

  Future<void> deleteAllBatchesForUser(
      Session session,
      UuidValue userProfileId,
      ) async {
    final batches = await RecommendationBatch.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    final batchIds = batches.map((e) => e.id).whereType<UuidValue>().toSet();

    if (batchIds.isNotEmpty) {
      final rows = await UserRecommendation.db.find(
        session,
        where: (t) => t.batchId.inSet(batchIds),
      );

      for (final row in rows) {
        await UserRecommendation.db.deleteRow(session, row);
      }
    }

    for (final batch in batches) {
      await RecommendationBatch.db.deleteRow(session, batch);
    }
  }

  Future<void> insertRecommendationRows(
      Session session,
      List<UserRecommendation> rows,
      ) async {
    for (final row in rows) {
      await UserRecommendation.db.insertRow(session, row);
    }
  }

  Future<int> countBatchRows(
      Session session,
      UuidValue batchId,
      ) {
    return UserRecommendation.db.count(
      session,
      where: (t) => t.batchId.equals(batchId),
    );
  }

  Future<List<UserRecommendation>> loadBatchRows(
      Session session, {
        required UuidValue batchId,
        required int offset,
        required int limit,
      }) {
    return UserRecommendation.db.find(
      session,
      where: (t) => t.batchId.equals(batchId),
      orderBy: (t) => t.score,
      orderDescending: true,
      offset: offset,
      limit: limit,
    );
  }

  Future<UserRecommendation?> loadRecommendationById(
      Session session, {
        required UuidValue recommendationId,
        required UuidValue userProfileId,
      }) {
    return UserRecommendation.db.findFirstRow(
      session,
      where: (t) =>
      t.id.equals(recommendationId) & t.userProfileId.equals(userProfileId),
    );
  }

  Future<void> updateRecommendation(
      Session session,
      UserRecommendation row,
      ) {
    return UserRecommendation.db.updateRow(session, row);
  }

  Future<List<MediaItem>> loadMediaItemsByIds(
      Session session,
      Set<UuidValue> mediaIds,
      ) {
    if (mediaIds.isEmpty) return Future.value(const []);

    return MediaItem.db.find(
      session,
      where: (t) => t.id.inSet(mediaIds),
    );
  }

  Future<UserMediaState> upsertRecommendationState(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue mediaId,
        required bool excludeFromRecommendations,
        DateTime? recommendationShownAt,
        DateTime? recommendationConsumedAt,
      }) async {
    final existing = await UserMediaState.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.mediaId.equals(mediaId),
    );

    final now = DateTime.now().toUtc();

    if (existing == null) {
      return UserMediaState.db.insertRow(
        session,
        UserMediaState(
          userProfileId: userProfileId,
          mediaId: mediaId,
          isFavorite: false,
          isHidden: false,
          excludeFromRecommendations: excludeFromRecommendations,
          lastViewedAt: null,
          recommendationShownAt: recommendationShownAt,
          recommendationConsumedAt: recommendationConsumedAt,
          updatedAt: now,
        ),
      );
    }

    final updated = existing.copyWith(
      excludeFromRecommendations: excludeFromRecommendations,
      recommendationShownAt:
      recommendationShownAt ?? existing.recommendationShownAt,
      recommendationConsumedAt:
      recommendationConsumedAt ?? existing.recommendationConsumedAt,
      updatedAt: now,
    );

    await UserMediaState.db.updateRow(session, updated);
    return updated;
  }

  Future<void> setRating(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue mediaId,
        required int score,
      }) async {
    final existing = await MediaRating.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.mediaId.equals(mediaId),
    );

    final now = DateTime.now().toUtc();

    if (existing == null) {
      await MediaRating.db.insertRow(
        session,
        MediaRating(
          userProfileId: userProfileId,
          mediaId: mediaId,
          score: score,
          createdAt: now,
          updatedAt: now,
        ),
      );
    } else {
      await MediaRating.db.updateRow(
        session,
        existing.copyWith(
          score: score,
          updatedAt: now,
        ),
      );
    }

    await _refreshMediaRatingAggregate(session, mediaId);
  }

  Future<void> _refreshMediaRatingAggregate(
      Session session,
      UuidValue mediaId,
      ) async {
    final ratings = await MediaRating.db.find(
      session,
      where: (t) => t.mediaId.equals(mediaId),
    );

    final media = await MediaItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(mediaId),
    );

    if (media == null) return;

    final count = ratings.length;
    final average = count == 0
        ? 0.0
        : ratings.map((e) => e.score).reduce((a, b) => a + b) / count;

    await MediaItem.db.updateRow(
      session,
      media.copyWith(
        averageRating: average,
        ratingsCount: count,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> clearRecommendationData(
      Session session,
      UuidValue userProfileId,
      ) async {
    await deleteAllBatchesForUser(session, userProfileId);

    final states = await UserMediaState.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    final now = DateTime.now().toUtc();

    for (final state in states) {
      if (state.recommendationConsumedAt == null) continue;

      await UserMediaState.db.updateRow(
        session,
        state.copyWith(
          excludeFromRecommendations: false,
          recommendationShownAt: null,
          recommendationConsumedAt: null,
          updatedAt: now,
        ),
      );
    }
  }
  Future<AiProviderConfig?> loadDefaultEnabledAiConfig(
      Session session,
      UuidValue userProfileId,
      ) async {
    final defaultConfig = await AiProviderConfig.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.isEnabled.equals(true) &
      t.isDefault.equals(true),
    );

    if (defaultConfig != null) return defaultConfig;

    return AiProviderConfig.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.isEnabled.equals(true),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );
  }

  Future<List<UserList>> loadUserLists(
      Session session,
      UuidValue userProfileId,
      ) {
    return UserList.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );
  }

  Future<List<UserListItem>> loadUserListItems(
      Session session,
      Set<UuidValue> listIds,
      ) {
    if (listIds.isEmpty) return Future.value(const []);

    return UserListItem.db.find(
      session,
      where: (t) => t.listId.inSet(listIds),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<List<MediaRating>> loadUserRatings(
      Session session,
      UuidValue userProfileId,
      ) {
    return MediaRating.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );
  }

  Future<List<UserRecommendation>> loadExistingRecommendationsForUser(
      Session session,
      UuidValue userProfileId,
      ) {
    return UserRecommendation.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
      orderBy: (t) => t.generatedAt,
      orderDescending: true,
      limit: 200,
    );
  }

  Future<List<MediaItem>> searchPublishedMediaByTitles(
      Session session, {
        required Set<UuidValue> activeTypeIds,
        required List<String> titles,
        int limit = 80,
      }) {
    if (activeTypeIds.isEmpty || titles.isEmpty) {
      return Future.value(const []);
    }

    final normalizedTitles = titles
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toSet();

    if (normalizedTitles.isEmpty) return Future.value(const []);

    return MediaItem.db.find(
      session,
      where: (t) =>
      t.isPublished.equals(true) & t.mediaTypeId.inSet(activeTypeIds),
      limit: limit,
    );
  }



}