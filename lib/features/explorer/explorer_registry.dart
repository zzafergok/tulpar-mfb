import 'registry/component_entry.dart';
import 'registry/compound_navigation_entries.dart';
import 'registry/form_feedback_foundation_entries.dart';
import 'registry/primitive_entries.dart';

export 'registry/component_entry.dart';

final List<ExplorerCategory> explorerRegistry = List.unmodifiable([
  primitiveCategory,
  compoundCategory,
  navigationCategory,
  feedbackCategory,
  formCategory,
  foundationCategory,
]);
