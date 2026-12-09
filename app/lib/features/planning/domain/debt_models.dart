import '../../../core/database/app_database.dart';

/// Extensiones de presentación para las deudas propias y de terceros.
extension DeudaRowX on DeudaRow {
  bool get esPorPagar => tipoDeuda == 'POR_PAGAR';

  bool get esPorCobrar => tipoDeuda == 'POR_COBRAR';

  bool get estaActiva => estado == 'ACTIVA';

  bool get saldada => estado == 'SALDADA' || montoRestante <= 0;

  int get montoAbonado =>
      (montoInicial - montoRestante).clamp(0, montoInicial).toInt();

  /// Progreso de pago como fracción entre 0 y 1.
  double get porcentajePagado {
    if (montoInicial <= 0) return 0;
    return (montoAbonado / montoInicial).clamp(0.0, 1.0).toDouble();
  }

  String get tipoLabel => esPorPagar ? 'Por pagar' : 'Por cobrar';

  int? get diasParaVencimiento {
    final vencimiento = fechaVencimiento;
    if (vencimiento == null) return null;
    final hoy = DateTime.now();
    final inicioHoy = DateTime(hoy.year, hoy.month, hoy.day);
    final inicioVencimiento = DateTime(
      vencimiento.year,
      vencimiento.month,
      vencimiento.day,
    );
    return inicioVencimiento.difference(inicioHoy).inDays;
  }

  bool get vencida {
    final dias = diasParaVencimiento;
    return dias != null && dias < 0 && estaActiva;
  }
}

/// Resumen agregado de deudas activas.
class DebtsSummary {
  const DebtsSummary({
    required this.totalPorPagar,
    required this.totalPorCobrar,
    required this.activas,
    required this.saldadas,
  });

  final int totalPorPagar;
  final int totalPorCobrar;
  final int activas;
  final int saldadas;

  factory DebtsSummary.fromDebts(Iterable<DeudaRow> debts) {
    var porPagar = 0;
    var porCobrar = 0;
    var activas = 0;
    var saldadas = 0;
    for (final deuda in debts) {
      if (deuda.estaActiva) {
        if (deuda.esPorPagar) {
          porPagar += deuda.montoRestante;
        } else {
          porCobrar += deuda.montoRestante;
        }
        activas++;
      } else {
        saldadas++;
      }
    }
    return DebtsSummary(
      totalPorPagar: porPagar,
      totalPorCobrar: porCobrar,
      activas: activas,
      saldadas: saldadas,
    );
  }

  int get balanceNeto => totalPorCobrar - totalPorPagar;
}
