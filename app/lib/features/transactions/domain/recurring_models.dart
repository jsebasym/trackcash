import '../../../core/database/app_database.dart';

/// Frecuencias válidas de una transacción recurrente (MER §3.7).
class RecurrenceFrequency {
  RecurrenceFrequency._();

  static const String diaria = 'DIARIA';
  static const String semanal = 'SEMANAL';
  static const String mensual = 'MENSUAL';
  static const String anual = 'ANUAL';

  static const List<String> all = [diaria, semanal, mensual, anual];

  static String label(String value) {
    switch (value) {
      case diaria:
        return 'Diaria';
      case semanal:
        return 'Semanal';
      case mensual:
        return 'Mensual';
      case anual:
        return 'Anual';
      default:
        return value;
    }
  }
}

extension TransaccionRecurrenteRowX on TransaccionRecurrenteRow {
  bool get estaActiva => estado == 'ACTIVA';

  bool get estaPausada => estado == 'PAUSADA';

  bool get finalizada => estado == 'FINALIZADA';

  String get frecuenciaLabel => RecurrenceFrequency.label(frecuencia);

  /// Indica si ya hay una ejecución pendiente de procesar.
  bool get vencida {
    if (!estaActiva) return false;
    return !fechaProximaEjecucion.isAfter(DateTime.now());
  }

  bool get tieneFechaFin => fechaFin != null;
}

/// Agregado de recurrencias por estado.
class RecurringSummary {
  const RecurringSummary({
    required this.activas,
    required this.pausadas,
    required this.finalizadas,
    required this.vencidas,
  });

  final int activas;
  final int pausadas;
  final int finalizadas;
  final int vencidas;

  factory RecurringSummary.fromRecurrences(
    Iterable<TransaccionRecurrenteRow> rows,
  ) {
    var activas = 0;
    var pausadas = 0;
    var finalizadas = 0;
    var vencidas = 0;
    for (final row in rows) {
      if (row.estaActiva) activas++;
      if (row.estaPausada) pausadas++;
      if (row.finalizada) finalizadas++;
      if (row.vencida) vencidas++;
    }
    return RecurringSummary(
      activas: activas,
      pausadas: pausadas,
      finalizadas: finalizadas,
      vencidas: vencidas,
    );
  }
}
