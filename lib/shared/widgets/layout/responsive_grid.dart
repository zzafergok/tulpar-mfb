import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

/// 2026 Standartlarında 4-kolonlu fluid ızgara sistemini uygulayan widget.
///
/// Bu widget, platforma özel [AppLayoutTheme] üzerinden margin ve gutter
/// değerlerini alarak çocuklarını ızgara üzerinde hizalar.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.children,
    super.key,
    this.padding,
    this.useSafeArea = true,
  });

  /// Izgara içine yerleştirilecek elemanlar.
  final List<Widget> children;

  /// Ekstra dış boşluk.
  final EdgeInsetsGeometry? padding;

  /// Güvenli alan (Safe Area) kullanımı.
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final layout = Theme.of(context).layout;

    final grid = Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: layout.margin),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;
          final gutter = layout.gutter;
          final columns = layout.columns;

          final columnWidth =
              (availableWidth - (gutter * (columns - 1))) / columns;

          return Wrap(
            spacing: gutter,
            runSpacing: gutter,
            children: children.map((child) {
              final span = child is GridSpan
                  ? child.columnSpan.clamp(1, columns)
                  : 1;
              final width = (span * columnWidth) + ((span - 1) * gutter);
              final content = child is GridSpan ? child.child : child;

              return SizedBox(width: width, child: content);
            }).toList(),
          );
        },
      ),
    );

    if (useSafeArea) {
      return SafeArea(child: grid);
    }
    return grid;
  }
}

/// Izgara içinde birden fazla kolon kaplaması gereken elemanlar için yardımcı.
class GridSpan extends StatelessWidget {
  const GridSpan({required this.child, super.key, this.columnSpan = 1});

  final Widget child;
  final int columnSpan;

  @override
  Widget build(BuildContext context) {
    final layout = Theme.of(context).layout;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gutter = layout.gutter;
        final totalColumns = layout.columns;
        final availableWidth = constraints.maxWidth;
        final effectiveSpan = columnSpan.clamp(1, totalColumns);

        final singleColumnWidth =
            (availableWidth - (gutter * (totalColumns - 1))) / totalColumns;
        final spannedWidth =
            (effectiveSpan * singleColumnWidth) +
            ((effectiveSpan - 1) * gutter);

        return SizedBox(width: spannedWidth, child: child);
      },
    );
  }
}
