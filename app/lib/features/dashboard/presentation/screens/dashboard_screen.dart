import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../accounts/domain/account_models.dart';
import '../../../accounts/presentation/providers/accounts_providers.dart';
import '../../../planning/domain/budget_with_spending.dart';
import '../../../planning/domain/goal_models.dart';
import '../../../planning/presentation/providers/planning_providers.dart';
import '../../../transactions/presentation/providers/transactions_providers.dart';

/// Pantalla principal (Inicio) y analítica financiera local (RF-43).
///
/// La composición sigue la idea de un estado de cuenta: una cifra principal,
/// un desglose de flujo del mes y una barra de composición de las cuentas.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final month = DateTime(now.year, now.month);

    final accountsAsync = ref.watch(accountsProvider);
    final accounts = accountsAsync.asData?.value ?? const <CuentaRow>[];
    final summary = ref.watch(accountsSummaryProvider);

    final goals =
        ref.watch(allGoalsProvider).asData?.value ?? const <MetaAhorroRow>[];
    final goalsSummary = ref.watch(goalsSummaryProvider);
    final mejorMeta = _mejorMeta(goals);

    final budgets =
        ref.watch(budgetsForMonthProvider(month)).asData?.value ??
        const <BudgetWithSpending>[];
    final budgetsSummary = ref.watch(budgetsSummaryProvider(month));
    final alertas = budgets.where((b) => b.porcentajeReal >= 0.8).length;

    final transactions =
        ref.watch(transactionsInMonthProvider(month)).asData?.value ??
        const <TransaccionRow>[];
    final ingresos = transactions
        .where(
          (t) =>
              t.tipoTransaccionId == DbConstants.tipoIngreso ||
              t.tipoTransaccionId == DbConstants.tipoReembolso,
        )
        .fold<int>(0, (sum, t) => sum + t.monto);
    final egresos = transactions
        .where((t) => t.tipoTransaccionId == DbConstants.tipoEgreso)
        .fold<int>(0, (sum, t) => sum + t.monto);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            onPressed: () => context.push('/transactions/new?tipoId=1'),
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: 'Nuevo movimiento',
          ),
          const SizedBox(width: AppSpacing.gutterXs),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(accountsProvider);
          ref.invalidate(allGoalsProvider);
          ref.invalidate(budgetsForMonthProvider(month));
          ref.invalidate(transactionsInMonthProvider(month));
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            AppSpacing.section,
          ),
          children: [
            _EstadoDeCuenta(
              totalBalance: summary.totalBalance,
              activeCount: summary.activeCount,
              monthLabel: DateFormatter.formatMonthYear(month),
              accounts: accounts,
              ingresos: ingresos,
              egresos: egresos,
              onManageAccounts: () => context.push('/options/accounts'),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            _AccionesDelDia(
              onIngreso: () => context.push('/transactions/new?tipoId=1'),
              onEgreso: () => context.push('/transactions/new?tipoId=2'),
              onTransferir: () => context.push('/transactions/new?tipoId=3'),
            ),
            const SizedBox(height: AppSpacing.section),
            _SeccionHeader(
              title: 'Presupuesto de ${_mesEnMinuscula(month)}',
              caption: 'El techo que le pusiste a tus gastos',
              actionLabel: 'Ver todo',
              onAction: () => context.go('/planning'),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            if (budgetsSummary.count == 0)
              _PresupuestoVacio(onCreate: () => context.go('/planning'))
            else
              _PresupuestoDelMes(summary: budgetsSummary, alertas: alertas),
            const SizedBox(height: AppSpacing.section),
            _SeccionHeader(
              title: 'Metas de ahorro',
              caption: 'Dinero separado con un propósito',
              actionLabel: 'Ver todo',
              onAction: () => context.go('/planning'),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            if (mejorMeta == null)
              _MetaVacia(onCreate: () => context.go('/planning'))
            else
              _MetaEnCurso(
                meta: mejorMeta,
                onTap: () => context.go('/planning'),
              ),
            if (goalsSummary.completadas > 0) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              Text(
                'Has completado ${goalsSummary.completadas} '
                '${goalsSummary.completadas == 1 ? 'meta' : 'metas'}. '
                'Total ahorrado: ${CurrencyFormatter.formatCop(goalsSummary.totalAhorrado)}.',
                style: AppTypography.bodySm.copyWith(
                  color: context.colors.onSurfaceVariant,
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

  String _mesEnMinuscula(DateTime date) {
    final label = DateFormatter.formatMonthYear(date);
    final espacio = label.indexOf(' ');
    final mes = espacio == -1 ? label : label.substring(0, espacio);
    return mes.toLowerCase();
  }
}

/// Encabezado tipo estado de cuenta: saldo, flujo del mes y composición.
class _EstadoDeCuenta extends StatelessWidget {
  const _EstadoDeCuenta({
    required this.totalBalance,
    required this.activeCount,
    required this.monthLabel,
    required this.accounts,
    required this.ingresos,
    required this.egresos,
    required this.onManageAccounts,
  });

  final int totalBalance;
  final int activeCount;
  final String monthLabel;
  final List<CuentaRow> accounts;
  final int ingresos;
  final int egresos;
  final VoidCallback onManageAccounts;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutterXl,
              AppSpacing.gutterXl,
              AppSpacing.gutterXl,
              AppSpacing.gutterLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        'Balance disponible en cuentas',
                        style: AppTypography.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    _EtiquetaMes(label: monthLabel),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    CurrencyFormatter.formatCop(totalBalance),
                    style: AppTypography.displayLg.copyWith(
                      color: colors.onSurface,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                Text(
                  activeCount == 1
                      ? '1 cuenta activa'
                      : '$activeCount cuentas activas',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),
                _FlujoDelMes(ingresos: ingresos, egresos: egresos),
                if (accounts.any((account) => account.saldoActual > 0)) ...[
                  const SizedBox(height: AppSpacing.gutterXl),
                  _ComposicionCuentas(accounts: accounts),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Text(
                    'Así se reparte tu saldo entre las cuentas.',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Divider(height: 1, color: colors.outlineVariant),
          _DesgloseCuentas(
            accounts: accounts,
            onManageAccounts: onManageAccounts,
          ),
        ],
      ),
    );
  }
}

class _EtiquetaMes extends StatelessWidget {
  const _EtiquetaMes({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterSm,
        vertical: AppSpacing.gutterXs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadii.full),
      ),
      child: Text(
        label,
        style: AppTypography.labelSm.copyWith(color: colors.onSurfaceVariant),
      ),
    );
  }
}

class _FlujoDelMes extends StatelessWidget {
  const _FlujoDelMes({required this.ingresos, required this.egresos});

  final int ingresos;
  final int egresos;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final success = context.semanticColors.success;
    final neto = ingresos - egresos;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _FlujoItem(
            icon: Icons.arrow_downward_rounded,
            label: 'Ingresos',
            amount: ingresos,
            color: success,
          ),
        ),
        _SeparadorVertical(color: colors.outlineVariant),
        Expanded(
          child: _FlujoItem(
            icon: Icons.arrow_upward_rounded,
            label: 'Egresos',
            amount: egresos,
            color: colors.error,
          ),
        ),
        _SeparadorVertical(color: colors.outlineVariant),
        Expanded(
          child: _FlujoItem(
            icon: Icons.trending_flat_rounded,
            label: 'Neto',
            amount: neto,
            color: neto < 0 ? colors.error : colors.primary,
          ),
        ),
      ],
    );
  }
}

