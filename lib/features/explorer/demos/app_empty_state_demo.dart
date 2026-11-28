import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppEmptyState varyantlarını ve canlı metin düzenlemeyi gösterir.
class AppEmptyStateDemo extends StatefulWidget {
  const AppEmptyStateDemo({super.key});

  @override
  State<AppEmptyStateDemo> createState() => _AppEmptyStateDemoState();
}

class _AppEmptyStateDemoState extends State<AppEmptyStateDemo> {
  String _title = 'Henüz görev yok';
  String _description = 'İlk görevi oluşturarak bu alanı doldurabilirsiniz.';
  bool _showAction = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppEmptyState',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          const ExplorerDemoContainer(
            child: Column(
              children: [
                AppEmptyState(
                  title: 'Boş Liste',
                  message: 'Bu görünüm CTA butonu olmadan gösterilir.',
                ),
                SizedBox(height: 16),
                AppEmptyState(
                  title: 'Harekete Geç',
                  message: 'Kullanıcıyı yeni kayıt oluşturmaya yönlendirir.',
                  action: AppButton.primary(
                    onPressed: null,
                    child: Text('Aksiyon'),
                  ),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Compact'),
          const ExplorerDemoContainer(
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 320,
                child: AppEmptyState(
                  title: 'Kompakt',
                  message: 'Dar alanlarda da aynı yapıyı korur.',
                  badgeLabel: 'Compact',
                ),
              ),
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppEmptyState(
                  title: _title,
                  message: _description,
                  action: _showAction
                      ? AppButton.primary(
                          onPressed: () {},
                          child: const Text('Yeni Görev'),
                        )
                      : null,
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Başlık',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _title,
                      onChanged: (value) => setState(() => _title = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Açıklama',
                  control: SizedBox(
                    width: 220,
                    child: AppTextField(
                      value: _description,
                      onChanged: (value) =>
                          setState(() => _description = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Aksiyon Butonu',
                  showDivider: false,
                  control: AppSwitch(
                    value: _showAction,
                    onChanged: (value) => setState(() => _showAction = value),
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
