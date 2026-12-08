import 'package:flutter/material.dart';

/// Vista de metas de ahorro con seguimiento de progreso e hitos.
class GoalsView extends StatelessWidget {
  const GoalsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Metas de ahorro personales (alertas al 50%, 80% y 100%).',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
