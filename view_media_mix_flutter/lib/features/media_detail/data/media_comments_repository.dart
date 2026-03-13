import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';
import '../domain/media_comment_models.dart';

class MediaCommentsRepository {
  MediaCommentsRepository(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<MediaCommentsPageVm> fetchComments({
    required String mediaId,
    required int offset,
    required int limit,
  }) async {
    final dto = await _clientFactory.client.mediaComment.getComments(
      mediaId,
      offset: offset,
      limit: limit,
    );

    return MediaCommentsPageVm(
      items: dto.items
          .map(
            (e) => MediaCommentVm(
          id: e.id,
          mediaId: e.mediaId,
          authorProfileId: e.authorProfileId,
          authorNickname: e.authorNickname,
          body: e.body,
          containsSpoiler: e.containsSpoiler,
          createdAt: e.createdAt,
          updatedAt: e.updatedAt,
          deletedAt: e.deletedAt,
          parentCommentId: e.parentCommentId,
          isMine: e.isMine,
          authorRating: e.authorRating,
        ),
      )
          .toList(),
      nextOffset: dto.nextOffset,
    );
  }

  Future<void> createComment({
    required String mediaId,
    required String body,
    required bool containsSpoiler,
    String? parentCommentId,
  }) {
    return _clientFactory.client.mediaComment.createComment(
      CreateMediaCommentRequest(
        mediaId: mediaId,
        body: body,
        containsSpoiler: containsSpoiler,
        parentCommentId: parentCommentId,
      ),
    );
  }

  Future<void> updateComment({
    required String commentId,
    required String body,
    required bool containsSpoiler,
  }) {
    return _clientFactory.client.mediaComment.updateComment(
      UpdateMediaCommentRequest(
        commentId: commentId,
        body: body,
        containsSpoiler: containsSpoiler,
      ),
    );
  }

  Future<void> deleteComment({
    required String commentId,
  }) {
    return _clientFactory.client.mediaComment.deleteComment(commentId);
  }
}