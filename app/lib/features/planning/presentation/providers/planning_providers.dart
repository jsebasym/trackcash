import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/budgets_local_datasource.dart';
import '../../data/debts_local_datasource.dart';
import '../../data/goals_local_datasource.dart';
import '../../domain/budget_with_spending.dart';
import '../../domain/debt_models.dart';
import '../../domain/goal_models.dart';

// ── Fuentes de datos ─────────────────────────────────────────────────────────

final budgetsLocalDatasourceProvider = Provider<BudgetsLocalDatasource>((ref) {
  return BudgetsLocalDatasource(ref.watch(appDatabaseProvider));
});

final goalsLocalDatasourceProvider = Provider<GoalsLocalDatasource>((ref) {
  return GoalsLocalDatasource(ref.watch(appDatabaseProvider));
});

final debtsLocalDatasourceProvider = Provider<DebtsLocalDatasource>((ref) {
  return DebtsLocalDatasource(ref.watch(appDatabaseProvider));
});

// ── Mes seleccionado ─────────────────────────────────────────────────────────

class SelectedMonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void setMonth(DateTime month) {
    state = DateTime(month.year, month.month);
  }

  void previousMonth() => setMonth(DateTime(state.year, state.month - 1));

  void nextMonth() => setMonth(DateTime(state.year, state.month + 1));

  void currentMonth() => setMonth(DateTime.now());
}

/// Mes activo de la vista de presupuestos.
final selectedMonthProvider = NotifierProvider<SelectedMonthNotifier, DateTime>(
  SelectedMonthNotifier.new,
);

// ── Presupuestos ─────────────────────────────────────────────────────────────

/// Presupuestos del mes con su gasto real calculado.
final budgetsForMonthProvider = StreamProvider.autoDispose
    .family<List<BudgetWithSpending>, DateTime>((ref, month) {
      return ref
          .watch(budgetsLocalDatasourceProvider)
          .watchBudgetsWithSpending(month.month, month.year);
    });

/// Presupuestos del mes actualmente seleccionado.
final currentBudgetsProvider =
    Provider.autoDispose<AsyncValue<List<BudgetWithSpending>>>((ref) {
      final month = ref.watch(selectedMonthProvider);
      return ref.watch(budgetsForMonthProvider(month));
    });

final budgetsSummaryProvider = Provider.autoDispose
    .family<BudgetsSummary, DateTime>((ref, month) {
      final budgets =
          ref.watch(budgetsForMonthProvider(month)).asData?.value ?? const [];
      return BudgetsSummary.fromBudgets(budgets);
    });

/// Presupuestos con consumo mayor o igual al 80 % (alertas RF-19).
final budgetAlertsProvider = StreamProvider.autoDispose
    .family<List<BudgetWithSpending>, DateTime>((ref, month) {
      return ref
          .watch(budgetsLocalDatasourceProvider)
          .watchBudgetAlerts(month.month, month.year);
    });

// ── Metas ────────────────────────────────────────────────────────────────────

final activeGoalsProvider = StreamProvider.autoDispose<List<MetaAhorroRow>>((
  ref,
) {
  return ref.watch(goalsLocalDatasourceProvider).watchGoals();
});

final allGoalsProvider = StreamProvider.autoDispose<List<MetaAhorroRow>>((ref) {
  return ref.watch(goalsLocalDatasourceProvider).watchAllGoals();
});

final goalByIdProvider = StreamProvider.autoDispose.family<MetaAhorroRow?, int>(
  (ref, id) {
    return ref.watch(goalsLocalDatasourceProvider).watchGoalById(id);
  },
);

final goalMovementsProvider = StreamProvider.autoDispose
    .family<List<TransaccionRow>, int>((ref, id) {
      return ref.watch(goalsLocalDatasourceProvider).watchGoalMovements(id);
    });

final goalsSummaryProvider = Provider.autoDispose<GoalsSummary>((ref) {
  final goals = ref.watch(allGoalsProvider).asData?.value ?? const [];
  return GoalsSummary.fromGoals(goals);
});

// ── Deudas ───────────────────────────────────────────────────────────────────

final activeDebtsProvider = StreamProvider.autoDispose<List<DeudaRow>>((ref) {
  return ref.watch(debtsLocalDatasourceProvider).watchDebts();
});

final allDebtsProvider = StreamProvider.autoDispose<List<DeudaRow>>((ref) {
  return ref.watch(debtsLocalDatasourceProvider).watchAllDebts();
});

final debtsPorPagarProvider = StreamProvider.autoDispose<List<DeudaRow>>((ref) {
  return ref.watch(debtsLocalDatasourceProvider).watchDebtsByType('POR_PAGAR');
});

final debtsPorCobrarProvider = StreamProvider.autoDispose<List<DeudaRow>>((
  ref,
) {
  return ref.watch(debtsLocalDatasourceProvider).watchDebtsByType('POR_COBRAR');
});

final debtByIdProvider = StreamProvider.autoDispose.family<DeudaRow?, int>((
  ref,
  id,
) {
  return ref.watch(debtsLocalDatasourceProvider).watchDebtById(id);
});

final debtPaymentsProvider = StreamProvider.autoDispose
    .family<List<TransaccionRow>, int>((ref, id) {
      return ref.watch(debtsLocalDatasourceProvider).watchDebtPayments(id);
    });

final debtsSummaryProvider = Provider.autoDispose<DebtsSummary>((ref) {
  final debts = ref.watch(allDebtsProvider).asData?.value ?? const [];
  return DebtsSummary.fromDebts(debts);
});
