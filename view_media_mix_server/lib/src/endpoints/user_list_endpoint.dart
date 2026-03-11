import 'package:serverpod/serverpod.dart';

import '../features/media_actions/services/media_actions_service.dart';
import '../generated/protocol.dart';

class UserListEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = MediaActionsService();

  Future<List<LibraryBucketDto>> getMyLists(Session session) {
    return _service.getMyLists(session);
  }

  Future<void> addMedia(
      Session session,
      AddMediaToListRequest input,
      ) {
    return _service.addToList(session, input);
  }

  Future<void> removeMedia(
      Session session,
      RemoveMediaFromListRequest input,
      ) {
    return _service.removeFromList(session, input);
  }

  Future<void> createUserList(
      Session session,
      CreateUserListRequest input,
      ) {
    return _service.createUserList(session, input);
  }

  Future<void> renameUserList(
      Session session,
      RenameUserListRequest input,
      ) {
    return _service.renameUserList(session, input);
  }

  Future<void> deleteUserList(
      Session session,
      DeleteUserListRequest input,
      ) {
    return _service.deleteUserList(session, input);
  }
}