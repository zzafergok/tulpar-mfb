import 'package:flutter/material.dart';

import 'app_colors_copy.dart';
import 'app_colors_dark.dart';
import 'app_colors_lerp.dart';
import 'app_colors_light.dart';

/// Uygulamanın tüm semantic renk token'larını tek merkezde toplar.
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bgPrimary,
    required this.bgSecondary,
    required this.bgTertiary,
    required this.bgOverlay,
    required this.bgScrim,
    required this.surfaceDefault,
    required this.surfaceRaised,
    required this.surfaceSunken,
    required this.surfaceInverse,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.textOnAccent,
    required this.accentPrimary,
    required this.accentPrimarySubtle,
    required this.accentPrimaryDim,
    required this.accentSecondary,
    required this.accentSecondarySubtle,
    required this.accentTertiary,
    required this.accentTertiarySubtle,
    required this.semanticSuccess,
    required this.semanticError,
    required this.semanticWarning,
    required this.semanticInfo,
    required this.semanticSuccessBg,
    required this.semanticErrorBg,
    required this.semanticWarningBg,
    required this.borderDefault,
    required this.borderStrong,
    required this.borderAccent,
    required this.divider,
    required this.badgeNeutral,
    required this.badgeNeutralBackground,
    required this.shadow,
    required this.actionSwipeArchiveBackground,
    required this.actionSwipeDeleteBackground,
    required this.actionSwipeActionBorder,
    required this.selectionSheetBackground,
    required this.selectionChipSelectedText,
    required this.selectionChipUnselectedText,
    required this.selectionChipSelectedBackground,
    required this.selectionChipUnselectedBackground,
    required this.selectionChipSelectedBorder,
    required this.selectionChipUnselectedBorder,
  });

  // Backgrounds
  final Color bgPrimary;
  final Color bgSecondary;
  final Color bgTertiary;
  final Color bgOverlay;
  final Color bgScrim;

  // Surfaces
  final Color surfaceDefault;
  final Color surfaceRaised;
  final Color surfaceSunken;
  final Color surfaceInverse;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textInverse;
  final Color textOnAccent;

  // Accent
  final Color accentPrimary;
  final Color accentPrimarySubtle;
  final Color accentPrimaryDim;
  final Color accentSecondary;
  final Color accentSecondarySubtle;
  final Color accentTertiary;
  final Color accentTertiarySubtle;

  // Semantic
  final Color semanticSuccess;
  final Color semanticError;
  final Color semanticWarning;
  final Color semanticInfo;
  final Color semanticSuccessBg;
  final Color semanticErrorBg;
  final Color semanticWarningBg;

  // Borders & Dividers
  final Color borderDefault;
  final Color borderStrong;
  final Color borderAccent;
  final Color divider;

  // Badges & Shadows
  final Color badgeNeutral;
  final Color badgeNeutralBackground;
  final Color shadow;

  // Action and Selection UI
  final Color actionSwipeArchiveBackground;
  final Color actionSwipeDeleteBackground;
  final Color actionSwipeActionBorder;
  final Color selectionSheetBackground;
  final Color selectionChipSelectedText;
  final Color selectionChipUnselectedText;
  final Color selectionChipSelectedBackground;
  final Color selectionChipUnselectedBackground;
  final Color selectionChipSelectedBorder;
  final Color selectionChipUnselectedBorder;

  static AppColors get light => appColorsLight;
  static AppColors get dark => appColorsDark;

  @override
  AppColors copyWith({
    Color? bgPrimary,
    Color? bgSecondary,
    Color? bgTertiary,
    Color? bgOverlay,
    Color? bgScrim,
    Color? surfaceDefault,
    Color? surfaceRaised,
    Color? surfaceSunken,
    Color? surfaceInverse,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textInverse,
    Color? textOnAccent,
    Color? accentPrimary,
    Color? accentPrimarySubtle,
    Color? accentPrimaryDim,
    Color? accentSecondary,
    Color? accentSecondarySubtle,
    Color? accentTertiary,
    Color? accentTertiarySubtle,
    Color? semanticSuccess,
    Color? semanticError,
    Color? semanticWarning,
    Color? semanticInfo,
    Color? semanticSuccessBg,
    Color? semanticErrorBg,
    Color? semanticWarningBg,
    Color? borderDefault,
    Color? borderStrong,
    Color? borderAccent,
    Color? divider,
    Color? badgeNeutral,
    Color? badgeNeutralBackground,
    Color? shadow,
    Color? actionSwipeArchiveBackground,
    Color? actionSwipeDeleteBackground,
    Color? actionSwipeActionBorder,
    Color? selectionSheetBackground,
    Color? selectionChipSelectedText,
    Color? selectionChipUnselectedText,
    Color? selectionChipSelectedBackground,
    Color? selectionChipUnselectedBackground,
    Color? selectionChipSelectedBorder,
    Color? selectionChipUnselectedBorder,
  }) {
    return copyWithAppColors(
      this,
      bgPrimary: bgPrimary,
      bgSecondary: bgSecondary,
      bgTertiary: bgTertiary,
      bgOverlay: bgOverlay,
      bgScrim: bgScrim,
      surfaceDefault: surfaceDefault,
      surfaceRaised: surfaceRaised,
      surfaceSunken: surfaceSunken,
      surfaceInverse: surfaceInverse,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      textTertiary: textTertiary,
      textInverse: textInverse,
      textOnAccent: textOnAccent,
      accentPrimary: accentPrimary,
      accentPrimarySubtle: accentPrimarySubtle,
      accentPrimaryDim: accentPrimaryDim,
      accentSecondary: accentSecondary,
      accentSecondarySubtle: accentSecondarySubtle,
      accentTertiary: accentTertiary,
      accentTertiarySubtle: accentTertiarySubtle,
      semanticSuccess: semanticSuccess,
      semanticError: semanticError,
      semanticWarning: semanticWarning,
      semanticInfo: semanticInfo,
      semanticSuccessBg: semanticSuccessBg,
      semanticErrorBg: semanticErrorBg,
      semanticWarningBg: semanticWarningBg,
      borderDefault: borderDefault,
      borderStrong: borderStrong,
      borderAccent: borderAccent,
      divider: divider,
      badgeNeutral: badgeNeutral,
      badgeNeutralBackground: badgeNeutralBackground,
      shadow: shadow,
      actionSwipeArchiveBackground: actionSwipeArchiveBackground,
      actionSwipeDeleteBackground: actionSwipeDeleteBackground,
      actionSwipeActionBorder: actionSwipeActionBorder,
      selectionSheetBackground: selectionSheetBackground,
      selectionChipSelectedText: selectionChipSelectedText,
      selectionChipUnselectedText: selectionChipUnselectedText,
      selectionChipSelectedBackground: selectionChipSelectedBackground,
      selectionChipUnselectedBackground: selectionChipUnselectedBackground,
      selectionChipSelectedBorder: selectionChipSelectedBorder,
      selectionChipUnselectedBorder: selectionChipUnselectedBorder,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    return lerpAppColors(this, other, t);
  }
}

extension AppThemeColorX on ThemeData {
  AppColors get colors =>
      extension<AppColors>() ??
      (brightness == Brightness.dark ? AppColors.dark : AppColors.light);

  AppColors get tokens => colors;
}
