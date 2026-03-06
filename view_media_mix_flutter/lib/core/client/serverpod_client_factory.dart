import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../config/app_env.dart';

class ServerpodClientFactory {
  ServerpodClientFactory()
      : client = Client(AppEnv.serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  final Client client;

  FlutterAuthSessionManager get auth => client.auth;

  Future<void> initialize() async {
    await client.auth.initialize();

    await client.auth.initializeGoogleSignIn(
      serverClientId: AppEnv.googleServerClientId.isEmpty
          ? null
          : AppEnv.googleServerClientId,
    );
  }
}