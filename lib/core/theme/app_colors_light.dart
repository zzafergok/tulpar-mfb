import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Light tema için standart semantic renk değerleri.
final appColorsLight = AppColors(
  // --- Backgrounds ---
  bgPrimary: const Color(0xFFF6F5F2),
  bgSecondary: Colors.white,
  bgTertiary: const Color(0xFFECEAE6),
  bgOverlay: Colors.white,
  bgScrim: Colors.black.withValues(alpha: 0.30),

  // --- Surfaces ---
  surfaceDefault: Colors.white,
  surfaceRaised: const Color(0xFFF0F0F0),
  surfaceSunken: const Color(0xFFECEAE6),
  surfaceInverse: const Color(0xFF1A1A2E),

  // --- Text ---
  textPrimary: const Color(0xFF1A1A2E),
  textSecondary: const Color(0xFF6B6A80),
  textTertiary: const Color(0xFFA8A7BE),
  textInverse: const Color(0xFFEEEDF6),
  textOnAccent: Colors.white,

  // --- Accent ---
  accentPrimary: const Color(0xFF5B52D4),
  accentPrimarySubtle: const Color(0xFF5B52D4).withValues(alpha: 0.10),
  accentPrimaryDim: const Color(0xFF4A3FA8),
  accentSecondary: const Color(0xFF00A88D),
  accentSecondarySubtle: const Color(0xFF00A88D).withValues(alpha: 0.08),
  accentTertiary: const Color(0xFFC88118),
  accentTertiarySubtle: const Color(0xFFC88118).withValues(alpha: 0.08),

  // --- Semantic ---
  semanticSuccess: const Color(0xFF00A88D),
  semanticError: const Color(0xFFFF5E7D),
  semanticWarning: const Color(0xFFFFAA3B),
  semanticInfo: const Color(0xFF5EA5F0),
  semanticSuccessBg: const Color(0xFF00A88D).withValues(alpha: 0.10),
  semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.10),
  semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.10),

  // --- Borders & Dividers ---
  borderDefault: Colors.black.withValues(alpha: 0.07),
  borderStrong: Colors.black.withValues(alpha: 0.14),
  borderAccent: const Color(0xFF5B52D4),
  divider: Colors.black.withValues(alpha: 0.08),

  // --- Badges & Shadows ---
  badgeNeutral: const Color(0xFF6B6A80),
  badgeNeutralBackground: const Color(0xFFEDEAE7),
  shadow: Colors.black.withValues(alpha: 0.12),

  // --- Action and Selection UI ---
  actionSwipeArchiveBackground: const Color(0xFFD6840B),
  actionSwipeDeleteBackground: const Color(0xFFB94A61),
  actionSwipeActionBorder: Colors.black.withValues(alpha: 0.08),
  selectionSheetBackground: const Color(0xFFF3F1EC),
  selectionChipSelectedText: const Color(0xFF5B52D4),
  selectionChipUnselectedText: const Color(0xFF6B6A80),
  selectionChipSelectedBackground: const Color(0x1F5B52D4),
  selectionChipUnselectedBackground: const Color(0xFFEBEBEB),
  selectionChipSelectedBorder: const Color(0xFF5B52D4),
  selectionChipUnselectedBorder: Colors.black.withValues(alpha: 0.08),
);
