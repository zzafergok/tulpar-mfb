import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppAlert varyantlarını yan yana karşılaştırır.
class AppAlertDemo extends StatefulWidget {
  const AppAlertDemo({super.key});

  @override
  State<AppAlertDemo> createState() => _AppAlertDemoState();
}

class _AppAlertDemoState extends State<AppAlertDemo> {
  String _message = 'Profil başarıyla güncellendi.';
  bool _dismissible = false;
  bool _showTitle = true;

  @override
  Widget build(BuildContext context) {
    final title = _showTitle ? 'Örnek Başlık' : null;

    return ExplorerDemoScaffold(
      title: 'AppAlert',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppAlert(
                  variant: AppAlertVariant.info,
                  title: title,
                  message: _message,
                  dismissible: _dismissible,
                ),
                const SizedBox(height: 12),
                AppAlert(
                  variant: AppAlertVariant.warning,
                  title: title,
                  message: _message,
                  dismissible: _dismissible,
                ),
                const SizedBox(height: 12),
                AppAlert(
                  variant: AppAlertVariant.success,
                  title: title,
                  message: _message,
                  dismissible: _dismissible,
                ),
                const SizedBox(height: 12),
                AppAlert(
                  variant: AppAlertVariant.error,
                  title: title,
                  message: _message,
                  dismissible: _dismissible,
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                ExplorerControlRow(
                  label: 'Mesaj',
                  control: SizedBox(
                    width: 220,
                    child: AppTextField(
                      value: _message,
                      onChanged: (value) => setState(() => _message = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Dismissible',
                  control: AppSwitch(
                    value: _dismissible,
                    onChanged: (value) => setState(() => _dismissible = value),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Title',
                  showDivider: false,
                  control: AppSwitch(
                    value: _showTitle,
                    onChanged: (value) => setState(() => _showTitle = value),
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
