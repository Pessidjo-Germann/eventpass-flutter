import 'package:eventpass_poc/app/app.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized()
    ..framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  Future<void> pause(WidgetTester tester, [int ms = 900]) async {
    await Future<void>.delayed(Duration(milliseconds: ms));
    await tester.pumpAndSettle();
  }

  Finder vertical() => find
      .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
      .hitTestable()
      .first;

  Future<void> scroll(WidgetTester tester, double dy, {int ms = 1100}) async {
    final rect = tester.getRect(vertical());
    await tester.timedDragFrom(
      Offset(rect.left + 6, rect.center.dy + dy / 2),
      Offset(0, -dy),
      Duration(milliseconds: ms),
    );
    await pause(tester, 500);
  }

  Future<void> scrollUntil(WidgetTester tester, Finder target, {double step = 260}) async {
    for (var i = 0; i < 30 && target.evaluate().isEmpty; i++) {
      await scroll(tester, step, ms: 700);
    }
    await Scrollable.ensureVisible(
      tester.element(target.first),
      alignment: 0.4,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
    await pause(tester, 500);
  }

  Future<void> tap(WidgetTester tester, Finder target, {int after = 900}) async {
    await tester.tap(target.hitTestable().first);
    await pause(tester, after);
  }

  Future<void> swipeLeft(WidgetTester tester, Finder target, {double dx = 280}) async {
    await tester.timedDrag(target.first, Offset(-dx, 0), const Duration(milliseconds: 700));
    await pause(tester, 700);
  }

  Future<void> typeSlowly(WidgetTester tester, Finder field, String text) async {
    for (var i = 1; i <= text.length; i++) {
      await tester.enterText(field, text.substring(0, i));
      await tester.pump(const Duration(milliseconds: 160));
      await Future<void>.delayed(const Duration(milliseconds: 160));
    }
    await pause(tester, 1200);
  }

  testWidgets('EventPass demo tour', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await configureDependencies();
    await tester.pumpWidget(const EventPassApp());
    await pause(tester, 3500);

    await swipeLeft(tester, find.byType(PageView));
    await swipeLeft(tester, find.byType(PageView));
    await pause(tester, 600);

    await scrollUntil(tester, find.byType(TextField));
    await tap(tester, find.byType(TextField), after: 300);
    await typeSlowly(tester, find.byType(TextField), 'jazz');
    await scrollUntil(tester, find.text('Upcoming Events'));
    await pause(tester, 1200);
    await tester.enterText(find.byType(TextField), '');
    FocusManager.instance.primaryFocus?.unfocus();
    await pause(tester);

    await tap(tester, find.text('Featured'), after: 1400);
    await tap(tester, find.text('Featured'));

    await scrollUntil(tester, find.text('Get Tickets'));
    await swipeLeft(tester, find.text('Get Tickets'), dx: 260);
    await swipeLeft(tester, find.text('Get Tickets'), dx: -260);

    await scroll(tester, 520);
    await scroll(tester, 520);
    await pause(tester);
    await scroll(tester, -1400, ms: 1000);

    await scrollUntil(tester, find.text('Get Tickets'));
    await tap(tester, find.text('Get Tickets'), after: 1500);

    await scroll(tester, 420);
    await scrollUntil(tester, find.byTooltip('Increase General Admission tickets'));
    await tap(tester, find.byTooltip('Increase General Admission tickets'), after: 500);
    await tap(tester, find.byTooltip('Increase General Admission tickets'), after: 500);
    await tap(tester, find.byTooltip('Increase VIP tickets'), after: 1000);
    await tap(tester, find.text('Add to Cart'), after: 1600);

    await tap(tester, find.byTooltip('Cart'), after: 1800);
    await tap(tester, find.text('Checkout'), after: 1500);
    await tap(tester, find.text('Confirm purchase'), after: 2500);
    await scroll(tester, 500);
    await pause(tester, 1200);
    await scroll(tester, -500);

    await tap(tester, find.byTooltip('Back'), after: 1200);
    await tap(tester, find.byTooltip('Back'), after: 1200);

    await tap(tester, find.byTooltip('Menu'), after: 1500);
    await tap(tester, find.text('Theme'), after: 1000);
    await tap(tester, find.text('Dark'), after: 1200);
    await tap(
      tester,
      find.descendant(of: find.byType(Drawer), matching: find.byType(EpCircleIconButton)),
      after: 1200,
    );
    await scroll(tester, -3000, ms: 900);
    await pause(tester, 800);
    await scroll(tester, 600);
    await scroll(tester, -600);

    await tap(tester, find.text('Community').last, after: 1800);
    await scrollUntil(tester, find.text('All Time'));
    await tap(tester, find.text('All Time'), after: 1800);
    await tap(tester, find.text('This Month'), after: 1500);

    await tap(tester, find.byTooltip('Menu'), after: 1200);
    await tap(tester, find.text('Theme'));
    await tap(tester, find.text('Light'), after: 1000);
    await tap(
      tester,
      find.descendant(of: find.byType(Drawer), matching: find.byType(EpCircleIconButton)),
      after: 1000,
    );
    await tap(tester, find.text('Discover').last, after: 2500);

    expect(binding, isNotNull);
  });
}
