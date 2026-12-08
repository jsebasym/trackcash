/// Resumen financiero principal mostrado en el Dashboard (RF-43).
class DashboardSummary {
  const DashboardSummary({
    required this.availableBalance,
    required this.monthlyExpenses,
    required this.previousMonthExpenses,
  });

  final int availableBalance;
  final int monthlyExpenses;
  final int previousMonthExpenses;
}
