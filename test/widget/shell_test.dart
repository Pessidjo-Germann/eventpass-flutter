import 'package:eventpass_poc/features/community/presentation/pages/community_page.dart';
import 'package:eventpass_poc/features/discover/presentation/pages/discover_page.dart';
import 'package:eventpass_poc/features/static_pages/presentation/info_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('starts on Discover without back button', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverPage), findsOneWidget);
    expect(find.byTooltip('Back'), findsNothing);
  });

  testWidgets('bottom nav switches to Community with a back arrow', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Community').last);
    await tester.pumpAndSettle();
    expect(find.byType(CommunityPage), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverPage), findsOneWidget);
  });

  testWidgets('drawer lists all destinations and opens an info page', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    for (final label in [
      'Venues',
      'Promoters',
      'Pricing',
      'Why Use Us',
      'About',
      'Support',
      'Contact Us',
      'Sign In',
      'Get Started',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    await tester.tap(find.text('Pricing'));
    await tester.pumpAndSettle();
    expect(find.byType(InfoPage), findsOneWidget);
    expect(find.text('Pricing'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverPage), findsOneWidget);
  });

  testWidgets('drawer theme picker switches to dark and updates the pill', (tester) async {
    usePhoneViewport(tester);
    final cubit = await buildSettingsCubit();
    await tester.pumpWidget(routedApp(cubit));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Light'), findsOneWidget);
    await tester.tap(find.text('Theme'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(cubit.state.themeMode, ThemeMode.dark);
    expect(find.text('Dark'), findsOneWidget);
  });

  testWidgets('drawer currency picker switches to USD', (tester) async {
    usePhoneViewport(tester);
    final cubit = await buildSettingsCubit();
    await tester.pumpWidget(routedApp(cubit));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Currency'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USD'));
    await tester.pumpAndSettle();
    expect(find.text('USD'), findsOneWidget);
  });
}
