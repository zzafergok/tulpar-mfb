import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppTextField ve özelleştirilmiş varyantlarının (Email, Number, Password,
/// Textarea, Search) davranışlarını sergiler.
class AppTextFieldDemo extends StatefulWidget {
  const AppTextFieldDemo({super.key});

  @override
  State<AppTextFieldDemo> createState() => _AppTextFieldDemoState();
}

class _AppTextFieldDemoState extends State<AppTextFieldDemo> {
  String _label = 'Şifre';
  String _error = '';
  bool _enabled = true;
  bool _isRequired = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppTextField',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Specialized Types'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                const AppEmailField(
                  label: 'E-posta Adresi',
                  isRequired: true,
                  helperText: 'Örn: user@example.com',
                ),
                const SizedBox(height: 16),
                AppNumberField(
                  label: 'Sayısal Girdi (Miktar)',
                  hintText: '100',
                  allowDecimal: true,
                  prefixText: '₺ ',
                ),
                const SizedBox(height: 16),
                const AppPasswordField(
                  label: 'Şifre (Gizle/Göster)',
                  isRequired: true,
                  helperText: 'Göz ikonuna basarak şifreyi görebilirsiniz',
                ),
                const SizedBox(height: 16),
                const AppTextareaField(
                  label: 'Metin Alanı (Textarea)',
                  hintText: 'Detaylı açıklamanızı buraya yazın...',
                  maxLines: 4,
                ),
                const SizedBox(height: 16),
                const AppSearchField(hintText: 'Bileşen veya sayfa ara...'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Icons & Positions'),
          const ExplorerDemoContainer(
            child: Column(
              children: [
                AppTextField(
                  label: 'Sol İkonlu (Prefix)',
                  hintText: 'Kullanıcı adı',
                  leading: Icon(LucideIcons.user),
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: 'Sağ İkonlu (Suffix)',
                  hintText: 'Konum seçiniz',
                  trailing: Icon(LucideIcons.mapPin),
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: 'Çift İkonlu',
                  hintText: 'Kupon kodu',
                  leading: Icon(LucideIcons.tag),
                  trailing: Icon(LucideIcons.check),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive Preview'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppTextField(
                  label: _label,
                  isRequired: _isRequired,
                  hintText: 'Canlı önizleme',
                  errorText: _error.isEmpty ? null : _error,
                  enabled: _enabled,
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Label',
                  control: SizedBox(
                    width: 160,
                    child: AppTextField(
                      value: _label,
                      onChanged: (value) => setState(() => _label = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Error',
                  control: SizedBox(
                    width: 160,
                    child: AppTextField(
                      value: _error,
                      onChanged: (value) => setState(() => _error = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Zorunlu (*)',
                  control: AppSwitch(
                    value: _isRequired,
                    onChanged: (val) => setState(() => _isRequired = val),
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
