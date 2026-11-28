import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/index.dart';
import 'explorer_error_boundary.dart';

/// Demo içeriklerini standart kart çerçevesi içinde sunar.
///
/// Variants ve States bloklarında bileşenlerin ham arka plan üzerinde
/// dağılmaması için ortak bir demo yüzeyi sağlar.
class ExplorerDemoContainer extends StatelessWidget {
  const ExplorerDemoContainer({required this.child, super.key, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return ExplorerErrorBoundary(
      child: AppCard(
        padding: padding ?? EdgeInsets.all(spacing.s4),
        child: child,
      ),
    );
  }
}
