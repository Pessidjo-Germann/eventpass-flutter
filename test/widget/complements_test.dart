import 'package:eventpass_poc/ui/pages/auth_page.dart';
import 'package:eventpass_poc/ui/pages/gallery_page.dart';
import 'package:eventpass_poc/ui/pages/info_page.dart';
import 'package:eventpass_poc/ui/pages/promoter_page.dart';
import 'package:eventpass_poc/ui/pages/promoters_page.dart';
import 'package:eventpass_poc/ui/pages/venues_page.dart';
import 'package:eventpass_poc/ui/widgets/community/gallery_tile.dart';
import 'package:eventpass_poc/ui/widgets/discover/promoter_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUp(setUpTestDependencies);

  Future<void> start(WidgetTester tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
  }

  Future<void> openMenu(WidgetTester tester, String label) async {
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('promoters list opens a profile with its events', (tester) async {
    await start(tester);
    await openMenu(tester, 'Promoters');
    expect(find.byType(PromotersPage), findsOneWidget);
    expect(find.text('4 promoters'), findsOneWidget);
    await tester.tap(find.widgetWithText(PromoterCard, 'Blue Reef Events'));
    await tester.pumpAndSettle();
    expect(find.byType(PromoterPage), findsOneWidget);
    expect(find.text('@bluereefja'), findsOneWidget);
    expect(find.text('Sunset Cinema at the Bay'), findsOneWidget);
  });

  testWidgets('featured promoter card on Discover opens the profile', (tester) async {
    await start(tester);
    await scrollTo(tester, find.byType(PromoterCard));
    await tester.tap(find.byType(PromoterCard).first);
    await tester.pumpAndSettle();
    expect(find.byType(PromoterPage), findsOneWidget);
  });

  testWidgets('gallery tile opens the gallery grid', (tester) async {
    await start(tester);
    await tester.tap(find.text('Community').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(GalleryTile).first);
    await tester.pumpAndSettle();
    expect(find.byType(GalleryPage), findsOneWidget);
    expect(find.text('Add Photos'), findsOneWidget);
  });

  testWidgets('venues groups events by venue', (tester) async {
    await start(tester);
    await openMenu(tester, 'Venues');
    expect(find.byType(VenuesPage), findsOneWidget);
    expect(find.text('Skyline Club'), findsOneWidget);
  });

  testWidgets('static pages share one template', (tester) async {
    await start(tester);
    for (final label in ['Why Use Us', 'About', 'Support', 'Contact Us']) {
      await openMenu(tester, label);
      expect(find.byType(InfoPage), findsOneWidget);
      expect(find.text(label), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('sign in validates and switches to get started', (tester) async {
    await start(tester);
    await openMenu(tester, 'Sign In');
    expect(find.byType(AuthPage), findsOneWidget);
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(0), 'jane@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();
    expect(find.text('Accounts are not available in this demo.'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);
  });
}
