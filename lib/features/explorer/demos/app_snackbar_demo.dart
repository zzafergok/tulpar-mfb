import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSnackbar overlayinin nav bar üzerinde göründüğünü test eder.
class AppSnackbarDemo extends StatelessWidget {
  const AppSnackbarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSnackbar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          Row(
            children: [
              Expanded(
                child: AppButton.primary(
                  onPressed: () {
                    AppSnackbar.show(
                      context,
                      message: 'İşlem başarıyla tamamlandı.',
                      variant: AppSnackbarVariant.success,
                    );
                  },
                  child: const Text('Success'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton.secondary(
                  onPressed: () {
                    AppSnackbar.show(
                      context,
                      message: 'Bir hata oluştu.',
                      variant: AppSnackbarVariant.error,
                    );
                  },
                  child: const Text('Error'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton.ghost(
                  onPressed: () {
                    AppSnackbar.show(
                      context,
                      message: 'Yeni güncelleme hazır.',
                    );
                  },
                  child: const Text('Info'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
