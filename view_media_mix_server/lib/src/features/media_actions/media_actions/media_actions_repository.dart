import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';

class MediaActionsRepository {
  const MediaActionsRepository();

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

  Future<MediaItem> requireMedia(Session session, UuidValue mediaId) async {
    final media = await MediaItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(mediaId),
    );

    if (media == null || media.id == null) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    return media;
  }

  Future<UserList> requireOwnedList(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
      }) async {
    final list = await UserList.db.findFirstRow(
      session,
      where: (t) =>
      t.id.equals(listId) & t.userProfileId.equals(userProfileId),
    );

    if (list == null || list.id == null) {
      throw AppApiException(
        code: AppErrorCodes.listNotFound,
        messageKey: 'error.list.notFound',
      );
    }

    return list;
  }

  Future<UserMediaState> upsertState(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue mediaId,
        bool? isFavorite,
        bool? isHidden,
        bool? excludeFromRecommendations,
        DateTime? lastViewedAt,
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
          isFavorite: isFavorite ?? false,
          isHidden: isHidden ?? false,
          excludeFromRecommendations: excludeFromRecommendations ?? false,
          lastViewedAt: lastViewedAt,
          updatedAt: now,
        ),
      );
    }

    final updated = existing.copyWith(
      isFavorite: isFavorite ?? existing.isFavorite,
      isHidden: isHidden ?? existing.isHidden,
      excludeFromRecommendations:
      excludeFromRecommendations ?? existing.excludeFromRecommendations,
      lastViewedAt: lastViewedAt ?? existing.lastViewedAt,
      updatedAt: now,
    );

    await UserMediaState.db.updateRow(session, updated);
    return updated;
  }

  Future<void> setRating(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue mediaId,
        required int? score,
      }) async {
    final existing = await MediaRating.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.mediaId.equals(mediaId),
    );

    final now = DateTime.now().toUtc();

    if (score == null) {
      if (existing != null) {
        await MediaRating.db.deleteRow(session, existing);
      }
      await _refreshMediaRatingAggregate(session, mediaId);
      return;
    }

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

  Future<void> addMediaToList(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
        required UuidValue mediaId,
        String? note,
      }) async {
    await requireOwnedList(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    final existing = await UserListItem.db.findFirstRow(
      session,
      where: (t) => t.listId.equals(listId) & t.mediaId.equals(mediaId),
    );

    if (existing != null) {
      await UserListItem.db.updateRow(
        session,
        existing.copyWith(
          note: note ?? existing.note,
        ),
      );
      return;
    }

    final existingItems = await UserListItem.db.find(
      session,
      where: (t) => t.listId.equals(listId),
      orderBy: (t) => t.sortOrder,
      orderDescending: true,
      limit: 1,
    );

    final nextSort = existingItems.isEmpty ? 0 : existingItems.first.sortOrder + 1;

    await UserListItem.db.insertRow(
      session,
      UserListItem(
        listId: listId,
        mediaId: mediaId,
        addedAt: DateTime.now().toUtc(),
        sortOrder: nextSort,
        note: note,
      ),
    );
  }

  Future<void> removeMediaFromList(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
        required UuidValue mediaId,
      }) async {
    await requireOwnedList(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    final existing = await UserListItem.db.findFirstRow(
      session,
      where: (t) => t.listId.equals(listId) & t.mediaId.equals(mediaId),
    );

    if (existing != null) {
      await UserListItem.db.deleteRow(session, existing);
    }
  }

  Future<List<LibraryBucketDto>> getMyLists(
      Session session, {
        required UuidValue userProfileId,
      }) async {
    final lists = await UserList.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    lists.sort((a, b) {
      final pinCompare = (b.isPinned ? 1 : 0).compareTo(a.isPinned ? 1 : 0);
      if (pinCompare != 0) return pinCompare;
      return a.name.compareTo(b.name);
    });

    final listIds = lists.map((e) => e.id).whereType<UuidValue>().toSet();

    final items = listIds.isEmpty
        ? const <UserListItem>[]
        : await UserListItem.db.find(
      session,
      where: (t) => t.listId.inSet(listIds),
    );

    final counts = <UuidValue, int>{};
    for (final item in items) {
      final listId = item.listId;
      if (listId == null) continue;
      counts[listId] = (counts[listId] ?? 0) + 1;
    }

    return lists
        .where((e) => e.id != null)
        .map(
          (list) => LibraryBucketDto(
        id: list.id.toString(),
        code: 'user_list',
        title: list.name,
        count: counts[list.id!] ?? 0,
      ),
    )
        .toList();
  }

  String normalizeListName(String value) {
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  Future<bool> isUserListNameAvailable(
      Session session, {
        required UuidValue userProfileId,
        required String nameNormalized,
        UuidValue? ignoreListId,
      }) async {
    final existing = await UserList.db.findFirstRow(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.nameNormalized.equals(nameNormalized),
    );

    if (existing == null) return true;
    if (ignoreListId != null && existing.id == ignoreListId) return true;

    return false;
  }

  Future<void> createUserList(
      Session session, {
        required UuidValue userProfileId,
        required String name,
        required String nameNormalized,
      }) async {
    final now = DateTime.now().toUtc();

    await UserList.db.insertRow(
      session,
      UserList(
        userProfileId: userProfileId,
        name: name,
        nameNormalized: nameNormalized,
        description: null,
        isPinned: false,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<void> renameUserList(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
        required String name,
        required String nameNormalized,
      }) async {
    final list = await requireOwnedList(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    await UserList.db.updateRow(
      session,
      list.copyWith(
        name: name,
        nameNormalized: nameNormalized,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> deleteUserList(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
      }) async {
    final list = await requireOwnedList(
      session,
      userProfileId: userProfileId,
      listId: listId,
    );

    final items = await UserListItem.db.find(
      session,
      where: (t) => t.listId.equals(listId),
    );

    for (final item in items) {
      await UserListItem.db.deleteRow(session, item);
    }

    await UserList.db.deleteRow(session, list);
  }


}