import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../planning/domain/debt_models.dart';
import '../../../planning/domain/goal_models.dart';
import '../../../planning/presentation/providers/planning_providers.dart';
import '../providers/transactions_providers.dart';

const _origenTipos = {
  DbConstants.tipoEgreso,
  DbConstants.tipoTransferencia,
  DbConstants.tipoAporteMeta,
  DbConstants.tipoPrestamoOtorgado,
  DbConstants.tipoPagoDeuda,
};

const _destinoTipos = {
  DbConstants.tipoIngreso,
  DbConstants.tipoTransferencia,
  DbConstants.tipoReembolso,
  DbConstants.tipoRetiroMeta,
  DbConstants.tipoPrestamoRecibido,
  DbConstants.tipoCobroDeuda,
};

const _titulos = {
  DbConstants.tipoIngreso: 'Nuevo ingreso',
  DbConstants.tipoEgreso: 'Nuevo gasto',
  DbConstants.tipoTransferencia: 'Transferencia',
  DbConstants.tipoReembolso: 'Reembolso',
  DbConstants.tipoAporteMeta: 'Aporte a meta',
  DbConstants.tipoRetiroMeta: 'Retiro de meta',
  DbConstants.tipoPrestamoRecibido: 'Préstamo recibido',
  DbConstants.tipoPrestamoOtorgado: 'Préstamo otorgado',
  DbConstants.tipoPagoDeuda: 'Pago de deuda',
  DbConstants.tipoCobroDeuda: 'Cobro de deuda',
};

