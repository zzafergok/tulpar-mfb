import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/core/widgets/navigation/app_tab_bar.dart';

void main() {
  Widget buildTabBar({
    required List<String> tabs,
    required int selectedIndex,
    required ValueChanged<int> onSelected,
    AppTabBarVariant variant = AppTabBarVariant.underline,
    double width = 360,
  }) {
    return MaterialApp(
      theme: AppTheme.dark(),
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: AppTabBar(
              tabs: tabs,
              selectedIndex: selectedIndex,
              onSelected: onSelected,
              variant: variant,
            ),
          ),
        ),
      ),
    );
  }

  group('AppTabBar Widget Tests', () {
    testWidgets('renders underline variant tabs and handles selection', (
      tester,
    ) async {
      var selected = 0;
      final tabs = ['Overview', 'Specs', 'Files', 'Notes'];

      await tester.pumpWidget(
        buildTabBar(
          tabs: tabs,
          selectedIndex: selected,
          onSelected: (i) => selected = i,
        ),
      );

      expect(find.text('Overview'), findsOneWidget);
      expect(find.text('Specs'), findsOneWidget);
      expect(find.text('Files'), findsOneWidget);
      expect(find.text('Notes'), findsOneWidget);

      await tester.tap(find.text('Specs'));
      await tester.pumpAndSettle();

      expect(selected, 1);
    });

    testWidgets('renders pill variant tabs on compact width without overflow', (
      tester,
    ) async {
      var selected = 0;
      final tabs = ['Overview', 'Specs', 'Files', 'Notes'];

      // Test on a narrow screen (320px)
      await tester.pumpWidget(
        buildTabBar(
          tabs: tabs,
          selectedIndex: selected,
          onSelected: (i) => selected = i,
          variant: AppTabBarVariant.pill,
          width: 320,
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Overview'), findsOneWidget);
      expect(find.text('Specs'), findsOneWidget);

      await tester.tap(find.text('Notes'));
      await tester.pumpAndSettle();

      expect(selected, 3);
      expect(tester.takeException(), isNull);
    });
  });
}
