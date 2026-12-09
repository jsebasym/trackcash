import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/recurring_models.dart';
import '../providers/recurring_providers.dart';
import '../widgets/recurring_form_sheet.dart';

/// Gestión de transacciones recurrentes con procesamiento local.
class RecurringTransactionsScreen extends ConsumerWidget {
  const RecurringTransactionsScreen({super.key});

  Future<void> _abrirFormulario(
    BuildContext context, {
    TransaccionRecurrenteRow? existing,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RecurringFormSheet(existing: existing),
    );
  }

  Future<void> _procesar(BuildContext context, WidgetRef ref) async {
    try {
      final ejecutadas = await ref
          .read(recurringLocalDatasourceProvider)
          .processDue();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ejecutadas == 0
                  ? 'No hay recurrencias pendientes.'
                  : '$ejecutadas movimientos generados.',
            ),
          ),
        );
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final recurrencesAsync = ref.watch(recurrencesProvider);
    final summary = ref.watch(recurringSummaryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recurrentes'),
        actions: [
          IconButton(
            onPressed: () => _procesar(context, ref),
            icon: const Icon(Icons.play_circle_outline_rounded),
            tooltip: 'Procesar vencidas',
          ),
        ],
      ),
      body: recurrencesAsync.when(
        data: (rows) {
          if (rows.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.section),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.repeat_rounded,
                      size: 64,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                    Text(
                      'Sin transacciones recurrentes',
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Text(
                      'Automatiza ingresos, gastos y transferencias periódicas.',
                      textAlign: TextAlign.center,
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
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.section + AppSpacing.gutterXl,
            ),
            children: [
              _ResumenRecurrencias(summary: summary),
              const SizedBox(height: AppSpacing.gutterXl),
              ...rows.map(
                (row) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: _RecurringCard(
                    row: row,
                    onEdit: row.finalizada
                        ? null
                        : () => _abrirFormulario(context, existing: row),
                    onExecute: row.finalizada
                        ? null
                        : () => _ejecutarAhora(context, ref, row),
                    onToggle: row.finalizada
                        ? null
                        : () => _alternar(context, ref, row),
                    onDelete: () => _eliminar(context, ref, row),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.pageMargin),
            child: Text('Error al cargar recurrencias: $error'),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(context),
        tooltip: 'Nueva recurrencia',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Future<void> _ejecutarAhora(
    BuildContext context,
    WidgetRef ref,
    TransaccionRecurrenteRow row,
  ) async {
    try {
      await ref.read(recurringLocalDatasourceProvider).executeNow(row.id);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Movimiento generado.')));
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

  Future<void> _alternar(
    BuildContext context,
    WidgetRef ref,
    TransaccionRecurrenteRow row,
  ) async {
    final ds = ref.read(recurringLocalDatasourceProvider);
    if (row.estaActiva) {
      await ds.pauseRecurring(row.id);
    } else {
      await ds.resumeRecurring(row.id);
    }
  }

  Future<void> _eliminar(
    BuildContext context,
    WidgetRef ref,
    TransaccionRecurrenteRow row,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar recurrencia'),
        content: const Text(
          'Se eliminará la plantilla. Los movimientos ya generados se '
          'conservan.',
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
    if (confirmar == true) {
      await ref.read(recurringLocalDatasourceProvider).deleteRecurring(row.id);
    }
  }
}

class _ResumenRecurrencias extends StatelessWidget {
  const _ResumenRecurrencias({required this.summary});

  final RecurringSummary summary;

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
              child: _Metric(label: 'Activas', value: '${summary.activas}'),
            ),
            Expanded(
              child: _Metric(label: 'Pausadas', value: '${summary.pausadas}'),
            ),
            Expanded(
              child: _Metric(
                label: 'Vencidas',
                value: '${summary.vencidas}',
                color: summary.vencidas > 0 ? colors.error : null,
              ),
            ),
            Expanded(
              child: _Metric(
                label: 'Finalizadas',
                value: '${summary.finalizadas}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headlineMd.copyWith(
            color: color ?? colors.onSurface,
          ),
        ),
        Text(
          label,
          style: AppTypography.bodySm.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _RecurringCard extends StatelessWidget {
  const _RecurringCard({
    required this.row,
    required this.onEdit,
    required this.onExecute,
    required this.onToggle,
    required this.onDelete,
  });

  final TransaccionRecurrenteRow row;
  final VoidCallback? onEdit;
  final VoidCallback? onExecute;
  final VoidCallback? onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final estado = row.estado;
    final color = switch (estado) {
      'ACTIVA' => row.vencida ? colors.error : colors.primary,
      'PAUSADA' => context.semanticColors.warning,
      _ => colors.onSurfaceVariant,
    };
    final icon = switch (row.tipoTransaccionId) {
      1 => Icons.trending_up_rounded,
      2 => Icons.trending_down_rounded,
      3 => Icons.swap_horiz_rounded,
      5 || 6 => Icons.flag_outlined,
      _ => Icons.account_balance_outlined,
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterLg),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: color.withValues(alpha: 0.12),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        row.descripcion?.isNotEmpty == true
                            ? row.descripcion!
                            : row.frecuenciaLabel,
                        style: AppTypography.titleMd.copyWith(
                          color: colors.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        row.frecuenciaLabel,
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  CurrencyFormatter.formatCop(row.monto),
                  style: AppTypography.labelLg.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit?.call();
                      case 'execute':
                        onExecute?.call();
                      case 'toggle':
                        onToggle?.call();
                      case 'delete':
                        onDelete();
                    }
                  },
                  itemBuilder: (context) => [
                    if (onEdit != null)
                      const PopupMenuItem(value: 'edit', child: Text('Editar')),
                    if (onExecute != null)
                      const PopupMenuItem(
                        value: 'execute',
                        child: Text('Ejecutar ahora'),
                      ),
                    if (onToggle != null)
                      PopupMenuItem(
                        value: 'toggle',
                        child: Text(row.estaActiva ? 'Pausar' : 'Reanudar'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Eliminar'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutterSm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadii.full),
                  ),
                  child: Text(
                    '${estado[0]}${estado.substring(1).toLowerCase()}',
                    style: AppTypography.labelSm.copyWith(color: color),
                  ),
                ),
                Text(
                  row.finalizada
                      ? 'Finalizada'
                      : 'Próxima: ${_formatDate(row.fechaProximaEjecucion)}',
                  style: AppTypography.bodySm.copyWith(
                    color: row.vencida ? colors.error : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';
}
