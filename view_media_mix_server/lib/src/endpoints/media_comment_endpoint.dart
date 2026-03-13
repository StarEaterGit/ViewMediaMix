import 'package:serverpod/serverpod.dart';


import '../features/media_comments/services/media_comments_service.dart';
import '../generated/protocol.dart';


class MediaCommentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaCommentsService();

  Future<MediaCommentsPageDto> getComments(
      Session session,
      String mediaId, {
        int offset = 0,
        int limit = 5,
      }) {
    return _service.getComments(
      session,
      mediaId,
      offset: offset,
      limit: limit,
    );
  }

  Future<void> createComment(
      Session session,
      CreateMediaCommentRequest input,
      ) {
    return _service.createComment(session, input);
  }

  Future<void> updateComment(
      Session session,
      UpdateMediaCommentRequest input,
      ) {
    return _service.updateComment(session, input);
  }

  Future<void> deleteComment(
      Session session,
      String commentId,
      ) {
    return _service.deleteComment(session, commentId);
  }
}