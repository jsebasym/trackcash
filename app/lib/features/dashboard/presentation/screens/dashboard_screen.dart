import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../accounts/domain/account_models.dart';
import '../../../accounts/presentation/providers/accounts_providers.dart';
import '../../../planning/domain/budget_with_spending.dart';
import '../../../planning/domain/goal_models.dart';
import '../../../planning/presentation/providers/planning_providers.dart';

/// Pantalla principal (Inicio) y analítica financiera local (RF-43).
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final accountsAsync = ref.watch(accountsProvider);
    final summary = ref.watch(accountsSummaryProvider);
    final goalsAsync = ref.watch(allGoalsProvider);
    final goalsSummary = ref.watch(goalsSummaryProvider);
    final now = DateTime.now();
    final month = DateTime(now.year, now.month);
    final budgetsAsync = ref.watch(budgetsForMonthProvider(month));
    final budgetsSummary = ref.watch(budgetsSummaryProvider(month));

    final goals = goalsAsync.asData?.value ?? const <MetaAhorroRow>[];
    final mejorMeta = _mejorMeta(goals);
    final budgets = budgetsAsync.asData?.value ?? const <BudgetWithSpending>[];
    final alertas = budgets.where((b) => b.porcentajeReal >= 0.8).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            onPressed: () => context.push('/transactions/new?tipoId=1'),
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: 'Nuevo movimiento',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(accountsProvider);
          ref.invalidate(allGoalsProvider);
          ref.invalidate(budgetsForMonthProvider(month));
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            AppSpacing.section,
          ),
          children: [
            Card(
              color: colors.surfaceContainerLow,
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.gutterXl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Balance disponible en cuentas',
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Text(
                          CurrencyFormatter.formatCop(summary.totalBalance),
                          style: AppTypography.displayLgMobile.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterXs),
                        Text(
                          summary.activeCount == 1
                              ? '1 cuenta activa'
                              : '${summary.activeCount} cuentas activas',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  accountsAsync.when(
                    data: (accounts) {
                      final activas = accounts
                          .where((a) => a.esActiva)
                          .toList();
                      return ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterLg,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          AppSpacing.gutterSm,
                          0,
                          AppSpacing.gutterSm,
                          AppSpacing.gutterSm,
                        ),
                        shape: const Border(),
                        collapsedShape: const Border(),
                        iconColor: colors.primary,
                        collapsedIconColor: colors.onSurfaceVariant,
                        leading: Icon(
                          Icons.account_balance_wallet_outlined,
                          color: colors.primary,
                        ),
                        title: Text(
                          'Balance por cuenta',
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          activas.isEmpty
                              ? 'Sin cuentas activas'
                              : 'Toca para ver el saldo de cada cuenta',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        children: [
                          if (activas.isEmpty)
                            Padding(
                              padding: const EdgeInsets.all(
                                AppSpacing.gutterLg,
                              ),
                              child: Text(
                                'No hay cuentas activas.',
                                style: AppTypography.bodySm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            )
                          else
                            ...activas.map(
                              (account) => _CuentaBalanceTile(account: account),
                            ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: () =>
                                  context.push('/options/accounts'),
                              icon: const Icon(Icons.tune_rounded, size: 18),
                              label: const Text('Administrar cuentas'),
                            ),
                          ),
                        ],
                      );
                    },
                    loading: () => const Padding(
                      padding: EdgeInsets.all(AppSpacing.gutterLg),
                      child: LinearProgressIndicator(),
                    ),
                    error: (error, _) => Padding(
                      padding: const EdgeInsets.all(AppSpacing.gutterLg),
                      child: Text('Error al cargar cuentas: $error'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            Row(
              children: [
                Expanded(
                  child: _AccionRapida(
                    icon: Icons.trending_up_rounded,
                    label: 'Ingreso',
                    color: context.semanticColors.success,
                    onTap: () => context.push('/transactions/new?tipoId=1'),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: _AccionRapida(
                    icon: Icons.trending_down_rounded,
                    label: 'Egreso',
                    color: colors.error,
                    onTap: () => context.push('/transactions/new?tipoId=2'),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: _AccionRapida(
                    icon: Icons.swap_horiz_rounded,
                    label: 'Transferir',
                    color: colors.primary,
                    onTap: () => context.push('/transactions/new?tipoId=3'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            _SeccionHeader(
              title: 'Presupuesto del mes',
              actionLabel: 'Ver todo',
              onAction: () => context.go('/planning'),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.gutterLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${CurrencyFormatter.formatCop(budgetsSummary.totalGastado)} '
                            'de ${CurrencyFormatter.formatCop(budgetsSummary.totalLimite)}',
                            style: AppTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        if (alertas > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.gutterSm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.errorContainer,
                              borderRadius: BorderRadius.circular(
                                AppRadii.full,
                              ),
                            ),
                            child: Text(
                              '$alertas en alerta',
                              style: AppTypography.labelSm.copyWith(
                                color: colors.onErrorContainer,
                                fontSize: 10,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                      child: LinearProgressIndicator(
                        value: budgetsSummary.porcentajeUsado,
                        minHeight: 8,
                        backgroundColor: colors.surfaceContainer,
                        color: budgetsSummary.porcentajeUsado >= 0.9
                            ? colors.error
                            : context.semanticColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            _SeccionHeader(
              title: 'Metas de ahorro',
              actionLabel: 'Ver todo',
              onAction: () => context.go('/planning'),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            if (mejorMeta == null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  child: Text(
                    'Aún no tienes metas de ahorro. Crea una desde Planeación.',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: context.semanticColors.success.withValues(
                      alpha: 0.12,
                    ),
                    child: Icon(
                      Icons.flag_outlined,
                      color: context.semanticColors.success,
                    ),
                  ),
                  title: Text(
                    mejorMeta.nombre,
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.gutterXs),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                        child: LinearProgressIndicator(
                          value: mejorMeta.porcentajeCompletado,
                          minHeight: 6,
                          color: context.semanticColors.success,
                          backgroundColor: colors.surfaceContainer,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        '${CurrencyFormatter.formatCop(mejorMeta.montoActual)} '
                        'de ${CurrencyFormatter.formatCop(mejorMeta.montoObjetivo)}',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  trailing: Text(
                    '${(mejorMeta.porcentajeCompletado * 100).toStringAsFixed(0)} %',
                    style: AppTypography.labelLg.copyWith(
                      color: context.semanticColors.success,
                    ),
                  ),
                ),
              ),
            if (goalsSummary.completadas > 0) ...[
              const SizedBox(height: AppSpacing.gutterLg),
              Text(
                'Has completado ${goalsSummary.completadas} metas. '
                'Total ahorrado: ${CurrencyFormatter.formatCop(goalsSummary.totalAhorrado)}.',
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  MetaAhorroRow? _mejorMeta(List<MetaAhorroRow> goals) {
    final activas = goals.where(
      (goal) => !goal.completada && !goal.estaArchivada,
    );
    if (activas.isEmpty) return null;
    return activas.reduce(
      (a, b) => a.porcentajeCompletado >= b.porcentajeCompletado ? a : b,
    );
  }
}

class _AccionRapida extends StatelessWidget {
  const _AccionRapida({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.md),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.gutterLg,
          horizontal: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(label, style: AppTypography.labelSm.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}

class _CuentaBalanceTile extends StatelessWidget {
  const _CuentaBalanceTile({required this.account});

  final CuentaRow account;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final saldoColor = account.saldoActual < 0
        ? colors.error
        : colors.onSurface;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterLg,
      ),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
        child: Icon(
          account.esBanco
              ? Icons.account_balance_outlined
              : Icons.payments_outlined,
          color: colors.onPrimaryContainer,
        ),
      ),
      title: Text(
        account.nombre,
        style: AppTypography.titleMd.copyWith(color: colors.onSurface),
      ),
      subtitle: Text(
        account.descripcion,
        style: AppTypography.bodySm.copyWith(color: colors.onSurfaceVariant),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            CurrencyFormatter.formatCop(account.saldoActual),
            style: AppTypography.titleMd.copyWith(color: saldoColor),
          ),
          Text(
            'Saldo actual',
            style: AppTypography.bodySm.copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeccionHeader extends StatelessWidget {
  const _SeccionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTypography.titleMd.copyWith(
              color: context.colors.onSurface,
            ),
          ),
        ),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}
