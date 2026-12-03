@Tags(['golden'])
library;

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

final event = Event(
  id: 'sunset-cinema',
  title: 'Sunset Cinema at the Bay',
  category: 'Arts & Theatre',
  venue: 'The Lookout',
  town: 'Runaway Bay, St. Ann',
  start: DateTime(2026, 12, 5, 19),
  end: DateTime(2026, 12, 26, 23),
  priceFrom: 2000,
  organizer: 'Blue Reef Events',
  organizerVerified: true,
  featured: true,
  listedAt: DateTime(2026, 11, 13),
  recurrence: 'Every Sun',
);

void main() {
  setUpAll(loadAppFonts);
  setUp(setUpTestDependencies);

  Future<void> pumpRoute(WidgetTester tester, PageRouteInfo route) async {
    usePhoneViewport(tester, height: 1500);
    final router = AppRouter();
    await tester.pumpWidget(routedAppWith(await buildSettingsCubit(), router));
    await tester.pumpAndSettle();
    unawaited(router.push(route));
    await tester.pumpAndSettle();
  }

  testWidgets('event detail', (tester) async {
    await pumpRoute(tester, EventDetailRoute(event: event));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/event_detail.png'));
  });

  testWidgets('tickets after checkout', (tester) async {
    final cart = getIt<CartCubit>()
      ..add(event, event.tiers.first, 1)
      ..add(event, event.tiers.last, 1);
    unawaited(cart.checkout());
    await pumpRoute(tester, const TicketsRoute());
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/tickets.png'));
  });
}
