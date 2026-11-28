import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/widgets/index.dart';

void main() {
  group('AppKeyboardDismissOnTap', () {
    testWidgets('unfocuses primary focus when tapping background', (
      tester,
    ) async {
      final focusNode = FocusNode();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppKeyboardDismissOnTap(
              child: Column(
                children: [
                  TextField(focusNode: focusNode),
                  const SizedBox(height: 100, width: 200, key: Key('outside')),
                ],
              ),
            ),
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pump();
      expect(focusNode.hasFocus, isTrue);

      await tester.tap(find.byKey(const Key('outside')));
      await tester.pump();
      expect(focusNode.hasFocus, isFalse);
    });
  });

  group('AppKeyboardAwareScrollView', () {
    testWidgets('renders child in SingleChildScrollView', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppKeyboardAwareScrollView(child: Text('Scrollable Content')),
          ),
        ),
      );

      expect(find.text('Scrollable Content'), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });
}
