import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_badge.dart';

void main() {
  group('AppBadge', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('AppBadge.count renders single-digit count as circle', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppBadge.count(count: 7)),
      );

      expect(find.text('7'), findsOneWidget);
    });

    testWidgets('AppBadge.count renders multi-digit count as string', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppBadge.count(count: 42)),
      );

      expect(find.text('42'), findsOneWidget);
    });

    testWidgets('AppBadge.count formats count exceeding maxCount as 99+', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppBadge.count(count: 150)),
      );

      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets(
      'AppBadge.dot renders a small circular Container without text',
      (tester) async {
        await tester.pumpWidget(buildTestableWidget(const AppBadge.dot()));

        expect(find.byType(Container), findsOneWidget);
        expect(find.byType(Text), findsNothing);
      },
    );

    testWidgets('AppBadge with a label renders the label in uppercase', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppBadge(label: 'new')),
      );

      expect(find.text('NEW'), findsOneWidget);
    });

    testWidgets('AppBadge.anchor attaches badge to top-right of child widget', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          AppBadge.anchor(count: 3, child: const Icon(Icons.notifications)),
        ),
      );

      expect(find.byIcon(Icons.notifications), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.byType(Positioned), findsOneWidget);
    });
  });
}
