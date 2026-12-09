import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Fuente de datos local de metas de ahorro.
///
/// Reglas (MER §3.5 / SRS RF-20):
/// - El monto ahorrado solo cambia por aportes/retiros (tipos 5 y 6) o por
///   ajustes manuales explícitos; nunca por edición directa del formulario.
/// - Al alcanzar el objetivo la meta pasa a COMPLETADA automáticamente.
/// - Las metas no se eliminan si tienen movimientos: se archivan.
class GoalsLocalDatasource {
  GoalsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<MetaAhorroRow>> watchGoals({bool onlyActive = true}) {
    final query = _db.select(_db.metasAhorro);
    if (onlyActive) {
      query.where((t) => t.estado.equals('ACTIVA'));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.estado),
      (t) => OrderingTerm.desc(t.createdAt),
    ]);
    return query.watch();
  }

  Stream<List<MetaAhorroRow>> watchAllGoals() => watchGoals(onlyActive: false);

  Future<List<MetaAhorroRow>> getGoals({bool onlyActive = true}) {
    final query = _db.select(_db.metasAhorro);
    if (onlyActive) {
      query.where((t) => t.estado.equals('ACTIVA'));
    }
    return query.get();
  }

  Future<MetaAhorroRow?> findById(int id) {
    return (_db.select(
      _db.metasAhorro,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<MetaAhorroRow?> watchGoalById(int id) {
    return (_db.select(
      _db.metasAhorro,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  /// Aportes (transacciones tipo 5 y 6) asociados a la meta.
  Stream<List<TransaccionRow>> watchGoalMovements(int metaId) {
    final query = _db.select(_db.aportesMeta).join([
      innerJoin(
        _db.transacciones,
        _db.transacciones.id.equalsExp(_db.aportesMeta.transaccionId),
      ),
    ])..where(_db.aportesMeta.metaId.equals(metaId));

    return query.watch().map(
      (rows) => rows
          .map((row) => row.readTable(_db.transacciones))
          .toList(growable: false),
    );
  }

  Future<int> createGoal({
    required String nombre,
    required int montoObjetivo,
    String? descripcion,
    DateTime? fechaLimite,
    String? icono,
    String? color,
  }) {
    final nombreLimpio = nombre.trim();
    if (nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la meta es obligatorio.');
    }
    if (montoObjetivo <= 0) {
      throw ArgumentError('El monto objetivo debe ser mayor a cero.');
    }
    if (fechaLimite != null && fechaLimite.isBefore(_startOfToday())) {
      throw ArgumentError('La fecha límite no puede ser en el pasado.');
    }

    final now = DateTime.now();
    return _db
        .into(_db.metasAhorro)
        .insert(
          MetasAhorroCompanion.insert(
            nombre: nombreLimpio,
            montoObjetivo: montoObjetivo,
            descripcion: Value(
              descripcion?.trim().isEmpty == true ? null : descripcion?.trim(),
            ),
            fechaLimite: Value(fechaLimite),
            icono: Value(icono),
            color: Value(color),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  /// Edita los metadatos y, opcionalmente, el objetivo. El monto ahorrado no
  /// se toca aquí para preservar la trazabilidad de los aportes.
  Future<void> updateGoal(
    int id, {
    String? nombre,
    int? montoObjetivo,
    String? descripcion,
    DateTime? fechaLimite,
    String? icono,
    String? color,
  }) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La meta no existe.');
    }

    final nombreLimpio = nombre?.trim();
    if (nombreLimpio != null && nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la meta es obligatorio.');
    }
    if (montoObjetivo != null && montoObjetivo <= 0) {
      throw ArgumentError('El monto objetivo debe ser mayor a cero.');
    }
    if (fechaLimite != null && fechaLimite.isBefore(_startOfToday())) {
      throw ArgumentError('La fecha límite no puede ser en el pasado.');
    }

    final objetivoFinal = montoObjetivo ?? actual.montoObjetivo;
    final estadoFinal = actual.montoActual >= objetivoFinal
        ? 'COMPLETADA'
        : (actual.estado == 'ARCHIVADA' ? 'ARCHIVADA' : 'ACTIVA');

    await (_db.update(_db.metasAhorro)..where((t) => t.id.equals(id))).write(
      MetasAhorroCompanion(
        nombre: nombreLimpio == null
            ? const Value.absent()
            : Value(nombreLimpio),
        montoObjetivo: montoObjetivo == null
            ? const Value.absent()
            : Value(montoObjetivo),
        descripcion: descripcion == null
            ? const Value.absent()
            : Value(descripcion.trim().isEmpty ? null : descripcion.trim()),
        fechaLimite: fechaLimite == null
            ? const Value.absent()
            : Value(fechaLimite),
        icono: icono == null ? const Value.absent() : Value(icono),
        color: color == null ? const Value.absent() : Value(color),
        estado: Value(estadoFinal),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Ajuste manual del ahorro (sin movimiento bancario), útil para
  /// sincronizar el saldo cuando el usuario lo corrige.
  Future<void> applyManualAdjustment(int id, int delta) async {
    if (delta == 0) return;
    final meta = await findById(id);
    if (meta == null) {
      throw StateError('La meta no existe.');
    }
    final nuevo = (meta.montoActual + delta).clamp(0, 1 << 62).toInt();
    final estado = nuevo >= meta.montoObjetivo
        ? 'COMPLETADA'
        : (meta.estado == 'ARCHIVADA' ? 'ARCHIVADA' : 'ACTIVA');

    await (_db.update(_db.metasAhorro)..where((t) => t.id.equals(id))).write(
      MetasAhorroCompanion(
        montoActual: Value(nuevo),
        estado: Value(estado),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> archiveGoal(int id) async {
    await (_db.update(_db.metasAhorro)..where((t) => t.id.equals(id))).write(
      MetasAhorroCompanion(
        estado: const Value('ARCHIVADA'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> restoreGoal(int id) async {
    final meta = await findById(id);
    if (meta == null) {
      throw StateError('La meta no existe.');
    }
    final estado = meta.montoActual >= meta.montoObjetivo
        ? 'COMPLETADA'
        : 'ACTIVA';
    await (_db.update(_db.metasAhorro)..where((t) => t.id.equals(id))).write(
      MetasAhorroCompanion(
        estado: Value(estado),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Elimina una meta solo cuando no tiene aportes asociados.
  Future<void> deleteGoal(int id) async {
    final aportes =
        await (_db.select(_db.aportesMeta)
              ..where((t) => t.metaId.equals(id))
              ..limit(1))
            .get();
    if (aportes.isNotEmpty) {
      throw StateError(
        'La meta tiene movimientos asociados; archívala en lugar de eliminarla.',
      );
    }
    await (_db.delete(_db.metasAhorro)..where((t) => t.id.equals(id))).go();
  }

  DateTime _startOfToday() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }
}
