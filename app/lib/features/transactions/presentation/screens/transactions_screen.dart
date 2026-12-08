import 'package:flutter/material.dart';

/// Pantalla de historial y gestión de movimientos financieros.
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movimientos')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Historial de ingresos, egresos, transferencias y reembolsos.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
