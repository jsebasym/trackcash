import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Fuente de datos local de deudas propias y de terceros.
///
/// Reglas (MER §3.6 / SRS RF-22):
/// - `monto_restante` inicia igual a `monto_inicial`.
/// - Los abonos se registran como transacciones (tipos 9 y 10) y son los
///   únicos que modifican el saldo pendiente.
/// - Al llegar a cero la deuda pasa automáticamente a SALDADA.
class DebtsLocalDatasource {
  DebtsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<DeudaRow>> watchDebts({bool onlyActive = true}) {
    final query = _db.select(_db.deudas);
    if (onlyActive) {
      query.where((t) => t.estado.equals('ACTIVA'));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.estado),
      (t) => OrderingTerm.desc(t.fechaAdquisicion),
    ]);
    return query.watch();
  }

  Stream<List<DeudaRow>> watchAllDebts() => watchDebts(onlyActive: false);

  Stream<List<DeudaRow>> watchDebtsByType(String tipoDeuda) {
    return (_db.select(_db.deudas)
          ..where((t) => t.tipoDeuda.equals(tipoDeuda))
          ..where((t) => t.estado.equals('ACTIVA'))
          ..orderBy([(t) => OrderingTerm.desc(t.fechaAdquisicion)]))
        .watch();
  }

  Future<DeudaRow?> findById(int id) {
    return (_db.select(
      _db.deudas,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<DeudaRow?> watchDebtById(int id) {
    return (_db.select(
      _db.deudas,
    )..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Future<int> createDebt({
    required String tipoDeuda,
    required String contacto,
    required int montoInicial,
    required DateTime fechaAdquisicion,
    DateTime? fechaVencimiento,
    String? descripcion,
    int? transaccionOrigenId,
  }) {
    if (tipoDeuda != 'POR_PAGAR' && tipoDeuda != 'POR_COBRAR') {
      throw ArgumentError('Tipo de deuda no válido.');
    }
    final contactoLimpio = contacto.trim();
    if (contactoLimpio.isEmpty) {
      throw ArgumentError('El contacto es obligatorio.');
    }
    if (montoInicial <= 0) {
      throw ArgumentError('El monto inicial debe ser mayor a cero.');
    }
    if (fechaVencimiento != null &&
        fechaVencimiento.isBefore(fechaAdquisicion)) {
      throw ArgumentError(
        'La fecha de vencimiento debe ser posterior a la de adquisición.',
      );
    }

    final now = DateTime.now();
    return _db
        .into(_db.deudas)
        .insert(
          DeudasCompanion.insert(
            tipoDeuda: tipoDeuda,
            contacto: contactoLimpio,
            montoInicial: montoInicial,
            montoRestante: montoInicial,
            fechaAdquisicion: fechaAdquisicion,
            fechaVencimiento: Value(fechaVencimiento),
            descripcion: Value(
              descripcion?.trim().isEmpty == true ? null : descripcion?.trim(),
            ),
            transaccionOrigenId: Value(transaccionOrigenId),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  /// Edita únicamente metadatos; los montos solo cambian por movimientos.
  Future<void> updateDebt(
    int id, {
    String? contacto,
    DateTime? fechaVencimiento,
    String? descripcion,
  }) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La deuda no existe.');
    }

    final contactoLimpio = contacto?.trim();
    if (contactoLimpio != null && contactoLimpio.isEmpty) {
      throw ArgumentError('El contacto es obligatorio.');
    }

    await (_db.update(_db.deudas)..where((t) => t.id.equals(id))).write(
      DeudasCompanion(
        contacto: contactoLimpio == null
            ? const Value.absent()
            : Value(contactoLimpio),
        fechaVencimiento: fechaVencimiento == null
            ? const Value.absent()
            : Value(fechaVencimiento),
        descripcion: descripcion == null
            ? const Value.absent()
            : Value(descripcion.trim().isEmpty ? null : descripcion.trim()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Elimina una deuda solo si no tiene abonos registrados.
  Future<void> deleteDebt(int id) async {
    final abonos =
        await (_db.select(_db.abonosDeuda)
              ..where((t) => t.deudaId.equals(id))
              ..limit(1))
            .get();
    if (abonos.isNotEmpty) {
      throw StateError(
        'La deuda tiene abonos registrados; no es posible eliminarla.',
      );
    }
    await (_db.delete(_db.deudas)..where((t) => t.id.equals(id))).go();
  }

  /// Historial de abonos de una deuda, con la transacción asociada.
  Stream<List<TransaccionRow>> watchDebtPayments(int deudaId) {
    final query = _db.select(_db.abonosDeuda).join([
      innerJoin(
        _db.transacciones,
        _db.transacciones.id.equalsExp(_db.abonosDeuda.transaccionId),
      ),
    ])..where(_db.abonosDeuda.deudaId.equals(deudaId));

    return query.watch().map(
      (rows) => rows
          .map((row) => row.readTable(_db.transacciones))
          .toList(growable: false),
    );
  }
}
