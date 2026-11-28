import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/shared/widgets/layout/responsive_grid.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('GridSpan uses the parent grid width for multi-column spans', (
    tester,
  ) async {
    const singleKey = Key('single');
    const spanKey = Key('span');

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(platform: TargetPlatform.android),
        home: Scaffold(
          body: SizedBox(
            width: 400,
            child: ResponsiveGrid(
              padding: EdgeInsets.zero,
              useSafeArea: false,
              children: [
                Container(key: singleKey, height: 10),
                GridSpan(
                  columnSpan: 2,
                  child: Container(key: spanKey, height: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byKey(singleKey)).width, 88);
    expect(tester.getSize(find.byKey(spanKey)).width, 192);
  });
}
