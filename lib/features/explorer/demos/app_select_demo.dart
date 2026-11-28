import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSelect alanının basic ve searchable örneklerini gösterir.
class AppSelectDemo extends StatefulWidget {
  const AppSelectDemo({super.key});

  @override
  State<AppSelectDemo> createState() => _AppSelectDemoState();
}

class _AppSelectDemoState extends State<AppSelectDemo> {
  String? _basicValue;
  String? _countryValue;

  static const _countries = [
    'Turkey',
    'Germany',
    'France',
    'Spain',
    'Italy',
    'Japan',
    'Brazil',
    'Canada',
    'Mexico',
    'Argentina',
    'Sweden',
    'Norway',
    'Finland',
    'Netherlands',
    'Belgium',
    'Portugal',
    'Poland',
    'Austria',
    'Denmark',
    'Switzerland',
  ];

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSelect',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Basic'),
          AppSelect<String>(
            labelText: 'Öncelik',
            hintText: 'Bir seçenek seçin',
            value: _basicValue,
            options: const [
              AppSelectOption(label: 'Low', value: 'Low'),
              AppSelectOption(label: 'Medium', value: 'Medium'),
              AppSelectOption(label: 'High', value: 'High'),
              AppSelectOption(label: 'Urgent', value: 'Urgent'),
              AppSelectOption(label: 'Blocked', value: 'Blocked'),
            ],
            onChanged: (value) => setState(() => _basicValue = value),
          ),
          const SizedBox(height: 12),
          Text('Seçili değer: ${_basicValue ?? '-'}'),
          const ExplorerSectionHeader(title: 'Searchable'),
          AppSelect<String>(
            labelText: 'Ülke',
            hintText: 'Ülke ara',
            searchable: true,
            value: _countryValue,
            options: _countries
                .map(
                  (country) => AppSelectOption(label: country, value: country),
                )
                .toList(growable: false),
            onChanged: (value) => setState(() => _countryValue = value),
          ),
          const SizedBox(height: 12),
          Text('Seçili değer: ${_countryValue ?? '-'}'),
        ],
      ),
    );
  }
}
