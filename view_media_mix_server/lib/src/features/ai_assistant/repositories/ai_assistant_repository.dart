import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';

class AiAssistantRepository {
  const AiAssistantRepository();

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

  Future<List<AiProviderConfig>> loadEnabledAiConfigs(
      Session session,
      UuidValue userProfileId,
      ) {
    return AiProviderConfig.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.isEnabled.equals(true),
      orderBy: (t) => t.isDefault,
      orderDescending: true,
    );
  }

  Future<AiProviderConfig?> loadEnabledAiConfigById(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue configId,
      }) {
    return AiProviderConfig.db.findFirstRow(
      session,
      where: (t) =>
      t.id.equals(configId) &
      t.userProfileId.equals(userProfileId) &
      t.isEnabled.equals(true),
    );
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

  Future<List<UserMediaState>> loadUserStates(
      Session session,
      UuidValue userProfileId,
      ) {
    return UserMediaState.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
  }

  Future<List<MediaRating>> loadUserRatings(
      Session session,
      UuidValue userProfileId,
      ) {
    return MediaRating.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
  }

  Future<List<MediaItem>> loadMediaByIds(
      Session session,
      Set<UuidValue> mediaIds,
      ) {
    if (mediaIds.isEmpty) return Future.value(const []);

    return MediaItem.db.find(
      session,
      where: (t) => t.id.inSet(mediaIds) & t.isPublished.equals(true),
    );
  }

  Future<List<MediaItem>> loadPublishedMediaByTypeIds(
      Session session,
      Set<UuidValue> mediaTypeIds, {
        int limit = 2000,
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

  Future<List<MediaItem>> searchPublishedMediaByExactTitles(
      Session session, {
        required List<String> titles,
        required Set<UuidValue> mediaTypeIds,
        int limitPerTitle = 30,
        int totalLimit = 300,
      }) async {
    if (titles.isEmpty || mediaTypeIds.isEmpty) return const [];

    final orderedMediaIds = <UuidValue>{};

    for (final rawTitle in titles) {
      final title = rawTitle.trim();
      if (title.isEmpty) continue;

      final translationExactRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.equals(title),
        limit: limitPerTitle,
      );

      for (final row in translationExactRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;

      final translationCaseRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.ilike(title),
        limit: limitPerTitle,
      );

      for (final row in translationCaseRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;

      final aliasExactRows = await MediaAlias.db.find(
        session,
        where: (t) => t.alias.equals(title) & t.isSearchable.equals(true),
        limit: limitPerTitle,
      );

      for (final row in aliasExactRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;

      final aliasCaseRows = await MediaAlias.db.find(
        session,
        where: (t) => t.alias.ilike(title) & t.isSearchable.equals(true),
        limit: limitPerTitle,
      );

      for (final row in aliasCaseRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;
    }

    return _loadPublishedMediaByIdsAndTypeIds(
      session,
      mediaIds: orderedMediaIds,
      mediaTypeIds: mediaTypeIds,
      limit: totalLimit,
    );
  }

  Future<List<MediaItem>> searchPublishedMediaByFuzzyTitles(
      Session session, {
        required List<String> titles,
        required Set<UuidValue> mediaTypeIds,
        int limitPerTitle = 40,
        int totalLimit = 400,
      }) async {
    if (titles.isEmpty || mediaTypeIds.isEmpty) return const [];

    final orderedMediaIds = <UuidValue>{};

    for (final rawTitle in titles) {
      final title = _sanitizeFuzzyTitleQuery(rawTitle);
      if (title.length < 3) continue;

      final translationRows = await MediaTranslation.db.find(
        session,
        where: (t) => t.title.ilike('%$title%'),
        limit: limitPerTitle,
      );

      for (final row in translationRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;

      final aliasRows = await MediaAlias.db.find(
        session,
        where: (t) => t.alias.ilike('%$title%') & t.isSearchable.equals(true),
        limit: limitPerTitle,
      );

      for (final row in aliasRows) {
        final mediaId = row.mediaId;
        if (mediaId == null) continue;

        orderedMediaIds.add(mediaId);
        if (orderedMediaIds.length >= totalLimit) break;
      }

      if (orderedMediaIds.length >= totalLimit) break;
    }

    return _loadPublishedMediaByIdsAndTypeIds(
      session,
      mediaIds: orderedMediaIds,
      mediaTypeIds: mediaTypeIds,
      limit: totalLimit,
    );
  }

  Future<List<MediaItem>> _loadPublishedMediaByIdsAndTypeIds(
      Session session, {
        required Set<UuidValue> mediaIds,
        required Set<UuidValue> mediaTypeIds,
        required int limit,
      }) {
    if (mediaIds.isEmpty || mediaTypeIds.isEmpty) {
      return Future.value(const []);
    }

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

  Future<List<MediaTranslation>> loadTranslations(
      Session session,
      Set<UuidValue> mediaIds,
      ) {
    if (mediaIds.isEmpty) return Future.value(const []);

    return MediaTranslation.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );
  }

  Future<List<MediaFrame>> loadFrames(
      Session session,
      Set<UuidValue> mediaIds,
      ) {
    if (mediaIds.isEmpty) return Future.value(const []);

    return MediaFrame.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<List<MediaGenre>> loadMediaGenres(
      Session session,
      Set<UuidValue> mediaIds,
      ) {
    if (mediaIds.isEmpty) return Future.value(const []);

    return MediaGenre.db.find(
      session,
      where: (t) => t.mediaId.inSet(mediaIds),
    );
  }

  Future<List<Genre>> loadGenres(
      Session session,
      Set<UuidValue> genreIds,
      ) {
    if (genreIds.isEmpty) return Future.value(const []);

    return Genre.db.find(
      session,
      where: (t) => t.id.inSet(genreIds),
    );
  }

  Future<List<GenreTranslation>> loadGenreTranslations(
      Session session,
      Set<UuidValue> genreIds,
      ) {
    if (genreIds.isEmpty) return Future.value(const []);

    return GenreTranslation.db.find(
      session,
      where: (t) => t.genreId.inSet(genreIds),
    );
  }

  Future<List<MediaType>> loadMediaTypes(
      Session session,
      Set<UuidValue> mediaTypeIds,
      ) {
    if (mediaTypeIds.isEmpty) return Future.value(const []);

    return MediaType.db.find(
      session,
      where: (t) => t.id.inSet(mediaTypeIds),
    );
  }

  Future<void> createUserListWithItems(
      Session session, {
        required UuidValue userProfileId,
        required String title,
        required List<UuidValue> mediaIds,
      }) async {
    final now = DateTime.now().toUtc();

    final uniqueTitle = await _uniqueListTitle(
      session,
      userProfileId: userProfileId,
      baseTitle: title.trim(),
    );

    final normalized = _normalizeName(uniqueTitle);

    final list = await UserList.db.insertRow(
      session,
      UserList(
        userProfileId: userProfileId,
        name: uniqueTitle,
        nameNormalized: normalized,
        description: 'AI',
        isPinned: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    final listId = list.id;
    if (listId == null) return;

    final uniqueMediaIds = <UuidValue>[];
    final seen = <UuidValue>{};

    for (final mediaId in mediaIds) {
      if (seen.add(mediaId)) {
        uniqueMediaIds.add(mediaId);
      }
    }

    for (var i = 0; i < uniqueMediaIds.length; i++) {
      await UserListItem.db.insertRow(
        session,
        UserListItem(
          listId: listId,
          mediaId: uniqueMediaIds[i],
          addedAt: now,
          sortOrder: i,
          note: 'AI',
        ),
      );
    }
  }

  Future<String> _uniqueListTitle(
      Session session, {
        required UuidValue userProfileId,
        required String baseTitle,
      }) async {
    var title = baseTitle;
    var normalized = _normalizeName(title);
    var index = 2;

    while (true) {
      final existing = await UserList.db.findFirstRow(
        session,
        where: (t) =>
        t.userProfileId.equals(userProfileId) &
        t.nameNormalized.equals(normalized),
      );

      if (existing == null) {
        return title;
      }

      title = '$baseTitle $index';
      normalized = _normalizeName(title);
      index++;
    }
  }

  String _sanitizeFuzzyTitleQuery(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('%', ' ')
        .replaceAll('_', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _normalizeName(String value) {
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }
}