import 'package:serverpod/serverpod.dart';

import '../features/user_profile/services/user_profile_service.dart';

class NicknameEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = UserProfileService();

  Future<bool> isAvailable(Session session, String nickname) {
    final userIdentifier = session.authenticated?.userIdentifier;

    final ignoreAuthUserId = userIdentifier == null || userIdentifier.trim().isEmpty
        ? null
        : UuidValue.fromString(userIdentifier);

    return _service.isNicknameAvailable(
      session,
      nickname,
      ignoreAuthUserId: ignoreAuthUserId,
    );
  }
}