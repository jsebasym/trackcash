import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/goal_models.dart';
import '../providers/planning_providers.dart';
import 'goal_detail_sheet.dart';

/// Vista de metas de ahorro con progreso global e hitos.
class GoalsView extends ConsumerStatefulWidget {
  const GoalsView({super.key});

  @override
  ConsumerState<GoalsView> createState() => _GoalsViewState();
}

class _GoalsViewState extends ConsumerState<GoalsView> {
  bool _verCompletadas = false;

  Future<void> _abrirDetalle(MetaAhorroRow goal) async {
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => GoalDetailSheet(goal: goal),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final goalsAsync = ref.watch(allGoalsProvider);
    final summary = ref.watch(goalsSummaryProvider);

    return goalsAsync.when(
      data: (goals) {
        final activas = goals.where((g) => !g.completada && !g.estaArchivada);
        final completadas = goals.where((g) => g.completada);
        final visibles = _verCompletadas
            ? completadas.toList()
            : activas.toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            AppSpacing.section + AppSpacing.gutterXl,
          ),
          children: [
            _GoalsSummaryCard(summary: summary),
            const SizedBox(height: AppSpacing.gutterXl),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _verCompletadas ? 'Metas completadas' : 'Tus objetivos',
                    style: AppTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                if (completadas.isNotEmpty || _verCompletadas)
                  TextButton(
                    onPressed: () =>
                        setState(() => _verCompletadas = !_verCompletadas),
                    child: Text(
                      _verCompletadas
                          ? 'Ver activas'
                          : 'Completadas (${completadas.length})',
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
                      Icons.flag_outlined,
                      size: 56,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Text(
                      _verCompletadas
                          ? 'Aún no tienes metas completadas.'
                          : 'Crea tu primera meta de ahorro.',
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...visibles.map(
                (goal) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: _GoalCard(
                    goal: goal,
                    onTap: () => _abrirDetalle(goal),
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
          child: Text('Error al cargar metas: $error'),
        ),
      ),
    );
  }
}

class _GoalsSummaryCard extends StatelessWidget {
  const _GoalsSummaryCard({required this.summary});

  final GoalsSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = context.semanticColors.success;
    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterXl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Progreso global acumulado',
              style: AppTypography.bodyMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              '${CurrencyFormatter.formatCop(summary.totalAhorrado)} / '
              '${CurrencyFormatter.formatCop(summary.totalObjetivo)}',
              style: AppTypography.headlineLgMobile.copyWith(
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadii.sm),
              child: LinearProgressIndicator(
                value: summary.porcentaje,
                minHeight: 8,
                color: acento,
                backgroundColor: colors.surfaceContainer,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${summary.activas} metas activas',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  '${summary.completadas} completadas',
                  style: AppTypography.bodySm.copyWith(color: acento),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.goal, required this.onTap});

  final MetaAhorroRow goal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = goal.completada
        ? context.semanticColors.success
        : colors.primary;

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
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: acento.withValues(alpha: 0.12),
                    child: Icon(Icons.flag_outlined, color: acento, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Text(
                      goal.nombre,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${(goal.porcentajeCompletado * 100).toStringAsFixed(0)} %',
                    style: AppTypography.labelLg.copyWith(color: acento),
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
                  value: goal.porcentajeCompletado,
                  minHeight: 6,
                  color: acento,
                  backgroundColor: colors.surfaceContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${CurrencyFormatter.formatCop(goal.montoActual)} ahorrados',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    goal.fechaLimite != null
                        ? 'Límite ${goal.fechaLimite!.day}/'
                              '${goal.fechaLimite!.month}/'
                              '${goal.fechaLimite!.year}'
                        : 'Meta ${CurrencyFormatter.formatCop(goal.montoObjetivo)}',
                    style: AppTypography.bodySm.copyWith(
                      color: goal.vencida
                          ? colors.error
                          : colors.onSurfaceVariant,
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
