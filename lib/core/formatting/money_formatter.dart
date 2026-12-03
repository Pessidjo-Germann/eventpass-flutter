import 'package:eventpass_poc/data/models/currency.dart';
import 'package:intl/intl.dart';

abstract final class MoneyFormatter {
  static final NumberFormat _grouped = NumberFormat('#,##0', 'en_US');

  static String format(num amount, Currency currency) {
    final digits = _grouped.format(amount).replaceAll(',', '\u00A0');
    return '${currency.symbol}$digits';
  }

  static String from(num amount, Currency currency) => 'From ${format(amount, currency)}';
}
