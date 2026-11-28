import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppCard varyantlarını ve temel kontrol yüzeyini gösterir.
class AppCardDemo extends StatefulWidget {
  const AppCardDemo({super.key});

  @override
  State<AppCardDemo> createState() => _AppCardDemoState();
}

class _AppCardDemoState extends State<AppCardDemo> {
  String _content = 'Kart içeriği canlı olarak güncellenir.';
  bool _showBorder = true;
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return ExplorerDemoScaffold(
      title: 'AppCard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                const AppCard(
                  title: 'Default Card',
                  child: Text('Varsayılan kart içeriği'),
                ),
                const SizedBox(height: 12),
                AppCard(
                  title: 'Interactive Card',
                  onTap: () {},
                  child: const Text('Dokunulabilir kart'),
                ),
                const SizedBox(height: 12),
                AppCard(
                  variant: AppCardVariant.media,
                  title: 'Media Card',
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.accentPrimarySubtle,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text('Header image placeholder'),
                  ),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'States'),
          const ExplorerDemoContainer(
            child: Text('Press state animasyonu için karta dokunun.'),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppCard(
                  title: 'Canlı Kart',
                  onTap: _enabled ? () {} : null,
                  border: _showBorder
                      ? Border.all(color: colors.borderDefault)
                      : Border.all(color: Colors.transparent),
                  child: Text(_content),
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'İçerik',
                  control: SizedBox(
                    width: 190,
                    child: AppTextField(
                      value: _content,
                      onChanged: (value) => setState(() => _content = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Show Border',
                  control: AppSwitch(
                    value: _showBorder,
                    onChanged: (value) => setState(() => _showBorder = value),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Enabled',
                  showDivider: false,
                  control: AppSwitch(
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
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
