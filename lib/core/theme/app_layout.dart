import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 2026 Modern mobil tasarım standartlarına (iOS/Android) uygun,
/// platforma duyarlı layout token'larını içerir.
class AppLayoutTheme extends ThemeExtension<AppLayoutTheme> {
  const AppLayoutTheme({
    required this.columns,
    required this.margin,
    required this.gutter,
    required this.appBarHeight,
    required this.bottomNavBarHeight,
    required this.homeIndicatorHeight,
    required this.statusBarHeightBaseline,
  });

  /// Platforma göre otomatik seçim yapan fabrika.
  factory AppLayoutTheme.of(TargetPlatform platform) {
    switch (platform) {
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return ios;
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return android;
    }
  }

  /// Izgara (Grid) kolon sayısı (Mobil için standart 4'tür).
  final int columns;

  /// Ekran kenar boşluğu (Fluid).
  final double margin;

  /// Kolonlar arası boşluk.
  final double gutter;

  /// Platforma özel AppBar referans yüksekliği.
  final double appBarHeight;

  /// Platforma özel alt navigasyon barı yüksekliği.
  final double bottomNavBarHeight;

  /// Sadece iOS için Home Indicator alanı yüksekliği (Android'de 0).
  final double homeIndicatorHeight;

  /// Sistem durum çubuğu için temel referans yükseklik.
  final double statusBarHeightBaseline;

  /// iOS için 2026 Liquid Glass standartlarına uygun layout.
  static const AppLayoutTheme ios = AppLayoutTheme(
    columns: 4,
    margin: 16,
    gutter: 16,
    appBarHeight: 96, // Large header standard for iOS 2026
    bottomNavBarHeight: 56,
    homeIndicatorHeight: 34,
    statusBarHeightBaseline: 54,
  );

  /// Android 15+ Material 3 Edge-to-Edge standartlarına uygun layout.
  static const AppLayoutTheme android = AppLayoutTheme(
    columns: 4,
    margin: 16,
    gutter: 16,
    appBarHeight: 56, // Material 3 standard
    bottomNavBarHeight: 56,
    homeIndicatorHeight: 0,
    statusBarHeightBaseline: 24,
  );

  @override
  AppLayoutTheme copyWith({
    int? columns,
    double? margin,
    double? gutter,
    double? appBarHeight,
    double? bottomNavBarHeight,
    double? homeIndicatorHeight,
    double? statusBarHeightBaseline,
  }) {
    return AppLayoutTheme(
      columns: columns ?? this.columns,
      margin: margin ?? this.margin,
      gutter: gutter ?? this.gutter,
      appBarHeight: appBarHeight ?? this.appBarHeight,
      bottomNavBarHeight: bottomNavBarHeight ?? this.bottomNavBarHeight,
      homeIndicatorHeight: homeIndicatorHeight ?? this.homeIndicatorHeight,
      statusBarHeightBaseline:
          statusBarHeightBaseline ?? this.statusBarHeightBaseline,
    );
  }

  @override
  AppLayoutTheme lerp(ThemeExtension<AppLayoutTheme>? other, double t) {
    if (other is! AppLayoutTheme) return this;

    return AppLayoutTheme(
      columns: t < 0.5 ? columns : other.columns,
      margin: _lerpDouble(margin, other.margin, t),
      gutter: _lerpDouble(gutter, other.gutter, t),
      appBarHeight: _lerpDouble(appBarHeight, other.appBarHeight, t),
      bottomNavBarHeight: _lerpDouble(
        bottomNavBarHeight,
        other.bottomNavBarHeight,
        t,
      ),
      homeIndicatorHeight: _lerpDouble(
        homeIndicatorHeight,
        other.homeIndicatorHeight,
        t,
      ),
      statusBarHeightBaseline: _lerpDouble(
        statusBarHeightBaseline,
        other.statusBarHeightBaseline,
        t,
      ),
    );
  }

  static double _lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }
}

extension AppThemeLayoutX on ThemeData {
  AppLayoutTheme get layout =>
      extension<AppLayoutTheme>() ?? AppLayoutTheme.of(defaultTargetPlatform);
}
