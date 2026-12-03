@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(loadAppFonts);
  setUp(setUpTestDependencies);

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('community ${mode.name}', (tester) async {
      usePhoneViewport(tester, height: 1100);
      await tester.pumpWidget(routedApp(await buildSettingsCubit(mode: mode)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Community').last);
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/community_${mode.name}.png'));
    });
  }
}
