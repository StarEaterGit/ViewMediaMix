import 'package:serverpod/serverpod.dart';

import '../features/user_profile/services/user_profile_service.dart';
import '../generated/protocol.dart';

class AppBootstrapEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = UserProfileService();

  Future<AppBootstrap> get(Session session) {
    return _service.buildBootstrap(session);
  }
}