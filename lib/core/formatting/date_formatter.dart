import 'package:intl/intl.dart';

abstract final class EventDateFormatter {
  static final DateFormat _short = DateFormat('EEE, MMM d, y', 'en_US');
  static final DateFormat _long = DateFormat('EEEE, MMMM d, y', 'en_US');
  static final DateFormat _time = DateFormat('h:mm a', 'en_US');
  static final DateFormat _day = DateFormat('MMM d', 'en_US');

  static String range(DateTime start, DateTime end) {
    final sameDay = start.year == end.year && start.month == end.month && start.day == end.day;
    if (sameDay) return single(start);
    return '${_short.format(start)} — ${_short.format(end)}';
  }

  static String shortDay(DateTime date) => _day.format(date);

  static String single(DateTime date) => '${_long.format(date)} @ ${_time.format(date)}';
}