/// Formulario de movimientos que cubre los 10 tipos del catálogo local.
class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({
    super.key,
    required this.tipoTransaccionId,
    this.transaccionOriginalId,
  });

  final int tipoTransaccionId;
  final int? transaccionOriginalId;

  @override
  ConsumerState<TransactionFormScreen> createState() =>
      _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _montoController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _contactoController = TextEditingController();

  DateTime _fecha = DateTime.now();
  int? _categoriaId;
  int? _cuentaOrigenId;
  int? _cuentaDestinoId;
  int? _metaId;
  int? _deudaId;
  int? _reembolsoOriginalId;
  bool _esNuevaDeuda = true;
  bool _guardando = false;
  String? _error;

  int get _tipo => widget.tipoTransaccionId;

  bool get _esIngreso => _tipo == DbConstants.tipoIngreso;
  bool get _esEgreso => _tipo == DbConstants.tipoEgreso;
  bool get _esTransferencia => _tipo == DbConstants.tipoTransferencia;
  bool get _esReembolso => _tipo == DbConstants.tipoReembolso;
  bool get _esAporteMeta => _tipo == DbConstants.tipoAporteMeta;
  bool get _esRetiroMeta => _tipo == DbConstants.tipoRetiroMeta;
  bool get _esPrestamoRecibido => _tipo == DbConstants.tipoPrestamoRecibido;
  bool get _esPrestamoOtorgado => _tipo == DbConstants.tipoPrestamoOtorgado;
  bool get _esPagoDeuda => _tipo == DbConstants.tipoPagoDeuda;
  bool get _esCobroDeuda => _tipo == DbConstants.tipoCobroDeuda;

  bool get _usaOrigen => _origenTipos.contains(_tipo);
  bool get _usaDestino => _destinoTipos.contains(_tipo);
  bool get _pideCategoria => _esIngreso || _esEgreso;
  bool get _pideMeta => _esAporteMeta || _esRetiroMeta;
  bool get _puedeCrearDeuda => _esPrestamoRecibido || _esPrestamoOtorgado;
  bool get _pideDeudaExistente =>
      _esPagoDeuda || _esCobroDeuda || (_puedeCrearDeuda && !_esNuevaDeuda);

  String get _deudaEsperada {
    if (_esPrestamoRecibido || _esPagoDeuda) return 'POR_PAGAR';
    return 'POR_COBRAR';
  }

  @override
  void initState() {
    super.initState();
    _reembolsoOriginalId = widget.transaccionOriginalId;
  }

  @override
  void dispose() {
    _montoController.dispose();
    _descripcionController.dispose();
    _contactoController.dispose();
    super.dispose();
  }

  Future<int> _categoriaSistema(String nombre) async {
    final db = ref.read(appDatabaseProvider);
    final categorias =
        await (db.select(db.categorias)
              ..where((t) => t.naturaleza.equals('EGRESO'))
              ..where((t) => t.estado.equals('ACTIVA')))
            .get();
    final match = categorias.where((c) => c.nombre == nombre);
    if (match.isNotEmpty) return match.first.id;
    if (categorias.isEmpty) {
      throw StateError('No hay categorías de egreso disponibles.');
    }
    return categorias.first.id;
  }

  Future<int> _resolverCategoria() async {
    if (_pideCategoria) return _categoriaId!;
    if (_esTransferencia) {
      return _categoriaSistema(DbConstants.categoriaTransferencias);
    }
    if (_esReembolso) {
      final original = await ref
          .read(transactionsLocalDatasourceProvider)
          .findById(_reembolsoOriginalId!);
      if (original == null) {
        throw StateError('Selecciona el egreso que deseas reembolsar.');
      }
      return original.categoriaId;
    }
    if (_pideMeta) {
      return _categoriaSistema(DbConstants.categoriaAhorro);
    }
    return _categoriaSistema(DbConstants.categoriaDeudas);
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    final monto = CurrencyFormatter.parseCop(_montoController.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Ingresa un monto válido mayor a cero.');
      return;
    }
    if (_usaOrigen && _cuentaOrigenId == null) {
      setState(() => _error = 'Selecciona la cuenta de origen.');
      return;
    }
    if (_usaDestino && _cuentaDestinoId == null) {
      setState(() => _error = 'Selecciona la cuenta de destino.');
      return;
    }
    if (_pideMeta && _metaId == null) {
      setState(() => _error = 'Selecciona la meta de ahorro.');
      return;
    }
    if (_pideDeudaExistente && _deudaId == null) {
      setState(() => _error = 'Selecciona la deuda relacionada.');
      return;
    }
    if (_puedeCrearDeuda &&
        _esNuevaDeuda &&
        _contactoController.text.trim().isEmpty) {
      setState(() => _error = 'Ingresa el nombre del acreedor o deudor.');
      return;
    }
    if (_esReembolso && _reembolsoOriginalId == null) {
      setState(() => _error = 'Selecciona el egreso que deseas reembolsar.');
      return;
    }

    setState(() => _guardando = true);
    try {
      final entry = TransaccionesCompanion.insert(
        monto: monto,
        fecha: _fecha,
        descripcion: drift.Value(
          _descripcionController.text.trim().isEmpty
              ? null
              : _descripcionController.text.trim(),
        ),
        tipoTransaccionId: _tipo,
        categoriaId: await _resolverCategoria(),
        cuentaOrigenId: drift.Value(_usaOrigen ? _cuentaOrigenId : null),
        cuentaDestinoId: drift.Value(_usaDestino ? _cuentaDestinoId : null),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref
          .read(transactionsLocalDatasourceProvider)
          .createTransaction(
            entry,
            metaId: _pideMeta ? _metaId : null,
            deudaId: _pideDeudaExistente ? _deudaId : null,
            transaccionOriginalId: _esReembolso
                ? _reembolsoOriginalId
                : widget.transaccionOriginalId,
            contactoNombre: _puedeCrearDeuda && _esNuevaDeuda
                ? _contactoController.text.trim()
                : '',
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

  Color _acento(BuildContext context) {
    if (_usaDestino && !_usaOrigen) return context.semanticColors.success;
    if (_usaOrigen && !_usaDestino) return context.colors.error;
    return context.colors.primary;
  }

  IconData get _icono {
    if (_esTransferencia) return Icons.swap_horiz_rounded;
    if (_esAporteMeta || _esRetiroMeta) return Icons.flag_outlined;
    if (_esReembolso) return Icons.replay_rounded;
    if (_esPrestamoRecibido ||
        _esPrestamoOtorgado ||
        _esPagoDeuda ||
        _esCobroDeuda) {
      return Icons.account_balance_outlined;
    }
    return _usaDestino
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = _acento(context);
    final title = _titulos[_tipo] ?? 'Nuevo movimiento';

    final categoriesAsync = ref.watch(
      categoriesByNatureProvider(_esIngreso ? 'INGRESO' : 'EGRESO'),
    );
    final accountsAsync = ref.watch(accountsProvider);
    final goalsAsync = ref.watch(activeGoalsProvider);
    final debtsAsync = ref.watch(activeDebtsProvider);
    final recentAsync = ref.watch(recentTransactionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: _guardando ? null : _submit,
            icon: const Icon(Icons.check_rounded),
            tooltip: 'Guardar movimiento',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            AppSpacing.section,
          ),
          children: [
            Center(
              child: CircleAvatar(
                radius: 28,
                backgroundColor: acento.withValues(alpha: 0.12),
                child: Icon(_icono, color: acento, size: 28),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            Container(
              decoration: BoxDecoration(
                color: acento.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(AppRadii.lg),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterLg,
                vertical: AppSpacing.gutterSm,
              ),
              child: TextFormField(
                controller: _montoController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: AppTypography.displayLgMobile.copyWith(color: acento),
                decoration: InputDecoration(
                  prefixText: r'$ ',
                  prefixStyle: AppTypography.headlineMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  hintText: '0',
                  border: InputBorder.none,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Monto requerido'
                    : null,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            if (_usaOrigen)
              accountsAsync.when(
                data: (accounts) => DropdownButtonFormField<int>(
                  initialValue: _cuentaOrigenId,
                  decoration: InputDecoration(
                    labelText: _esTransferencia ? 'Cuenta de origen' : 'Cuenta',
                    border: const OutlineInputBorder(),
                  ),
                  items: accounts
                      .map(
                        (account) => DropdownMenuItem(
                          value: account.id,
                          child: Text(account.nombre),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _cuentaOrigenId = value),
                  validator: (value) =>
                      value == null ? 'Selecciona una cuenta' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar cuentas'),
              ),
            if (_usaOrigen && _usaDestino)
              const SizedBox(height: AppSpacing.gutterMd),
            if (_usaDestino)
              accountsAsync.when(
                data: (accounts) => DropdownButtonFormField<int>(
                  initialValue: _cuentaDestinoId,
                  decoration: InputDecoration(
                    labelText: _esTransferencia
                        ? 'Cuenta de destino'
                        : 'Cuenta',
                    border: const OutlineInputBorder(),
                  ),
                  items: accounts
                      .map(
                        (account) => DropdownMenuItem(
                          value: account.id,
                          child: Text(account.nombre),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _cuentaDestinoId = value),
                  validator: (value) =>
                      value == null ? 'Selecciona una cuenta' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar cuentas'),
              ),
            if (_pideCategoria) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              categoriesAsync.when(
                data: (categories) => DropdownButtonFormField<int>(
                  initialValue: _categoriaId,
                  decoration: const InputDecoration(
                    labelText: 'Categoría',
                    border: OutlineInputBorder(),
                  ),
                  items: categories
                      .map(
                        (categoria) => DropdownMenuItem(
                          value: categoria.id,
                          child: Text(categoria.nombre),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _categoriaId = value),
                  validator: (value) =>
                      value == null ? 'Selecciona una categoría' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar categorías'),
              ),
            ],
            if (_pideMeta) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              goalsAsync.when(
                data: (goals) {
                  final visibles = goals
                      .where(
                        (goal) =>
                            !goal.estaArchivada &&
                            (!_esRetiroMeta || goal.montoActual > 0),
                      )
                      .toList();
                  if (visibles.isEmpty) {
                    return _Aviso(
                      icon: Icons.flag_outlined,
                      texto: _esAporteMeta
                          ? 'No tienes metas activas. Crea una en Planeación.'
                          : 'No hay metas con saldo disponible para retirar.',
                    );
                  }
                  return DropdownButtonFormField<int>(
                    initialValue: _metaId,
                    decoration: const InputDecoration(
                      labelText: 'Meta de ahorro',
                      border: OutlineInputBorder(),
                    ),
                    items: visibles
                        .map(
                          (goal) => DropdownMenuItem(
                            value: goal.id,
                            child: Text(goal.nombre),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _metaId = value),
                    validator: (value) =>
                        value == null ? 'Selecciona una meta' : null,
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar metas'),
              ),
            ],
            if (_puedeCrearDeuda) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: _OpcionChip(
                      label: 'Nueva deuda',
                      icon: Icons.add_card_outlined,
                      selected: _esNuevaDeuda,
                      color: acento,
                      onTap: () => setState(() {
                        _esNuevaDeuda = true;
                        _deudaId = null;
                      }),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: _OpcionChip(
                      label: 'Ampliar existente',
                      icon: Icons.link_rounded,
                      selected: !_esNuevaDeuda,
                      color: acento,
                      onTap: () => setState(() {
                        _esNuevaDeuda = false;
                        _contactoController.clear();
                      }),
                    ),
                  ),
                ],
              ),
            ],
            if (_puedeCrearDeuda && _esNuevaDeuda) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              TextFormField(
                controller: _contactoController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Acreedor / deudor',
                  hintText: 'Ej. Banco, Juan Pérez',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Indica con quién es la deuda'
                    : null,
              ),
            ],
            if (_pideDeudaExistente) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              debtsAsync.when(
                data: (debts) {
                  final visibles = debts
                      .where(
                        (debt) =>
                            debt.estaActiva && debt.tipoDeuda == _deudaEsperada,
                      )
                      .toList();
                  if (visibles.isEmpty) {
                    return _Aviso(
                      icon: Icons.account_balance_outlined,
                      texto: _deudaEsperada == 'POR_PAGAR'
                          ? 'No tienes deudas por pagar activas.'
                          : 'No tienes deudas por cobrar activas.',
                    );
                  }
                  return DropdownButtonFormField<int>(
                    initialValue: _deudaId,
                    decoration: InputDecoration(
                      labelText: _puedeCrearDeuda
                          ? 'Deuda a ampliar'
                          : 'Deuda relacionada',
                      border: const OutlineInputBorder(),
                    ),
                    items: visibles
                        .map(
                          (debt) => DropdownMenuItem(
                            value: debt.id,
                            child: Text(
                              '${debt.contacto} · '
                              '${CurrencyFormatter.formatCop(debt.montoRestante)}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _deudaId = value),
                    validator: (value) =>
                        value == null ? 'Selecciona una deuda' : null,
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar deudas'),
              ),
            ],
            if (_esReembolso) ...[
              const SizedBox(height: AppSpacing.gutterMd),
              recentAsync.when(
                data: (transactions) {
                  final egresos = transactions
                      .where(
                        (tx) => tx.tipoTransaccionId == DbConstants.tipoEgreso,
                      )
                      .take(50)
                      .toList();
                  if (egresos.isEmpty) {
                    return const _Aviso(
                      icon: Icons.receipt_long_outlined,
                      texto: 'No hay egresos disponibles para reembolsar.',
                    );
                  }
                  return DropdownButtonFormField<int>(
                    initialValue: _reembolsoOriginalId,
                    decoration: const InputDecoration(
                      labelText: 'Egreso original',
                      border: OutlineInputBorder(),
                    ),
                    items: egresos
                        .map(
                          (tx) => DropdownMenuItem(
                            value: tx.id,
                            child: Text(
                              '${tx.descripcion?.isNotEmpty == true ? tx.descripcion! : 'Egreso'} · '
                              '${CurrencyFormatter.formatCop(tx.monto)}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _reembolsoOriginalId = value),
                    validator: (value) =>
                        value == null ? 'Selecciona el egreso original' : null,
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Error al cargar movimientos'),
              ),
            ],
            const SizedBox(height: AppSpacing.gutterMd),
            InkWell(
              borderRadius: BorderRadius.circular(AppRadii.base),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _fecha,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _fecha = picked);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterMd,
                  vertical: AppSpacing.gutterMd,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(AppRadii.base),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: Text(
                        '${_fecha.day}/${_fecha.month}/${_fecha.year}',
                        style: AppTypography.bodyMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            TextFormField(
              controller: _descripcionController,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                hintText: '¿En qué se usó el dinero?',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.gutterMd),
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
              onPressed: _guardando ? null : _submit,
              style: FilledButton.styleFrom(backgroundColor: acento),
              icon: _guardando
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(_guardando ? 'Guardando…' : 'Guardar movimiento'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OpcionChip extends StatelessWidget {
  const _OpcionChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? color : colors.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.gutterMd,
          horizontal: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.12)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(color: selected ? color : colors.outlineVariant),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: foreground),
            const SizedBox(width: AppSpacing.gutterSm),
            Flexible(
              child: Text(
                label,
                style: AppTypography.labelSm.copyWith(color: foreground),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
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
