import 'package:flutter/material.dart';
import 'package:serverpod_admin_dashboard/serverpod_admin_dashboard.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

late Client client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  client = Client(
    const String.fromEnvironment(
      'SERVER_URL',
      defaultValue: 'http://localhost:8080/',
    ),
  )
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  await client.auth.initialize();

  runApp(const ViewMediaMixAdminApp());
}

class ViewMediaMixAdminApp extends StatelessWidget {
  const ViewMediaMixAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ViewMediaMix Admin',
      debugShowCheckedModeBanner: false,
      home: AdminDashboard(
        client: client,
      ),
    );
  }
}