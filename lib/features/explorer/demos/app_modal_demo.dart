import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppModal merkez overlay davranışını örnek aksiyonlarla gösterir.
class AppModalDemo extends StatelessWidget {
  const AppModalDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppModal',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Openers'),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              AppButton.primary(
                onPressed: () {
                  AppModal.show<void>(
                    context,
                    title: 'Standart Modal',
                    content: const Text(
                      'Bu modal iki aksiyon ile merkezi karar verir.',
                    ),
                    actions: [
                      AppModalAction(
                        label: 'Vazgeç',
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      AppModalAction(
                        label: 'Onayla',
                        isPrimary: true,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ],
                  );
                },
                child: const Text('Open Standard Modal'),
              ),
              AppButton.secondary(
                onPressed: () {
                  AppModal.show<void>(
                    context,
                    title: 'Öğeyi Sil',
                    icon: const Icon(LucideIcons.trash, size: 36),
                    content: const Text(
                      'Kalıcı silme aksiyonu öncesi son kontrol.',
                    ),
                    actions: [
                      AppModalAction(
                        label: 'Vazgeç',
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      AppModalAction(
                        label: 'Sil',
                        isDestructive: true,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ],
                  );
                },
                child: const Text('Open Icon Modal'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
