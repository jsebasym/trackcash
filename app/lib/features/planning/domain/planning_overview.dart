/// Modelo de dominio para el resumen de planificación mensual.
class PlanningOverview {
  const PlanningOverview({
    required this.activeBudgetsCount,
    required this.activeGoalsCount,
    required this.activeDebtsCount,
  });

  final int activeBudgetsCount;
  final int activeGoalsCount;
  final int activeDebtsCount;
}
