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

  /// Convierte un texto ingresado por el usuario a centavos/pesos enteros.
  ///
  /// Acepta separadores de miles con punto o coma y descarta cualquier
  /// símbolo de moneda. Devuelve `null` si no hay un número válido.
  static int? parseCop(String raw) {
    final limpio = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (limpio.isEmpty) return null;
    return int.tryParse(limpio);
  }
}
