import 'package:serverpod/serverpod.dart';

import '../../core/errors/app_error_codes.dart';
import '../../generated/catalog/media_item.dart';
import '../../generated/protocol.dart';


class MediaCommentsRepository {
  const MediaCommentsRepository();

  Future<MediaItem?> loadMedia(
      Session session,
      UuidValue mediaId,
      ) {
    return MediaItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(mediaId),
    );
  }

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

  Future<List<MediaComment>> loadRootComments(
      Session session, {
        required UuidValue mediaId,
        required int offset,
        required int limit,
      }) {
    return MediaComment.db.find(
      session,
      where: (t) =>
      t.mediaId.equals(mediaId) & t.parentCommentId.equals(null),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      offset: offset,
      limit: limit,
    );
  }

  Future<List<MediaComment>> loadRepliesForParents(
      Session session,
      Set<UuidValue> parentIds,
      ) async {
    if (parentIds.isEmpty) return const [];

    return MediaComment.db.find(
      session,
      where: (t) => t.parentCommentId.inSet(parentIds),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<MediaComment?> loadCommentById(
      Session session,
      UuidValue commentId,
      ) {
    return MediaComment.db.findFirstRow(
      session,
      where: (t) => t.id.equals(commentId),
    );
  }

  Future<Map<UuidValue, UserProfileExtra>> loadAuthorsByIds(
      Session session,
      Set<UuidValue> profileIds,
      ) async {
    if (profileIds.isEmpty) return const {};

    final rows = await UserProfileExtra.db.find(
      session,
      where: (t) => t.id.inSet(profileIds),
    );

    return {
      for (final row in rows)
        if (row.id != null) row.id!: row,
    };
  }

  Future<MediaComment> insertComment(
      Session session,
      MediaComment comment,
      ) {
    return MediaComment.db.insertRow(session, comment);
  }

  Future<MediaComment> updateComment(
      Session session,
      MediaComment comment,
      ) async {
    await MediaComment.db.updateRow(session, comment);
    return comment;
  }
}