import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/app.dart';
import 'app/app_bloc_observer.dart';
import 'core/client/serverpod_client_factory.dart';
import 'core/settings/settings_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final settingsRepository = await SettingsRepository.create();
  final clientFactory = ServerpodClientFactory();

  await clientFactory.initialize();

  Bloc.observer = AppBlocObserver();

  runApp(
    ViewMediaMixApp(
      settingsRepository: settingsRepository,
      clientFactory: clientFactory,
    ),
  );
}