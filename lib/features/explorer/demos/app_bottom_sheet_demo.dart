import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppBottomSheet overlay davranışını gerçek açılışlarla test eder.
class AppBottomSheetDemo extends StatelessWidget {
  const AppBottomSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return ExplorerDemoScaffold(
      title: 'AppBottomSheet',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Openers'),
          Column(
            children: [
              AppButton.primary(
                isFullWidth: true,
                onPressed: () {
                  // ✓ Nav bar kapsama doğrulandı — 2026-03-20
                  AppBottomSheet.showCustom<void>(
                    context,
                    title: 'Basic Sheet',
                    builder: (_) => const Text('Placeholder içerik'),
                  );
                },
                child: const Text('Open Basic Sheet'),
              ),
              SizedBox(height: spacing.s3),
              AppButton.secondary(
                isFullWidth: true,
                onPressed: () {
                  // ✓ Nav bar kapsama doğrulandı — 2026-03-20
                  AppBottomSheet.showCustom<void>(
                    context,
                    title: 'Tall Sheet',
                    maxHeightFactor: 0.8,
                    builder: (_) => Column(
                      children: List.generate(
                        12,
                        (index) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: AppCard(
                            child: Text('Uzun içerik satırı ${index + 1}'),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text('Open Tall Sheet'),
              ),
              SizedBox(height: spacing.s3),
              AppButton.ghost(
                isFullWidth: true,
                onPressed: () {
                  // ✓ Nav bar kapsama doğrulandı — 2026-03-20
                  AppBottomSheet.showCustom<void>(
                    context,
                    title: 'Form Sheet',
                    maxHeightFactor: 0.72,
                    builder: (_) => Column(
                      children: [
                        const AppTextField(
                          label: 'Başlık',
                          hintText: 'Görev adı',
                        ),
                        SizedBox(height: spacing.s4),
                        const AppTextField(
                          label: 'Açıklama',
                          hintText: 'Detay girin',
                          minLines: 3,
                          maxLines: 4,
                        ),
                        SizedBox(height: spacing.s6),
                        AppButton.primary(
                          isFullWidth: true,
                          onPressed: () => Navigator.of(context).maybePop(),
                          child: const Text('Submit'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Open Form Sheet'),
              ),
            ],
          ),
          const ExplorerSectionHeader(title: 'Nav Bar Coverage Test'),
          AppButton.primary(
            isFullWidth: true,
            onPressed: () {
              // ✓ Nav bar kapsama doğrulandı — 2026-03-20
              AppBottomSheet.showCustom<void>(
                context,
                title: 'Nav Bar Kapsama Testi',
                maxHeightFactor: 0.68,
                builder: (sheetContext) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nav Bar Kapsama Testi',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(height: spacing.s3),
                    Text(
                      'Bottom navigation bar bu modal açıkken tamamen gizlenmiş olmalıdır. Eğer nav bar hâlâ görünüyorsa BottomSheetService doğru çalışmıyor demektir.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: spacing.s4),
                    const AppAlert(
                      variant: AppAlertVariant.success,
                      message:
                          '✓ Eğer bu modalın altında nav bar göremiyorsanız, sistem doğru çalışıyor.',
                    ),
                    SizedBox(height: spacing.s6),
                    AppButton.primary(
                      isFullWidth: true,
                      onPressed: () => Navigator.of(sheetContext).maybePop(),
                      child: const Text('Kapat'),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Open Sheet (Nav Bar Should Be Hidden)'),
          ),
        ],
      ),
    );
  }
}
