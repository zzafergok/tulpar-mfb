import 'package:flutter/material.dart';

import '../../theme/app_text_styles.dart';
import 'app_skeleton_box.dart';

/// Tipografi ölçeğine göre yükseklik türeten text placeholder bileşenidir.
///
/// Başlık, açıklama ve meta metin skeleton'larında kullanılır. Genişlik
/// oranı parent genişliğine göre belirlenir.
class AppSkeletonText extends StatelessWidget {
  const AppSkeletonText({
    required this.widthFraction,
    required this.style,
    super.key,
  });

  final double widthFraction;
  final AppTextStyle style;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.resolveAppTextStyle(style);
    final height = (textStyle.fontSize ?? 14) * (textStyle.height ?? 1.3);

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        return Align(
          alignment: Alignment.centerLeft,
          child: AppSkeletonBox(
            width: maxWidth * widthFraction.clamp(0.0, 1.0),
            height: height,
          ),
        );
      },
    );
  }
}
