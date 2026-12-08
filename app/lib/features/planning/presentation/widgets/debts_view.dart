import 'package:flutter/material.dart';

/// Vista de deudas propias y de terceros con registro de abonos.
class DebtsView extends StatelessWidget {
  const DebtsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Deudas por pagar y por cobrar con abonos vinculados a cuentas.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
