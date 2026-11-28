import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/widgets/index.dart';

void main() {
  group('AppPressable', () {
    testWidgets('triggers onTap callback when pressed', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppPressable(
              onTap: () => tapped = true,
              child: const Text('Tap Me'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tap Me'));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
    });
  });

  group('AppSparkline', () {
    testWidgets('renders CustomPaint without throwing', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 100,
              height: 40,
              child: AppSparkline(data: [1, 5, 2, 8, 4], color: Colors.blue),
            ),
          ),
        ),
      );

      expect(find.byType(CustomPaint), findsWidgets);
    });
  });
}
