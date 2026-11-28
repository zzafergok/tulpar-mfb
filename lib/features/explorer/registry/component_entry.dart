import 'package:flutter/material.dart';

class ComponentEntry {
  const ComponentEntry({
    required this.name,
    required this.description,
    required this.icon,
    required this.demoBuilder,
  });

  final String name;
  final String description;
  final IconData icon;
  final WidgetBuilder demoBuilder;
}

class ExplorerCategory {
  const ExplorerCategory({
    required this.name,
    required this.icon,
    required this.components,
  });

  final String name;
  final IconData icon;
  final List<ComponentEntry> components;
}
