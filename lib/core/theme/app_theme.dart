import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_layout.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Uygulamanın light ve dark tema üretimini tek merkezde toplar.
///
/// Tüm semantic renkler, tipografi ve spacing extension'ları burada ThemeData'ya
/// bağlanır. Widget katmanı yalnızca `Theme.of(context)` üzerinden bu tokenlara
/// erişir.
abstract final class AppTheme {
  static ThemeData light({TargetPlatform? platform}) {
    final colors = AppColors.light;
    final targetPlatform = platform ?? defaultTargetPlatform;
    return _buildTheme(
      brightness: Brightness.light,
      colors: colors,
      spacing: AppSpacingTheme.standard,
      layout: AppLayoutTheme.of(targetPlatform),
      platform: targetPlatform,
    );
  }

  static ThemeData dark({TargetPlatform? platform}) {
    final colors = AppColors.dark;
    final targetPlatform = platform ?? defaultTargetPlatform;
    return _buildTheme(
      brightness: Brightness.dark,
      colors: colors,
      spacing: AppSpacingTheme.standard,
      layout: AppLayoutTheme.of(targetPlatform),
      platform: targetPlatform,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppColors colors,
    required AppSpacingTheme spacing,
    required AppLayoutTheme layout,
    required TargetPlatform platform,
  }) {
    final textTheme = AppTextStyles.textTheme(colors);
    final isIos =
        platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      platform: platform,
      scaffoldBackgroundColor: colors.bgPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.accentPrimary,
        brightness: brightness,
        surface: colors.bgSecondary,
        onSurface: colors.textPrimary,
        primary: colors.accentPrimary,
        onPrimary: colors.textOnAccent,
        secondary: colors.accentSecondary,
        onSecondary: Colors.white,
        tertiary: colors.accentTertiary,
        onTertiary: Colors.white,
        error: colors.semanticError,
        onError: Colors.white,
        outline: colors.borderDefault,
      ),
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[colors, spacing, layout],
      dividerColor: colors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: isIos
            ? colors.bgOverlay.withValues(alpha: 0.7) // Liquid Glass effect
            : colors.bgPrimary, // Android Edge-to-Edge feel
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: isIos ? 0 : 4,
        toolbarHeight: layout.appBarHeight,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colors.textPrimary,
          fontSize: isIos
              ? 17
              : 20, // iOS typically uses smaller, bolder titles
          fontWeight: isIos ? FontWeight.w600 : FontWeight.w700,
          letterSpacing: isIos ? -0.4 : -0.5,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isIos
            ? colors.bgOverlay.withValues(alpha: 0.8)
            : colors.bgSecondary,
        selectedItemColor: colors.accentPrimary,
        unselectedItemColor: colors.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: isIos ? 0 : 8,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceRaised,
        selectedColor: colors.accentPrimarySubtle,
        side: BorderSide(color: colors.borderDefault),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
        ),
        labelStyle: textTheme.labelLarge?.copyWith(color: colors.textSecondary),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.surfaceInverse,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textInverse,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
