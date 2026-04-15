import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../design_system/tokens/app_colors.dart';
import '../design_system/tokens/app_radius.dart';
import '../design_system/tokens/app_spacing.dart';
import 'app_loader.dart';

class BrandSplashScreen extends StatefulWidget {
  const BrandSplashScreen({super.key});

  @override
  State<BrandSplashScreen> createState() => _BrandSplashScreenState();
}

class _BrandSplashScreenState extends State<BrandSplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _orbitController;
  late final AnimationController _floatController;
  late final Animation<double> _floatAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 7600),
    )..repeat();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: -8,
      end: 8,
    ).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030711),
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _orbitController,
          _floatController,
        ]),
        builder: (context, _) {
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.18),
                radius: 1.0,
                colors: [
                  AppColors.brand.withOpacity(0.08),
                  const Color(0xFF050913),
                  const Color(0xFF02050C),
                ],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Opacity(
                        opacity: _fadeAnimation.value.clamp(0, 1),
                        child: SizedBox(
                          width: 250,
                          height: 250,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Transform.rotate(
                                angle: _orbitController.value * math.pi * 2,
                                child: CustomPaint(
                                  size: const Size.square(250),
                                  painter: _SplashOrbitPainter(
                                    progress: _orbitController.value,
                                  ),
                                ),
                              ),
                              Transform.translate(
                                offset: Offset(0, _floatAnimation.value),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: 146,
                                      height: 146,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: RadialGradient(
                                          colors: [
                                            AppColors.brand.withOpacity(0.22),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 124,
                                      height: 124,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.03),
                                        borderRadius: BorderRadius.circular(34),
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.08),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.brand
                                                .withOpacity(0.16),
                                            blurRadius: 34,
                                            spreadRadius: 4,
                                          ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.all(18),
                                      child: Image.asset(
                                        'assets/icons/icon.png',
                                        fit: BoxFit.contain,
                                        filterQuality: FilterQuality.high,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [
                              AppColors.brand,
                              Color(0xFF8E6BFF),
                            ],
                          ).createShader(bounds);
                        },
                        child: const Text(
                          'ViewMediaMix',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Movies • Series • Anime • Books • Games',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.68),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const AppLoader(size: 40),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SplashOrbitPainter extends CustomPainter {
  const _SplashOrbitPainter({
    required this.progress,
  });

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    final ring1 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..color = AppColors.brand.withOpacity(0.22);

    final ring2 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF8E6BFF).withOpacity(0.18);

    final rect1 = Rect.fromCenter(
      center: center,
      width: size.width * 0.82,
      height: size.height * 0.42,
    );

    final rect2 = Rect.fromCenter(
      center: center,
      width: size.width * 0.62,
      height: size.height * 0.62,
    );

    canvas.drawArc(
      rect1,
      math.pi * 0.10,
      math.pi * 1.62,
      false,
      ring1,
    );

    canvas.drawArc(
      rect2,
      math.pi * 0.82,
      math.pi * 1.05,
      false,
      ring2,
    );

    Offset pointOnOval(Rect rect, double angle) {
      return Offset(
        rect.center.dx + rect.width / 2 * math.cos(angle),
        rect.center.dy + rect.height / 2 * math.sin(angle),
      );
    }

    final angleA = progress * math.pi * 2;
    final angleB = angleA + math.pi * 0.8;
    final angleC = angleA + math.pi * 1.45;

    final dotPaintA = Paint()..color = AppColors.brand;
    final dotPaintB = Paint()..color = AppColors.accent;
    final dotPaintC = Paint()..color = const Color(0xFF8E6BFF);

    canvas.drawCircle(pointOnOval(rect1, angleA), 8, dotPaintA);
    canvas.drawCircle(pointOnOval(rect1, angleB), 10, dotPaintB);
    canvas.drawCircle(pointOnOval(rect2, angleC), 7, dotPaintC);

    _drawSparkle(
      canvas,
      Offset(size.width * 0.74, size.height * 0.24),
      13,
      Colors.white.withOpacity(0.76),
    );
    _drawSparkle(
      canvas,
      Offset(size.width * 0.33, size.height * 0.26),
      10,
      AppColors.brand.withOpacity(0.82),
    );
    _drawSparkle(
      canvas,
      Offset(size.width * 0.68, size.height * 0.46),
      8,
      const Color(0xFF8E6BFF).withOpacity(0.72),
    );
  }

  void _drawSparkle(
      Canvas canvas,
      Offset center,
      double radius,
      Color color,
      ) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      paint,
    );

    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _SplashOrbitPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}