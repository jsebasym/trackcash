import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../transactions/presentation/providers/transactions_providers.dart';
import '../../domain/debt_models.dart';
import '../providers/planning_providers.dart';

/// Detalle de una deuda con registro de abonos y cobros.
class DebtDetailSheet extends ConsumerStatefulWidget {
  const DebtDetailSheet({super.key, required this.debt});

  final DeudaRow debt;

  @override
  ConsumerState<DebtDetailSheet> createState() => _DebtDetailSheetState();
}

class _DebtDetailSheetState extends ConsumerState<DebtDetailSheet> {
  final _montoCtrl = TextEditingController();
  int? _cuentaId;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _montoCtrl.dispose();
    super.dispose();
  }

  Future<void> _registrarMovimiento() async {
    setState(() => _error = null);
    final monto = CurrencyFormatter.parseCop(_montoCtrl.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Ingresa un monto válido.');
      return;
    }
    if (monto > widget.debt.montoRestante) {
      setState(() => _error = 'El monto supera el saldo pendiente.');
      return;
    }
    if (_cuentaId == null) {
      setState(() => _error = 'Selecciona la cuenta.');
      return;
    }

    setState(() => _saving = true);
    try {
      final esPorPagar = widget.debt.esPorPagar;
      final categoriaId = await _categoriaDeudasId();
      final accountId = _cuentaId!;
      await ref
          .read(transactionsLocalDatasourceProvider)
          .createTransaction(
            TransaccionesCompanion.insert(
              monto: monto,
              fecha: DateTime.now(),
              descripcion: Value(
                '${esPorPagar ? 'Abono' : 'Cobro'}: ${widget.debt.contacto}',
              ),
              tipoTransaccionId: esPorPagar
                  ? DbConstants.tipoPagoDeuda
                  : DbConstants.tipoCobroDeuda,
              categoriaId: categoriaId,
              cuentaOrigenId: Value(esPorPagar ? accountId : null),
              cuentaDestinoId: Value(esPorPagar ? null : accountId),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
            deudaId: widget.debt.id,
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

  Future<int> _categoriaDeudasId() async {
    final db = ref.read(appDatabaseProvider);
    final categorias =
        await (db.select(db.categorias)
              ..where((t) => t.naturaleza.equals('EGRESO'))
              ..where((t) => t.estado.equals('ACTIVA')))
            .get();
    final deudas = categorias.where(
      (c) => c.nombre == DbConstants.categoriaDeudas,
    );
    if (deudas.isNotEmpty) return deudas.first.id;
    if (categorias.isEmpty) {
      throw StateError('No hay categorías de egreso disponibles.');
    }
    return categorias.first.id;
  }

  Future<void> _eliminar() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar deuda'),
        content: const Text(
          'Solo se puede eliminar una deuda sin abonos registrados. '
          '¿Deseas continuar?',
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
      await ref.read(debtsLocalDatasourceProvider).deleteDebt(widget.debt.id);
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error.toString().replaceFirst('Exception: ', ''),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final debt = widget.debt;
    final acento = debt.esPorPagar
        ? colors.error
        : context.semanticColors.success;
    final accountsAsync = ref.watch(accountsProvider);
    final pagosAsync = ref.watch(debtPaymentsProvider(debt.id));

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.86,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.xl),
        ),
      ),
      padding: EdgeInsets.only(
        left: AppSpacing.pageMargin,
        right: AppSpacing.pageMargin,
        top: AppSpacing.gutterMd,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.gutterXl,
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
                    child: Icon(
                      debt.esPorPagar
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      color: acento,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          debt.descripcion?.isNotEmpty == true
                              ? debt.descripcion!
                              : debt.tipoLabel,
                          style: AppTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          '${debt.contacto} · ${debt.tipoLabel}',
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!debt.saldada)
                    IconButton(
                      onPressed: _eliminar,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: colors.onSurfaceVariant,
                      ),
                      tooltip: 'Eliminar',
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Text(
                CurrencyFormatter.formatCop(debt.montoRestante),
                style: AppTypography.displayLgMobile.copyWith(color: acento),
              ),
              Text(
                'pendientes de ${CurrencyFormatter.formatCop(debt.montoInicial)}',
                style: AppTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.sm),
                child: LinearProgressIndicator(
                  value: debt.porcentajePagado,
                  minHeight: 10,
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
                    style: AppTypography.labelSm.copyWith(
                      color: context.semanticColors.success,
                    ),
                  ),
                  if (debt.fechaVencimiento != null)
                    Text(
                      debt.vencida
                          ? 'Vencida'
                          : 'Vence ${debt.fechaVencimiento!.day}/'
                                '${debt.fechaVencimiento!.month}/'
                                '${debt.fechaVencimiento!.year}',
                      style: AppTypography.bodySm.copyWith(
                        color: debt.vencida
                            ? colors.error
                            : colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              if (!debt.saldada) ...[
                TextField(
                  controller: _montoCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: debt.esPorPagar
                        ? 'Registrar abono'
                        : 'Registrar cobro',
                    prefixText: r'$ ',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                accountsAsync.when(
                  data: (accounts) => DropdownButtonFormField<int>(
                    initialValue: _cuentaId,
                    decoration: const InputDecoration(
                      labelText: 'Cuenta',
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
                FilledButton(
                  onPressed: _saving ? null : _registrarMovimiento,
                  child: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          debt.esPorPagar
                              ? 'Registrar abono'
                              : 'Registrar cobro',
                        ),
                ),
              ] else
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  decoration: BoxDecoration(
                    color: context.semanticColors.successContainer,
                    borderRadius: BorderRadius.circular(AppRadii.base),
                  ),
                  child: Text(
                    debt.esPorPagar
                        ? 'Esta deuda está saldada.'
                        : 'Esta deuda fue cobrada en su totalidad.',
                    style: AppTypography.bodyMd.copyWith(
                      color: context.semanticColors.onSuccessContainer,
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.gutterXl),
              Text(
                'Historial',
                style: AppTypography.titleMd.copyWith(color: colors.onSurface),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              pagosAsync.when(
                data: (pagos) {
                  if (pagos.isEmpty) {
                    return Text(
                      'Sin movimientos registrados.',
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    );
                  }
                  return Column(
                    children: pagos
                        .map(
                          (pago) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.check_circle_outline_rounded,
                              color: context.semanticColors.success,
                            ),
                            title: Text(
                              pago.descripcion ?? 'Abono',
                              style: AppTypography.bodyMd.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            subtitle: Text(
                              '${pago.fecha.day}/${pago.fecha.month}/${pago.fecha.year}',
                              style: AppTypography.bodySm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            trailing: Text(
                              CurrencyFormatter.formatCop(pago.monto),
                              style: AppTypography.labelLg.copyWith(
                                color: context.semanticColors.success,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (error, _) => Text('Error: $error'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
