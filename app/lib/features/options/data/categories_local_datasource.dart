import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Fuente de datos local para categorías de ingreso y egreso.
///
/// Las categorías del sistema (Ahorro, Otros, Transferencias, Deudas,
/// Ajuste de Saldo) no se pueden renombrar ni eliminar.
class CategoriesLocalDatasource {
  CategoriesLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<CategoriaRow>> watchCategories({bool includeInactive = false}) {
    final query = _db.select(_db.categorias);
    if (!includeInactive) {
      query.where((t) => t.estado.equals('ACTIVA'));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.naturaleza),
      (t) => OrderingTerm.asc(t.nombre),
    ]);
    return query.watch();
  }

  Future<CategoriaRow?> findById(int id) {
    return (_db.select(
      _db.categorias,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> createCategory({
    required String nombre,
    required String naturaleza,
  }) async {
    final nombreLimpio = nombre.trim();
    if (nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la categoría es obligatorio.');
    }
    if (naturaleza != 'INGRESO' && naturaleza != 'EGRESO') {
      throw ArgumentError('La naturaleza debe ser INGRESO o EGRESO.');
    }

    final existente =
        await (_db.select(_db.categorias)..where(
              (t) =>
                  t.nombre.equals(nombreLimpio) &
                  t.naturaleza.equals(naturaleza),
            ))
            .getSingleOrNull();
    if (existente != null) {
      throw StateError('Ya existe una categoría con ese nombre.');
    }

    final now = DateTime.now();
    return _db
        .into(_db.categorias)
        .insert(
          CategoriasCompanion.insert(
            nombre: nombreLimpio,
            naturaleza: naturaleza,
            createdAt: now,
          ),
        );
  }

  Future<void> renameCategory(int id, String nombre) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La categoría no existe.');
    }
    if (actual.esSistema) {
      throw StateError('Las categorías del sistema no se pueden renombrar.');
    }
    final nombreLimpio = nombre.trim();
    if (nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la categoría es obligatorio.');
    }

    final existente =
        await (_db.select(_db.categorias)..where(
              (t) =>
                  t.nombre.equals(nombreLimpio) &
                  t.naturaleza.equals(actual.naturaleza) &
                  t.id.equals(id).not(),
            ))
            .getSingleOrNull();
    if (existente != null) {
      throw StateError('Ya existe una categoría con ese nombre.');
    }

    await (_db.update(_db.categorias)..where((t) => t.id.equals(id))).write(
      CategoriasCompanion(nombre: Value(nombreLimpio)),
    );
  }

  Future<void> setActive(int id, bool active) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La categoría no existe.');
    }
    if (actual.esSistema && !active) {
      throw StateError('Las categorías del sistema no se pueden desactivar.');
    }
    await (_db.update(_db.categorias)..where((t) => t.id.equals(id))).write(
      CategoriasCompanion(estado: Value(active ? 'ACTIVA' : 'INACTIVA')),
    );
  }

  /// Elimina una categoría solo si no tiene movimientos ni presupuestos.
  Future<void> deleteCategory(int id) async {
    final actual = await findById(id);
    if (actual == null) return;
    if (actual.esSistema) {
      throw StateError('Las categorías del sistema no se pueden eliminar.');
    }

    final movimientos =
        await (_db.select(_db.transacciones)
              ..where((t) => t.categoriaId.equals(id))
              ..limit(1))
            .get();
    if (movimientos.isNotEmpty) {
      throw StateError(
        'La categoría tiene movimientos asociados; desactívala en su lugar.',
      );
    }

    final presupuestos =
        await (_db.select(_db.presupuestos)
              ..where((t) => t.categoriaId.equals(id))
              ..limit(1))
            .get();
    if (presupuestos.isNotEmpty) {
      throw StateError(
        'La categoría tiene presupuestos asociados; desactívala en lugar de eliminarla.',
      );
    }

    final recurrentes =
        await (_db.select(_db.transaccionesRecurrentes)
              ..where((t) => t.categoriaId.equals(id))
              ..limit(1))
            .get();
    if (recurrentes.isNotEmpty) {
      throw StateError(
        'La categoría está en uso por una recurrencia; desactívala en lugar de eliminarla.',
      );
    }

    await (_db.delete(_db.categorias)..where((t) => t.id.equals(id))).go();
  }
}
