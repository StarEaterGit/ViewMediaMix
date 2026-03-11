import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class LibraryRepository {
  const LibraryRepository();

  Future<List<UserList>> loadUserLists(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserList.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    rows.sort((a, b) {
      final pinCompare = (b.isPinned ? 1 : 0).compareTo(a.isPinned ? 1 : 0);
      if (pinCompare != 0) return pinCompare;
      return a.name.compareTo(b.name);
    });

    return rows;
  }

  Future<UserList?> loadOwnedListById(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue listId,
      }) {
    return UserList.db.findFirstRow(
      session,
      where: (t) =>
      t.id.equals(listId) & t.userProfileId.equals(userProfileId),
    );
  }

  Future<List<UserListItem>> loadListItems(
      Session session,
      UuidValue listId,
      ) async {
    final rows = await UserListItem.db.find(
      session,
      where: (t) => t.listId.equals(listId),
    );

    rows.sort((a, b) {
      final sortCompare = a.sortOrder.compareTo(b.sortOrder);
      if (sortCompare != 0) return sortCompare;
      return b.addedAt.compareTo(a.addedAt);
    });

    return rows;
  }

  Future<List<UserListItem>> loadListItemsForLists(
      Session session,
      Set<UuidValue> listIds,
      ) {
    if (listIds.isEmpty) return Future.value(const []);

    return UserListItem.db.find(
      session,
      where: (t) => t.listId.inSet(listIds),
    );
  }

  Future<List<MediaRating>> loadUserRatings(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await MediaRating.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return rows;
  }

  Future<List<MediaRating>> loadRatingsByScore(
      Session session, {
        required UuidValue userProfileId,
        required int score,
      }) async {
    final rows = await MediaRating.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) & t.score.equals(score),
    );

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return rows;
  }

  Future<List<UserMediaState>> loadUserLibraryStates(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    return rows
        .where((e) => e.isFavorite || e.lastViewedAt != null)
        .toList()
      ..sort((a, b) {
        final aTime = a.lastViewedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bTime = b.lastViewedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bTime.compareTo(aTime);
      });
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
  Future<List<UserMediaState>> loadFavoriteStates(
      Session session,
      UuidValue userProfileId,
      ) async {
    final rows = await UserMediaState.db.find(
      session,
      where: (t) =>
      t.userProfileId.equals(userProfileId) &
      t.isFavorite.equals(true),
    );

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return rows;
  }
}