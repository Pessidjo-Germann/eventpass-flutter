import 'package:eventpass_poc/core/settings/settings_repository.dart';
import 'package:intl/intl.dart';

abstract final class MoneyFormatter {
  static final NumberFormat _grouped = NumberFormat('#,##0', 'en_US');

  static String format(num amount, Currency currency) {
    final digits = _grouped.format(amount).replaceAll(',', ' ');
    return '${currency.symbol}$digits';
  }

  static String from(num amount, Currency currency) => 'From ${format(amount, currency)}';
}
