import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/widgets/app_loader.dart';
import '../features/auth/presentation/auth_flow_page.dart';
import '../features/profile_setup/presentation/profile_setup_page.dart';
import '../features/session/bloc/session_bloc.dart';
import '../features/session/bloc/session_state.dart';
import '../features/shell/presentation/main_shell_page.dart';

class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          transitionBuilder: (child, animation) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );

            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.03, 0),
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
          child: switch (state.status) {
            SessionStatus.unknown => const Scaffold(
              key: ValueKey('splash'),
              body: Center(child: AppLoader()),
            ),
            SessionStatus.unauthenticated => const AuthFlowPage(
              key: ValueKey('auth'),
            ),
            SessionStatus.profileSetupRequired => const ProfileSetupPage(
              key: ValueKey('profile-setup'),
            ),
            SessionStatus.authenticated => const MainShellPage(
              key: ValueKey('shell'),
            ),
            SessionStatus.failure => Scaffold(
              key: const ValueKey('error'),
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(state.errorMessage ?? 'Unexpected error'),
                ),
              ),
            ),
          },
        );
      },
    );
  }
}