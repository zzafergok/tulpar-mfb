import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_mode_controller.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// Tema modlarını hızlıca değiştirip token tutarlılığını test eder.
class AppThemeWrapperDemo extends ConsumerWidget {
  const AppThemeWrapperDemo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);

    return ExplorerDemoScaffold(
      title: 'AppThemeWrapper',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Current Mode'),
          AppAlert(
            variant: AppAlertVariant.info,
            title: 'Aktif Tema',
            message: switch (themeMode) {
              ThemeMode.light => 'Light',
              ThemeMode.dark => 'Dark',
              ThemeMode.system => 'System',
            },
          ),
          const ExplorerSectionHeader(title: 'Switch'),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ThemeChip(
                label: 'Light',
                selected: themeMode == ThemeMode.light,
                onTap: () => ref
                    .read(themeModeControllerProvider.notifier)
                    .update(ThemeMode.light),
              ),
              _ThemeChip(
                label: 'Dark',
                selected: themeMode == ThemeMode.dark,
                onTap: () => ref
                    .read(themeModeControllerProvider.notifier)
                    .update(ThemeMode.dark),
              ),
              _ThemeChip(
                label: 'System',
                selected: themeMode == ThemeMode.system,
                onTap: () => ref
                    .read(themeModeControllerProvider.notifier)
                    .update(ThemeMode.system),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThemeChip extends StatelessWidget {
  const _ThemeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppChip(label: label, isSelected: selected, onTap: onTap);
  }
}
