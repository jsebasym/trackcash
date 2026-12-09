import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_design_system.dart';
import '../providers/planning_providers.dart';
import '../widgets/add_planning_sheet.dart';
import '../widgets/budgets_view.dart';
import '../widgets/debts_view.dart';
import '../widgets/goals_view.dart';

/// Hub de Planeación Financiera con 3 vistas: Presupuestos, Metas y Deudas.
class PlanningScreen extends ConsumerStatefulWidget {
  const PlanningScreen({super.key});

  @override
  ConsumerState<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends ConsumerState<PlanningScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _abrirCreacion() async {
    final entity = switch (_tabController.index) {
      1 => PlanningEntity.goal,
      2 => PlanningEntity.debt,
      _ => PlanningEntity.budget,
    };
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPlanningSheet(
        initialEntity: entity,
        month: ref.read(selectedMonthProvider),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planeación'),
        actions: [
          IconButton(
            onPressed: _abrirCreacion,
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: 'Agregar',
          ),
          const SizedBox(width: AppSpacing.gutterSm),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: colors.primary,
          unselectedLabelColor: colors.onSurfaceVariant,
          indicatorColor: colors.primary,
          dividerColor: colors.outlineVariant,
          tabs: const [
            Tab(
              icon: Icon(Icons.pie_chart_outline_rounded),
              text: 'Presupuestos',
            ),
            Tab(icon: Icon(Icons.flag_outlined), text: 'Metas'),
            Tab(icon: Icon(Icons.account_balance_outlined), text: 'Deudas'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [BudgetsView(), GoalsView(), DebtsView()],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirCreacion,
        tooltip: 'Crear',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
