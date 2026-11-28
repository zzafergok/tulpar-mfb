import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'app_skeleton_avatar.dart';
import 'app_skeleton_box.dart';
import 'app_skeleton_text.dart';

/// Liste satırları için hazır kompozit skeleton bileşenidir.
///
/// Search result, notification ve ayar listelerinde kullanılan satır
/// yoğunluğunu taklit eder.
class AppSkeletonListItem extends StatelessWidget {
  const AppSkeletonListItem({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.s6,
        vertical: spacing.s3,
      ),
      child: Row(
        children: [
          const AppSkeletonAvatar(size: 40),
          SizedBox(width: spacing.s4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeletonText(widthFraction: 0.55, style: AppTextStyle.title),
                SizedBox(height: 8),
                AppSkeletonText(
                  widthFraction: 0.38,
                  style: AppTextStyle.caption,
                ),
              ],
            ),
          ),
          SizedBox(width: spacing.s4),
          AppSkeletonBox(width: 32, height: 16, borderRadius: spacing.radiusSm),
        ],
      ),
    );
  }
}
