import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../transactions/presentation/providers/transactions_providers.dart';
import '../providers/planning_providers.dart';

enum PlanningEntity { budget, goal, debt }

/// Hoja de creación de presupuestos, metas y deudas.
///
/// Se abre desde el botón “+” de Planeación y usa exclusivamente la base de
/// datos local. Al guardar devuelve `true` para refrescar la vista.
class AddPlanningSheet extends ConsumerStatefulWidget {
  const AddPlanningSheet({
    super.key,
    this.initialEntity = PlanningEntity.budget,
    this.month,
  });

  final PlanningEntity initialEntity;
  final DateTime? month;

  @override
  ConsumerState<AddPlanningSheet> createState() => _AddPlanningSheetState();
}

class _AddPlanningSheetState extends ConsumerState<AddPlanningSheet> {
  final _formKey = GlobalKey<FormState>();
  final _montoCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _contactoCtrl = TextEditingController();
  final _descripcionCtrl = TextEditingController();

  late PlanningEntity _entity;
  late DateTime _fecha;
  DateTime? _fechaVencimiento;
  int? _categoriaId;
  String _tipoDeuda = 'POR_PAGAR';
  String _metaColor = '#4C9A6B';
  bool _saving = false;
  String? _error;

  static const _colores = [
    '#4C9A6B',
    '#2680A6',
    '#C3B299',
    '#BA1A1A',
    '#875301',
    '#6A5D48',
  ];

  @override
  void initState() {
    super.initState();
    _entity = widget.initialEntity;
    _fecha = DateTime.now();
    if (_entity == PlanningEntity.debt) {
      _fecha = DateTime.now();
    }
  }

  @override
  void dispose() {
    _montoCtrl.dispose();
    _nombreCtrl.dispose();
    _contactoCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    final monto = CurrencyFormatter.parseCop(_montoCtrl.text);
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Ingresa un monto válido mayor a cero.');
      return;
    }

