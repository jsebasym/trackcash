import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../data/categories_local_datasource.dart';
import '../providers/categories_providers.dart';
import '../widgets/category_form_sheet.dart';

/// Gestión de categorías de ingreso y egreso.
class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  Future<void> _abrirFormulario(
    BuildContext context, {
    CategoriaRow? category,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CategoryFormSheet(category: category),
    );
  }

  Future<void> _ejecutar(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final categoriesAsync = ref.watch(allCategoriesIncludingInactiveProvider);
    final ds = ref.read(categoriesLocalDatasourceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Categorías')),
      body: categoriesAsync.when(
        data: (categories) {
          final ingresos = categories
              .where((c) => c.naturaleza == 'INGRESO')
              .toList();
          final egresos = categories
              .where((c) => c.naturaleza == 'EGRESO')
              .toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.section + AppSpacing.gutterXl,
            ),
            children: [
              _Group(
                title: 'Ingresos',
                color: context.semanticColors.success,
                categories: ingresos,
                ds: ds,
                onEdit: (category) =>
                    _abrirFormulario(context, category: category),
                onExecute: (action) => _ejecutar(context, action),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              _Group(
                title: 'Egresos',
                color: colors.error,
                categories: egresos,
                ds: ds,
                onEdit: (category) =>
                    _abrirFormulario(context, category: category),
                onExecute: (action) => _ejecutar(context, action),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.pageMargin),
            child: Text('Error al cargar categorías: $error'),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(context),
        tooltip: 'Nueva categoría',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({
    required this.title,
    required this.color,
    required this.categories,
    required this.ds,
    required this.onEdit,
    required this.onExecute,
  });

  final String title;
  final Color color;
  final List<CategoriaRow> categories;
  final CategoriesLocalDatasource ds;
  final ValueChanged<CategoriaRow> onEdit;
  final ValueChanged<Future<void> Function()> onExecute;

  Future<void> _eliminar(BuildContext context, CategoriaRow category) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar categoría'),
        content: Text(
          '¿Eliminar “${category.nombre}”? Solo es posible si no tiene '
          'movimientos ni presupuestos asociados.',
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
    if (confirmar == true) {
      onExecute(() => ds.deleteCategory(category.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
              style: AppTypography.labelLg.copyWith(color: colors.onSurface),
            ),
            const SizedBox(width: AppSpacing.gutterSm),
            Text(
              '(${categories.length})',
              style: AppTypography.bodySm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: categories.map((category) {
              final inactiva = category.estado != 'ACTIVA';
              return Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundColor: color.withValues(alpha: 0.12),
                      child: Text(
                        category.nombre.isNotEmpty
                            ? category.nombre[0].toUpperCase()
                            : '?',
                        style: AppTypography.labelSm.copyWith(color: color),
                      ),
                    ),
                    title: Text(
                      category.nombre,
                      style: AppTypography.bodyMd.copyWith(
                        color: inactiva
                            ? colors.onSurfaceVariant
                            : colors.onSurface,
                        decoration: inactiva
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: category.esSistema
                        ? Text(
                            'Categoría del sistema',
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          )
                        : null,
                    trailing: category.esSistema
                        ? Icon(
                            Icons.lock_outline_rounded,
                            size: 18,
                            color: colors.onSurfaceVariant,
                          )
                        : PopupMenuButton<String>(
                            onSelected: (value) {
                              switch (value) {
                                case 'edit':
                                  onEdit(category);
                                case 'toggle':
                                  onExecute(
                                    () => ds.setActive(category.id, inactiva),
                                  );
                                case 'delete':
                                  _eliminar(context, category);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Renombrar'),
                              ),
                              PopupMenuItem(
                                value: 'toggle',
                                child: Text(
                                  inactiva ? 'Reactivar' : 'Desactivar',
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                  ),
                  if (category != categories.last) const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
