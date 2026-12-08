import 'package:flutter/material.dart';

import '../widgets/budgets_view.dart';
import '../widgets/debts_view.dart';
import '../widgets/goals_view.dart';

/// Hub de Planificación Financiera con 3 vistas: Presupuestos, Metas y Deudas.
class PlanningScreen extends StatelessWidget {
  const PlanningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Planificación'),
          bottom: const TabBar(
            tabs: [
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
