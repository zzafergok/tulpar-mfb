import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Tekli sayısal seçimler için kullanılan slider bileşenidir.
///
/// Ses seviyesi, parlaklık veya tekil limit filtrelerinde kullanılır.
class AppSlider extends StatelessWidget {
  const AppSlider({
    required this.value,
    required this.onChanged,
    super.key,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.labelBuilder,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final int? divisions;
  final String Function(double)? labelBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final sliderTheme = SliderTheme.of(context).copyWith(
      activeTrackColor: colors.accentPrimary,
      inactiveTrackColor: colors.borderDefault,
      trackHeight: 4,
      overlayColor: colors.accentPrimarySubtle,
      showValueIndicator: ShowValueIndicator.always,
      valueIndicatorColor: colors.surfaceRaised,
      valueIndicatorTextStyle: theme.textTheme.labelSmall?.copyWith(
        color: colors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      thumbShape: _AppSliderThumbShape(
        ringColor: colors.accentPrimary,
        fillColor: colors.textOnAccent,
        shadowColor: colors.shadow,
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacing.s1),
      child: SliderTheme(
        data: sliderTheme,
        child: Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          label: labelBuilder?.call(value),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _AppSliderThumbShape extends SliderComponentShape {
  const _AppSliderThumbShape({
    required this.ringColor,
    required this.fillColor,
    required this.shadowColor,
  });

  final Color ringColor;
  final Color fillColor;
  final Color shadowColor;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(20, 20);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    _paintThumb(context, center);
  }

  void _paintThumb(PaintingContext context, Offset center) {
    final shadowPaint = Paint()
      ..color = shadowColor.withValues(alpha: 0.16)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    final ringPaint = Paint()..color = ringColor;
    final fillPaint = Paint()..color = fillColor;

    context.canvas
      ..drawCircle(center, 10, shadowPaint)
      ..drawCircle(center, 10, ringPaint)
      ..drawCircle(center, 8, fillPaint);
  }
}
