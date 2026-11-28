import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSlider tekli ve range varyantlarını değer çıktısıyla gösterir.
class AppSliderDemo extends StatefulWidget {
  const AppSliderDemo({super.key});

  @override
  State<AppSliderDemo> createState() => _AppSliderDemoState();
}

class _AppSliderDemoState extends State<AppSliderDemo> {
  double _singleValue = 40;
  RangeValues _rangeValue = const RangeValues(250, 700);
  bool _showValueLabel = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSlider',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Single'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSlider(
                  value: _singleValue,
                  max: 100,
                  divisions: 10,
                  labelBuilder: _showValueLabel
                      ? (value) => value.round().toString()
                      : null,
                  onChanged: (value) => setState(() => _singleValue = value),
                ),
                Text('Değer: ${_singleValue.round()}'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Range'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppRangeSlider(
                  max: 1000,
                  divisions: 10,
                  values: _rangeValue,
                  labelBuilder: _showValueLabel
                      ? (value) => '\$${value.round()}'
                      : null,
                  onChanged: (value) => setState(() => _rangeValue = value),
                ),
                Text(
                  'Aralık: ${_rangeValue.start.round()} - ${_rangeValue.end.round()}',
                ),
                const SizedBox(height: 12),
                AppListTile(
                  padding: EdgeInsets.zero,
                  title: const Text('Show value label'),
                  trailing: AppSwitch(
                    value: _showValueLabel,
                    onChanged: (value) =>
                        setState(() => _showValueLabel = value),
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
