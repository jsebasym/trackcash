import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../providers/categories_providers.dart';

/// Formulario de creación y renombrado de categorías.
class CategoryFormSheet extends ConsumerStatefulWidget {
  const CategoryFormSheet({super.key, this.category});

  final CategoriaRow? category;

  bool get isEditing => category != null;

  @override
  ConsumerState<CategoryFormSheet> createState() => _CategoryFormSheetState();
}

class _CategoryFormSheetState extends ConsumerState<CategoryFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late String _naturaleza;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _nombreCtrl = TextEditingController(text: widget.category?.nombre ?? '');
    _naturaleza = widget.category?.naturaleza ?? 'EGRESO';
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final ds = ref.read(categoriesLocalDatasourceProvider);
      if (widget.isEditing) {
        await ds.renameCategory(widget.category!.id, _nombreCtrl.text);
      } else {
        await ds.createCategory(
          nombre: _nombreCtrl.text,
          naturaleza: _naturaleza,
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
    final isEditing = widget.isEditing;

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
                  Text(
                    isEditing ? 'Editar categoría' : 'Nueva categoría',
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  if (!isEditing) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _NaturalezaChip(
                            label: 'Ingreso',
                            icon: Icons.trending_up_rounded,
                            selected: _naturaleza == 'INGRESO',
                            color: context.semanticColors.success,
                            onTap: () =>
                                setState(() => _naturaleza = 'INGRESO'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        Expanded(
                          child: _NaturalezaChip(
                            label: 'Egreso',
                            icon: Icons.trending_down_rounded,
                            selected: _naturaleza == 'EGRESO',
                            color: colors.error,
                            onTap: () => setState(() => _naturaleza = 'EGRESO'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                  ],
                  TextFormField(
                    controller: _nombreCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Nombre',
                      hintText: 'Ej. Mascotas, Freelance',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Nombre requerido'
                        : null,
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
                        : Text(isEditing ? 'Guardar' : 'Crear categoría'),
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

class _NaturalezaChip extends StatelessWidget {
  const _NaturalezaChip({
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
      child: AnimatedContainer(
        duration: AppMotion.stateChangeDuration,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterLg),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.1)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: selected ? color : colors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: foreground),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              label,
              style: AppTypography.labelSm.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}
