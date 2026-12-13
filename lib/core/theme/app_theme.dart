import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';

/// Builds Material 3 light and dark themes backed by [AppThemeTokens].
abstract final class AppTheme {
  static ThemeData get light =>
      _buildTheme(brightness: Brightness.light, tokens: AppThemeTokens.light);

  static ThemeData get dark =>
      _buildTheme(brightness: Brightness.dark, tokens: AppThemeTokens.dark);

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppThemeTokens tokens,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: tokens.primary,
      onPrimary: Colors.white,
      primaryContainer: tokens.primaryTint,
      onPrimaryContainer: tokens.inkPrimary,
      secondary: tokens.primary,
      onSecondary: Colors.white,
      secondaryContainer: tokens.primaryTint,
      onSecondaryContainer: tokens.inkPrimary,
      error: tokens.error,
      onError: Colors.white,
      errorContainer: tokens.errorTint,
      onErrorContainer: tokens.error,
      surface: tokens.surfaceBackground,
      onSurface: tokens.inkPrimary,
      onSurfaceVariant: tokens.inkSecondary,
      outline: tokens.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: tokens.surfaceBackground,
      extensions: [tokens],
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.snackbarSurface,
        contentTextStyle: TextStyle(
          color: tokens.snackbarText,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: tokens.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.cardRadius),
        ),
      ),
      textTheme: TextTheme(
        headlineSmall: TextStyle(
          color: tokens.inkPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: tokens.inkPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
        bodyMedium: TextStyle(
          color: tokens.inkSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.45,
        ),
        bodySmall: TextStyle(
          color: tokens.inkSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w400,
          height: 1.35,
        ),
        labelLarge: TextStyle(
          color: tokens.primary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: TextStyle(
          color: tokens.inkPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
