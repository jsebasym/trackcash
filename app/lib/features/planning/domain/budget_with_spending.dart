/// Presupuesto mensual enriquecido con su gasto real calculado.
///
/// Los valores monetarios están en COP enteros (MER §1).
class BudgetWithSpending {
  const BudgetWithSpending({
    required this.id,
    required this.categoriaId,
    required this.categoriaNombre,
    required this.mes,
    required this.anio,
    required this.montoLimite,
    required this.montoGastado,
    required this.montoReembolsado,
    this.categoriaColor,
    this.categoriaIcono,
    this.heredadoDeId,
  });

  final int id;
  final int categoriaId;
  final String categoriaNombre;
  final int mes;
  final int anio;
  final int montoLimite;
  final int montoGastado;
  final int montoReembolsado;
  final String? categoriaColor;
  final String? categoriaIcono;
  final int? heredadoDeId;

  /// Gasto neto del mes: egresos menos reembolsos (RF-21).
  int get gastoNeto {
    final neto = montoGastado - montoReembolsado;
    return neto < 0 ? 0 : neto;
  }

  int get disponible {
    final restante = montoLimite - gastoNeto;
    return restante < 0 ? 0 : restante;
  }

  /// Porcentaje utilizado como fracción entre 0 y 1.
  double get porcentajeUsado {
    if (montoLimite <= 0) return 0;
    return (gastoNeto / montoLimite).clamp(0.0, 1.0).toDouble();
  }

  /// Valor sin truncar (puede superar 1.0 cuando el presupuesto se excede).
  double get porcentajeReal {
    if (montoLimite <= 0) return 0;
    return gastoNeto / montoLimite;
  }

  bool get excedido => gastoNeto > montoLimite;

  BudgetWithSpending copyWith({int? montoLimite}) {
    return BudgetWithSpending(
      id: id,
      categoriaId: categoriaId,
      categoriaNombre: categoriaNombre,
      mes: mes,
      anio: anio,
      montoLimite: montoLimite ?? this.montoLimite,
      montoGastado: montoGastado,
      montoReembolsado: montoReembolsado,
      categoriaColor: categoriaColor,
      categoriaIcono: categoriaIcono,
      heredadoDeId: heredadoDeId,
    );
  }
}

/// Agregado de todos los presupuestos de un mes.
class BudgetsSummary {
  const BudgetsSummary({
    required this.totalLimite,
    required this.totalGastado,
    required this.count,
  });

  final int totalLimite;
  final int totalGastado;
  final int count;

  factory BudgetsSummary.fromBudgets(Iterable<BudgetWithSpending> budgets) {
    return BudgetsSummary(
      totalLimite: budgets.fold<int>(
        0,
        (sum, budget) => sum + budget.montoLimite,
      ),
      totalGastado: budgets.fold<int>(
        0,
        (sum, budget) => sum + budget.gastoNeto,
      ),
      count: budgets.length,
    );
  }

  double get porcentajeUsado {
    if (totalLimite <= 0) return 0;
    return (totalGastado / totalLimite).clamp(0.0, 1.0).toDouble();
  }
}
