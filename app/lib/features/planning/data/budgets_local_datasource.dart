import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/budget_with_spending.dart';

/// Fuente de datos local de presupuestos mensuales por categoría.
///
/// El gasto de un presupuesto se calcula a partir de las transacciones reales:
/// - Suma de EGRESOS de la categoría dentro del mes (RF-19).
/// - Menos los REEMBOLSOS registrados en ese mes, que devuelven cupo al
///   presupuesto (RF-21).
class BudgetsLocalDatasource {
  BudgetsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<BudgetWithSpending>> watchBudgetsWithSpending(
    int month,
    int year,
  ) {
    if (month < 1 || month > 12) {
      throw ArgumentError('El mes debe estar entre 1 y 12.');
    }
    if (year < 2020) {
      throw ArgumentError('El año debe ser mayor o igual a 2020.');
    }

    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 1);
    final startMs = start.millisecondsSinceEpoch;
    final endMs = end.millisecondsSinceEpoch;

    final query = _db.customSelect(
      '''
      SELECT
        p.id AS id,
        p.categoria_id AS categoria_id,
        p.mes AS mes,
        p.anio AS anio,
        p.monto_limite AS monto_limite,
        p.heredado_de_id AS heredado_de_id,
        c.nombre AS categoria_nombre,
        c.color AS categoria_color,
        c.icono AS categoria_icono,
        COALESCE((
          SELECT SUM(t.monto) FROM transacciones t
          WHERE t.categoria_id = p.categoria_id
            AND t.tipo_transaccion_id = 2
            AND t.fecha >= ? AND t.fecha < ?
        ), 0) AS monto_gastado,
        COALESCE((
          SELECT SUM(t.monto) FROM transacciones t
          WHERE t.categoria_id = p.categoria_id
            AND t.tipo_transaccion_id = 4
            AND t.fecha >= ? AND t.fecha < ?
        ), 0) AS monto_reembolsado
      FROM presupuestos p
      INNER JOIN categorias c ON c.id = p.categoria_id
      WHERE p.mes = ? AND p.anio = ?
      ORDER BY c.nombre ASC
      ''',
      variables: [
        Variable.withInt(startMs),
        Variable.withInt(endMs),
        Variable.withInt(startMs),
        Variable.withInt(endMs),
        Variable.withInt(month),
        Variable.withInt(year),
      ],
      readsFrom: {_db.presupuestos, _db.categorias, _db.transacciones},
    );

    return query.watch().map((rows) {
      return rows
          .map((row) {
            return BudgetWithSpending(
              id: row.read<int>('id'),
              categoriaId: row.read<int>('categoria_id'),
              categoriaNombre: row.read<String>('categoria_nombre'),
              categoriaColor: row.readNullable<String>('categoria_color'),
              categoriaIcono: row.readNullable<String>('categoria_icono'),
              mes: row.read<int>('mes'),
              anio: row.read<int>('anio'),
              montoLimite: row.read<int>('monto_limite'),
              montoGastado: row.read<int>('monto_gastado'),
              montoReembolsado: row.read<int>('monto_reembolsado'),
              heredadoDeId: row.readNullable<int>('heredado_de_id'),
            );
          })
          .toList(growable: false);
    });
  }

  Future<List<PresupuestoRow>> getBudgetsForMonth(int month, int year) {
    return (_db.select(_db.presupuestos)
          ..where((t) => t.mes.equals(month) & t.anio.equals(year))
          ..orderBy([(t) => OrderingTerm.asc(t.categoriaId)]))
        .get();
  }

  Future<PresupuestoRow?> findById(int id) {
    return (_db.select(
      _db.presupuestos,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<PresupuestoRow?> findByCategoryMonth(
    int categoriaId,
    int month,
    int year,
  ) {
    return (_db.select(_db.presupuestos)..where(
          (t) =>
              t.categoriaId.equals(categoriaId) &
              t.mes.equals(month) &
              t.anio.equals(year),
        ))
        .getSingleOrNull();
  }

  Future<int> createBudget({
    required int categoriaId,
    required int month,
    required int year,
    required int montoLimite,
    int? heredadoDeId,
  }) async {
    _validateBudget(month: month, year: year, montoLimite: montoLimite);

    final existente = await findByCategoryMonth(categoriaId, month, year);
    if (existente != null) {
      throw StateError('Ya existe un presupuesto para esa categoría y mes.');
    }

    final now = DateTime.now();
    return _db
        .into(_db.presupuestos)
        .insert(
          PresupuestosCompanion.insert(
            categoriaId: categoriaId,
            mes: month,
            anio: year,
            montoLimite: montoLimite,
            heredadoDeId: Value(heredadoDeId),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateBudget(int id, {required int montoLimite}) async {
    if (montoLimite <= 0) {
      throw ArgumentError('El monto límite debe ser mayor a cero.');
    }
    final existente = await findById(id);
    if (existente == null) {
      throw StateError('El presupuesto no existe.');
    }
    await (_db.update(_db.presupuestos)..where((t) => t.id.equals(id))).write(
      PresupuestosCompanion(
        montoLimite: Value(montoLimite),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteBudget(int id) async {
    await (_db.delete(_db.presupuestos)..where((t) => t.id.equals(id))).go();
  }

  /// Copia los presupuestos del mes anterior si el mes destino está vacío.
  ///
  /// Devuelve la cantidad de presupuestos heredados. Si el mes destino ya
  /// tiene presupuestos no se duplica nada (idempotente al abrir la pantalla).
  Future<int> inheritFromPreviousMonth(int month, int year) async {
    if (month < 1 || month > 12) {
      throw ArgumentError('El mes debe estar entre 1 y 12.');
    }

    final existentes = await getBudgetsForMonth(month, year);
    if (existentes.isNotEmpty) return 0;

    final anterior = DateTime(year, month - 1, 1);
    final fuente = await getBudgetsForMonth(anterior.month, anterior.year);
    if (fuente.isEmpty) return 0;

    final now = DateTime.now();
    await _db.batch((batch) {
      batch.insertAll(
        _db.presupuestos,
        fuente
            .map(
              (p) => PresupuestosCompanion.insert(
                categoriaId: p.categoriaId,
                mes: month,
                anio: year,
                montoLimite: p.montoLimite,
                heredadoDeId: Value(p.id),
                createdAt: now,
                updatedAt: now,
              ),
            )
            .toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });

    return fuente.length;
  }

  /// Presupuestos que superaron el 80 % o el 100 % del límite, usados para
  /// las alertas locales del SRS (RF-19).
  Stream<List<BudgetWithSpending>> watchBudgetAlerts(int month, int year) {
    return watchBudgetsWithSpending(month, year).map(
      (budgets) => budgets
          .where((budget) => budget.porcentajeReal >= 0.8)
          .toList(growable: false),
    );
  }

  void _validateBudget({
    required int month,
    required int year,
    required int montoLimite,
  }) {
    if (month < 1 || month > 12) {
      throw ArgumentError('El mes debe estar entre 1 y 12.');
    }
    if (year < 2020) {
      throw ArgumentError('El año debe ser mayor o igual a 2020.');
    }
    if (montoLimite <= 0) {
      throw ArgumentError('El monto límite debe ser mayor a cero.');
    }
  }
}
