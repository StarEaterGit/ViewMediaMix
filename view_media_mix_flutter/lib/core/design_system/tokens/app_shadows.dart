import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppShadows {
  static List<BoxShadow> section(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return [
        BoxShadow(
          color: Colors.black.withOpacity(0.28),
          blurRadius: 28,
          offset: const Offset(0, 14),
        ),
        BoxShadow(
          color: AppColors.brand.withOpacity(0.07),
          blurRadius: 26,
          offset: const Offset(0, 8),
        ),
      ];
    }

    return [
      BoxShadow(
        color: Colors.black.withOpacity(0.10),
        blurRadius: 22,
        offset: const Offset(0, 10),
      ),
    ];
  }

  static List<BoxShadow> card(Brightness brightness, {required bool highlighted}) {
    if (brightness == Brightness.dark) {
      return [
        BoxShadow(
          color: Colors.black.withOpacity(highlighted ? 0.34 : 0.22),
          blurRadius: highlighted ? 30 : 22,
          offset: Offset(0, highlighted ? 16 : 10),
        ),
        if (highlighted)
          BoxShadow(
            color: AppColors.accent.withOpacity(0.10),
            blurRadius: 40,
            offset: const Offset(0, 12),
          ),
      ];
    }

    return [
      BoxShadow(
        color: Colors.black.withOpacity(highlighted ? 0.13 : 0.09),
        blurRadius: highlighted ? 26 : 18,
        offset: Offset(0, highlighted ? 14 : 8),
      ),
    ];
  }

  static List<BoxShadow> navigation(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return [
        BoxShadow(
          color: Colors.black.withOpacity(0.28),
          blurRadius: 24,
          offset: const Offset(0, -4),
        ),
      ];
    }

    return [
      BoxShadow(
        color: Colors.black.withOpacity(0.10),
        blurRadius: 20,
        offset: const Offset(0, -4),
      ),
    ];
  }
}