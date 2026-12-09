import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/budget_with_spending.dart';
import '../providers/planning_providers.dart';

/// Detalle y edición de un presupuesto mensual.
class BudgetDetailSheet extends ConsumerStatefulWidget {
  const BudgetDetailSheet({super.key, required this.budget});

  final BudgetWithSpending budget;

  @override
  ConsumerState<BudgetDetailSheet> createState() => _BudgetDetailSheetState();
}

class _BudgetDetailSheetState extends ConsumerState<BudgetDetailSheet> {
  late final TextEditingController _limiteCtrl;
  bool _editing = false;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _limiteCtrl = TextEditingController(
      text: widget.budget.montoLimite.toString(),
    );
  }

  @override
  void dispose() {
    _limiteCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardarLimite() async {
    final monto = CurrencyFormatter.parseCop(_limiteCtrl.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'El límite debe ser mayor a cero.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(budgetsLocalDatasourceProvider)
          .updateBudget(widget.budget.id, montoLimite: monto);
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error.toString().replaceFirst('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _eliminar() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar presupuesto'),
        content: Text(
          '¿Eliminar el presupuesto de ${widget.budget.categoriaNombre}? '
          'Los movimientos no se eliminan.',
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

    await ref
        .read(budgetsLocalDatasourceProvider)
        .deleteBudget(widget.budget.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final budget = widget.budget;
    final porcentaje = budget.porcentajeUsado;
    final color = budget.excedido
        ? colors.error
        : porcentaje >= 0.8
        ? context.semanticColors.warning
        : context.semanticColors.success;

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
                  backgroundColor: color.withValues(alpha: 0.12),
                  child: Icon(Icons.pie_chart_outline_rounded, color: color),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Text(
                    budget.categoriaNombre,
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _eliminar,
                  icon: Icon(Icons.delete_outline_rounded, color: colors.error),
                  tooltip: 'Eliminar',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            Text(
              CurrencyFormatter.formatCop(budget.gastoNeto),
              style: AppTypography.displayLgMobile.copyWith(color: color),
            ),
            Text(
              'gastado de ${CurrencyFormatter.formatCop(budget.montoLimite)}',
              style: AppTypography.bodyMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadii.sm),
              child: LinearProgressIndicator(
                value: porcentaje,
                minHeight: 10,
                color: color,
                backgroundColor: colors.surfaceContainer,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(budget.porcentajeReal * 100).toStringAsFixed(1)} % usado',
                  style: AppTypography.labelSm.copyWith(color: color),
                ),
                Text(
                  'Disponible ${CurrencyFormatter.formatCop(budget.disponible)}',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (budget.montoReembolsado > 0) ...[
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                'Incluye ${CurrencyFormatter.formatCop(budget.montoReembolsado)} '
                'en reembolsos.',
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.gutterXl),
            if (!_editing)
              OutlinedButton.icon(
                onPressed: () => setState(() => _editing = true),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Editar límite'),
              )
            else ...[
              TextField(
                controller: _limiteCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nuevo límite mensual',
                  prefixText: r'$ ',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.gutterSm),
                Text(
                  _error!,
                  style: AppTypography.bodySm.copyWith(color: colors.error),
                ),
              ],
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _editing = false),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: FilledButton(
                      onPressed: _saving ? null : _guardarLimite,
                      child: _saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Guardar'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
