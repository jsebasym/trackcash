import 'package:flutter/material.dart';

/// Vista de presupuestos mensuales por categoría y herencia automática.
class BudgetsView extends StatelessWidget {
  const BudgetsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Presupuestos mensuales por categoría (alertas al 80% y 100%).',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
