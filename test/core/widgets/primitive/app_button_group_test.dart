import 'package:tulpar_mfb/core/widgets/primitive/app_button_group.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('computeAppButtonGroupSelection', () {
    test(
      'single mode: should select tapped value and replace previous selection',
      () {
        final result = computeAppButtonGroupSelection<int>(
          selectedValues: {1},
          tappedValue: 2,
          selectionMode: AppButtonGroupSelectionMode.single,
        );

        expect(result, {2});
      },
    );

    test(
      'single mode: should keep selection if tapping already selected value',
      () {
        final result = computeAppButtonGroupSelection<int>(
          selectedValues: {1},
          tappedValue: 1,
          selectionMode: AppButtonGroupSelectionMode.single,
        );

        expect(result, {1});
      },
    );

    test('multiple mode: should add value if not selected', () {
      final result = computeAppButtonGroupSelection<int>(
        selectedValues: {1},
        tappedValue: 2,
        selectionMode: AppButtonGroupSelectionMode.multiple,
      );

      expect(result, {1, 2});
    });

    test('multiple mode: should remove value if already selected', () {
      final result = computeAppButtonGroupSelection<int>(
        selectedValues: {1, 2},
        tappedValue: 1,
        selectionMode: AppButtonGroupSelectionMode.multiple,
      );

      expect(result, {2});
    });
  });
}
