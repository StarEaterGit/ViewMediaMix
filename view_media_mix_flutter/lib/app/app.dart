import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/client/serverpod_client_factory.dart';
import '../core/i18n/l10n.dart';

import '../core/settings/app_settings_cubit.dart';
import '../core/settings/app_settings_state.dart';
import '../core/settings/settings_repository.dart';
import '../core/design_system/theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';
import 'app_providers.dart';
import 'app_router.dart';

class ViewMediaMixApp extends StatelessWidget {
  const ViewMediaMixApp({
    super.key,
    required this.settingsRepository,
    required this.clientFactory,
  });

  final SettingsRepository settingsRepository;
  final ServerpodClientFactory clientFactory;

  @override
  Widget build(BuildContext context) {
    return AppProviders(
      settingsRepository: settingsRepository,
      clientFactory: clientFactory,
      child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => context.l10n.appTitle,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: state.themeMode,
            locale: state.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const AppRouter(),
          );
        },
      ),
    );
  }
}