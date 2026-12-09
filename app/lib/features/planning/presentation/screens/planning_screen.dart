import 'package:flutter/material.dart';

import '../../../../core/theme/app_design_system.dart';
import '../widgets/budgets_view.dart';
import '../widgets/debts_view.dart';
import '../widgets/goals_view.dart';

/// Hub de Planeación Financiera con 3 vistas: Presupuestos, Metas y Deudas.
class PlanningScreen extends StatelessWidget {
  const PlanningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Planeación'),
          bottom: TabBar(
            labelColor: colors.primary,
            unselectedLabelColor: colors.onSurfaceVariant,
            indicatorColor: colors.primary,
            dividerColor: colors.outlineVariant,
            tabs: const [
              Tab(text: 'Presupuestos'),
              Tab(text: 'Metas'),
              Tab(text: 'Deudas'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            BudgetsView(),
            GoalsView(),
            DebtsView(),
          ],
        ),
      ),
    );
  }
}
