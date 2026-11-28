import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/core/widgets/form/app_switch.dart';

void main() {
  group('AppSwitch', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('Renders with value: true and value: false without throwing', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          Column(
            children: [
              AppSwitch(value: true, onChanged: (_) {}),
              AppSwitch(value: false, onChanged: (_) {}),
            ],
          ),
        ),
      );

      expect(find.byType(AppSwitch), findsNWidgets(2));
    });

    testWidgets('Calls onChanged(true) when tapped with value: false', (
      tester,
    ) async {
      bool? newValue;
      await tester.pumpWidget(
        buildTestableWidget(
          AppSwitch(value: false, onChanged: (v) => newValue = v),
        ),
      );

      await tester.tap(find.byType(AppSwitch));
      await tester.pump();

      expect(newValue, true);
    });

    testWidgets('Calls onChanged(false) when tapped with value: true', (
      tester,
    ) async {
      bool? newValue;
      await tester.pumpWidget(
        buildTestableWidget(
          AppSwitch(value: true, onChanged: (v) => newValue = v),
        ),
      );

      await tester.tap(find.byType(AppSwitch));
      await tester.pump();

      expect(newValue, false);
    });

    testWidgets('Does not call onChanged when enabled: false', (tester) async {
      bool? newValue;
      await tester.pumpWidget(
        buildTestableWidget(
          AppSwitch(
            value: false,
            onChanged: (v) => newValue = v,
            enabled: false,
          ),
        ),
      );

      await tester.tap(find.byType(AppSwitch));
      await tester.pump();

      expect(newValue, isNull);
    });

    testWidgets('Opacity is 0.45 when enabled is false', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          AppSwitch(value: true, onChanged: (_) {}, enabled: false),
        ),
      );

      final opacityWidget = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacityWidget.opacity, 0.45);
    });
  });
}
