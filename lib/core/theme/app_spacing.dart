import 'package:flutter/material.dart';

/// Uygulamanın 4dp tabanlı spacing ve radius ölçeğini tek yerde toplar.
///
/// Statik sabitler eski ekranlarla uyumluluğu korur; theme extension tarafı ise
/// yeni core widget'ların semantic spacing erişimini sağlar.
class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radius2xl = 28;
  static const double radiusFull = 9999;
}

class AppSpacingTheme extends ThemeExtension<AppSpacingTheme> {
  const AppSpacingTheme({
    required this.s1,
    required this.s2,
    required this.s3,
    required this.s4,
    required this.s5,
    required this.s6,
    required this.s8,
    required this.s10,
    required this.s12,
    required this.radiusXs,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radius2xl,
    required this.radiusFull,
  });

  final double s1;
  final double s2;
  final double s3;
  final double s4;
  final double s5;
  final double s6;
  final double s8;
  final double s10;
  final double s12;
  final double radiusXs;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double radius2xl;
  final double radiusFull;

  static const AppSpacingTheme standard = AppSpacingTheme(
    s1: AppSpacing.xxs,
    s2: AppSpacing.xs,
    s3: AppSpacing.sm,
    s4: AppSpacing.md,
    s5: 20,
    s6: AppSpacing.lg,
    s8: AppSpacing.xl,
    s10: 40,
    s12: AppSpacing.xxl,
    radiusXs: AppSpacing.radiusXs,
    radiusSm: AppSpacing.radiusSm,
    radiusMd: AppSpacing.radiusMd,
    radiusLg: AppSpacing.radiusLg,
    radiusXl: AppSpacing.radiusXl,
    radius2xl: AppSpacing.radius2xl,
    radiusFull: AppSpacing.radiusFull,
  );

  @override
  AppSpacingTheme copyWith({
    double? s1,
    double? s2,
    double? s3,
    double? s4,
    double? s5,
    double? s6,
    double? s8,
    double? s10,
    double? s12,
    double? radiusXs,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radius2xl,
    double? radiusFull,
  }) {
    return AppSpacingTheme(
      s1: s1 ?? this.s1,
      s2: s2 ?? this.s2,
      s3: s3 ?? this.s3,
      s4: s4 ?? this.s4,
      s5: s5 ?? this.s5,
      s6: s6 ?? this.s6,
      s8: s8 ?? this.s8,
      s10: s10 ?? this.s10,
      s12: s12 ?? this.s12,
      radiusXs: radiusXs ?? this.radiusXs,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      radius2xl: radius2xl ?? this.radius2xl,
      radiusFull: radiusFull ?? this.radiusFull,
    );
  }

  @override
  AppSpacingTheme lerp(ThemeExtension<AppSpacingTheme>? other, double t) {
    if (other is! AppSpacingTheme) return this;

    return AppSpacingTheme(
      s1: _lerpDouble(s1, other.s1, t),
      s2: _lerpDouble(s2, other.s2, t),
      s3: _lerpDouble(s3, other.s3, t),
      s4: _lerpDouble(s4, other.s4, t),
      s5: _lerpDouble(s5, other.s5, t),
      s6: _lerpDouble(s6, other.s6, t),
      s8: _lerpDouble(s8, other.s8, t),
      s10: _lerpDouble(s10, other.s10, t),
      s12: _lerpDouble(s12, other.s12, t),
      radiusXs: _lerpDouble(radiusXs, other.radiusXs, t),
      radiusSm: _lerpDouble(radiusSm, other.radiusSm, t),
      radiusMd: _lerpDouble(radiusMd, other.radiusMd, t),
      radiusLg: _lerpDouble(radiusLg, other.radiusLg, t),
      radiusXl: _lerpDouble(radiusXl, other.radiusXl, t),
      radius2xl: _lerpDouble(radius2xl, other.radius2xl, t),
      radiusFull: _lerpDouble(radiusFull, other.radiusFull, t),
    );
  }

  static double _lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }
}

extension AppThemeSpacingX on ThemeData {
  AppSpacingTheme get spacing =>
      extension<AppSpacingTheme>() ?? AppSpacingTheme.standard;
}
