import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/client/serverpod_client_factory.dart';
import '../core/settings/app_settings_cubit.dart';
import '../core/settings/settings_repository.dart';
import '../features/ai_assistant/repositories/ai_assistant_repository.dart';
import '../features/ai_settings/data/ai_settings_repository.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/home/data/home_repository.dart';
import '../features/library/data/library_repository.dart';
import '../features/media_actions/bloc/library_sync_cubit.dart';
import '../features/media_actions/bloc/media_favorites_cubit.dart';
import '../features/media_actions/data/media_actions_repository.dart';
import '../features/media_detail/data/media_comments_repository.dart';
import '../features/media_detail/data/media_detail_repository.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/profile_setup/data/profile_repository_setup.dart';
import '../features/recommendations/data/recommendations_repository.dart';
import '../features/search/data/media_search_repository.dart';
import '../features/session/bloc/session_bloc.dart';
import '../features/session/bloc/session_event.dart';
import '../features/session/data/bootstrap_repository.dart';
import '../features/session/data/session_repository.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({
    super.key,
    required this.child,
    required this.settingsRepository,
    required this.clientFactory,
  });

  final Widget child;
  final SettingsRepository settingsRepository;
  final ServerpodClientFactory clientFactory;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: clientFactory),
        RepositoryProvider.value(value: settingsRepository),
        RepositoryProvider(create: (_) => SessionRepository(clientFactory)),
        RepositoryProvider(create: (_) => BootstrapRepository(clientFactory)),
        RepositoryProvider(create: (_) => AuthRepository(clientFactory)),
        RepositoryProvider(create: (_) => ProfileRepositorySetup(clientFactory)),
        RepositoryProvider(create: (_) => HomeRepository(clientFactory)),
        RepositoryProvider(create: (_) => MediaActionsRepository(clientFactory)),
        RepositoryProvider(create: (_) => LibraryRepository(clientFactory)),
        RepositoryProvider(create: (_) => MediaDetailRepository(clientFactory)),
        RepositoryProvider(create: (_) => AiSettingsRepository(clientFactory)),
        RepositoryProvider<AiAssistantRepository>(
          create: (_) => const MockAiAssistantRepository(),
        ),
        RepositoryProvider(
          create: (_) => MediaCommentsRepository(clientFactory),
        ),
        RepositoryProvider(
          create: (_) => MediaSearchRepository(clientFactory),
        ),
        RepositoryProvider(
          create: (_) => RecommendationsRepository(clientFactory),
        ),
        RepositoryProvider(create: (_) => ProfileRepository(clientFactory)),
        BlocProvider(create: (_) => MediaFavoritesCubit()),
        BlocProvider(create: (_) => LibrarySyncCubit()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AppSettingsCubit(
              context.read<SettingsRepository>(),
            )..restore(),
          ),
          BlocProvider(
            create: (context) => SessionBloc(
              sessionRepository: context.read<SessionRepository>(),
              bootstrapRepository: context.read<BootstrapRepository>(),
            )..add(const SessionStarted()),
          ),
          BlocProvider(create: (_) => MediaFavoritesCubit()),
          BlocProvider(create: (_) => LibrarySyncCubit()),
        ],
        child: child,
      ),
    );
  }
}