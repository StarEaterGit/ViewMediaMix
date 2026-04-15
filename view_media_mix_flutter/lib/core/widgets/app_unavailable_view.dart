import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../design_system/tokens/app_colors.dart';
import '../design_system/tokens/app_radius.dart';
import '../design_system/tokens/app_spacing.dart';

class AppUnavailableView extends StatefulWidget {
  const AppUnavailableView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    this.caption,
    this.onRetry,
    this.icon = Icons.cloud_off_rounded,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final String? caption;
  final VoidCallback? onRetry;
  final IconData icon;

  @override
  State<AppUnavailableView> createState() => _AppUnavailableViewState();
}

class _AppUnavailableViewState extends State<AppUnavailableView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 24 * (1 - value)),
                child: child,
              ),
            );
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final t = _controller.value;
                    final floatY = math.sin(t * math.pi * 2) * 8;
                    final haloScale = 0.92 + (t * 0.16);
                    final haloOpacity = 0.14 - (t * 0.08);

                    return SizedBox(
                      width: 172,
                      height: 172,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.scale(
                            scale: haloScale,
                            child: Opacity(
                              opacity: haloOpacity.clamp(0.04, 0.16),
                              child: Container(
                                width: 172,
                                height: 172,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.brand,
                                ),
                              ),
                            ),
                          ),
                          Transform.scale(
                            scale: 1.04 + (t * 0.12),
                            child: Opacity(
                              opacity: 0.08 - (t * 0.04),
                              child: Container(
                                width: 132,
                                height: 132,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.accent,
                                ),
                              ),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, floatY),
                            child: Container(
                              width: 104,
                              height: 104,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    AppColors.brand,
                                    AppColors.accent,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.brand.withOpacity(0.20),
                                    blurRadius: 28,
                                    spreadRadius: 6,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Icon(
                                widget.icon,
                                size: 44,
                                color: Colors.black.withOpacity(0.82),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 18),
                Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.subtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.45,
                  ),
                ),
                if (widget.caption != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    widget.caption!,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.68),
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: widget.onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(widget.buttonLabel),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}