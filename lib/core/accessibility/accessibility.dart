import 'package:flutter/material.dart';

abstract final class AppAccessibility {
  static const minTouchTarget = Size(48, 48);

  static bool hasMinimumTapTarget(Size size) {
    return size.width >= minTouchTarget.width &&
        size.height >= minTouchTarget.height;
  }

  static double contrastRatio(Color foreground, Color background) {
    final foregroundLuminance = foreground.computeLuminance();
    final backgroundLuminance = background.computeLuminance();
    final lighter = foregroundLuminance > backgroundLuminance
        ? foregroundLuminance
        : backgroundLuminance;
    final darker = foregroundLuminance > backgroundLuminance
        ? backgroundLuminance
        : foregroundLuminance;
    return (lighter + 0.05) / (darker + 0.05);
  }

  static bool passesNormalTextContrast(Color foreground, Color background) {
    return contrastRatio(foreground, background) >= 4.5;
  }

  static bool passesLargeTextContrast(Color foreground, Color background) {
    return contrastRatio(foreground, background) >= 3;
  }
}
