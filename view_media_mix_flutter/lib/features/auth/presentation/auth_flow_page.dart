import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/errors/app_exception_mapper.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../session/bloc/session_bloc.dart';
import '../../session/bloc/session_event.dart';
import '../data/auth_repository.dart';

class AuthFlowPage extends StatefulWidget {
  const AuthFlowPage({super.key});

  @override
  State<AuthFlowPage> createState() => _AuthFlowPageState();
}

class _AuthFlowPageState extends State<AuthFlowPage> {
  late final EmailAuthController _controller;
  final _confirmPasswordController = TextEditingController();
  int _googleButtonSeed = 0;

  @override
  void initState() {
    super.initState();

    final authRepository = context.read<AuthRepository>();

    _controller = authRepository.createEmailController(
      onAuthenticated: () {
        context.read<SessionBloc>().add(const SessionRefreshRequested());
      },
      onError: (error) {
        if (!mounted) return;
        _showSnack(AppExceptionMapper.map(context, error));
      },
    )..addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onControllerChanged)
      ..dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }
  void _resetGoogleButton() {
    if (!mounted) return;
    setState(() => _googleButtonSeed++);
  }

  void _handleGoogleError(Object error) {
    _resetGoogleButton();

    final raw = error.toString().toLowerCase();

    if (raw.contains('canceled') || raw.contains('cancelled by user')) {
      return;
    }

    _showSnack(AppExceptionMapper.map(context, error));
  }
  Future<void> _finishRegistration() async {
    if (_controller.passwordController.text != _confirmPasswordController.text) {
      _showSnack(context.l10n.errorPasswordsDoNotMatch);
      return;
    }
    await _controller.finishRegistration();
  }

  Future<void> _finishPasswordReset() async {
    if (_controller.passwordController.text != _confirmPasswordController.text) {
      _showSnack(context.l10n.errorPasswordsDoNotMatch);
      return;
    }
    await _controller.finishPasswordReset();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentScreen = _controller.currentScreen;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, animation) {
                final curved = CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                );

                return FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.04, 0),
                      end: Offset.zero,
                    ).animate(curved),
                    child: child,
                  ),
                );
              },
              child: SingleChildScrollView(
                key: ValueKey(currentScreen),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 40,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppSpacing.authMaxWidth,
                      ),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xxl),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                _titleFor(currentScreen, l10n),
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _subtitleFor(currentScreen, l10n),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 24),
                              _buildScreen(currentScreen),
                              if (_controller.errorMessage case final message?)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16),
                                  child: Text(
                                    message,
                                    style: TextStyle(
                                      color: Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _titleFor(EmailFlowScreen screen, AppLocalizations l10n) {
    return switch (screen) {
      EmailFlowScreen.login => l10n.loginTitle,
      EmailFlowScreen.startRegistration => l10n.registrationTitle,
      EmailFlowScreen.verifyRegistration => l10n.verifyEmailTitle,
      EmailFlowScreen.completeRegistration => l10n.createPasswordTitle,
      EmailFlowScreen.requestPasswordReset => l10n.passwordResetTitle,
      EmailFlowScreen.verifyPasswordReset => l10n.verifyCodeTitle,
      EmailFlowScreen.completePasswordReset => l10n.newPasswordTitle,
    };
  }

  String _subtitleFor(EmailFlowScreen screen, AppLocalizations l10n) {
    return switch (screen) {
      EmailFlowScreen.login => l10n.loginSubtitle,
      EmailFlowScreen.startRegistration => l10n.registrationSubtitle,
      EmailFlowScreen.verifyRegistration => l10n.verifyEmailSubtitle,
      EmailFlowScreen.completeRegistration => l10n.createPasswordSubtitle,
      EmailFlowScreen.requestPasswordReset => l10n.passwordResetSubtitle,
      EmailFlowScreen.verifyPasswordReset => l10n.verifyCodeSubtitle,
      EmailFlowScreen.completePasswordReset => l10n.newPasswordSubtitle,
    };
  }

  Widget _buildScreen(EmailFlowScreen screen) {
    return switch (screen) {
      EmailFlowScreen.login => _buildLogin(),
      EmailFlowScreen.startRegistration => _buildStartRegistration(),
      EmailFlowScreen.verifyRegistration => _buildVerifyRegistration(),
      EmailFlowScreen.completeRegistration => _buildCompleteRegistration(),
      EmailFlowScreen.requestPasswordReset => _buildRequestPasswordReset(),
      EmailFlowScreen.verifyPasswordReset => _buildVerifyPasswordReset(),
      EmailFlowScreen.completePasswordReset => _buildCompletePasswordReset(),
    };
  }

  Widget _buildLogin() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _controller.emailController,
          label: l10n.emailLabel,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 12),
        AppTextField(
          controller: _controller.passwordController,
          label: l10n.passwordLabel,
          obscureText: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _controller.login(),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              _controller.navigateTo(EmailFlowScreen.requestPasswordReset);
            },
            child: Text(l10n.forgotPassword),
          ),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: l10n.signInButton,
          isLoading: _controller.isLoading,
          onPressed: _controller.login,
        ),
        const SizedBox(height: 16),
        _buildDivider(),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: GoogleSignInWidget(
            key: ValueKey(_googleButtonSeed),
            client: context.read<AuthRepository>().client,
            onAuthenticated: () {
              _resetGoogleButton();
              context.read<SessionBloc>().add(const SessionRefreshRequested());
            },
            onError: _handleGoogleError,
            attemptLightweightSignIn: false,
            minimumWidth: 320,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.noAccountYet),
            TextButton(
              onPressed: () {
                _controller.navigateTo(EmailFlowScreen.startRegistration);
              },
              child: Text(l10n.createAccount),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStartRegistration() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _controller.emailController,
          label: l10n.emailLabel,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _controller.startRegistration(),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.sendCodeButton,
          isLoading: _controller.isLoading,
          onPressed: _controller.startRegistration,
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            _controller.navigateTo(EmailFlowScreen.login);
          },
          child: Text(l10n.backToLogin),
        ),
      ],
    );
  }

  Widget _buildVerifyRegistration() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _VerificationCodeField(controller: _controller.verificationCodeController),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.verifyCodeButton,
          isLoading: _controller.isLoading,
          onPressed: _controller.verifyRegistrationCode,
        ),
        const SizedBox(height: 12),
        _ResendCodeButton(
          label: l10n.resendCodeButton,
          onPressed: _controller.resendVerificationCode,
        ),
      ],
    );
  }

  Widget _buildCompleteRegistration() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _controller.passwordController,
          label: l10n.passwordLabel,
          obscureText: true,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 12),
        AppTextField(
          controller: _confirmPasswordController,
          label: l10n.confirmPasswordLabel,
          obscureText: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _finishRegistration(),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.completeRegistrationButton,
          isLoading: _controller.isLoading,
          onPressed: _finishRegistration,
        ),
      ],
    );
  }

  Widget _buildRequestPasswordReset() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _controller.emailController,
          label: l10n.emailLabel,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _controller.startPasswordReset(),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.sendResetCodeButton,
          isLoading: _controller.isLoading,
          onPressed: _controller.startPasswordReset,
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            _controller.navigateTo(EmailFlowScreen.login);
          },
          child: Text(l10n.backToLogin),
        ),
      ],
    );
  }

  Widget _buildVerifyPasswordReset() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _VerificationCodeField(controller: _controller.verificationCodeController),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.verifyCodeButton,
          isLoading: _controller.isLoading,
          onPressed: _controller.verifyPasswordResetCode,
        ),
        const SizedBox(height: 12),
        _ResendCodeButton(
          label: l10n.resendCodeButton,
          onPressed: _controller.resendVerificationCode,
        ),
      ],
    );
  }

  Widget _buildCompletePasswordReset() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _controller.passwordController,
          label: l10n.newPasswordLabel,
          obscureText: true,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 12),
        AppTextField(
          controller: _confirmPasswordController,
          label: l10n.confirmPasswordLabel,
          obscureText: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _finishPasswordReset(),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.saveNewPasswordButton,
          isLoading: _controller.isLoading,
          onPressed: _finishPasswordReset,
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(context.l10n.orContinueWith),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class _VerificationCodeField extends StatelessWidget {
  const _VerificationCodeField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final pinTheme = PinTheme(
      width: 50,
      height: 58,
      textStyle: theme.textTheme.titleLarge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
    );

    return Pinput(
      controller: controller,
      length: 6,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      defaultPinTheme: pinTheme,
      focusedPinTheme: pinTheme.copyDecorationWith(
        border: Border.all(color: colorScheme.primary, width: 1.5),
      ),
      submittedPinTheme: pinTheme.copyDecorationWith(
        border: Border.all(color: colorScheme.primary),
      ),
      autofocus: true,
    );
  }
}

class _ResendCodeButton extends StatefulWidget {
  const _ResendCodeButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final Future<void> Function() onPressed;

  @override
  State<_ResendCodeButton> createState() => _ResendCodeButtonState();
}

class _ResendCodeButtonState extends State<_ResendCodeButton> {
  int _secondsLeft = 30;

  @override
  void initState() {
    super.initState();
    _tick();
  }

  Future<void> _tick() async {
    while (mounted && _secondsLeft > 0) {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() => _secondsLeft -= 1);
    }
  }

  Future<void> _handlePressed() async {
    await widget.onPressed();
    if (!mounted) return;
    setState(() => _secondsLeft = 30);
    _tick();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = _secondsLeft == 0;

    return TextButton(
      onPressed: enabled ? _handlePressed : null,
      child: Text(
        enabled ? widget.label : '${widget.label} (${_secondsLeft}s)',
      ),
    );
  }
}