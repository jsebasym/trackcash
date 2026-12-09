import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../providers/transactions_providers.dart';
import '../widgets/transaction_detail_sheet.dart';

/// Pantalla de historial y gestión de movimientos financieros.
class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  DateTime _mes = DateTime(DateTime.now().year, DateTime.now().month);

  Future<void> _nuevoMovimiento() async {
    final tipo = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _TipoMovimientoSheet(),
    );
    if (tipo != null && mounted) {
      context.push('/transactions/new?tipoId=$tipo');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final transactionsAsync = ref.watch(transactionsInMonthProvider(_mes));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transacciones'),
        actions: [
          IconButton(
            onPressed: () => context.push('/transactions/recurring'),
            icon: const Icon(Icons.repeat_rounded),
            tooltip: 'Recurrentes',
          ),
        ],
      ),
      body: Column(
        children: [
          _MonthSelector(
            month: _mes,
            onPrevious: () =>
                setState(() => _mes = DateTime(_mes.year, _mes.month - 1)),
            onNext: () =>
                setState(() => _mes = DateTime(_mes.year, _mes.month + 1)),
            onCurrent: () => setState(
              () => _mes = DateTime(DateTime.now().year, DateTime.now().month),
            ),
          ),
          Expanded(
            child: transactionsAsync.when(
              data: (transactions) {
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

                if (transactions.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.section),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: colors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(AppRadii.lg),
                              border: Border.all(color: colors.outlineVariant),
                            ),
                            child: Icon(
                              Icons.receipt_long_outlined,
                              size: 28,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterLg),
                          Text(
                            'Sin movimientos este mes',
                            style: AppTypography.headlineMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterXs),
                          Text(
                            'Registra tu primer ingreso o gasto para empezar el mes.',
                            textAlign: TextAlign.center,
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterLg),
                          FilledButton.icon(
                            onPressed: _nuevoMovimiento,
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Registrar movimiento'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageMargin,
                    AppSpacing.gutterMd,
                    AppSpacing.pageMargin,
                    AppSpacing.section + AppSpacing.gutterXl,
                  ),
                  children: [
                    _ResumenMes(
                      ingresos: ingresos,
                      egresos: egresos,
                      count: transactions.length,
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                    ..._construirLista(transactions),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.pageMargin),
                  child: Text('Error al cargar movimientos: $error'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _construirLista(List<TransaccionRow> transactions) {
    final colors = context.colors;
    final dias = <String, List<TransaccionRow>>{};
    for (final transaction in transactions) {
      dias
          .putIfAbsent(
            DateFormatter.formatDayMonth(transaction.fecha),
            () => <TransaccionRow>[],
          )
          .add(transaction);
    }

    final widgets = <Widget>[];
    for (final dia in dias.entries) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.gutterLg,
            bottom: AppSpacing.gutterSm,
          ),
          child: Row(
            children: [
              Text(
                dia.key,
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(child: Divider(color: colors.outlineVariant)),
            ],
          ),
        ),
      );
      widgets.add(
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            children: [
              for (var index = 0; index < dia.value.length; index++) ...[
                _TransactionRow(transaction: dia.value[index]),
                if (index < dia.value.length - 1)
                  Divider(height: 1, indent: 64, color: colors.outlineVariant),
              ],
            ],
          ),
        ),
      );
    }
    return widgets;
  }
}

class _MonthSelector extends StatelessWidget {
  const _MonthSelector({
    required this.month,
    required this.onPrevious,
    required this.onNext,
    required this.onCurrent,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onCurrent;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final esActual =
        month.year == DateTime.now().year &&
        month.month == DateTime.now().month;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterSm,
        vertical: AppSpacing.gutterSm,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.outlineVariant)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onPrevious,
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: 'Mes anterior',
          ),
          Expanded(
            child: GestureDetector(
              onTap: esActual ? null : onCurrent,
              child: Column(
                children: [
                  Text(
                    DateFormatter.formatMonthYear(month),
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (!esActual)
                    Text(
                      'Toca para volver al mes actual',
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: onNext,
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: 'Mes siguiente',
          ),
        ],
      ),
    );
  }
}

class _ResumenMes extends StatelessWidget {
  const _ResumenMes({
    required this.ingresos,
    required this.egresos,
    required this.count,
  });

