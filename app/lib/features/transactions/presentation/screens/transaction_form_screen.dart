import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/constants/db_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../providers/transactions_providers.dart';

class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({
    super.key,
    required this.tipoTransaccionId,
  });

  final int tipoTransaccionId;

  @override
  ConsumerState<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _montoController = TextEditingController();
  final _descripcionController = TextEditingController();
  
  DateTime _fecha = DateTime.now();
  int? _categoriaId;
  int? _cuentaOrigenId;
  int? _cuentaDestinoId;

  bool get _isIngreso => widget.tipoTransaccionId == DbConstants.tipoIngreso;
  bool get _isEgreso => widget.tipoTransaccionId == DbConstants.tipoEgreso;
  bool get _isTransferencia => widget.tipoTransaccionId == DbConstants.tipoTransferencia;

  @override
  void dispose() {
    _montoController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final monto = int.tryParse(_montoController.text);
    if (monto == null || monto <= 0) return;

    final entry = TransaccionesCompanion.insert(
      monto: monto,
      fecha: _fecha,
      descripcion: drift.Value(_descripcionController.text.isEmpty ? null : _descripcionController.text),
      tipoTransaccionId: widget.tipoTransaccionId,
      categoriaId: _categoriaId!,
      cuentaOrigenId: drift.Value(_cuentaOrigenId),
      cuentaDestinoId: drift.Value(_cuentaDestinoId),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    try {
      await ref.read(transactionsLocalDatasourceProvider).createTransaction(entry);
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al registrar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final title = _isIngreso 
        ? 'Nuevo Ingreso' 
        : _isEgreso 
            ? 'Nuevo Gasto' 
            : 'Transferencia';

    final categoriesAsync = ref.watch(categoriesByNatureProvider(_isIngreso ? 'INGRESO' : 'EGRESO'));
    final accountsAsync = ref.watch(accountsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: _submit,
            icon: const Icon(Icons.check_rounded),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.pageMargin),
          children: [
            // Monto
            TextFormField(
              controller: _montoController,
              keyboardType: TextInputType.number,
              style: AppTypography.displayLgMobile.copyWith(color: colors.primary),
              decoration: const InputDecoration(
                labelText: 'Monto',
                prefixText: '\$ ',
                hintText: '0',
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
            ),
            const SizedBox(height: AppSpacing.gutterXl),

            // Cuenta Origen (para Egresos y Transferencias)
            if (_isEgreso || _isTransferencia)
              accountsAsync.when(
                data: (accounts) => DropdownButtonFormField<int>(
                  value: _cuentaOrigenId,
                  decoration: const InputDecoration(labelText: 'Cuenta de Origen'),
                  items: accounts.map((a) => DropdownMenuItem(
                    value: a.id,
                    child: Text(a.nombre),
                  )).toList(),
                  onChanged: (val) => setState(() => _cuentaOrigenId = val),
                  validator: (v) => v == null ? 'Selecciona una cuenta' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error al cargar cuentas'),
              ),
            
            if (_isEgreso || _isTransferencia) const SizedBox(height: AppSpacing.gutterLg),

            // Cuenta Destino (para Ingresos y Transferencias)
            if (_isIngreso || _isTransferencia)
              accountsAsync.when(
                data: (accounts) => DropdownButtonFormField<int>(
                  value: _cuentaDestinoId,
                  decoration: const InputDecoration(labelText: 'Cuenta de Destino'),
                  items: accounts.map((a) => DropdownMenuItem(
                    value: a.id,
                    child: Text(a.nombre),
                  )).toList(),
                  onChanged: (val) => setState(() => _cuentaDestinoId = val),
                  validator: (v) => v == null ? 'Selecciona una cuenta' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error al cargar cuentas'),
              ),
            
            if (_isIngreso || _isTransferencia) const SizedBox(height: AppSpacing.gutterLg),

            // Categoría
            if (!_isTransferencia)
              categoriesAsync.when(
                data: (categories) => DropdownButtonFormField<int>(
                  value: _categoriaId,
                  decoration: const InputDecoration(labelText: 'Categoría'),
                  items: categories.map((c) => DropdownMenuItem(
                    value: c.id,
                    child: Text(c.nombre),
                  )).toList(),
                  onChanged: (val) => setState(() => _categoriaId = val),
                  validator: (v) => v == null ? 'Selecciona una categoría' : null,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Error al cargar categorías'),
              ),

            if (!_isTransferencia) const SizedBox(height: AppSpacing.gutterLg),

            // Fecha
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Fecha'),
              subtitle: Text('${_fecha.day}/${_fecha.month}/${_fecha.year}'),
              trailing: const Icon(Icons.calendar_today_rounded),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _fecha,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _fecha = picked);
              },
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Descripción
            TextFormField(
              controller: _descripcionController,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                hintText: '¿En qué se usó el dinero?',
              ),
              maxLines: 2,
            ),
            
            const SizedBox(height: AppSpacing.section),
            
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Guardar Transacción'),
            ),
          ],
        ),
      ),
    );
  }
}
