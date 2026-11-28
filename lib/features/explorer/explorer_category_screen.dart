import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/index.dart';
import 'explorer_registry.dart';

/// Seçilen kategori altındaki component demolarını grid halinde gösterir.
///
/// Explorer shell'den sonra ikinci drill-down katmanıdır. Her kart ilgili
/// demo ekranına geçiş yapar.
class ExplorerCategoryScreen extends StatelessWidget {
  const ExplorerCategoryScreen({required this.category, super.key});

  final ExplorerCategory category;

  void _handleBack(BuildContext context) {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    Navigator.of(context, rootNavigator: true).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppAppBar(
        leading: IconButton(
          onPressed: () => _handleBack(context),
          icon: const Icon(LucideIcons.arrowLeft),
        ),
        title: Text(category.name),
      ),
      body: GridView.builder(
        padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 128),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: spacing.s4,
          mainAxisSpacing: spacing.s4,
          childAspectRatio: 0.72,
        ),
        itemCount: category.components.length,
        itemBuilder: (context, index) {
          final component = category.components[index];

          return AppCard(
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: component.demoBuilder));
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(component.icon, size: 40, color: colors.accentPrimary),
                SizedBox(height: spacing.s4),
                Text(
                  component.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: spacing.s2),
                Text(
                  component.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
