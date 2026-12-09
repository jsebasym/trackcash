import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../providers/transactions_providers.dart';

/// Iguala el saldo contable de una cuenta con su saldo real.
///
/// El saldo nunca se escribe directamente: se genera un ingreso o egreso de
/// ajuste con la categoría de sistema "Ajuste de Saldo", conservando la
/// trazabilidad del movimiento.
class BalanceAdjustmentScreen extends ConsumerStatefulWidget {
  const BalanceAdjustmentScreen({super.key});

  @override
  ConsumerState<BalanceAdjustmentScreen> createState() =>
      _BalanceAdjustmentScreenState();
}

class _BalanceAdjustmentScreenState
    extends ConsumerState<BalanceAdjustmentScreen> {
  final _saldoController = TextEditingController();
  CuentaRow? _cuenta;
  bool _guardando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _saldoController.addListener(_recalcular);
  }

  @override
  void dispose() {
    _saldoController
      ..removeListener(_recalcular)
      ..dispose();
    super.dispose();
  }

  void _recalcular() {
    if (mounted) setState(() => _error = null);
  }

  int? get _saldoReal => CurrencyFormatter.parseCop(_saldoController.text);

  int? get _diferencia {
    final cuenta = _cuenta;
    final saldoReal = _saldoReal;
    if (cuenta == null || saldoReal == null) return null;
    return saldoReal - cuenta.saldoActual;
  }

  void _seleccionarCuenta(CuentaRow cuenta) {
    setState(() {
      _cuenta = cuenta;
      _error = null;
      _saldoController.text = CurrencyFormatter.formatCopNumber(
        cuenta.saldoActual,
      );
    });
  }

  Future<int> _categoriaAjusteId() async {
    final db = ref.read(appDatabaseProvider);
    final categoria =
        await (db.select(db.categorias)..where(
              (t) =>
                  t.nombre.equals(DbConstants.categoriaAjusteSaldo) &
                  t.estado.equals('ACTIVA'),
            ))
            .getSingleOrNull();
    if (categoria == null) {
      throw StateError('No existe la categoría de ajuste de saldo.');
    }
    return categoria.id;
  }

  Future<void> _guardar() async {
    final cuenta = _cuenta;
    if (cuenta == null) {
      setState(() => _error = 'Selecciona la cuenta que quieres ajustar.');
      return;
    }
    final saldoReal = _saldoReal;
    if (saldoReal == null) {
      setState(() => _error = 'Ingresa el saldo real de la cuenta.');
      return;
    }
    final diferencia = saldoReal - cuenta.saldoActual;
    if (diferencia == 0) {
      setState(() => _error = 'El saldo real ya coincide con el actual.');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      final ahora = DateTime.now();
      final esIngreso = diferencia > 0;
      await ref
          .read(transactionsLocalDatasourceProvider)
          .createTransaction(
            TransaccionesCompanion.insert(
              monto: diferencia.abs(),
              fecha: ahora,
              descripcion: drift.Value('Ajuste de saldo: ${cuenta.nombre}'),
              tipoTransaccionId: esIngreso
                  ? DbConstants.tipoIngreso
                  : DbConstants.tipoEgreso,
              categoriaId: await _categoriaAjusteId(),
              cuentaOrigenId: drift.Value(esIngreso ? null : cuenta.id),
              cuentaDestinoId: drift.Value(esIngreso ? cuenta.id : null),
              createdAt: ahora,
              updatedAt: ahora,
            ),
          );
      if (mounted) context.pop(true);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error.toString().replaceFirst('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accountsAsync = ref.watch(accountsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ajuste de saldo')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.gutterLg,
          AppSpacing.pageMargin,
          AppSpacing.section,
        ),
        children: [
          _Aviso(
            icon: Icons.tune_rounded,
            texto:
                'Iguala el saldo del sistema con el saldo real de tu cuenta. '
                'El ajuste se guarda como un movimiento, no edita el saldo '
                'directamente.',
          ),
          const SizedBox(height: AppSpacing.gutterXl),
          Text(
            'Cuenta a ajustar',
            style: AppTypography.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          accountsAsync.when(
            data: (accounts) {
              if (accounts.isEmpty) {
                return _Aviso(
                  icon: Icons.account_balance_wallet_outlined,
                  texto:
                      'No hay cuentas activas. Crea una cuenta desde Ajustes '
                      'para continuar.',
                );
              }
              return Column(
                children: [
                  for (final account in accounts)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.gutterSm,
                      ),
                      child: _CuentaOpcion(
                        cuenta: account,
                        selected: _cuenta?.id == account.id,
                        onTap: () => _seleccionarCuenta(account),
                      ),
                    ),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(),
            error: (_, _) => const Text('Error al cargar las cuentas'),
          ),
          const SizedBox(height: AppSpacing.gutterXl),
          Text(
            'Saldo real',
            style: AppTypography.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          TextField(
            controller: _saldoController,
            enabled: _cuenta != null,
            keyboardType: TextInputType.number,
            style: AppTypography.headlineMd.copyWith(color: colors.onSurface),
            decoration: InputDecoration(
              prefixText: r'$ ',
              prefixStyle: AppTypography.headlineMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
              hintText: '0',
              helperText: _cuenta == null
                  ? 'Selecciona una cuenta para empezar'
                  : 'Saldo actual en el sistema: '
                        '${CurrencyFormatter.formatCop(_cuenta!.saldoActual)}',
              border: const OutlineInputBorder(),
            ),
          ),
          if (_diferencia != null) ...[
            const SizedBox(height: AppSpacing.gutterLg),
            _VistaAjuste(diferencia: _diferencia!),
          ],
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.gutterLg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                borderRadius: BorderRadius.circular(AppRadii.base),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 18,
                    color: colors.onErrorContainer,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Text(
                      _error!,
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.gutterXl),
          FilledButton.icon(
            onPressed: _guardando ? null : _guardar,
            icon: _guardando
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.check_rounded),
            label: Text(_guardando ? 'Guardando…' : 'Guardar ajuste'),
          ),
        ],
      ),
    );
  }
}

