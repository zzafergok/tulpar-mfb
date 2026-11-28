import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppLoadingIndicator boyutlarını ve fullscreen overlay örneğini gösterir.
class AppLoadingIndicatorDemo extends StatefulWidget {
  const AppLoadingIndicatorDemo({super.key});

  @override
  State<AppLoadingIndicatorDemo> createState() =>
      _AppLoadingIndicatorDemoState();
}

class _AppLoadingIndicatorDemoState extends State<AppLoadingIndicatorDemo> {
  bool _showOverlay = false;

  Future<void> _triggerOverlay() async {
    setState(() => _showOverlay = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _showOverlay = false);
  }

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppLoadingIndicator',
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ExplorerSectionHeader(title: 'Variants'),
              const ExplorerDemoContainer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppLoadingIndicator(size: 24),
                    AppLoadingIndicator(size: 36),
                    AppLoadingIndicator(size: 48),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppButton.primary(
                isFullWidth: true,
                onPressed: _triggerOverlay,
                child: const Text('Show Full-screen Overlay'),
              ),
            ],
          ),
          if (_showOverlay)
            const Positioned.fill(
              child: AppLoadingIndicator(
                isFullscreen: true,
                label: 'Yükleniyor...',
              ),
            ),
        ],
      ),
    );
  }
}