class _FlujoItem extends StatelessWidget {
  const _FlujoItem({
    required this.icon,
    required this.label,
    required this.amount,
    required this.color,
  });

  final IconData icon;
  final String label;
  final int amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: AppSpacing.gutterXs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              CurrencyFormatter.formatCop(amount),
              style: AppTypography.titleMd.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _SeparadorVertical extends StatelessWidget {
  const _SeparadorVertical({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: color);
  }
}

/// Barra proporcional al saldo positivo de cada cuenta.
class _ComposicionCuentas extends StatelessWidget {
  const _ComposicionCuentas({required this.accounts});

  final List<CuentaRow> accounts;

  @override
  Widget build(BuildContext context) {
    final segmentos = <({int index, CuentaRow cuenta})>[];
    for (var index = 0; index < accounts.length; index++) {
      if (accounts[index].saldoActual > 0) {
        segmentos.add((index: index, cuenta: accounts[index]));
      }
    }
    if (segmentos.isEmpty) return const SizedBox.shrink();

    final total = segmentos.fold<int>(
      0,
      (sum, segmento) => sum + segmento.cuenta.saldoActual,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.full),
      child: SizedBox(
        height: 8,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final segmento in segmentos)
              Expanded(
                flex: ((segmento.cuenta.saldoActual / total) * 1000)
                    .round()
                    .clamp(1, 1000)
                    .toInt(),
                child: ColoredBox(color: _colorCuenta(context, segmento.index)),
              ),
          ],
        ),
      ),
    );
  }
}

/// Desplegable con el saldo exacto de cada cuenta.
class _DesgloseCuentas extends StatefulWidget {
  const _DesgloseCuentas({
    required this.accounts,
    required this.onManageAccounts,
  });

