import 'package:intl/intl.dart';

/// Formateador de moneda en Pesos Colombianos (COP) según RF-23:
/// símbolo "$", separador de miles con "." y sin decimales obligatorios.
class CurrencyFormatter {
  CurrencyFormatter._();

  static final NumberFormat _copFormatter = NumberFormat.currency(
    locale: 'es_CO',
    symbol: r'$',
    decimalDigits: 0,
  );

  static String formatCop(int amount) {
    return _copFormatter.format(amount).replaceAll('\u00A0', ' ').trim();
  }
}
