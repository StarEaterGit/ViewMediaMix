import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../design_system/tokens/app_colors.dart';

class AppLoader extends StatefulWidget {
  const AppLoader({
    super.key,
    this.size = 28,
  });

  final double size;

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    _pulse = Tween<double>(
      begin: 0.94,
      end: 1.06,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;

    return SizedBox.square(
      dimension: size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Transform.rotate(
                angle: _controller.value * math.pi * 2,
                child: CustomPaint(
                  size: Size.square(size),
                  painter: _LoaderOrbitPainter(
                    progress: _controller.value,
                  ),
                ),
              ),
              ScaleTransition(
                scale: _pulse,
                child: Container(
                  width: size * 0.62,
                  height: size * 0.62,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.brand.withOpacity(0.20),
                        blurRadius: size * 0.32,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Padding(
                      padding: EdgeInsets.all(size * 0.06),
                      child: Image.asset(
                        'assets/icons/icon.png',
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LoaderOrbitPainter extends CustomPainter {
  const _LoaderOrbitPainter({
    required this.progress,
  });

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.055
      ..strokeCap = StrokeCap.round
      ..color = AppColors.brand.withOpacity(0.22);

    final rect = Rect.fromCenter(
      center: center,
      width: size.width * 0.86,
      height: size.height * 0.86,
    );

    canvas.drawArc(
      rect,
      math.pi * 0.18,
      math.pi * 1.55,
      false,
      ringPaint,
    );

    final dotRadius = size.width * 0.06;

    Offset dotOnArc(double angle, double radiusFactor) {
      final radius = size.width * radiusFactor;
      return Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
    }

    final angle1 = progress * math.pi * 2;
    final angle2 = angle1 + math.pi * 0.95;

    final dot1 = dotOnArc(angle1, 0.43);
    final dot2 = dotOnArc(angle2, 0.43);

    final paint1 = Paint()..color = AppColors.brand;
    final paint2 = Paint()..color = AppColors.accent;

    canvas.drawCircle(dot1, dotRadius, paint1);
    canvas.drawCircle(dot2, dotRadius * 0.88, paint2);
  }

  @override
  bool shouldRepaint(covariant _LoaderOrbitPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}