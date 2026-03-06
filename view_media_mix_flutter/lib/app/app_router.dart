import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/widgets/app_loader.dart';
import '../features/auth/presentation/auth_flow_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/profile_setup/presentation/profile_setup_page.dart';
import '../features/session/bloc/session_bloc.dart';
import '../features/session/bloc/session_event.dart';
import '../features/session/bloc/session_state.dart';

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
            SessionStatus.unknown => const _SplashScreen(key: ValueKey('splash')),
            SessionStatus.unauthenticated => const AuthFlowPage(key: ValueKey('auth')),
            SessionStatus.profileSetupRequired =>
            const ProfileSetupPage(key: ValueKey('profile-setup')),
            SessionStatus.authenticated => const HomePage(key: ValueKey('home')),
            SessionStatus.failure => _ErrorScreen(
              key: const ValueKey('error'),
              message: state.errorMessage,
            ),
          },
        );
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: AppLoader()),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({
    super.key,
    required this.message,
  });

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message ?? 'Unexpected error'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  context.read<SessionBloc>().add(const SessionStarted());
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}