import 'package:eventpass_poc/ui/pages/cart_page.dart';
import 'package:eventpass_poc/ui/pages/event_detail_page.dart';
import 'package:eventpass_poc/ui/pages/tickets_page.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_card.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  setUp(setUpTestDependencies);

  testWidgets('select tickets, checkout and get demo QR tickets', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();

    await scrollTo(tester, find.byType(EventCard));
    await tester.tap(find.text('Get Tickets').first);
    await tester.pumpAndSettle();
    expect(find.byType(EventDetailPage), findsOneWidget);

    await scrollTo(tester, find.byTooltip('Increase General Admission tickets'));
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byTooltip('Increase General Admission tickets'));
      await tester.pumpAndSettle();
    }
    expect(find.textContaining('2 selected'), findsOneWidget);

    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsWidgets);

    await tester.tap(find.byTooltip('Cart'));
    await tester.pumpAndSettle();
    expect(find.byType(CartPage), findsOneWidget);
    expect(find.text('Sunset Cinema at the Bay'), findsOneWidget);

    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm purchase'));
    await tester.pumpAndSettle();

    expect(find.byType(TicketsPage), findsOneWidget);
    expect(find.text('2 tickets'), findsOneWidget);
    expect(find.text('DEMO — not valid for entry'), findsWidgets);
  });

  testWidgets('past events cannot be purchased', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('Concluded'));
    await tester.tap(find.text('Starlight Gala'));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.textContaining('Ticket sales are closed'));
    expect(find.text('Add to Cart'), findsNothing);
  });

  testWidgets('View All Events opens the full list', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(routedApp(await buildSettingsCubit()));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('View All Events'));
    await tester.tap(find.text('View All Events'));
    await tester.pumpAndSettle();
    expect(find.text('All Events'), findsOneWidget);
    expect(find.text('6 events'), findsOneWidget);
  });
}
