import 'package:flutter/material.dart';

abstract final class LifeOsColors {
  static const background = Color(0xFF101211);
  static const surface = Color(0xFF1C211D);
  static const accent = Color(0xFFB8F58A);
  static const primaryText = Color(0xFFF5F7F5);
  static const secondaryText = Color(0xFFA6B0A6);
}

abstract final class LifeOsTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: LifeOsColors.accent,
      brightness: Brightness.dark,
      surface: LifeOsColors.surface,
    ).copyWith(
      primary: LifeOsColors.accent,
      onPrimary: LifeOsColors.background,
      surface: LifeOsColors.surface,
      onSurface: LifeOsColors.primaryText,
      onSurfaceVariant: LifeOsColors.secondaryText,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: LifeOsColors.background,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: LifeOsColors.primaryText,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: LifeOsColors.primaryText,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: LifeOsColors.primaryText, height: 1.4),
        bodyMedium: TextStyle(color: LifeOsColors.secondaryText, height: 1.4),
      ),
      cardTheme: const CardThemeData(
        color: LifeOsColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: LifeOsColors.surface,
        indicatorColor: LifeOsColors.accent.withValues(alpha: 0.18),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          return TextStyle(
            color: states.contains(WidgetState.selected)
                ? LifeOsColors.primaryText
                : LifeOsColors.secondaryText,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          );
        }),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: LifeOsColors.surface,
        border: OutlineInputBorder(),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      visualDensity: VisualDensity.standard,
    );
  }
}

