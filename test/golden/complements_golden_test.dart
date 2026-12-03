@Tags(['golden'])
library;

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/ui/pages/auth_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(loadAppFonts);
  setUp(setUpTestDependencies);

  Future<void> shot(WidgetTester tester, PageRouteInfo route, String name, {double height = 1100}) async {
    usePhoneViewport(tester, height: height);
    final router = AppRouter();
    await tester.pumpWidget(routedAppWith(await buildSettingsCubit(), router));
    await tester.pumpAndSettle();
    unawaited(router.push(route));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));
  }

  testWidgets('promoters', (t) => shot(t, const PromotersRoute(), 'promoters'));
  testWidgets(
    'promoter profile',
    (t) => shot(
      t,
      PromoterRoute(
        promoter: const Promoter(
          id: 'blue-reef',
          name: 'Blue Reef Events',
          handle: 'bluereefja',
          verified: true,
          bio: 'Open-air nights on the north coast',
        ),
      ),
      'promoter_profile',
    ),
  );
  testWidgets('venues', (t) => shot(t, const VenuesRoute(), 'venues'));
  testWidgets('pricing', (t) => shot(t, InfoRoute(slug: 'pricing'), 'info_pricing'));
  testWidgets('get started', (t) => shot(t, AuthRoute(mode: AuthMode.getStarted), 'auth_get_started'));
}
