import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../compound/app_empty_state.dart';
import '../primitive/app_button.dart';

/// Hata metni ve tekrar dene aksiyonunu standart yüzeyde sunar.
///
/// Ağ hataları, boş olmayan ama başarısız veri yüklemeleri ve işlem kırılmaları
/// için kullanılmak üzere tasarlanmıştır.
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    required this.title,
    required this.message,
    super.key,
    this.onRetry,
    this.retryLabel = 'Retry',
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: title,
      message: message,
      icon: LucideIcons.circleAlert,
      action: onRetry == null
          ? null
          : AppButton.primary(onPressed: onRetry, child: Text(retryLabel)),
    );
  }
}
