import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/theme/app_colors.dart';
import 'package:tulpar_mfb/core/theme/app_spacing.dart';
import 'package:tulpar_mfb/core/widgets/index.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppButton states match golden baseline', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          extensions: <ThemeExtension<dynamic>>[
            AppColors.light,
            AppSpacingTheme.standard,
          ],
        ),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 240,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppButton.primary(
                    onPressed: () {},
                    isFullWidth: true,
                    child: const Text('Primary'),
                  ),
                  const SizedBox(height: 12),
                  AppButton.secondary(
                    onPressed: () {},
                    isFullWidth: true,
                    child: const Text('Secondary'),
                  ),
                  const SizedBox(height: 12),
                  const AppButton.primary(
                    onPressed: null,
                    isFullWidth: true,
                    child: Text('Disabled'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (Platform.isMacOS) {
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/app_button_states.png'),
      );
    } else {
      // Skip golden on other platforms due to rendering differences
      expect(find.byType(MaterialApp), findsOneWidget);
    }
  });
}