    setState(() => _saving = true);
    try {
      switch (_entity) {
        case PlanningEntity.budget:
          if (_categoriaId == null) {
            setState(() => _error = 'Selecciona una categoría de egreso.');
            return;
          }
          final mes = widget.month ?? DateTime.now();
          await ref
              .read(budgetsLocalDatasourceProvider)
              .createBudget(
                categoriaId: _categoriaId!,
                month: mes.month,
                year: mes.year,
                montoLimite: monto,
              );
        case PlanningEntity.goal:
          await ref
              .read(goalsLocalDatasourceProvider)
              .createGoal(
                nombre: _nombreCtrl.text,
                montoObjetivo: monto,
                descripcion: _descripcionCtrl.text,
                fechaLimite: _fecha,
                color: _metaColor,
              );
        case PlanningEntity.debt:
          await ref
              .read(debtsLocalDatasourceProvider)
              .createDebt(
                tipoDeuda: _tipoDeuda,
                contacto: _contactoCtrl.text,
                montoInicial: monto,
                fechaAdquisicion: _fecha,
                fechaVencimiento: _fechaVencimiento,
                descripcion: _descripcionCtrl.text,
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

  String get _titulo {
    switch (_entity) {
      case PlanningEntity.budget:
        return 'Nuevo presupuesto';
      case PlanningEntity.goal:
        return 'Nueva meta de ahorro';
      case PlanningEntity.debt:
        return 'Nueva deuda';
    }
  }

  Color _acento(BuildContext context) {
    switch (_entity) {
      case PlanningEntity.budget:
        return context.colors.primary;
      case PlanningEntity.goal:
        return context.semanticColors.success;
      case PlanningEntity.debt:
        return context.colors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = _acento(context);
    final categoriasAsync = ref.watch(categoriesByNatureProvider('EGRESO'));

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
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
                      CircleAvatar(
                        backgroundColor: acento.withValues(alpha: 0.12),
                        child: Icon(_iconFor(_entity), color: acento, size: 20),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Text(
                          _titulo,
                          style: AppTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Row(
                    children: PlanningEntity.values.map((entity) {
                      final selected = _entity == entity;
                      final color = _colorFor(entity, context);
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _TipoChip(
                            label: switch (entity) {
                              PlanningEntity.budget => 'Presupuesto',
                              PlanningEntity.goal => 'Meta',
                              PlanningEntity.debt => 'Deuda',
                            },
                            icon: _iconFor(entity),
                            selected: selected,
                            color: color,
                            onTap: () => setState(() {
                              _entity = entity;
                              _error = null;
                            }),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  if (_entity == PlanningEntity.debt) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _TipoChip(
                            label: 'Por pagar',
                            icon: Icons.arrow_upward_rounded,
                            selected: _tipoDeuda == 'POR_PAGAR',
                            color: colors.error,
                            horizontal: true,
                            onTap: () =>
                                setState(() => _tipoDeuda = 'POR_PAGAR'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: _TipoChip(
                            label: 'Por cobrar',
                            icon: Icons.arrow_downward_rounded,
                            selected: _tipoDeuda == 'POR_COBRAR',
                            color: context.semanticColors.success,
                            horizontal: true,
                            onTap: () =>
                                setState(() => _tipoDeuda = 'POR_COBRAR'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                  ],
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
                      controller: _montoCtrl,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: AppTypography.displayLgMobile.copyWith(
                        color: acento,
                      ),
                      decoration: InputDecoration(
                        prefixText: r'$ ',
                        prefixStyle: AppTypography.headlineMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                        hintText: '0',
                        border: InputBorder.none,
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Monto requerido'
                          : null,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  if (_entity == PlanningEntity.budget)
                    categoriasAsync.when(
                      data: (categorias) => DropdownButtonFormField<int>(
                        initialValue: _categoriaId,
                        decoration: const InputDecoration(
                          labelText: 'Categoría de egreso',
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
                  if (_entity == PlanningEntity.goal) ...[
                    TextFormField(
                      controller: _nombreCtrl,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Nombre de la meta',
                        hintText: 'Ej. Viaje, fondo de emergencia',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Nombre requerido'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    TextFormField(
                      controller: _descripcionCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Descripción (opcional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    _FechaTile(
                      label: 'Fecha límite',
                      date: _fecha,
                      onPicked: (date) => setState(() => _fecha = date),
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                    Text(
                      'Color',
                      style: AppTypography.labelLg.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Wrap(
                      spacing: AppSpacing.gutterMd,
                      children: _colores.map((hex) {
                        final color = _colorFromHex(hex, colors.primary);
                        final selected = _metaColor == hex;
                        return GestureDetector(
                          onTap: () => setState(() => _metaColor = hex),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? colors.onSurface
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: selected
                                ? const Icon(
                                    Icons.check,
                                    size: 16,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                  if (_entity == PlanningEntity.debt) ...[
                    TextFormField(
                      controller: _contactoCtrl,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Acreedor / deudor',
                        hintText: 'Ej. Banco, Juan Pérez',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Indica con quién es la deuda'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    TextFormField(
                      controller: _descripcionCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Descripción (opcional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    _FechaTile(
                      label: 'Fecha de adquisición',
                      date: _fecha,
                      onPicked: (date) => setState(() => _fecha = date),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    _FechaTile(
                      label: _fechaVencimiento == null
                          ? 'Fecha de vencimiento (opcional)'
                          : 'Vence: ${_formatDate(_fechaVencimiento!)}',
                      date: _fechaVencimiento,
                      onPicked: (date) =>
                          setState(() => _fechaVencimiento = date),
                      onClear: _fechaVencimiento == null
                          ? null
                          : () => setState(() => _fechaVencimiento = null),
                    ),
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
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: acento,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.gutterLg,
                      ),
                    ),
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            switch (_entity) {
                              PlanningEntity.budget => 'Crear presupuesto',
                              PlanningEntity.goal => 'Crear meta',
                              PlanningEntity.debt => 'Registrar deuda',
                            },
                            style: AppTypography.labelLg.copyWith(
                              color: Colors.white,
                            ),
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

  IconData _iconFor(PlanningEntity entity) {
    switch (entity) {
      case PlanningEntity.budget:
        return Icons.pie_chart_outline_rounded;
      case PlanningEntity.goal:
        return Icons.flag_outlined;
      case PlanningEntity.debt:
        return Icons.account_balance_outlined;
    }
  }

  Color _colorFor(PlanningEntity entity, BuildContext context) {
    switch (entity) {
      case PlanningEntity.budget:
        return context.colors.primary;
      case PlanningEntity.goal:
        return context.semanticColors.success;
      case PlanningEntity.debt:
        return context.colors.error;
    }
  }

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';

  Color _colorFromHex(String hex, Color fallback) {
    final value = hex.replaceFirst('#', '');
    final parsed = int.tryParse(value, radix: 16);
    if (parsed == null) return fallback;
    return Color(0xFF000000 | parsed);
  }
}

class _TipoChip extends StatelessWidget {
  const _TipoChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
    this.horizontal = false,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? color : colors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: AnimatedContainer(
        duration: AppMotion.stateChangeDuration,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.gutterMd,
          horizontal: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.12)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: selected ? color : colors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: horizontal
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 16, color: foreground),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Text(
                    label,
                    style: AppTypography.labelSm.copyWith(color: foreground),
                  ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: foreground),
                  const SizedBox(height: AppSpacing.gutterXs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelSm.copyWith(color: foreground),
                  ),
                ],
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
                tooltip: 'Quitar fecha',
              )
            else
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
