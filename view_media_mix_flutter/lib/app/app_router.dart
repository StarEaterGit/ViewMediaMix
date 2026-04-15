import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/widgets/brand_splash_screen.dart';
import '../features/auth/presentation/auth_flow_page.dart';
import '../features/profile_setup/presentation/profile_setup_page.dart';
import '../features/session/bloc/session_bloc.dart';
import '../features/session/bloc/session_state.dart';
import '../features/shell/presentation/main_shell_page.dart';

class AppRouter extends StatefulWidget {
  const AppRouter({super.key});

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter> {
  bool _minimumSplashPassed = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        _minimumSplashPassed = true;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionState>(
      builder: (context, state) {
        final shouldShowSplash =
            !_minimumSplashPassed || state.status == SessionStatus.unknown;

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          transitionBuilder: (child, animation) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );

            return FadeTransition(
              opacity: curved,
              child: child,
            );
          },
          child: shouldShowSplash
              ? const BrandSplashScreen(
            key: ValueKey('brand-splash'),
          )
              : switch (state.status) {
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
                  child: Text(
                    state.errorMessage ?? 'Unexpected error',
                  ),
                ),
              ),
            ),
            SessionStatus.unknown => const BrandSplashScreen(
              key: ValueKey('brand-splash-fallback'),
            ),
          },
        );
      },
    );
  }
}