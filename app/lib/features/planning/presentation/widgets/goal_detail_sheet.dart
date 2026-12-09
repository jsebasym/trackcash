import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../transactions/presentation/providers/transactions_providers.dart';
import '../../domain/goal_models.dart';
import '../providers/planning_providers.dart';

/// Detalle de una meta de ahorro con acciones de aporte y retiro.
class GoalDetailSheet extends ConsumerStatefulWidget {
  const GoalDetailSheet({super.key, required this.goal});

  final MetaAhorroRow goal;

  @override
  ConsumerState<GoalDetailSheet> createState() => _GoalDetailSheetState();
}

class _GoalDetailSheetState extends ConsumerState<GoalDetailSheet> {
  final _montoCtrl = TextEditingController();
  int? _cuentaId;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _montoCtrl.dispose();
    super.dispose();
  }

  Future<void> _mover({required bool aportar}) async {
    setState(() => _error = null);
    final monto = CurrencyFormatter.parseCop(_montoCtrl.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Ingresa un monto válido.');
      return;
    }
    if (_cuentaId == null) {
      setState(() => _error = 'Selecciona la cuenta de respaldo.');
      return;
    }

    setState(() => _saving = true);
    try {
      final categoriaId = await _categoriaAhorroId();
      final accountId = _cuentaId!;
      await ref
          .read(transactionsLocalDatasourceProvider)
          .createTransaction(
            TransaccionesCompanion.insert(
              monto: monto,
              fecha: DateTime.now(),
              descripcion: Value(
                '${aportar ? 'Aporte' : 'Retiro'}: ${widget.goal.nombre}',
              ),
              tipoTransaccionId: aportar
                  ? DbConstants.tipoAporteMeta
                  : DbConstants.tipoRetiroMeta,
              categoriaId: categoriaId,
              cuentaOrigenId: Value(aportar ? accountId : null),
              cuentaDestinoId: Value(aportar ? null : accountId),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
            metaId: widget.goal.id,
          );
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

  Future<int> _categoriaAhorroId() async {
    final db = ref.read(appDatabaseProvider);
    final categorias =
        await (db.select(db.categorias)
              ..where((t) => t.naturaleza.equals('EGRESO'))
              ..where((t) => t.estado.equals('ACTIVA')))
            .get();
    final ahorro = categorias.where(
      (c) => c.nombre == DbConstants.categoriaAhorro,
    );
    if (ahorro.isNotEmpty) return ahorro.first.id;
    if (categorias.isEmpty) {
      throw StateError('No hay categorías de egreso disponibles.');
    }
    return categorias.first.id;
  }

  Future<void> _archivar() async {
    await ref.read(goalsLocalDatasourceProvider).archiveGoal(widget.goal.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final goal = widget.goal;
    final acento = goal.completada
        ? context.semanticColors.success
        : colors.primary;
    final accountsAsync = ref.watch(accountsProvider);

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
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: acento.withValues(alpha: 0.12),
                    child: Icon(Icons.flag_outlined, color: acento),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal.nombre,
                          style: AppTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        if (goal.descripcion?.isNotEmpty == true)
                          Text(
                            goal.descripcion!,
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!goal.completada)
                    IconButton(
                      onPressed: _archivar,
                      icon: Icon(
                        Icons.archive_outlined,
                        color: colors.onSurfaceVariant,
                      ),
                      tooltip: 'Archivar meta',
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Text(
                CurrencyFormatter.formatCop(goal.montoActual),
                style: AppTypography.displayLgMobile.copyWith(color: acento),
              ),
              Text(
                'ahorrados de ${CurrencyFormatter.formatCop(goal.montoObjetivo)}',
                style: AppTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.sm),
                child: LinearProgressIndicator(
                  value: goal.porcentajeCompletado,
                  minHeight: 10,
                  color: acento,
                  backgroundColor: colors.surfaceContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(goal.porcentajeReal * 100).toStringAsFixed(0)} %',
                    style: AppTypography.labelSm.copyWith(color: acento),
                  ),
                  Text(
                    'Faltan ${CurrencyFormatter.formatCop(goal.montoFaltante)}',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (goal.fechaLimite != null) ...[
                const SizedBox(height: AppSpacing.gutterSm),
                Text(
                  goal.vencida
                      ? 'Fecha límite vencida'
                      : 'Fecha límite: ${goal.fechaLimite!.day}/${goal.fechaLimite!.month}/${goal.fechaLimite!.year}',
                  style: AppTypography.bodySm.copyWith(
                    color: goal.vencida
                        ? colors.error
                        : colors.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.gutterXl),
              if (!goal.completada) ...[
                TextField(
                  controller: _montoCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Monto',
                    prefixText: r'$ ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                accountsAsync.when(
                  data: (accounts) => DropdownButtonFormField<int>(
                    initialValue: _cuentaId,
                    decoration: const InputDecoration(
                      labelText: 'Cuenta de respaldo',
                      border: OutlineInputBorder(),
                    ),
                    items: accounts
                        .map(
                          (account) => DropdownMenuItem(
                            value: account.id,
                            child: Text(account.nombre),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _cuentaId = value),
                  ),
                  loading: () => const LinearProgressIndicator(),
                  error: (error, _) => Text('Error: $error'),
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
                      child: FilledButton.icon(
                        onPressed: _saving ? null : () => _mover(aportar: true),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Aportar'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _saving
                            ? null
                            : () => _mover(aportar: false),
                        icon: const Icon(Icons.remove_rounded),
                        label: const Text('Retirar'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
