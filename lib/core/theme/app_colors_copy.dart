import 'package:flutter/material.dart';

import 'app_colors.dart';

AppColors copyWithAppColors(
  AppColors original, {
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
  return AppColors(
    bgPrimary: bgPrimary ?? original.bgPrimary,
    bgSecondary: bgSecondary ?? original.bgSecondary,
    bgTertiary: bgTertiary ?? original.bgTertiary,
    bgOverlay: bgOverlay ?? original.bgOverlay,
    bgScrim: bgScrim ?? original.bgScrim,
    surfaceDefault: surfaceDefault ?? original.surfaceDefault,
    surfaceRaised: surfaceRaised ?? original.surfaceRaised,
    surfaceSunken: surfaceSunken ?? original.surfaceSunken,
    surfaceInverse: surfaceInverse ?? original.surfaceInverse,
    textPrimary: textPrimary ?? original.textPrimary,
    textSecondary: textSecondary ?? original.textSecondary,
    textTertiary: textTertiary ?? original.textTertiary,
    textInverse: textInverse ?? original.textInverse,
    textOnAccent: textOnAccent ?? original.textOnAccent,
    accentPrimary: accentPrimary ?? original.accentPrimary,
    accentPrimarySubtle: accentPrimarySubtle ?? original.accentPrimarySubtle,
    accentPrimaryDim: accentPrimaryDim ?? original.accentPrimaryDim,
    accentSecondary: accentSecondary ?? original.accentSecondary,
    accentSecondarySubtle:
        accentSecondarySubtle ?? original.accentSecondarySubtle,
    accentTertiary: accentTertiary ?? original.accentTertiary,
    accentTertiarySubtle: accentTertiarySubtle ?? original.accentTertiarySubtle,
    semanticSuccess: semanticSuccess ?? original.semanticSuccess,
    semanticError: semanticError ?? original.semanticError,
    semanticWarning: semanticWarning ?? original.semanticWarning,
    semanticInfo: semanticInfo ?? original.semanticInfo,
    semanticSuccessBg: semanticSuccessBg ?? original.semanticSuccessBg,
    semanticErrorBg: semanticErrorBg ?? original.semanticErrorBg,
    semanticWarningBg: semanticWarningBg ?? original.semanticWarningBg,
    borderDefault: borderDefault ?? original.borderDefault,
    borderStrong: borderStrong ?? original.borderStrong,
    borderAccent: borderAccent ?? original.borderAccent,
    divider: divider ?? original.divider,
    badgeNeutral: badgeNeutral ?? original.badgeNeutral,
    badgeNeutralBackground:
        badgeNeutralBackground ?? original.badgeNeutralBackground,
    shadow: shadow ?? original.shadow,
    actionSwipeArchiveBackground:
        actionSwipeArchiveBackground ?? original.actionSwipeArchiveBackground,
    actionSwipeDeleteBackground:
        actionSwipeDeleteBackground ?? original.actionSwipeDeleteBackground,
    actionSwipeActionBorder:
        actionSwipeActionBorder ?? original.actionSwipeActionBorder,
    selectionSheetBackground:
        selectionSheetBackground ?? original.selectionSheetBackground,
    selectionChipSelectedText:
        selectionChipSelectedText ?? original.selectionChipSelectedText,
    selectionChipUnselectedText:
        selectionChipUnselectedText ?? original.selectionChipUnselectedText,
    selectionChipSelectedBackground:
        selectionChipSelectedBackground ??
        original.selectionChipSelectedBackground,
    selectionChipUnselectedBackground:
        selectionChipUnselectedBackground ??
        original.selectionChipUnselectedBackground,
    selectionChipSelectedBorder:
        selectionChipSelectedBorder ?? original.selectionChipSelectedBorder,
    selectionChipUnselectedBorder:
        selectionChipUnselectedBorder ?? original.selectionChipUnselectedBorder,
  );
}
