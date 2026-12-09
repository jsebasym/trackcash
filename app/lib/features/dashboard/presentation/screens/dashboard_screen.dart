import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../data/dashboard_local_datasource.dart';

final _dashboardDatasourceProvider = Provider<DashboardLocalDatasource>((ref) {
  return DashboardLocalDatasource(ref.watch(appDatabaseProvider));
});

/// Pantalla principal (Inicio) y analítica financiera local (RF-43).
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final accountsStream = ref
        .watch(_dashboardDatasourceProvider)
        .watchActiveAccounts();

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: StreamBuilder(
        stream: accountsStream,
        builder: (context, snapshot) {
          final accounts = snapshot.data ?? [];
          final totalBalance = accounts.fold<int>(
            0,
            (sum, account) => sum + account.saldoActual,
          );

          return ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.gutterLg,
            ),
            children: [
              Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tu saldo disponible',
                        style: AppTypography.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        CurrencyFormatter.formatCop(totalBalance),
                        style: AppTypography.displayLgMobile.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              Text(
                'Cuentas activas (${accounts.length})',
                style: AppTypography.titleMd.copyWith(color: colors.onSurface),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              ...accounts.map(
                (account) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                  child: Card(
                    child: ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                        child: Icon(
                          account.tipoCuenta == 'EFECTIVO'
                              ? Icons.payments_outlined
                              : Icons.account_balance_outlined,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      title: Text(
                        account.nombre,
                        style: AppTypography.titleMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        account.entidadBancaria ?? 'Efectivo local',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      trailing: Text(
                        CurrencyFormatter.formatCop(account.saldoActual),
                        style: AppTypography.titleMd.copyWith(
                          color: colors.onSurface,
                          fontFeatures: AppTypography.tabularFigures,
                        ),
                      ),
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
