import 'package:flutter/material.dart';

import '../../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';

class FoundationErrorDemo extends StatelessWidget {
  const FoundationErrorDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'Error Handling Foundation Demo',
      child: Column(
        children: [
          const AppCard(
            child: Text(
              'This demo shows how the Global Error Handler catches synchronous and asynchronous exceptions.',
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          AppButton.primary(
            onPressed: () {
              throw Exception('Manual Sync Exception from UI');
            },
            child: const Text('Throw Sync Exception'),
          ),
          const SizedBox(height: 12),
          AppButton.secondary(
            onPressed: () async {
              await Future<void>.delayed(const Duration(milliseconds: 500));
              throw Exception('Manual Async Exception from Future');
            },
            child: const Text('Throw Async Exception'),
          ),
          const SizedBox(height: 32),
          const Text(
            'Check your console to see the Global Error Handler logging these.',
            textAlign: TextAlign.center,
            style: TextStyle(fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}
