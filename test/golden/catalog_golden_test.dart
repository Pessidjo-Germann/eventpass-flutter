@Tags(['golden'])
library;

import 'package:eventpass_poc/features/catalog/component_catalog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(loadAppFonts);

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('component catalog ${mode.name}', (tester) async {
      tester.view
        ..physicalSize = const Size(390, 2200) * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final cubit = await buildSettingsCubit(mode: mode);
      await tester.pumpWidget(wrapWithTheme(const ComponentCatalogPage(), cubit));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ComponentCatalogPage),
        matchesGoldenFile('goldens/catalog_${mode.name}.png'),
      );
    });
  }
}
