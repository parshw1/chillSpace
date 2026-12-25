import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const background = Color(0xFF0D0A1A);
  static const surface = Color(0xFF18132B);
  static const primary = Color(0xFF8B5CF6);
  static const accent = Color(0xFFA78BFA);
  static const muted = Color(0xFF9C96B5);
}

abstract final class AppTheme {
  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ).copyWith(primary: AppColors.primary, surface: AppColors.surface),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      centerTitle: true,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
      ),
    ),
  );
}
