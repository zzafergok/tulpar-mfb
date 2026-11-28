import 'package:flutter/widgets.dart';

/// Broadcasts a top-level tab change to the scrollables kept alive by the
/// stateful navigation shell.
class TabScrollResetScope extends InheritedNotifier<ValueNotifier<int>> {
  const TabScrollResetScope({
    required ValueNotifier<int> resetRevision,
    required super.child,
    super.key,
  }) : super(notifier: resetRevision);

  static int revisionOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<TabScrollResetScope>();
    assert(scope != null, 'TabScrollResetScope is required above this widget.');
    return scope!.notifier!.value;
  }
}
