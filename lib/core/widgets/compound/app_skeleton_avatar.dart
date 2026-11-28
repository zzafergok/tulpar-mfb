import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import 'app_skeleton_box.dart';

/// Dairesel avatar placeholder bileşenidir.
///
/// Profil satırları, mesaj listeleri ve kart başlıklarında kullanılır.
/// Boyut bilgisi AppAvatar ile aynı mantıkta dışarıdan verilir.
class AppSkeletonAvatar extends StatelessWidget {
  const AppSkeletonAvatar({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return AppSkeletonBox(
      width: size,
      height: size,
      borderRadius: AppSpacing.radiusFull,
    );
  }
}
