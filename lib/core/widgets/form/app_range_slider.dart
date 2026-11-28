import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Aralıklı sayısal seçimler için kullanılan slider bileşenidir.
///
/// Fiyat aralığı, tarih aralığı gibi çift thumb gerektiren girişlerde kullanılır.
class AppRangeSlider extends StatelessWidget {
  const AppRangeSlider({
    required this.values,
    required this.onChanged,
    super.key,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.labelBuilder,
  });

  final RangeValues values;
  final ValueChanged<RangeValues>? onChanged;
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
      rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
      trackHeight: 4,
      overlayColor: colors.accentPrimarySubtle,
      showValueIndicator: ShowValueIndicator.always,
      valueIndicatorColor: colors.surfaceRaised,
      valueIndicatorTextStyle: theme.textTheme.labelSmall?.copyWith(
        color: colors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      rangeThumbShape: _AppRangeSliderThumbShape(
        ringColor: colors.accentPrimary,
        fillColor: colors.textOnAccent,
        shadowColor: colors.shadow,
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacing.s1),
      child: SliderTheme(
        data: sliderTheme,
        child: RangeSlider(
          values: values,
          min: min,
          max: max,
          divisions: divisions,
          labels: labelBuilder == null
              ? null
              : RangeLabels(
                  labelBuilder!(values.start),
                  labelBuilder!(values.end),
                ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _AppRangeSliderThumbShape extends RangeSliderThumbShape {
  const _AppRangeSliderThumbShape({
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
    required SliderThemeData sliderTheme,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool isOnTop = false,
    Thumb thumb = Thumb.start,
    bool isPressed = false,
    TextDirection textDirection = TextDirection.ltr,
  }) {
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
