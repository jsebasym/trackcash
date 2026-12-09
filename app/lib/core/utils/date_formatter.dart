import 'package:intl/intl.dart';

/// Utilidades de formato de fecha y hora en español.
class DateFormatter {
  DateFormatter._();

  static final DateFormat _shortDate = DateFormat('dd/MM/yyyy', 'es_CO');
  static final DateFormat _dayMonth = DateFormat('d MMM', 'es_CO');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy', 'es_CO');

  static String formatShort(DateTime date) => _shortDate.format(date);

  static String formatDayMonth(DateTime date) => _dayMonth.format(date);

  static String formatMonthYear(DateTime date) => _monthYear.format(date);
}
