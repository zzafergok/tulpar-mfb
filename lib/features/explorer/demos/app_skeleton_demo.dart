import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// Skeleton alt bileşenlerini ve gerçek içerik geçişini gösterir.
class AppSkeletonDemo extends StatefulWidget {
  const AppSkeletonDemo({super.key});

  @override
  State<AppSkeletonDemo> createState() => _AppSkeletonDemoState();
}

class _AppSkeletonDemoState extends State<AppSkeletonDemo> {
  bool _showRealContent = false;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSkeletonLoader',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppListTile(
            padding: EdgeInsets.zero,
            title: const Text('Toggle Real Content'),
            trailing: AppSwitch(
              value: _showRealContent,
              onChanged: (value) => setState(() => _showRealContent = value),
            ),
          ),
          const ExplorerSectionHeader(title: 'Text'),
          const _SharedSkeletonScope(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeletonText(widthFraction: 1, style: AppTextStyle.body),
                SizedBox(height: AppSpacing.sm),
                AppSkeletonText(widthFraction: 0.8, style: AppTextStyle.body),
                SizedBox(height: AppSpacing.sm),
                AppSkeletonText(widthFraction: 0.6, style: AppTextStyle.body),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Avatar'),
          const _SharedSkeletonScope(
            child: Row(
              children: [
                AppSkeletonAvatar(size: 32),
                SizedBox(width: 12),
                AppSkeletonAvatar(size: 44),
                SizedBox(width: 12),
                AppSkeletonAvatar(size: 64),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Card'),
          _SharedSkeletonScope(
            child: AnimatedCrossFade(
              duration: const Duration(milliseconds: 220),
              crossFadeState: _showRealContent
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const AppSkeletonCard(),
              secondChild: const AppCard(
                title: 'Gerçek İçerik',
                subtitle: 'Yükleme bitti',
                child: Text('Kart artık canlı içerik gösteriyor.'),
              ),
            ),
          ),
          const ExplorerSectionHeader(title: 'List'),
          _SharedSkeletonScope(
            child: AnimatedCrossFade(
              duration: const Duration(milliseconds: 220),
              crossFadeState: _showRealContent
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const AppSkeletonLoader.listItem(count: 4),
              secondChild: Column(
                children: List.generate(
                  4,
                  (index) => AppListTile(
                    title: Text('Liste ögesi ${index + 1}'),
                    subtitle: const Text('Gerçek veri yüklendi'),
                    leading: const AppAvatar(initials: 'AK'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SharedSkeletonScope extends StatefulWidget {
  const _SharedSkeletonScope({required this.child});

  final Widget child;

  @override
  State<_SharedSkeletonScope> createState() => _SharedSkeletonScopeState();
}

class _SharedSkeletonScopeState extends State<_SharedSkeletonScope>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSkeletonShimmerScope(
      controller: _controller,
      child: widget.child,
    );
  }
}
