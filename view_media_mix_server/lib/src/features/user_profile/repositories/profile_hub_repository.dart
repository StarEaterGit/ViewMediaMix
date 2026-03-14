import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class ProfileHubRepository {
  const ProfileHubRepository();

  Future<UserProfileExtra> requireCurrentProfile(Session session) async {
    final userIdentifier = session.authenticated?.userIdentifier;
    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      throw AppApiException(
        code: 'unauthorized',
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
        code: 'unauthorized',
        messageKey: 'error.auth.unauthorized',
      );
    }

    return profile;
  }

  Future<UserSettings> loadOrCreateSettings(
      Session session,
      UuidValue userProfileId,
      ) async {
    final existing = await UserSettings.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    if (existing != null) return existing;

    return UserSettings.db.insertRow(
      session,
      UserSettings(
        userProfileId: userProfileId,
        themeMode: 'system',
        interfaceLocale: 'ru',
        showSensitiveGenres: false,
        recommendationAlgorithm: 'auto',
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<UserSettings> saveSettings(
      Session session, {
        required UserSettings settings,
        required String themeMode,
        required String interfaceLocale,
        required bool showSensitiveGenres,
        required String recommendationAlgorithm,
      }) async {
    final updated = settings.copyWith(
      themeMode: themeMode,
      interfaceLocale: interfaceLocale,
      showSensitiveGenres: showSensitiveGenres,
      recommendationAlgorithm: recommendationAlgorithm,
      updatedAt: DateTime.now().toUtc(),
    );

    await UserSettings.db.updateRow(session, updated);
    return updated;
  }

  Future<int> countHidden(Session session, UuidValue userProfileId) {
    return UserMediaState.db.count(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.isHidden.equals(true),
    );
  }

  Future<int> countHistory(Session session, UuidValue userProfileId) {
    return UserMediaState.db.count(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.lastViewedAt.notEquals(null),
    );
  }

  Future<int> countExcluded(Session session, UuidValue userProfileId) {
    return UserMediaState.db.count(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.excludeFromRecommendations.equals(true),
    );
  }

  Future<int> countFavorites(Session session, UuidValue userProfileId) {
    return UserMediaState.db.count(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.isFavorite.equals(true),
    );
  }

  Future<int> countRatings(Session session, UuidValue userProfileId) {
    return MediaRating.db.count(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
  }

  Future<int> countLists(Session session, UuidValue userProfileId) {
    return UserList.db.count(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
  }

  Future<List<UuidValue>> loadHiddenMediaIds(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.isHidden.equals(true),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );

    return rows.map((e) => e.mediaId).whereType<UuidValue>().toList();
  }

  Future<List<UuidValue>> loadHistoryMediaIds(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.lastViewedAt.notEquals(null),
      orderBy: (t) => t.lastViewedAt,
      orderDescending: true,
    );

    return rows.map((e) => e.mediaId).whereType<UuidValue>().toList();
  }

  Future<List<UuidValue>> loadExcludedMediaIds(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.excludeFromRecommendations.equals(true),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );

    return rows.map((e) => e.mediaId).whereType<UuidValue>().toList();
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
}