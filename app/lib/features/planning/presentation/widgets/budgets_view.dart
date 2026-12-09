import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/budget_with_spending.dart';
import '../providers/planning_providers.dart';
import 'budget_detail_sheet.dart';

/// Vista de presupuestos mensuales por categoría con herencia del mes previo.
class BudgetsView extends ConsumerWidget {
  const BudgetsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final month = ref.watch(selectedMonthProvider);
    final budgetsAsync = ref.watch(currentBudgetsProvider);
    final summary = ref.watch(budgetsSummaryProvider(month));

    return Column(
      children: [
        _MonthSelector(month: month),
        Expanded(
          child: budgetsAsync.when(
            data: (budgets) {
              if (budgets.isEmpty) {
                return _EmptyBudgets(month: month);
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  AppSpacing.gutterMd,
                  AppSpacing.pageMargin,
                  AppSpacing.section + AppSpacing.gutterXl,
                ),
                children: [
                  _SummaryCard(summary: summary),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text(
                    'Por categoría',
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  ...budgets.map(
                    (budget) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.gutterMd,
                      ),
                      child: _BudgetCard(budget: budget),
                    ),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.pageMargin),
                child: Text('Error al cargar presupuestos: $error'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MonthSelector extends ConsumerWidget {
  const _MonthSelector({required this.month});

  final DateTime month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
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
            onPressed: () =>
                ref.read(selectedMonthProvider.notifier).previousMonth(),
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: 'Mes anterior',
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  DateFormatter.formatMonthYear(month),
                  style: AppTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                if (month.year != DateTime.now().year ||
                    month.month != DateTime.now().month)
                  TextButton(
                    onPressed: () =>
                        ref.read(selectedMonthProvider.notifier).currentMonth(),
                    child: const Text('Volver al mes actual'),
                  ),
              ],
            ),
          ),
          IconButton(
            onPressed: () =>
                ref.read(selectedMonthProvider.notifier).nextMonth(),
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: 'Mes siguiente',
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});

  final BudgetsSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final porcentaje = summary.porcentajeUsado;
    final color = porcentaje >= 0.9
        ? colors.error
        : porcentaje >= 0.75
        ? context.semanticColors.warning
        : context.semanticColors.success;

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterXl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Gasto del mes',
              style: AppTypography.bodyMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              CurrencyFormatter.formatCop(summary.totalGastado),
              style: AppTypography.headlineLgMobile.copyWith(
                color: colors.onSurface,
              ),
            ),
            Text(
              'de ${CurrencyFormatter.formatCop(summary.totalLimite)} '
              'presupuestados',
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadii.sm),
              child: LinearProgressIndicator(
                value: porcentaje,
                minHeight: 8,
                color: color,
                backgroundColor: colors.surfaceContainer,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(porcentaje * 100).toStringAsFixed(0)} % utilizado',
                  style: AppTypography.labelSm.copyWith(color: color),
                ),
                Text(
                  '${summary.count} categorías',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BudgetCard extends ConsumerWidget {
  const _BudgetCard({required this.budget});

  final BudgetWithSpending budget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final porcentaje = budget.porcentajeUsado;
    final color = budget.excedido
        ? colors.error
        : porcentaje >= 0.8
        ? context.semanticColors.warning
        : context.semanticColors.success;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.md),
      onTap: () => showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => BudgetDetailSheet(budget: budget),
      ),
      child: Card(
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
                    child: Text(
                      budget.categoriaNombre.isNotEmpty
                          ? budget.categoriaNombre[0].toUpperCase()
                          : '?',
                      style: AppTypography.labelLg.copyWith(color: color),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Text(
                      budget.categoriaNombre,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        CurrencyFormatter.formatCop(budget.gastoNeto),
                        style: AppTypography.labelLg.copyWith(color: color),
                      ),
                      Text(
                        'de ${CurrencyFormatter.formatCop(budget.montoLimite)}',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.sm),
                child: LinearProgressIndicator(
                  value: porcentaje,
                  minHeight: 8,
                  color: color,
                  backgroundColor: colors.surfaceContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  budget.excedido
                      ? 'Excedido por '
                            '${CurrencyFormatter.formatCop(budget.gastoNeto - budget.montoLimite)}'
                      : '${(budget.porcentajeReal * 100).toStringAsFixed(1)} % '
                            'utilizado',
                  style: AppTypography.bodySm.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyBudgets extends ConsumerStatefulWidget {
  const _EmptyBudgets({required this.month});

  final DateTime month;

  @override
  ConsumerState<_EmptyBudgets> createState() => _EmptyBudgetsState();
}

class _EmptyBudgetsState extends ConsumerState<_EmptyBudgets> {
  bool _loading = false;

  Future<void> _heredar() async {
    setState(() => _loading = true);
    try {
      final heredados = await ref
          .read(budgetsLocalDatasourceProvider)
          .inheritFromPreviousMonth(widget.month.month, widget.month.year);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            heredados == 0
                ? 'El mes anterior no tiene presupuestos para heredar.'
                : '$heredados presupuestos heredados.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.section),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              size: 64,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            Text(
              'Sin presupuestos para este mes',
              style: AppTypography.titleMd.copyWith(color: colors.onSurface),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Text(
              'Crea un límite por categoría o hereda los del mes anterior.',
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            FilledButton.icon(
              onPressed: _loading ? null : _heredar,
              icon: _loading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.copy_all_outlined),
              label: const Text('Heredar del mes anterior'),
            ),
          ],
        ),
      ),
    );
  }
}
