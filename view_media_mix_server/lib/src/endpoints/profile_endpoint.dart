import 'package:serverpod/serverpod.dart';

import '../features/user_profile/services/user_profile_service.dart';
import '../generated/protocol.dart';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = UserProfileService();

  Future<CurrentUserProfile> getMyProfile(Session session) async {
    final profile = await _service.getMyProfile(session);
    return _service.toCurrentUserProfile(profile);
  }

  Future<CurrentUserProfile> completeProfile(
      Session session,
      CompleteProfileRequest input,
      ) {
    return _service.completeProfile(session, input);
  }
}