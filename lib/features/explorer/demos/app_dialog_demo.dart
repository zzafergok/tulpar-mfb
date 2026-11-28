import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppDialog statik helper API'sini farklı akışlarla gösterir.
class AppDialogDemo extends StatelessWidget {
  const AppDialogDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppDialog',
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
                  AppDialog.showConfirm(
                    context,
                    title: 'Değişiklikler kaydedilsin mi?',
                    message: 'Çıkmadan önce mevcut alanları kaydedebilirsiniz.',
                  );
                },
                child: const Text('Open Confirm Dialog'),
              ),
              AppButton.secondary(
                onPressed: () {
                  AppDialog.showAlert(
                    context,
                    title: 'Bilgi',
                    message: 'Bu yalnızca bilgilendirme amaçlı bir diyalogdur.',
                  );
                },
                child: const Text('Open Alert Dialog'),
              ),
              AppButton.ghost(
                onPressed: () {
                  AppDialog.showDestructive(
                    context,
                    title: 'Projeyi sil',
                    message:
                        'Bu aksiyon geri alınamaz. Devam etmek istiyor musunuz?',
                  );
                },
                child: const Text('Open Destructive Dialog'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
