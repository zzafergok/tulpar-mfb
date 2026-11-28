import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppErrorState hata metni ve retry akışını canlı gösterir.
class AppErrorStateDemo extends StatefulWidget {
  const AppErrorStateDemo({super.key});

  @override
  State<AppErrorStateDemo> createState() => _AppErrorStateDemoState();
}

class _AppErrorStateDemoState extends State<AppErrorStateDemo> {
  String _title = 'İstek başarısız oldu';
  String _description = 'Sunucuya erişilemedi. Lütfen tekrar deneyin.';
  String _retryLabel = 'Tekrar Dene';
  bool _showError = false;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppErrorState',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                if (_showError)
                  AppErrorState(
                    title: _title,
                    message: _description,
                    retryLabel: _retryLabel,
                    onRetry: () => setState(() => _showError = false),
                  )
                else
                  const AppAlert(
                    variant: AppAlertVariant.info,
                    message: 'Trigger Error State ile hata yüzeyini açın.',
                  ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Başlık',
                  control: SizedBox(
                    width: 200,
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
                  label: 'Retry Label',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _retryLabel,
                      onChanged: (value) => setState(() => _retryLabel = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Aksiyon',
                  showDivider: false,
                  control: AppButton.primary(
                    onPressed: () => setState(() => _showError = true),
                    child: const Text('Trigger Error State'),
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
