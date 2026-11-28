import 'package:flutter/material.dart';

import 'app_colors.dart';

AppColors lerpAppColors(
  AppColors a,
  ThemeExtension<AppColors>? other,
  double t,
) {
  if (other is! AppColors) return a;

  return AppColors(
    bgPrimary: Color.lerp(a.bgPrimary, other.bgPrimary, t)!,
    bgSecondary: Color.lerp(a.bgSecondary, other.bgSecondary, t)!,
    bgTertiary: Color.lerp(a.bgTertiary, other.bgTertiary, t)!,
    bgOverlay: Color.lerp(a.bgOverlay, other.bgOverlay, t)!,
    bgScrim: Color.lerp(a.bgScrim, other.bgScrim, t)!,
    surfaceDefault: Color.lerp(a.surfaceDefault, other.surfaceDefault, t)!,
    surfaceRaised: Color.lerp(a.surfaceRaised, other.surfaceRaised, t)!,
    surfaceSunken: Color.lerp(a.surfaceSunken, other.surfaceSunken, t)!,
    surfaceInverse: Color.lerp(a.surfaceInverse, other.surfaceInverse, t)!,
    textPrimary: Color.lerp(a.textPrimary, other.textPrimary, t)!,
    textSecondary: Color.lerp(a.textSecondary, other.textSecondary, t)!,
    textTertiary: Color.lerp(a.textTertiary, other.textTertiary, t)!,
    textInverse: Color.lerp(a.textInverse, other.textInverse, t)!,
    textOnAccent: Color.lerp(a.textOnAccent, other.textOnAccent, t)!,
    accentPrimary: Color.lerp(a.accentPrimary, other.accentPrimary, t)!,
    accentPrimarySubtle: Color.lerp(
      a.accentPrimarySubtle,
      other.accentPrimarySubtle,
      t,
    )!,
    accentPrimaryDim: Color.lerp(
      a.accentPrimaryDim,
      other.accentPrimaryDim,
      t,
    )!,
    accentSecondary: Color.lerp(a.accentSecondary, other.accentSecondary, t)!,
    accentSecondarySubtle: Color.lerp(
      a.accentSecondarySubtle,
      other.accentSecondarySubtle,
      t,
    )!,
    accentTertiary: Color.lerp(a.accentTertiary, other.accentTertiary, t)!,
    accentTertiarySubtle: Color.lerp(
      a.accentTertiarySubtle,
      other.accentTertiarySubtle,
      t,
    )!,
    semanticSuccess: Color.lerp(a.semanticSuccess, other.semanticSuccess, t)!,
    semanticError: Color.lerp(a.semanticError, other.semanticError, t)!,
    semanticWarning: Color.lerp(a.semanticWarning, other.semanticWarning, t)!,
    semanticInfo: Color.lerp(a.semanticInfo, other.semanticInfo, t)!,
    semanticSuccessBg: Color.lerp(
      a.semanticSuccessBg,
      other.semanticSuccessBg,
      t,
    )!,
    semanticErrorBg: Color.lerp(a.semanticErrorBg, other.semanticErrorBg, t)!,
    semanticWarningBg: Color.lerp(
      a.semanticWarningBg,
      other.semanticWarningBg,
      t,
    )!,
    borderDefault: Color.lerp(a.borderDefault, other.borderDefault, t)!,
    borderStrong: Color.lerp(a.borderStrong, other.borderStrong, t)!,
    borderAccent: Color.lerp(a.borderAccent, other.borderAccent, t)!,
    divider: Color.lerp(a.divider, other.divider, t)!,
    badgeNeutral: Color.lerp(a.badgeNeutral, other.badgeNeutral, t)!,
    badgeNeutralBackground: Color.lerp(
      a.badgeNeutralBackground,
      other.badgeNeutralBackground,
      t,
    )!,
    shadow: Color.lerp(a.shadow, other.shadow, t)!,
    actionSwipeArchiveBackground: Color.lerp(
      a.actionSwipeArchiveBackground,
      other.actionSwipeArchiveBackground,
      t,
    )!,
    actionSwipeDeleteBackground: Color.lerp(
      a.actionSwipeDeleteBackground,
      other.actionSwipeDeleteBackground,
      t,
    )!,
    actionSwipeActionBorder: Color.lerp(
      a.actionSwipeActionBorder,
      other.actionSwipeActionBorder,
      t,
    )!,
    selectionSheetBackground: Color.lerp(
      a.selectionSheetBackground,
      other.selectionSheetBackground,
      t,
    )!,
    selectionChipSelectedText: Color.lerp(
      a.selectionChipSelectedText,
      other.selectionChipSelectedText,
      t,
    )!,
    selectionChipUnselectedText: Color.lerp(
      a.selectionChipUnselectedText,
      other.selectionChipUnselectedText,
      t,
    )!,
    selectionChipSelectedBackground: Color.lerp(
      a.selectionChipSelectedBackground,
      other.selectionChipSelectedBackground,
      t,
    )!,
    selectionChipUnselectedBackground: Color.lerp(
      a.selectionChipUnselectedBackground,
      other.selectionChipUnselectedBackground,
      t,
    )!,
    selectionChipSelectedBorder: Color.lerp(
      a.selectionChipSelectedBorder,
      other.selectionChipSelectedBorder,
      t,
    )!,
    selectionChipUnselectedBorder: Color.lerp(
      a.selectionChipUnselectedBorder,
      other.selectionChipUnselectedBorder,
      t,
    )!,
  );
}
