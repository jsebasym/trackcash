import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../planning/presentation/providers/planning_providers.dart';
import '../../domain/recurring_models.dart';
import '../providers/recurring_providers.dart';
import '../providers/transactions_providers.dart';

const _tiposRecurrentes = {
  DbConstants.tipoIngreso: 'Ingreso',
  DbConstants.tipoEgreso: 'Egreso',
  DbConstants.tipoTransferencia: 'Transferencia',
  DbConstants.tipoAporteMeta: 'Aporte a meta',
  DbConstants.tipoRetiroMeta: 'Retiro de meta',
  DbConstants.tipoPrestamoRecibido: 'Préstamo recibido',
  DbConstants.tipoPrestamoOtorgado: 'Préstamo otorgado',
  DbConstants.tipoPagoDeuda: 'Pago de deuda',
  DbConstants.tipoCobroDeuda: 'Cobro de deuda',
};

/// Formulario de creación y edición de transacciones recurrentes.
class RecurringFormSheet extends ConsumerStatefulWidget {
  const RecurringFormSheet({super.key, this.existing});

  final TransaccionRecurrenteRow? existing;

  bool get isEditing => existing != null;

  @override
  ConsumerState<RecurringFormSheet> createState() => _RecurringFormSheetState();
}

class _RecurringFormSheetState extends ConsumerState<RecurringFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _montoCtrl;
  late final TextEditingController _descripcionCtrl;

  late int _tipo;
  late String _frecuencia;
  late DateTime _fechaInicio;
  DateTime? _fechaFin;
  int? _categoriaId;
  int? _cuentaOrigenId;
  int? _cuentaDestinoId;
  int? _metaId;
  int? _deudaId;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _montoCtrl = TextEditingController(text: existing?.monto.toString() ?? '');
    _descripcionCtrl = TextEditingController(text: existing?.descripcion ?? '');
    _tipo = existing?.tipoTransaccionId ?? DbConstants.tipoEgreso;
    _frecuencia = existing?.frecuencia ?? RecurrenceFrequency.mensual;
    _fechaInicio = existing?.fechaInicio ?? DateTime.now();
    _fechaFin = existing?.fechaFin;
    _categoriaId = existing?.categoriaId;
    _cuentaOrigenId = existing?.cuentaOrigenId;
    _cuentaDestinoId = existing?.cuentaDestinoId;
    _metaId = existing?.metaId;
    _deudaId = existing?.deudaId;
  }

  @override
  void dispose() {
    _montoCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  bool get _requiereOrigen => const {
    DbConstants.tipoEgreso,
    DbConstants.tipoTransferencia,
    DbConstants.tipoAporteMeta,
    DbConstants.tipoPrestamoOtorgado,
    DbConstants.tipoPagoDeuda,
  }.contains(_tipo);

  bool get _requiereDestino => const {
    DbConstants.tipoIngreso,
    DbConstants.tipoTransferencia,
    DbConstants.tipoRetiroMeta,
    DbConstants.tipoPrestamoRecibido,
    DbConstants.tipoCobroDeuda,
  }.contains(_tipo);

  bool get _requiereCategoria =>
      _tipo == DbConstants.tipoIngreso || _tipo == DbConstants.tipoEgreso;

  bool get _requiereMeta =>
      _tipo == DbConstants.tipoAporteMeta ||
      _tipo == DbConstants.tipoRetiroMeta;

  bool get _requiereDeuda =>
      _tipo == DbConstants.tipoPagoDeuda || _tipo == DbConstants.tipoCobroDeuda;

  Future<int> _resolverCategoriaSistema() async {
    final db = ref.read(appDatabaseProvider);
    final nombre = switch (_tipo) {
      DbConstants.tipoTransferencia => DbConstants.categoriaTransferencias,
      DbConstants.tipoAporteMeta ||
      DbConstants.tipoRetiroMeta => DbConstants.categoriaAhorro,
      _ => DbConstants.categoriaDeudas,
    };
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

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final monto = CurrencyFormatter.parseCop(_montoCtrl.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Ingresa un monto válido.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final categoriaId = _requiereCategoria
          ? _categoriaId!
          : await _resolverCategoriaSistema();
      final ds = ref.read(recurringLocalDatasourceProvider);

      if (widget.isEditing) {
        await ds.updateRecurring(
          widget.existing!.id,
          monto: monto,
          tipoTransaccionId: _tipo,
          categoriaId: categoriaId,
          frecuencia: _frecuencia,
          fechaInicio: _fechaInicio,
          descripcion: _descripcionCtrl.text,
          cuentaOrigenId: _requiereOrigen ? _cuentaOrigenId : null,
          cuentaDestinoId: _requiereDestino ? _cuentaDestinoId : null,
          metaId: _requiereMeta ? _metaId : null,
          deudaId: _requiereDeuda ? _deudaId : null,
          fechaFin: _fechaFin,
        );
      } else {
        await ds.createRecurring(
          monto: monto,
          tipoTransaccionId: _tipo,
          categoriaId: categoriaId,
          frecuencia: _frecuencia,
          fechaInicio: _fechaInicio,
          descripcion: _descripcionCtrl.text,
          cuentaOrigenId: _requiereOrigen ? _cuentaOrigenId : null,
          cuentaDestinoId: _requiereDestino ? _cuentaDestinoId : null,
          metaId: _requiereMeta ? _metaId : null,
          deudaId: _requiereDeuda ? _deudaId : null,
          fechaFin: _fechaFin,
        );
      }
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

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accountsAsync = ref.watch(accountsProvider);
    final categoriasAsync = ref.watch(
      categoriesByNatureProvider(
        _tipo == DbConstants.tipoIngreso ? 'INGRESO' : 'EGRESO',
      ),
    );
    final metasAsync = ref.watch(activeGoalsProvider);
    final deudasAsync = ref.watch(activeDebtsProvider);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.92,
        ),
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
          child: Form(
            key: _formKey,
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
                      Icon(Icons.repeat_rounded, color: colors.primary),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Text(
                        widget.isEditing
                            ? 'Editar recurrencia'
                            : 'Nueva recurrencia',
                        style: AppTypography.headlineMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  DropdownButtonFormField<int>(
                    initialValue: _tipo,
                    decoration: const InputDecoration(
                      labelText: 'Tipo de movimiento',
                      border: OutlineInputBorder(),
                    ),
                    items: _tiposRecurrentes.entries
                        .map(
                          (entry) => DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() {
                      _tipo = value ?? _tipo;
                      _categoriaId = null;
                      _metaId = null;
                      _deudaId = null;
                    }),
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  TextFormField(
                    controller: _montoCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Monto',
                      prefixText: r'$ ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Monto requerido'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  TextFormField(
                    controller: _descripcionCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Descripción (opcional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  if (_requiereCategoria)
                    categoriasAsync.when(
                      data: (categorias) => DropdownButtonFormField<int>(
                        key: ValueKey('cat-$_tipo'),
                        initialValue: _categoriaId,
                        decoration: const InputDecoration(
                          labelText: 'Categoría',
                          border: OutlineInputBorder(),
                        ),
                        items: categorias
                            .map(
                              (categoria) => DropdownMenuItem(
                                value: categoria.id,
                                child: Text(categoria.nombre),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _categoriaId = value),
                        validator: (value) =>
                            value == null ? 'Selecciona una categoría' : null,
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (error, _) => Text('Error: $error'),
                    ),
                  if (_requiereOrigen || _requiereDestino)
                    accountsAsync.when(
                      data: (accounts) => Column(
                        children: [
                          if (_requiereOrigen) ...[
                            const SizedBox(height: AppSpacing.gutterMd),
                            DropdownButtonFormField<int>(
                              initialValue: _cuentaOrigenId,
                              decoration: const InputDecoration(
                                labelText: 'Cuenta de origen',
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
                              onChanged: (value) =>
                                  setState(() => _cuentaOrigenId = value),
                              validator: (value) => value == null
                                  ? 'Selecciona una cuenta'
                                  : null,
                            ),
                          ],
                          if (_requiereDestino) ...[
                            const SizedBox(height: AppSpacing.gutterMd),
                            DropdownButtonFormField<int>(
                              initialValue: _cuentaDestinoId,
                              decoration: const InputDecoration(
                                labelText: 'Cuenta de destino',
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
                              onChanged: (value) =>
                                  setState(() => _cuentaDestinoId = value),
                              validator: (value) => value == null
                                  ? 'Selecciona una cuenta'
                                  : null,
                            ),
                          ],
                        ],
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (error, _) => Text('Error: $error'),
                    ),
                  if (_requiereMeta)
                    metasAsync.when(
                      data: (metas) => Column(
                        children: [
                          const SizedBox(height: AppSpacing.gutterMd),
                          DropdownButtonFormField<int>(
                            initialValue: _metaId,
                            decoration: const InputDecoration(
                              labelText: 'Meta de ahorro',
                              border: OutlineInputBorder(),
                            ),
                            items: metas
                                .map(
                                  (meta) => DropdownMenuItem(
                                    value: meta.id,
                                    child: Text(meta.nombre),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _metaId = value),
                            validator: (value) =>
                                value == null ? 'Selecciona una meta' : null,
                          ),
                        ],
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (error, _) => Text('Error: $error'),
                    ),
                  if (_requiereDeuda)
                    deudasAsync.when(
                      data: (deudas) => Column(
                        children: [
                          const SizedBox(height: AppSpacing.gutterMd),
                          DropdownButtonFormField<int>(
                            initialValue: _deudaId,
                            decoration: const InputDecoration(
                              labelText: 'Deuda relacionada',
                              border: OutlineInputBorder(),
                            ),
                            items: deudas
                                .map(
                                  (deuda) => DropdownMenuItem(
                                    value: deuda.id,
                                    child: Text(
                                      '${deuda.contacto} · ${deuda.montoRestante}',
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _deudaId = value),
                            validator: (value) =>
                                value == null ? 'Selecciona una deuda' : null,
                          ),
                        ],
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (error, _) => Text('Error: $error'),
                    ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  DropdownButtonFormField<String>(
                    initialValue: _frecuencia,
                    decoration: const InputDecoration(
                      labelText: 'Frecuencia',
                      border: OutlineInputBorder(),
                    ),
                    items: RecurrenceFrequency.all
                        .map(
                          (frecuencia) => DropdownMenuItem(
                            value: frecuencia,
                            child: Text(RecurrenceFrequency.label(frecuencia)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _frecuencia = value ?? _frecuencia),
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  _FechaTile(
                    label: 'Inicio',
                    date: _fechaInicio,
                    onPicked: (date) => setState(() => _fechaInicio = date),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  _FechaTile(
                    label: _fechaFin == null
                        ? 'Fin (opcional)'
                        : 'Fin ${_fechaFin!.day}/${_fechaFin!.month}/${_fechaFin!.year}',
                    date: _fechaFin,
                    onPicked: (date) => setState(() => _fechaFin = date),
                    onClear: _fechaFin == null
                        ? null
                        : () => setState(() => _fechaFin = null),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.gutterMd),
                    Text(
                      _error!,
                      style: AppTypography.bodySm.copyWith(color: colors.error),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.gutterXl),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            widget.isEditing ? 'Guardar' : 'Crear recurrencia',
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FechaTile extends StatelessWidget {
  const _FechaTile({
    required this.label,
    required this.date,
    required this.onPicked,
    this.onClear,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime> onPicked;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadii.base),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onPicked(picked);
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
                label,
                style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
              ),
            ),
            if (onClear != null)
              IconButton(
                onPressed: onClear,
                icon: Icon(Icons.close_rounded, size: 18, color: colors.error),
              )
            else
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
