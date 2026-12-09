import '../../../core/database/app_database.dart';

/// Extensiones de presentación para las metas de ahorro.
extension MetaAhorroRowX on MetaAhorroRow {
  bool get estaActiva => estado == 'ACTIVA';

  bool get estaArchivada => estado == 'ARCHIVADA';

  /// Progreso como fracción entre 0 y 1.
  double get porcentajeCompletado {
    if (montoObjetivo <= 0) return 0;
    return (montoActual / montoObjetivo).clamp(0.0, 1.0).toDouble();
  }

  /// Progreso sin truncar, útil para mostrar el excedente.
  double get porcentajeReal {
    if (montoObjetivo <= 0) return 0;
    return montoActual / montoObjetivo;
  }

  int get montoFaltante {
    final faltante = montoObjetivo - montoActual;
    return faltante < 0 ? 0 : faltante;
  }

  bool get completada =>
      estado == 'COMPLETADA' ||
      (montoObjetivo > 0 && montoActual >= montoObjetivo);

  int? get diasRestantes {
    final limite = fechaLimite;
    if (limite == null) return null;
    final hoy = DateTime.now();
    final inicioHoy = DateTime(hoy.year, hoy.month, hoy.day);
    final inicioLimite = DateTime(limite.year, limite.month, limite.day);
    return inicioLimite.difference(inicioHoy).inDays;
  }

  bool get vencida {
    final dias = diasRestantes;
    return dias != null && dias < 0 && !completada;
  }
}

/// Resumen agregado de las metas de ahorro activas.
class GoalsSummary {
  const GoalsSummary({
    required this.totalObjetivo,
    required this.totalAhorrado,
    required this.completadas,
    required this.activas,
  });

  final int totalObjetivo;
  final int totalAhorrado;
  final int completadas;
  final int activas;

  factory GoalsSummary.fromGoals(Iterable<MetaAhorroRow> goals) {
    var objetivo = 0;
    var ahorrado = 0;
    var completadas = 0;
    var activas = 0;
    for (final meta in goals) {
      objetivo += meta.montoObjetivo;
      ahorrado += meta.montoActual;
      if (meta.completada) {
        completadas++;
      }
      if (meta.estado == 'ACTIVA') activas++;
    }
    return GoalsSummary(
      totalObjetivo: objetivo,
      totalAhorrado: ahorrado,
      completadas: completadas,
      activas: activas,
    );
  }

  double get porcentaje {
    if (totalObjetivo <= 0) return 0;
    return (totalAhorrado / totalObjetivo).clamp(0.0, 1.0).toDouble();
  }
}