class _CuentaOpcion extends StatelessWidget {
  const _CuentaOpcion({
    required this.cuenta,
    required this.selected,
    required this.onTap,
  });

  final CuentaRow cuenta;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final esEfectivo = cuenta.tipoCuenta == 'EFECTIVO';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: AnimatedContainer(
        duration: AppMotion.stateChangeDuration,
        curve: AppMotion.stateChangeCurve,
        padding: const EdgeInsets.all(AppSpacing.gutterMd),
        decoration: BoxDecoration(
          color: selected
              ? colors.primaryContainer
              : colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: selected
                    ? colors.onPrimaryContainer.withValues(alpha: 0.12)
                    : colors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: Icon(
                esEfectivo
                    ? Icons.payments_outlined
                    : Icons.account_balance_outlined,
                size: 20,
                color: selected
                    ? colors.onPrimaryContainer
                    : colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cuenta.nombre,
                    style: AppTypography.bodyMd.copyWith(
                      color: selected
                          ? colors.onPrimaryContainer
                          : colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    CurrencyFormatter.formatCop(cuenta.saldoActual),
                    style: AppTypography.bodySm.copyWith(
                      color: selected
                          ? colors.onPrimaryContainer
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              size: 20,
              color: selected ? colors.primary : colors.outline,
            ),
          ],
        ),
      ),
    );
  }
}

class _VistaAjuste extends StatelessWidget {
  const _VistaAjuste({required this.diferencia});

  final int diferencia;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final esIngreso = diferencia > 0;
    final acento = esIngreso ? context.semanticColors.success : colors.error;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: acento.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(
              esIngreso
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              size: 18,
              color: acento,
            ),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  esIngreso
                      ? 'Se registrará un ingreso de ajuste'
                      : 'Se registrará un egreso de ajuste',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                Text(
                  CurrencyFormatter.formatCop(diferencia.abs()),
                  style: AppTypography.headlineMd.copyWith(color: acento),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  const _Aviso({required this.icon, required this.texto});

  final IconData icon;
  final String texto;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadii.base),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: colors.onSurfaceVariant),
          const SizedBox(width: AppSpacing.gutterSm),
          Expanded(
            child: Text(
              texto,
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
