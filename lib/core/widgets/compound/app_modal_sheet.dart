import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';
import 'app_bottom_sheet.dart';

/// Başlık, içerik ve opsiyonel CTA ile genel amaçlı modal yüzeyi sunar.
///
/// Form tabanlı modal akışlarda seçim sheet'inin üzerine ek bir kolay API sağlar.
class AppModalSheet extends StatelessWidget {
  const AppModalSheet({
    required this.title,
    required this.child,
    super.key,
    this.primaryActionLabel,
    this.onPrimaryAction,
  });

  final String title;
  final Widget child;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    String? primaryActionLabel,
    VoidCallback? onPrimaryAction,
  }) {
    return AppBottomSheet.showCustom<T>(
      context,
      title: title,
      builder: (_) => AppModalSheet(
        title: title,
        primaryActionLabel: primaryActionLabel,
        onPrimaryAction: onPrimaryAction,
        child: child,
      ),
      maxHeightFactor: 0.72,
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        child,
        if (primaryActionLabel != null) ...[
          SizedBox(height: spacing.s6),
          AppButton.primary(
            onPressed: onPrimaryAction,
            isFullWidth: true,
            child: Text(primaryActionLabel!),
          ),
        ],
      ],
    );
  }
}
