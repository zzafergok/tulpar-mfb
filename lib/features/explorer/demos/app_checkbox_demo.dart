import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppCheckbox atomunu checked ve tristate davranışıyla gösterir.
class AppCheckboxDemo extends StatefulWidget {
  const AppCheckboxDemo({super.key});

  @override
  State<AppCheckboxDemo> createState() => _AppCheckboxDemoState();
}

class _AppCheckboxDemoState extends State<AppCheckboxDemo> {
  bool? _value = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppCheckbox',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Atom'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCheckbox(
                  value: _value,
                  tristate: true,
                  onChanged: (value) => setState(() => _value = value),
                  label: const Text('Onay kutusu'),
                ),
                const SizedBox(height: 12),
                AppButton.secondary(
                  onPressed: () {
                    setState(() {
                      _value = switch (_value) {
                        true => false,
                        false => null,
                        null => true,
                      };
                    });
                  },
                  child: const Text('Durumu Döndür'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