  final List<CuentaRow> accounts;
  final VoidCallback onManageAccounts;

  @override
  State<_DesgloseCuentas> createState() => _DesgloseCuentasState();
}

class _DesgloseCuentasState extends State<_DesgloseCuentas> {
  bool _abierto = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final sinAnimacion = MediaQuery.disableAnimationsOf(context);
    final duracionEstado = sinAnimacion
        ? Duration.zero
        : AppMotion.stateChangeDuration;
    final duracionSuperficie = sinAnimacion
        ? Duration.zero
        : AppMotion.surfaceEnterDuration;
    final cuentasConSaldo = <({int index, CuentaRow cuenta})>[
      for (var index = 0; index < widget.accounts.length; index++)
        if (widget.accounts[index].saldoActual != 0)
          (index: index, cuenta: widget.accounts[index]),
    ];

    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _abierto = !_abierto),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterXl,
              vertical: AppSpacing.gutterLg,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 18,
                  color: colors.primary,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: Text(
                    widget.accounts.isEmpty
                        ? 'Sin cuentas activas'
                        : 'Balance por cuenta',
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                Text(
                  _abierto ? 'Ocultar' : 'Ver desglose',
                  style: AppTypography.labelSm.copyWith(color: colors.primary),
                ),
                const SizedBox(width: AppSpacing.gutterXs),
                AnimatedRotation(
                  turns: _abierto ? 0.5 : 0,
                  duration: duracionEstado,
                  curve: AppMotion.stateChangeCurve,
                  child: Icon(
                    Icons.expand_more_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: duracionSuperficie,
          curve: AppMotion.surfaceEnterCurve,
          alignment: Alignment.topCenter,
          child: _abierto
              ? Column(
                  children: [
                    Divider(height: 1, color: colors.outlineVariant),
                    if (widget.accounts.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.gutterXl),
                        child: Text(
                          'Agrega una cuenta para empezar a separar tu dinero.',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      )
                    else if (cuentasConSaldo.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.gutterXl),
                        child: Text(
                          'Todas tus cuentas están en \$ 0 por ahora.',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      for (
                        var index = 0;
                        index < cuentasConSaldo.length;
                        index++
                      )
                        _CuentaLedgerRow(
                          account: cuentasConSaldo[index].cuenta,
                          color: _colorCuenta(
                            context,
                            cuentasConSaldo[index].index,
                          ),
                          showDivider: index < cuentasConSaldo.length - 1,
                        ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.gutterMd,
                          0,
                          AppSpacing.gutterXl,
                          AppSpacing.gutterXs,
                        ),
                        child: TextButton.icon(
                          onPressed: widget.onManageAccounts,
                          icon: const Icon(Icons.tune_rounded, size: 18),
                          label: const Text('Administrar cuentas'),
                        ),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _CuentaLedgerRow extends StatelessWidget {
  const _CuentaLedgerRow({
    required this.account,
    required this.color,
    required this.showDivider,
  });

  final CuentaRow account;
  final Color color;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final saldoColor = account.saldoActual < 0
        ? colors.error
        : colors.onSurface;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterXl,
            vertical: AppSpacing.gutterMd,
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.nombre,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      account.descripcion,
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Text(
                CurrencyFormatter.formatCop(account.saldoActual),
                style: AppTypography.titleMd.copyWith(color: saldoColor),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            indent: AppSpacing.gutterXl,
            endIndent: AppSpacing.gutterXl,
            color: colors.outlineVariant,
          ),
      ],
    );
  }
}

class _AccionesDelDia extends StatelessWidget {
  const _AccionesDelDia({
    required this.onIngreso,
    required this.onEgreso,
    required this.onTransferir,
  });

  final VoidCallback onIngreso;
  final VoidCallback onEgreso;
  final VoidCallback onTransferir;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final success = context.semanticColors.success;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: _AccionRapida(
              icon: Icons.arrow_downward_rounded,
              label: 'Ingreso',
              color: success,
              onTap: onIngreso,
            ),
          ),
          _SeparadorVertical(color: colors.outlineVariant),
          Expanded(
            child: _AccionRapida(
              icon: Icons.arrow_upward_rounded,
              label: 'Egreso',
              color: colors.error,
              onTap: onEgreso,
            ),
          ),
          _SeparadorVertical(color: colors.outlineVariant),
          Expanded(
            child: _AccionRapida(
              icon: Icons.sync_alt_rounded,
              label: 'Transferir',
              color: colors.primary,
              onTap: onTransferir,
            ),
          ),
        ],
      ),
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
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.gutterLg,
          horizontal: AppSpacing.gutterSm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm.copyWith(color: colors.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

class _PresupuestoDelMes extends StatelessWidget {
  const _PresupuestoDelMes({required this.summary, required this.alertas});

  final BudgetsSummary summary;
  final int alertas;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final excedido = summary.porcentajeUsado >= 1;
    final enAlerta = summary.porcentajeUsado >= 0.8;
    final color = excedido
        ? colors.error
        : enAlerta
        ? context.semanticColors.warning
        : context.semanticColors.brandTeal;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterLg),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colors.outlineVariant),
          bottom: BorderSide(color: colors.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Gastado',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              Flexible(
                flex: 3,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: CurrencyFormatter.formatCop(
                            summary.totalGastado,
                          ),
                          style: AppTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' de ${CurrencyFormatter.formatCop(summary.totalLimite)}',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.full),
            child: LinearProgressIndicator(
              value: summary.porcentajeUsado,
              minHeight: 8,
              backgroundColor: colors.surfaceContainer,
              color: color,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Row(
            children: [
              Text(
                '${(summary.porcentajeUsado * 100).round()} % usado',
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              if (alertas > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterSm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.errorContainer,
                    borderRadius: BorderRadius.circular(AppRadii.full),
                  ),
                  child: Text(
                    alertas == 1
                        ? '1 categoría por revisar'
                        : '$alertas categorías por revisar',
                    style: AppTypography.labelSm.copyWith(
                      color: colors.onErrorContainer,
                      fontSize: 10,
                    ),
                  ),
                )
              else
                Text(
                  summary.count == 1
                      ? '1 categoría'
                      : '${summary.count} categorías',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PresupuestoVacio extends StatelessWidget {
  const _PresupuestoVacio({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colors.outlineVariant),
          bottom: BorderSide(color: colors.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.pie_chart_outline_rounded, color: colors.primary),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Text(
              'Aún no defines presupuestos para este mes. Ponle un techo a tus gastos.',
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(onPressed: onCreate, child: const Text('Crear')),
        ],
      ),
    );
  }
}

class _MetaEnCurso extends StatelessWidget {
  const _MetaEnCurso({required this.meta, required this.onTap});

  final MetaAhorroRow meta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = colors.onSecondaryContainer;
    final porcentaje = (meta.porcentajeCompletado * 100).round();
    final dias = _textoDias(meta.diasRestantes);

    return Material(
      color: colors.secondaryContainer,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: foreground.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Icon(
                      Icons.flag_outlined,
                      size: 20,
                      color: foreground,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meta.nombre,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.titleMd.copyWith(
                            color: foreground,
                          ),
                        ),
                        if (dias != null)
                          Text(
                            dias,
                            style: AppTypography.bodySm.copyWith(
                              color: foreground.withValues(alpha: 0.8),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Text(
                    '$porcentaje %',
                    style: AppTypography.headlineMd.copyWith(color: foreground),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.full),
                child: LinearProgressIndicator(
                  value: meta.porcentajeCompletado,
                  minHeight: 6,
                  backgroundColor: foreground.withValues(alpha: 0.15),
                  color: foreground,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                '${CurrencyFormatter.formatCop(meta.montoActual)} '
                'de ${CurrencyFormatter.formatCop(meta.montoObjetivo)}',
                style: AppTypography.bodySm.copyWith(
                  color: foreground.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _textoDias(int? dias) {
    if (dias == null) return null;
    if (dias < 0) return 'Meta vencida';
    if (dias == 0) return 'Vence hoy';
    return dias == 1 ? 'Falta 1 día' : 'Faltan $dias días';
  }
}

class _MetaVacia extends StatelessWidget {
  const _MetaVacia({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = colors.onSecondaryContainer;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: colors.secondaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Row(
        children: [
          Icon(Icons.flag_outlined, color: foreground),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sin metas todavía',
                  style: AppTypography.titleMd.copyWith(color: foreground),
                ),
                Text(
                  'Separa dinero con un propósito y mira cómo crece.',
                  style: AppTypography.bodySm.copyWith(
                    color: foreground.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          TextButton(onPressed: onCreate, child: const Text('Crear meta')),
        ],
      ),
    );
  }
}

class _SeccionHeader extends StatelessWidget {
  const _SeccionHeader({
    required this.title,
    required this.caption,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String caption;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                caption,
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}

Color _colorCuenta(BuildContext context, int index) {
  final colors = context.colors;
  final palette = <Color>[
    colors.primary,
    context.semanticColors.brandSand,
    context.semanticColors.brandTeal,
    colors.primaryContainer,
    colors.outline,
  ];
  return palette[index % palette.length];
}
