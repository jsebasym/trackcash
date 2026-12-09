import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../providers/transactions_providers.dart';

const _tipoLabels = {
  DbConstants.tipoIngreso: 'Ingreso',
  DbConstants.tipoEgreso: 'Egreso',
  DbConstants.tipoTransferencia: 'Transferencia',
  DbConstants.tipoReembolso: 'Reembolso',
  DbConstants.tipoAporteMeta: 'Aporte a meta',
  DbConstants.tipoRetiroMeta: 'Retiro de meta',
  DbConstants.tipoPrestamoRecibido: 'Préstamo recibido',
  DbConstants.tipoPrestamoOtorgado: 'Préstamo otorgado',
  DbConstants.tipoPagoDeuda: 'Pago de deuda',
  DbConstants.tipoCobroDeuda: 'Cobro de deuda',
};

const _tiposIngreso = {
  DbConstants.tipoIngreso,
  DbConstants.tipoReembolso,
  DbConstants.tipoRetiroMeta,
  DbConstants.tipoPrestamoRecibido,
  DbConstants.tipoCobroDeuda,
};

/// Detalle de un movimiento con opción de eliminarlo y revertir su efecto.
class TransactionDetailSheet extends ConsumerWidget {
  const TransactionDetailSheet({super.key, required this.transaction});

  final TransaccionRow transaction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final esIngreso = _tiposIngreso.contains(transaction.tipoTransaccionId);
    final acento = esIngreso
        ? context.semanticColors.success
        : transaction.tipoTransaccionId == DbConstants.tipoTransferencia
        ? colors.primary
        : colors.error;
    final accounts = ref.watch(allAccountsProvider).asData?.value ?? const [];
    final categories =
        ref.watch(allCategoriesProvider).asData?.value ?? const [];

    String nombreCuenta(int? id) {
      if (id == null) return '—';
      final match = accounts.where((a) => a.id == id);
      return match.isEmpty ? 'Cuenta $id' : match.first.nombre;
    }

    String nombreCategoria(int id) {
      final match = categories.where((c) => c.id == id);
      return match.isEmpty ? 'Categoría $id' : match.first.nombre;
    }

    return Container(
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
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: acento.withValues(alpha: 0.12),
                  child: Icon(
                    esIngreso
                        ? Icons.trending_up_rounded
                        : Icons.trending_down_rounded,
                    color: acento,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Text(
                    _tipoLabels[transaction.tipoTransaccionId] ?? 'Movimiento',
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _eliminar(context, ref),
                  icon: Icon(Icons.delete_outline_rounded, color: colors.error),
                  tooltip: 'Eliminar',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            Text(
              '${esIngreso ? '+' : '−'}${CurrencyFormatter.formatCop(transaction.monto)}',
              style: AppTypography.displayLgMobile.copyWith(color: acento),
            ),
            if (transaction.descripcion?.isNotEmpty == true) ...[
              const SizedBox(height: AppSpacing.gutterXs),
              Text(
                transaction.descripcion!,
                style: AppTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.gutterXl),
            _DetalleFila(
              label: 'Fecha',
              value:
                  '${transaction.fecha.day}/${transaction.fecha.month}/${transaction.fecha.year}',
            ),
            _DetalleFila(
              label: 'Categoría',
              value: nombreCategoria(transaction.categoriaId),
            ),
            if (transaction.cuentaOrigenId != null)
              _DetalleFila(
                label: 'Cuenta origen',
                value: nombreCuenta(transaction.cuentaOrigenId),
              ),
            if (transaction.cuentaDestinoId != null)
              _DetalleFila(
                label: 'Cuenta destino',
                value: nombreCuenta(transaction.cuentaDestinoId),
              ),
            if (transaction.transaccionRecurrenteId != null)
              const _DetalleFila(label: 'Origen', value: 'Recurrencia'),
            const SizedBox(height: AppSpacing.gutterLg),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _eliminar(BuildContext context, WidgetRef ref) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar movimiento'),
        content: const Text(
          'Se revertirá el efecto contable (saldos, metas o deudas) y el '
          'movimiento desaparecerá del historial.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmar != true) return;

    try {
      await ref
          .read(transactionsLocalDatasourceProvider)
          .deleteTransaction(transaction.id);
      if (context.mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Movimiento eliminado.')));
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    }
  }
}

class _DetalleFila extends StatelessWidget {
  const _DetalleFila({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
