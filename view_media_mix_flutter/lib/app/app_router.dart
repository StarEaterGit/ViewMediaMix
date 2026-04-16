import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/i18n/l10n.dart';
import '../core/widgets/app_unavailable_view.dart';
import '../core/widgets/brand_splash_screen.dart';
import '../features/auth/presentation/auth_flow_page.dart';
import '../features/profile_setup/presentation/profile_setup_page.dart';
import '../features/session/bloc/session_bloc.dart';
import '../features/session/bloc/session_event.dart';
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

  bool _isConnectionIssue(String? raw) {
    final value = (raw ?? '').toLowerCase();

    return value.contains('socketexception') ||
        value.contains('connection failed') ||
        value.contains('network is unreachable') ||
        value.contains('connection refused') ||
        value.contains('failed host lookup') ||
        value.contains('timed out') ||
        value.contains('statuscode = -1') ||
        value.contains('serverpodclientexception');
  }

  String _failureTitle(BuildContext context, String? raw) {
    return context.l10n.appUnavailableTitle;
  }

  String _failureSubtitle(BuildContext context, String? raw) {
    if (_isConnectionIssue(raw)) {
      return context.l10n.appUnavailableNetworkSubtitle;
    }

    return context.l10n.appUnavailableGenericSubtitle;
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
              body: AppUnavailableView(
                title: _failureTitle(context, state.errorMessage),
                subtitle: _failureSubtitle(context, state.errorMessage),
                caption: context.l10n.appUnavailableHint,
                buttonLabel: context.l10n.retryButton,
                onRetry: () {
                  context
                      .read<SessionBloc>()
                      .add(const SessionRefreshRequested());
                },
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