import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A function signature for building image widgets.
///
/// This abstraction allows us to swap real images with placeholders during tests
/// without relying on global mutable state or platform-specific checks.
typedef ImageWidgetBuilder =
    Widget Function(
      String imageUrl, {
      BoxFit? fit,
      double? width,
      double? height,
    });

/// Default implementation that uses [Image.network].
Widget defaultImageWidgetBuilder(
  String imageUrl, {
  BoxFit? fit,
  double? width,
  double? height,
}) {
  return Image.network(
    imageUrl,
    fit: fit,
    width: width,
    height: height,
    errorBuilder: (context, error, stackTrace) =>
        const Icon(LucideIcons.circleAlert),
  );
}

/// Test implementation that returns a placeholder icon.
Widget testImageWidgetBuilder(
  String imageUrl, {
  BoxFit? fit,
  double? width,
  double? height,
}) {
  return SizedBox(
    width: width,
    height: height,
    child: const Icon(LucideIcons.image),
  );
}
