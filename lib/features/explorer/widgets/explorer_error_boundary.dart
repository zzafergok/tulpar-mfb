import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/logging/error_reporter.dart'
    show ErrorReporter;

/// A widget that safely wraps explorer demos.
///
/// Previous implementations attempted to override `ErrorWidget.builder` locally,
/// which causes race conditions in concurrent/grid rendering.
/// Build-phase errors are best handled globally by [ErrorReporter] instead
/// of brittle localized tree overrides.
class ExplorerErrorBoundary extends StatefulWidget {
  const ExplorerErrorBoundary({required this.child, super.key});

  final Widget child;

  @override
  State<ExplorerErrorBoundary> createState() => _ExplorerErrorBoundaryState();
}

class _ExplorerErrorBoundaryState extends State<ExplorerErrorBoundary> {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
