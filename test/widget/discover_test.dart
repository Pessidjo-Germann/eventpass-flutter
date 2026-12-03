import 'package:eventpass_poc/ui/widgets/discover/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

Future<void> _open(WidgetTester tester) async {
  usePhoneViewport(tester);
  await tester.pumpWidget(routedApp(await buildSettingsCubit()));
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpTestDependencies);

  testWidgets('shows upcoming events with count', (tester) async {
    await _open(tester);
    await scrollTo(tester, find.text('Upcoming Events'));
    expect(find.text('6 events found'), findsOneWidget);
    expect(find.text('Sunset Cinema at the Bay'), findsOneWidget);
  });

  testWidgets('search narrows results and reset restores them', (tester) async {
    await _open(tester);
    await scrollTo(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'nomatch');
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('No events match your filters'));
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    await scrollTo(tester, find.text('6 events found'));
    expect(find.text('6 events found'), findsOneWidget);
  });

  testWidgets('featured chip filters the list', (tester) async {
    await _open(tester);
    await scrollTo(tester, find.text('Featured'));
    await tester.tap(find.text('Featured').first);
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    await scrollTo(tester, find.text('3 events found'));
    expect(find.text('3 events found'), findsOneWidget);
  });

  testWidgets('switching currency updates prices', (tester) async {
    await _open(tester);
    await scrollTo(tester, find.byType(EventCard));
    expect(find.text(r'From J$2 000'), findsOneWidget);
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Currency'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USD'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(20, 400));
    await tester.pumpAndSettle();
    expect(find.text(r'From US$13'), findsOneWidget);
  });

  testWidgets('shows featured promoters and past events', (tester) async {
    await _open(tester);
    await scrollTo(tester, find.text('Featured Promoters'));
    expect(find.text('@bluereefja'), findsOneWidget);
    await scrollTo(tester, find.text('Concluded'));
    expect(find.text('Past Events'), findsOneWidget);
  });
}
