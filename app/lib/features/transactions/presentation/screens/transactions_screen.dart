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
                          Icon(
                            Icons.receipt_long_outlined,
                            size: 64,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(height: AppSpacing.gutterLg),
                          Text(
                            'Sin movimientos este mes',
                            style: AppTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          Text(
                            'Registra un ingreso, egreso o transferencia.',
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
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
                    _ResumenMes(ingresos: ingresos, egresos: egresos),
                    const SizedBox(height: AppSpacing.gutterXl),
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
      floatingActionButton: FloatingActionButton(
        onPressed: _nuevoMovimiento,
        tooltip: 'Nuevo movimiento',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  List<Widget> _construirLista(List<TransaccionRow> transactions) {
    final widgets = <Widget>[];
    String? diaActual;
    for (final transaction in transactions) {
      final dia = DateFormatter.formatShort(transaction.fecha);
      if (dia != diaActual) {
        diaActual = dia;
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.gutterMd,
              bottom: AppSpacing.gutterSm,
            ),
            child: Text(
              dia,
              style: AppTypography.labelSm.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        );
      }
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
          child: _TransactionTile(transaction: transaction),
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
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (!esActual)
                    Text(
                      'Toca para volver al mes actual',
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10,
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
  const _ResumenMes({required this.ingresos, required this.egresos});

  final int ingresos;
  final int egresos;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterLg),
        child: Row(
          children: [
            Expanded(
              child: _ResumenItem(
                label: 'Ingresos',
                amount: ingresos,
                color: context.semanticColors.success,
                icon: Icons.trending_up_rounded,
              ),
            ),
            Container(width: 1, height: 44, color: colors.outlineVariant),
            Expanded(
              child: _ResumenItem(
                label: 'Egresos',
                amount: egresos,
                color: colors.error,
                icon: Icons.trending_down_rounded,
              ),
            ),
          ],
        ),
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
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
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
          child: Text(
            CurrencyFormatter.formatCop(amount),
            style: AppTypography.titleMd.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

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

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.md),
      onTap: () => showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => TransactionDetailSheet(transaction: transaction),
      ),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          title: Text(
            transaction.descripcion?.isNotEmpty == true
                ? transaction.descripcion!
                : esTransferencia
                ? 'Transferencia'
                : esIngreso
                ? 'Ingreso'
                : 'Egreso',
            style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Text(
            '${esTransferencia
                ? ''
                : esIngreso
                ? '+'
                : '−'}'
            '${CurrencyFormatter.formatCop(transaction.monto)}',
            style: AppTypography.labelLg.copyWith(color: color),
          ),
        ),
      ),
    );
  }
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
