import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  // Familia tipográfica
  static const String fontFamily = 'Poppins';

  // Temas disponibles
  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  // Contraste entre texto y fondo
  static Color _contrastColor(Color background) {
    return background.computeLuminance() > 0.179
        ? AppColors.black
        : AppColors.white;
  }

  // Construcción del tema
  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final Color background = isDark
        ? AppColors.darkBackground
        : AppColors.lightBackground;

    const Color primary = AppColors.primary;
    const Color secondary = AppColors.secondary;
    const Color tertiary = AppColors.tertiary;
    const Color error = AppColors.error;

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
      error: error,
      surface: background,
      onPrimary: _contrastColor(primary),
      onSecondary: _contrastColor(secondary),
      onTertiary: _contrastColor(tertiary),
      onError: _contrastColor(error),
      onSurface: _contrastColor(background),

      // Colores de contenedores
      surfaceContainer: isDark
          ? AppColors.darkSurfaceContainer
          : const Color(0xFFABE4B7),

      surfaceContainerLow: isDark
          ? AppColors.darkSurfaceContainer
          : const Color(0xFFC0CBD3),
    );

    // Tipografías
    const TextTheme textTheme = TextTheme(
      displayLarge: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16),
      bodyMedium: TextStyle(fontSize: 14),
      bodySmall: TextStyle(fontSize: 12),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,

      // Estilo del encabezado
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }
}
