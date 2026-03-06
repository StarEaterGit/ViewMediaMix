import 'package:serverpod_admin_server/serverpod_admin_server.dart' as admin;

import '../generated/protocol.dart';

void registerAdminModule() {
  admin.configureAdminModule((registry) {
    registry.register<UserProfileExtra>();
  });
}