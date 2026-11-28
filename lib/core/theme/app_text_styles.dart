import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Uygulamanın tamamında kullanılacak tipografik ölçeği tanımlar.
///
/// Büyük başlıklar, içerik metinleri, etiketler ve monospaced sayısal stiller
/// aynı kaynaktan beslensin diye theme katmanına bağlanır.
abstract final class AppTextStyles {
  static TextTheme textTheme(AppColors colors) {
    final base = GoogleFonts.interTextTheme();
    final display = GoogleFonts.plusJakartaSansTextTheme();

    return base.copyWith(
      displayLarge: display.displayLarge?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        height: 1.1,
        letterSpacing: -1,
        color: colors.textPrimary,
      ),
      headlineLarge: display.headlineLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: colors.textPrimary,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.3,
        color: colors.textPrimary,
      ),
      headlineSmall: display.headlineSmall?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: colors.textPrimary,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: colors.textSecondary,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.4,
        letterSpacing: 0.2,
        color: colors.textSecondary,
      ),
      labelMedium: base.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.35,
        color: colors.textSecondary,
      ),
      labelSmall: base.labelSmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        letterSpacing: 0.3,
        color: colors.textTertiary,
      ),
    );
  }
}

enum AppTextStyle { display, headline, title, body, label, caption, overline }

extension AppTextThemeX on TextTheme {
  TextStyle get overline => GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 1.5,
  ).copyWith(textBaseline: TextBaseline.alphabetic);

  TextStyle get numeric => GoogleFonts.robotoMono();

  TextStyle resolveAppTextStyle(AppTextStyle style) {
    return switch (style) {
      AppTextStyle.display => displayLarge ?? headlineLarge ?? bodyLarge!,
      AppTextStyle.headline => headlineSmall ?? titleLarge ?? bodyLarge!,
      AppTextStyle.title => titleMedium ?? bodyLarge!,
      AppTextStyle.body => bodyMedium ?? bodyLarge!,
      AppTextStyle.label => labelLarge ?? bodySmall ?? bodyLarge!,
      AppTextStyle.caption => bodySmall ?? labelMedium ?? bodyLarge!,
      AppTextStyle.overline => overline,
    };
  }
}
