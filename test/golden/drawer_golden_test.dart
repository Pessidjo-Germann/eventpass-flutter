@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUp(setUpTestDependencies);
  setUpAll(loadAppFonts);

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('drawer open ${mode.name}', (tester) async {
      usePhoneViewport(tester);
      await tester.pumpWidget(routedApp(await buildSettingsCubit(mode: mode)));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Menu'));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/drawer_${mode.name}.png'));
    });
  }
}
