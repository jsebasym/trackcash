import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/debt_models.dart';
import '../providers/planning_providers.dart';
import 'debt_detail_sheet.dart';

/// Vista de deudas propias y de terceros con abonos vinculados a cuentas.
class DebtsView extends ConsumerStatefulWidget {
  const DebtsView({super.key});

  @override
  ConsumerState<DebtsView> createState() => _DebtsViewState();
}

class _DebtsViewState extends ConsumerState<DebtsView> {
  bool _verSaldadas = false;

  Future<void> _abrirDetalle(DeudaRow debt) async {
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DebtDetailSheet(debt: debt),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final debtsAsync = ref.watch(allDebtsProvider);
    final summary = ref.watch(debtsSummaryProvider);

    return debtsAsync.when(
      data: (debts) {
        final activas = debts.where((d) => !d.saldada);
        final saldadas = debts.where((d) => d.saldada);
        final visibles = _verSaldadas ? saldadas.toList() : activas.toList();
        final porPagar = visibles.where((d) => d.esPorPagar).toList();
        final porCobrar = visibles.where((d) => d.esPorCobrar).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            AppSpacing.section + AppSpacing.gutterXl,
          ),
          children: [
            _DebtsSummaryCard(summary: summary),
            const SizedBox(height: AppSpacing.gutterXl),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _verSaldadas ? 'Historial saldado' : 'Deudas activas',
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                if (saldadas.isNotEmpty || _verSaldadas)
                  TextButton(
                    onPressed: () =>
                        setState(() => _verSaldadas = !_verSaldadas),
                    child: Text(
                      _verSaldadas
                          ? 'Ver activas'
                          : 'Saldadas (${saldadas.length})',
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            if (visibles.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.section,
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.account_balance_outlined,
                      size: 56,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Text(
                      _verSaldadas
                          ? 'Aún no tienes deudas saldadas.'
                          : 'No hay deudas ni préstamos activos.',
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              if (porPagar.isNotEmpty) ...[
                _GroupTitle(
                  title: _verSaldadas ? 'Deudas saldadas' : 'Mis deudas',
                  color: colors.error,
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                ...porPagar.map(
                  (debt) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: _DebtCard(
                      debt: debt,
                      onTap: () => _abrirDetalle(debt),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
              ],
              if (porCobrar.isNotEmpty) ...[
                _GroupTitle(
                  title: _verSaldadas
                      ? 'Préstamos cobrados'
                      : 'Préstamos a favor',
                  color: context.semanticColors.success,
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                ...porCobrar.map(
                  (debt) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: _DebtCard(
                      debt: debt,
                      onTap: () => _abrirDetalle(debt),
                    ),
                  ),
                ),
              ],
            ],
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.pageMargin),
          child: Text('Error al cargar deudas: $error'),
        ),
      ),
    );
  }
}

class _DebtsSummaryCard extends StatelessWidget {
  const _DebtsSummaryCard({required this.summary});

  final DebtsSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: _SummaryTile(
            label: 'Debo',
            amount: summary.totalPorPagar,
            color: colors.error,
          ),
        ),
        const SizedBox(width: AppSpacing.gutterLg),
        Expanded(
          child: _SummaryTile(
            label: 'Me deben',
            amount: summary.totalPorCobrar,
            color: context.semanticColors.success,
          ),
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.amount,
    required this.color,
  });

  final String label;
  final int amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Column(
        children: [
          Text(label, style: AppTypography.labelSm.copyWith(color: color)),
          const SizedBox(height: AppSpacing.gutterSm),
          FittedBox(
            child: Text(
              CurrencyFormatter.formatCop(amount),
              style: AppTypography.headlineMd.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle({required this.title, required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppRadii.full),
          ),
        ),
        const SizedBox(width: AppSpacing.gutterSm),
        Text(
          title,
          style: AppTypography.labelLg.copyWith(
            color: context.colors.onSurface,
          ),
        ),
      ],
    );
  }
}

class _DebtCard extends StatelessWidget {
  const _DebtCard({required this.debt, required this.onTap});

  final DeudaRow debt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = debt.esPorPagar
        ? colors.error
        : context.semanticColors.success;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.md),
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          debt.descripcion?.isNotEmpty == true
                              ? debt.descripcion!
                              : debt.tipoLabel,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          debt.contacto,
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        CurrencyFormatter.formatCop(debt.montoRestante),
                        style: AppTypography.labelLg.copyWith(color: acento),
                      ),
                      Text(
                        'de ${CurrencyFormatter.formatCop(debt.montoInicial)}',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.gutterXs),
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
                  value: debt.porcentajePagado,
                  minHeight: 6,
                  color: context.semanticColors.success,
                  backgroundColor: colors.surfaceContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(debt.porcentajePagado * 100).toStringAsFixed(0)} % '
                    '${debt.esPorPagar ? 'pagado' : 'cobrado'}',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterSm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: acento.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppRadii.full),
                    ),
                    child: Text(
                      debt.tipoLabel,
                      style: AppTypography.labelSm.copyWith(color: acento),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