  final int ingresos;
  final int egresos;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final neto = ingresos - egresos;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Resumen del mes',
                style: AppTypography.titleMd.copyWith(color: colors.onSurface),
              ),
              const Spacer(),
              Text(
                count == 1 ? '1 movimiento' : '$count movimientos',
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ResumenItem(
                  label: 'Ingresos',
                  amount: ingresos,
                  color: context.semanticColors.success,
                  icon: Icons.arrow_downward_rounded,
                ),
              ),
              Container(width: 1, height: 40, color: colors.outlineVariant),
              Expanded(
                child: _ResumenItem(
                  label: 'Egresos',
                  amount: egresos,
                  color: colors.error,
                  icon: Icons.arrow_upward_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Divider(color: colors.outlineVariant),
          const SizedBox(height: AppSpacing.gutterMd),
          Row(
            children: [
              Text(
                'Diferencia del mes',
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Text(
                CurrencyFormatter.formatCop(neto),
                style: AppTypography.titleMd.copyWith(
                  color: neto < 0 ? colors.error : colors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ResumenItem extends StatelessWidget {
  const _ResumenItem({
    required this.label,
    required this.amount,
    required this.color,
    required this.icon,
  });

  final String label;
  final int amount;
  final Color color;
  final IconData icon;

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
              Text(
                label,
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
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

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.transaction});

  final TransaccionRow transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tipo = transaction.tipoTransaccionId;
    final esIngreso =
        tipo == DbConstants.tipoIngreso ||
        tipo == DbConstants.tipoReembolso ||
        tipo == DbConstants.tipoRetiroMeta ||
        tipo == DbConstants.tipoPrestamoRecibido ||
        tipo == DbConstants.tipoCobroDeuda;
    final esTransferencia = tipo == DbConstants.tipoTransferencia;
    final color = esTransferencia
        ? colors.primary
        : esIngreso
        ? context.semanticColors.success
        : colors.error;
    final icon = esTransferencia
        ? Icons.swap_horiz_rounded
        : esIngreso
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => TransactionDetailSheet(transaction: transaction),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterLg,
            vertical: AppSpacing.gutterMd,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.descripcion?.isNotEmpty == true
                          ? transaction.descripcion!
                          : _tipoLabel,
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      _tipoLabel,
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              Text(
                '${esTransferencia
                    ? ''
                    : esIngreso
                    ? '+'
                    : '−'}'
                '${CurrencyFormatter.formatCop(transaction.monto)}',
                style: AppTypography.labelLg.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _tipoLabel => switch (transaction.tipoTransaccionId) {
    DbConstants.tipoIngreso => 'Ingreso',
    DbConstants.tipoEgreso => 'Gasto',
    DbConstants.tipoTransferencia => 'Transferencia',
    DbConstants.tipoReembolso => 'Reembolso',
    DbConstants.tipoAporteMeta => 'Aporte a meta',
    DbConstants.tipoRetiroMeta => 'Retiro de meta',
    DbConstants.tipoPrestamoRecibido => 'Préstamo recibido',
    DbConstants.tipoPrestamoOtorgado => 'Préstamo otorgado',
    DbConstants.tipoPagoDeuda => 'Pago de deuda',
    DbConstants.tipoCobroDeuda => 'Cobro de deuda',
    _ => 'Movimiento',
  };
}

class _TipoMovimientoSheet extends StatelessWidget {
  const _TipoMovimientoSheet();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final success = context.semanticColors.success;

    Widget opcion({
      required IconData icon,
      required String label,
      required Color color,
      required int tipo,
    }) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
        child: _OpcionTipo(
          icon: icon,
          label: label,
          color: color,
          onTap: () => Navigator.of(context).pop(tipo),
        ),
      );
    }

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.xl),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.gutterMd,
        AppSpacing.pageMargin,
        AppSpacing.gutterXl,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.outlineVariant,
                    borderRadius: BorderRadius.circular(AppRadii.full),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              Text(
                'Nuevo movimiento',
                style: AppTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              opcion(
                icon: Icons.trending_up_rounded,
                label: 'Ingreso',
                color: success,
                tipo: DbConstants.tipoIngreso,
              ),
              opcion(
                icon: Icons.trending_down_rounded,
                label: 'Egreso',
                color: colors.error,
                tipo: DbConstants.tipoEgreso,
              ),
              opcion(
                icon: Icons.swap_horiz_rounded,
                label: 'Transferencia',
                color: colors.primary,
                tipo: DbConstants.tipoTransferencia,
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                'Planificación',
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              opcion(
                icon: Icons.flag_outlined,
                label: 'Aporte a meta de ahorro',
                color: success,
                tipo: DbConstants.tipoAporteMeta,
              ),
              opcion(
                icon: Icons.replay_rounded,
                label: 'Retiro de meta de ahorro',
                color: colors.primary,
                tipo: DbConstants.tipoRetiroMeta,
              ),
              opcion(
                icon: Icons.arrow_upward_rounded,
                label: 'Pago de deuda',
                color: colors.error,
                tipo: DbConstants.tipoPagoDeuda,
              ),
              opcion(
                icon: Icons.arrow_downward_rounded,
                label: 'Cobro de deuda',
                color: success,
                tipo: DbConstants.tipoCobroDeuda,
              ),
              opcion(
                icon: Icons.account_balance_outlined,
                label: 'Préstamo recibido',
                color: colors.primary,
                tipo: DbConstants.tipoPrestamoRecibido,
              ),
              opcion(
                icon: Icons.account_balance_outlined,
                label: 'Préstamo otorgado',
                color: colors.error,
                tipo: DbConstants.tipoPrestamoOtorgado,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OpcionTipo extends StatelessWidget {
  const _OpcionTipo({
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
      borderRadius: BorderRadius.circular(AppRadii.md),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.gutterLg),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: AppSpacing.gutterMd),
            Text(
              label,
              style: AppTypography.titleMd.copyWith(color: colors.onSurface),
            ),
            const Spacer(),
            Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
