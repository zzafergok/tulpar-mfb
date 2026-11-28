import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'app_skeleton_avatar.dart';
import 'app_skeleton_box.dart';
import 'app_skeleton_text.dart';

/// Kart yüzeyi için hazır kompozit skeleton bileşenidir.
///
/// Grid kartları, dashboard ögeleri ve içerik preview bloklarında kullanılır.
/// Tek tek placeholder yerleştirmeden kart ölçeğinde loading hissi verir.
class AppSkeletonCard extends StatelessWidget {
  const AppSkeletonCard({super.key, this.height = 192});

  final double height;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;
    final mediaHeight = (height - 136).clamp(40.0, 120.0);

    return Container(
      height: height,
      padding: EdgeInsets.all(spacing.s4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(spacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              AppSkeletonAvatar(size: 40),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSkeletonText(
                      widthFraction: 0.55,
                      style: AppTextStyle.title,
                    ),
                    SizedBox(height: 8),
                    AppSkeletonText(
                      widthFraction: 0.35,
                      style: AppTextStyle.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: spacing.s4),
          AppSkeletonBox(
            width: double.infinity,
            height: mediaHeight,
            borderRadius: spacing.radiusLg,
          ),
          SizedBox(height: spacing.s4),
          const AppSkeletonText(widthFraction: 0.8, style: AppTextStyle.body),
        ],
      ),
    );
  }
}
