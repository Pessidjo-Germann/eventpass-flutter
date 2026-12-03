import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/widgets/ep_chips.dart';
import 'package:eventpass_poc/features/catalog/component_catalog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('catalog renders the core components', (tester) async {
    final cubit = await buildSettingsCubit();
    await tester.pumpWidget(wrapWithTheme(const ComponentCatalogPage(), cubit));
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Community'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('Upcoming Events'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Upcoming Events'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Get Tickets'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('Founding Promoter'), findsOneWidget);
  });

  testWidgets('menu button toggles the dark theme', (tester) async {
    final cubit = await buildSettingsCubit();
    await tester.pumpWidget(wrapWithTheme(const ComponentCatalogPage(), cubit));
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(ComponentCatalogPage));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(context.colors.background, const Color(0xFF0B0B12));
  });

  testWidgets('chip group selects a single value', (tester) async {
    final cubit = await buildSettingsCubit();
    String? picked;
    await tester.pumpWidget(
      wrapWithTheme(
        Scaffold(
          body: EpChipGroup<String>(
            values: const ['This Month', 'All Time'],
            selected: 'This Month',
            labelOf: (v) => v,
            onSelected: (v) => picked = v,
          ),
        ),
        cubit,
      ),
    );
    await tester.tap(find.text('All Time'));
    expect(picked, 'All Time');
  });
}
