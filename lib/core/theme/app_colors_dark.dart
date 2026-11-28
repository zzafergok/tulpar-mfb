import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Dark tema için standart semantic renk değerleri.
final appColorsDark = AppColors(
  // --- Backgrounds ---
  bgPrimary: const Color(0xFF0D0D12),
  bgSecondary: const Color(0xFF15151E),
  bgTertiary: const Color(0xFF1E1E2C),
  bgOverlay: const Color(0xFF1A1A28),
  bgScrim: Colors.black.withValues(alpha: 0.60),

  // --- Surfaces ---
  surfaceDefault: const Color(0xFF1C1C27),
  surfaceRaised: const Color(0xFF242434),
  surfaceSunken: const Color(0xFF0A0A0F),
  surfaceInverse: const Color(0xFFF0EFF8),

  // --- Text ---
  textPrimary: const Color(0xFFEEEDF6),
  textSecondary: const Color(0xFF9B9AB0),
  textTertiary: const Color(0xFF6B6A80),
  textInverse: const Color(0xFF1A1A2E),
  textOnAccent: Colors.white,

  // --- Accent ---
  accentPrimary: const Color(0xFFC6BFFF),
  accentPrimarySubtle: const Color(0xFFC6BFFF).withValues(alpha: 0.15),
  accentPrimaryDim: const Color(0xFF412FB0),
  accentSecondary: const Color(0xFF41E4C0),
  accentSecondarySubtle: const Color(0xFF41E4C0).withValues(alpha: 0.12),
  accentTertiary: const Color(0xFFFFB961),
  accentTertiarySubtle: const Color(0xFFFFB961).withValues(alpha: 0.12),

  // --- Semantic ---
  semanticSuccess: const Color(0xFF41E4C0),
  semanticError: const Color(0xFFFF5E7D),
  semanticWarning: const Color(0xFFFFAA3B),
  semanticInfo: const Color(0xFF5EA5F0),
  semanticSuccessBg: const Color(0xFF22D3A5).withValues(alpha: 0.12),
  semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.12),
  semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.12),

  // --- Borders & Dividers ---
  borderDefault: Colors.white.withValues(alpha: 0.07),
  borderStrong: Colors.white.withValues(alpha: 0.14),
  borderAccent: const Color(0xFF7C6FEE),
  divider: Colors.white.withValues(alpha: 0.08),

  // --- Badges & Shadows ---
  badgeNeutral: const Color(0xFF9B9AB0),
  badgeNeutralBackground: const Color(0xFF242434),
  shadow: Colors.black.withValues(alpha: 0.30),

  // --- Action and Selection UI ---
  actionSwipeArchiveBackground: const Color(0xFFE8900A),
  actionSwipeDeleteBackground: const Color(0xFFC0324F),
  actionSwipeActionBorder: Colors.white.withValues(alpha: 0.08),
  selectionSheetBackground: const Color(0xFF1C1B26),
  selectionChipSelectedText: const Color(0xFFA89EF0),
  selectionChipUnselectedText: const Color(0xFF8F8EA8),
  selectionChipSelectedBackground: const Color(0x337C6FEE),
  selectionChipUnselectedBackground: const Color(0xFF252434),
  selectionChipSelectedBorder: const Color(0xFF7C6FEE),
  selectionChipUnselectedBorder: Colors.white.withValues(alpha: 0.08),
);
