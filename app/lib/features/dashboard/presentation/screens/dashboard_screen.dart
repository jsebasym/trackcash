import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_providers.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../data/dashboard_local_datasource.dart';

final _dashboardDatasourceProvider = Provider<DashboardLocalDatasource>((ref) {
  return DashboardLocalDatasource(ref.watch(appDatabaseProvider));
});

/// Pantalla principal y analítica financiera local (RF-43).
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsStream = ref
        .watch(_dashboardDatasourceProvider)
        .watchActiveAccounts();

    return Scaffold(
      appBar: AppBar(title: const Text('CashTrack')),
      body: StreamBuilder(
        stream: accountsStream,
        builder: (context, snapshot) {
          final accounts = snapshot.data ?? [];
          final totalBalance = accounts.fold<int>(
            0,
            (sum, account) => sum + account.saldoActual,
          );

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Balance global disponible',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        CurrencyFormatter.formatCop(totalBalance),
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Cuentas activas (${accounts.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...accounts.map(
                (account) => Card(
                  child: ListTile(
                    leading: Icon(
                      account.tipoCuenta == 'EFECTIVO'
                          ? Icons.payments_outlined
                          : Icons.account_balance_outlined,
                    ),
                    title: Text(account.nombre),
                    subtitle: Text(
                      account.entidadBancaria ?? 'Efectivo local',
                    ),
                    trailing: Text(
                      CurrencyFormatter.formatCop(account.saldoActual),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
