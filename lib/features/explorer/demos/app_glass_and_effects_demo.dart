import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppGlassCard, AppPressable, AppSparkline ve AppStatCard demolarını sergiler.
class AppGlassAndEffectsDemo extends StatefulWidget {
  const AppGlassAndEffectsDemo({super.key});

  @override
  State<AppGlassAndEffectsDemo> createState() => _AppGlassAndEffectsDemoState();
}

class _AppGlassAndEffectsDemoState extends State<AppGlassAndEffectsDemo> {
  int _pressCount = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return ExplorerDemoScaffold(
      title: 'Effects & Primitives',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(
            title: 'AppPressable (Micro-Interactions)',
          ),
          ExplorerDemoContainer(
            child: Row(
              children: [
                AppPressable(
                  onTap: () => setState(() => _pressCount++),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colors.accentPrimary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Tıklama: $_pressCount',
                      style: TextStyle(
                        color: colors.textOnAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                AppBackButton(onPressed: () {}),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'AppGlassCard (Frosted Glass)'),
          ExplorerDemoContainer(
            child: AppGlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Liquid / Frosted Glass',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Subtle blur, transparan border ve ışık yansıması içeren modern cam kart.',
                    style: TextStyle(color: colors.textSecondary),
                  ),
                ],
              ),
            ),
          ),
          const ExplorerSectionHeader(title: 'AppSparkline & AppStatCard'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                const AppStatCard(
                  label: 'TOPLAM GELİR',
                  value: '₺142.500,00',
                  delta: '+%14.2',
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: AppSparkline(
                    data: const [10, 15, 8, 22, 19, 32, 28, 45, 52],
                    color: colors.accentPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
