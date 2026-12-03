import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/formatting/money_formatter.dart';
import 'package:eventpass_poc/core/settings/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';

const nbsp = '\u00A0';

void main() {
  group('MoneyFormatter', () {
    test('groups thousands with a non-breaking space like the reference', () {
      expect(MoneyFormatter.from(2000, Currency.jmd), 'From J\$2${nbsp}000');
    });

    test('uses the selected currency symbol', () {
      expect(MoneyFormatter.format(12000, Currency.usd), 'US\$12${nbsp}000');
    });
  });

  group('EventDateFormatter', () {
    test('formats a multi-day range', () {
      expect(
        EventDateFormatter.range(DateTime(2026, 12, 6), DateTime(2026, 12, 27)),
        'Sun, Dec 6, 2026 — Sun, Dec 27, 2026',
      );
    });

    test('formats a single date with time', () {
      expect(
        EventDateFormatter.single(DateTime(2026, 11, 27, 21)),
        'Friday, November 27, 2026 @ 9:00 PM',
      );
    });

    test('collapses a same-day range to a single date', () {
      final d = DateTime(2026, 11, 27, 21);
      expect(EventDateFormatter.range(d, d.add(const Duration(hours: 2))), EventDateFormatter.single(d));
    });
  });
}
