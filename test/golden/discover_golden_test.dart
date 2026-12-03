@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(loadAppFonts);
  setUp(setUpTestDependencies);

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('discover full page ${mode.name}', (tester) async {
      usePhoneViewport(tester, height: 3600);
      await tester.pumpWidget(routedApp(await buildSettingsCubit(mode: mode)));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/discover_${mode.name}.png'));
    });
  }
}
