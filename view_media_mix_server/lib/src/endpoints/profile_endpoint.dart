import 'package:serverpod/serverpod.dart';

import '../features/user_profile/services/user_profile_service.dart';
import '../generated/protocol.dart';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = UserProfileService();

  Future<UserProfileExtra> getMyProfile(Session session) {
    return _service.getMyProfile(session);
  }

  Future<UserProfileExtra> completeProfile(
      Session session,
      CompleteProfileRequest input,
      ) {
    return _service.completeProfile(session, input);
  }
}