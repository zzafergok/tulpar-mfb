import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Liste ve kart ayrımlarını semantic renklerle çizer.
///
/// Ayarlar, grouped list ve card içi satır ayrımlarında kullanılması hedeflenir.
class AppDivider extends StatelessWidget {
  const AppDivider({
    super.key,
    this.indent = 0,
    this.endIndent = 0,
    this.height = 1,
  });

  final double indent;
  final double endIndent;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    return Divider(
      height: height,
      thickness: 1,
      indent: indent,
      endIndent: endIndent,
      color: colors.divider,
    );
  }
}
