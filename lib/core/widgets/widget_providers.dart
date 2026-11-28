import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'image_widget_builder.dart';

/// Provider for the image widget builder.
///
/// In tests, this can be overridden to provide a placeholder instead of
/// attempting to load real network images.
final imageWidgetBuilderProvider = Provider<ImageWidgetBuilder>((ref) {
  return defaultImageWidgetBuilder;
});
