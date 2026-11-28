import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'new_feature script generates the documented feature structure',
    () async {
      final tempDirectory = await Directory.systemTemp.createTemp(
        'flutter_template_new_feature_test_',
      );
      addTearDown(() => tempDirectory.delete(recursive: true));

      final result = await Process.run('bash', [
        '${Directory.current.path}/scripts/new_feature.sh',
        'demo_items',
      ], workingDirectory: tempDirectory.path);

      expect(result.exitCode, 0, reason: result.stderr.toString());

      final base = Directory('${tempDirectory.path}/lib/features/demo_items');
      final mapper = File('${base.path}/data/mappers/demo_items_mapper.dart');
      final useCase = File(
        '${base.path}/domain/use_cases/get_demo_items_use_case.dart',
      );
      final viewState = File(
        '${base.path}/presentation/providers/demo_items_view_state.dart',
      );
      final screen = File(
        '${base.path}/presentation/screens/demo_items_screen.dart',
      );

      expect(mapper.existsSync(), isTrue);
      expect(viewState.existsSync(), isTrue);
      expect(useCase.readAsStringSync(), contains('call()'));
      expect(viewState.readAsStringSync(), contains('toViewState()'));
      expect(screen.readAsStringSync(), isNot(contains('toAsyncViewState')));
    },
  );
}
