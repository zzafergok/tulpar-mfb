import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';

class FoundationAppFlowDemo extends ConsumerWidget {
  const FoundationAppFlowDemo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startupStatus = ref.watch(appStartupControllerProvider);
    final onboardingCompleted = ref.watch(
      onboardingCompletionControllerProvider,
    );
    final theme = Theme.of(context);

    return ExplorerDemoScaffold(
      title: 'App Flow Foundation Demo',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Column(
              children: [
                const Icon(LucideIcons.layers, size: 48),
                const SizedBox(height: 16),
                Text(
                  'Startup: ${startupStatus.name.toUpperCase()}',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Onboarding complete: $onboardingCompleted',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'GoRouter redirect logic follows this generic app state.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          AppButton.primary(
            onPressed: () => ref
                .read(appStartupControllerProvider.notifier)
                .completeInitialCheck(),
            child: const Text('Complete Startup Check'),
          ),
          const SizedBox(height: 12),
          AppButton.secondary(
            onPressed: () => ref
                .read(onboardingCompletionControllerProvider.notifier)
                .complete(),
            child: const Text('Mark Onboarding Complete'),
          ),
          const SizedBox(height: 12),
          AppButton.ghost(
            onPressed: () => ref
                .read(onboardingCompletionControllerProvider.notifier)
                .reset(),
            child: const Text('Reset Onboarding'),
          ),
        ],
      ),
    );
  }
}
