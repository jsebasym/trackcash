import 'package:flutter/material.dart';

import '../../../../core/theme/app_design_system.dart';

/// Pantalla de historial y gestión de movimientos financieros.
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Transacciones')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.pageMargin),
          child: Text(
            'Historial de ingresos, egresos, transferencias y reembolsos.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}
