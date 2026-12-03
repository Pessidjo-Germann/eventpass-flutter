import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

Future<void> _openCommunity(WidgetTester tester) async {
  usePhoneViewport(tester);
  await tester.pumpWidget(routedApp(await buildSettingsCubit()));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Community').last);
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpTestDependencies);

  testWidgets('shows galleries and the monthly leaderboard', (tester) async {
    await _openCommunity(tester);
    expect(find.text('Event Galleries'), findsOneWidget);
    expect(find.textContaining('Neon Riddim Night'), findsWidgets);
    await scrollTo(tester, find.text('Top Contributors'));
    expect(find.text('Leading the community this month'), findsOneWidget);
    await scrollTo(tester, find.text('Harbour Collective'));
    expect(find.text('Founding Promoter'), findsNWidgets(3));
  });

  testWidgets('All Time switches the leaderboard', (tester) async {
    await _openCommunity(tester);
    await scrollTo(tester, find.text('All Time'));
    await tester.tap(find.text('All Time'));
    await tester.pumpAndSettle();
    expect(find.text('Leading the community of all time'), findsOneWidget);
    await scrollTo(tester, find.text('Coastline Crew'));
    expect(find.text('5'), findsOneWidget);
  });
}
