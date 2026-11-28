import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/core/widgets/index.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'AppBottomSheet opens on the root overlay and dismisses on scrim tap',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Builder(
            builder: (context) {
              return Scaffold(
                bottomNavigationBar: const SizedBox(
                  key: Key('bottom-nav'),
                  height: 64,
                  child: Text('Bottom nav'),
                ),
                body: Center(
                  child: AppButton.primary(
                    onPressed: () {
                      AppBottomSheet.showCustom<void>(
                        context,
                        title: 'Sheet title',
                        builder: (_) => const Text('Sheet body'),
                      );
                    },
                    child: const Text('Open sheet'),
                  ),
                ),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Open sheet'));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('theme-aware-bottom-sheet-shell')),
        findsOneWidget,
      );
      expect(find.text('Sheet body'), findsOneWidget);
      expect(find.byKey(const Key('bottom-nav')), findsOneWidget);

      await tester.tapAt(const Offset(8, 8));
      await tester.pumpAndSettle();

      expect(find.text('Sheet body'), findsNothing);
    },
  );
}
