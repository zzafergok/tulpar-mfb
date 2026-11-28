import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/index.dart';
import 'explorer_category_screen.dart';
import 'explorer_registry.dart';

/// Component Explorer giriş ekranıdır.
///
/// Tüm widget kategorilerini arama desteğiyle listeler ve kategori bazlı
/// drill-down akışının ilk katmanını oluşturur.
class ExplorerScreen extends StatefulWidget {
  const ExplorerScreen({super.key});

  @override
  State<ExplorerScreen> createState() => _ExplorerScreenState();
}

class _ExplorerScreenState extends State<ExplorerScreen> {
  String _query = '';

  List<ExplorerCategory> get _filteredCategories {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return explorerRegistry;

    return explorerRegistry
        .where((category) {
          final matchesCategory = category.name.toLowerCase().contains(query);
          final matchesComponent = category.components.any(
            (component) =>
                component.name.toLowerCase().contains(query) ||
                component.description.toLowerCase().contains(query),
          );
          return matchesCategory || matchesComponent;
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final categories = _filteredCategories;
    final totalComponents = categories.fold<int>(
      0,
      (sum, category) => sum + category.components.length,
    );

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: const AppAppBar(title: Text('Component Explorer')),
      body: ListView(
        padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 128),
        children: [
          AppTextField.search(
            hintText: 'Kategori veya component ara...',
            onChanged: (value) => setState(() => _query = value),
          ),
          SizedBox(height: spacing.s4),
          AppCard(
            backgroundColor: colors.accentPrimarySubtle,
            child: Row(
              children: [
                Icon(LucideIcons.blocks, color: colors.accentPrimary),
                SizedBox(width: spacing.s3),
                Expanded(
                  child: Text(
                    '$totalComponents components · ${categories.length} categories',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.s4),
          for (final category in categories) ...[
            AppCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExplorerCategoryScreen(category: category),
                  ),
                );
              },
              child: AppListTile(
                padding: EdgeInsets.zero,
                leading: Icon(category.icon),
                title: Text(category.name),
                subtitle: Text('${category.components.length} components'),
                trailing: const Icon(LucideIcons.chevronRight),
              ),
            ),
            SizedBox(height: spacing.s3),
          ],
        ],
      ),
    );
  }
}
