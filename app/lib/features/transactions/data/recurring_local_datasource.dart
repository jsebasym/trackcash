import 'package:drift/drift.dart';

import '../../../core/constants/db_constants.dart';
import '../../../core/database/app_database.dart';
import '../domain/recurring_models.dart';
import 'transactions_local_datasource.dart';

/// Fuente de datos local de transacciones recurrentes.
///
/// Replica el procesador `procesar_transacciones_recurrentes` del backend
/// (Celery), pero se ejecuta localmente al abrir/reanudar la app:
/// - Busca plantillas ACTIVA con `fecha_proxima_ejecucion <= ahora`.
/// - Crea la transacción real aplicando el motor contable.
/// - Avanza la próxima fecha según la frecuencia.
/// - Finaliza la plantilla cuando supera su fecha de fin.
class RecurringLocalDatasource {
  RecurringLocalDatasource(this._db, this._transactions);

  final AppDatabase _db;
  final TransactionsLocalDatasource _transactions;

  static const int _maxCatchUp = 366;

  Stream<List<TransaccionRecurrenteRow>> watchRecurrences() {
    return (_db.select(_db.transaccionesRecurrentes)..orderBy([
          (t) => OrderingTerm.asc(t.estado),
          (t) => OrderingTerm.asc(t.fechaProximaEjecucion),
        ]))
        .watch();
  }

  Stream<List<TransaccionRecurrenteRow>> watchActiveRecurrences() {
    return (_db.select(_db.transaccionesRecurrentes)
          ..where((t) => t.estado.equals('ACTIVA'))
          ..orderBy([(t) => OrderingTerm.asc(t.fechaProximaEjecucion)]))
        .watch();
  }

  Future<List<TransaccionRecurrenteRow>> getDueRecurrences({DateTime? now}) {
    final reference = now ?? DateTime.now();
    return (_db.select(_db.transaccionesRecurrentes)
          ..where((t) => t.estado.equals('ACTIVA'))
          ..where(
            (t) => t.fechaProximaEjecucion.isSmallerOrEqualValue(
              reference.millisecondsSinceEpoch,
            ),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.fechaProximaEjecucion)]))
        .get();
  }

  Future<TransaccionRecurrenteRow?> findById(int id) {
    return (_db.select(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> createRecurring({
    required int monto,
    required int tipoTransaccionId,
    required int categoriaId,
    required String frecuencia,
    required DateTime fechaInicio,
    String? descripcion,
    int? cuentaOrigenId,
    int? cuentaDestinoId,
    int? metaId,
    int? deudaId,
    DateTime? fechaFin,
  }) {
    _validate(
      monto: monto,
      tipoTransaccionId: tipoTransaccionId,
      frecuencia: frecuencia,
      fechaInicio: fechaInicio,
      fechaFin: fechaFin,
      cuentaOrigenId: cuentaOrigenId,
      cuentaDestinoId: cuentaDestinoId,
      metaId: metaId,
      deudaId: deudaId,
    );

    final now = DateTime.now();
    return _db
        .into(_db.transaccionesRecurrentes)
        .insert(
          TransaccionesRecurrentesCompanion.insert(
            monto: monto,
            descripcion: Value(
              descripcion?.trim().isEmpty == true ? null : descripcion?.trim(),
            ),
            tipoTransaccionId: tipoTransaccionId,
            categoriaId: categoriaId,
            cuentaOrigenId: Value(cuentaOrigenId),
            cuentaDestinoId: Value(cuentaDestinoId),
            metaId: Value(metaId),
            deudaId: Value(deudaId),
            frecuencia: frecuencia,
            fechaInicio: fechaInicio,
            fechaProximaEjecucion: fechaInicio,
            fechaFin: Value(fechaFin),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateRecurring(
    int id, {
    int? monto,
    int? tipoTransaccionId,
    int? categoriaId,
    String? frecuencia,
    DateTime? fechaInicio,
    DateTime? fechaProximaEjecucion,
    String? descripcion,
    int? cuentaOrigenId,
    int? cuentaDestinoId,
    int? metaId,
    int? deudaId,
    DateTime? fechaFin,
  }) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La transacción recurrente no existe.');
    }
    if (actual.estado == 'FINALIZADA') {
      throw StateError('No se puede editar una recurrencia finalizada.');
    }

    final nuevoMonto = monto ?? actual.monto;
    final nuevaFrecuencia = frecuencia ?? actual.frecuencia;
    final nuevoInicio = fechaInicio ?? actual.fechaInicio;
    final nuevoFin = fechaFin ?? actual.fechaFin;

    _validate(
      monto: nuevoMonto,
      tipoTransaccionId: tipoTransaccionId ?? actual.tipoTransaccionId,
      frecuencia: nuevaFrecuencia,
      fechaInicio: nuevoInicio,
      fechaFin: nuevoFin,
      cuentaOrigenId: cuentaOrigenId ?? actual.cuentaOrigenId,
      cuentaDestinoId: cuentaDestinoId ?? actual.cuentaDestinoId,
      metaId: metaId ?? actual.metaId,
      deudaId: deudaId ?? actual.deudaId,
    );

    await (_db.update(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).write(
      TransaccionesRecurrentesCompanion(
        monto: monto == null ? const Value.absent() : Value(monto),
        tipoTransaccionId: tipoTransaccionId == null
            ? const Value.absent()
            : Value(tipoTransaccionId),
        categoriaId: categoriaId == null
            ? const Value.absent()
            : Value(categoriaId),
        frecuencia: frecuencia == null
            ? const Value.absent()
            : Value(frecuencia),
        fechaInicio: fechaInicio == null
            ? const Value.absent()
            : Value(fechaInicio),
        fechaProximaEjecucion: fechaProximaEjecucion == null
            ? const Value.absent()
            : Value(fechaProximaEjecucion),
        descripcion: descripcion == null
            ? const Value.absent()
            : Value(descripcion.trim().isEmpty ? null : descripcion.trim()),
        cuentaOrigenId: cuentaOrigenId == null
            ? const Value.absent()
            : Value(cuentaOrigenId),
        cuentaDestinoId: cuentaDestinoId == null
            ? const Value.absent()
            : Value(cuentaDestinoId),
        metaId: metaId == null ? const Value.absent() : Value(metaId),
        deudaId: deudaId == null ? const Value.absent() : Value(deudaId),
        fechaFin: fechaFin == null ? const Value.absent() : Value(fechaFin),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteRecurring(int id) async {
    await (_db.delete(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).go();
  }

  Future<void> pauseRecurring(int id) async {
    await _setEstado(id, 'PAUSADA');
  }

  Future<void> resumeRecurring(int id) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La transacción recurrente no existe.');
    }
    if (actual.estado == 'FINALIZADA') {
      throw StateError('La recurrencia ya finalizó.');
    }
    final nuevaFecha = actual.fechaProximaEjecucion.isBefore(DateTime.now())
        ? DateTime.now()
        : actual.fechaProximaEjecucion;
    await (_db.update(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).write(
      TransaccionesRecurrentesCompanion(
        estado: const Value('ACTIVA'),
        fechaProximaEjecucion: Value(nuevaFecha),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Ejecuta la recurrencia inmediatamente y adelanta su próxima fecha.
  Future<int> executeNow(int id) async {
    final row = await findById(id);
    if (row == null) {
      throw StateError('La transacción recurrente no existe.');
    }
    if (row.estado == 'FINALIZADA') {
      throw StateError('La recurrencia ya finalizó.');
    }

    final now = DateTime.now();
    final transaccionId = await _executeOccurrence(row, fecha: now);

    var proxima = _nextDate(row.fechaProximaEjecucion, row.frecuencia);
    var guard = 0;
    while (!proxima.isAfter(now) && guard < _maxCatchUp) {
      proxima = _nextDate(proxima, row.frecuencia);
      guard++;
    }

    final fin = row.fechaFin;
    final estado = (fin != null && proxima.isAfter(fin))
        ? 'FINALIZADA'
        : 'ACTIVA';

    await (_db.update(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).write(
      TransaccionesRecurrentesCompanion(
        fechaProximaEjecucion: Value(proxima),
        estado: Value(estado),
        updatedAt: Value(now),
      ),
    );

    return transaccionId;
  }

  /// Procesa todas las recurrencias vencidas. Devuelve cuántas transacciones
  /// se generaron. Es seguro llamarlo varias veces (idempotente por fecha).
  Future<int> processDue({DateTime? now}) async {
    final reference = now ?? DateTime.now();
    final pendientes = await getDueRecurrences(now: reference);
    if (pendientes.isEmpty) return 0;

    var ejecutadas = 0;
    for (final row in pendientes) {
      var programada = row.fechaProximaEjecucion;
      var guard = 0;

      while (!programada.isAfter(reference) && guard < _maxCatchUp) {
        await _executeOccurrence(row, fecha: programada);
        ejecutadas++;
        programada = _nextDate(programada, row.frecuencia);
        guard++;
      }

      final fin = row.fechaFin;
      final estado = (fin != null && programada.isAfter(fin))
          ? 'FINALIZADA'
          : 'ACTIVA';

      await (_db.update(
        _db.transaccionesRecurrentes,
      )..where((t) => t.id.equals(row.id))).write(
        TransaccionesRecurrentesCompanion(
          fechaProximaEjecucion: Value(programada),
          estado: Value(estado),
          updatedAt: Value(reference),
        ),
      );
    }

    return ejecutadas;
  }

  Future<int> _executeOccurrence(
    TransaccionRecurrenteRow row, {
    required DateTime fecha,
  }) {
    final now = DateTime.now();
    return _transactions.createTransaction(
      TransaccionesCompanion.insert(
        monto: row.monto,
        fecha: fecha,
        descripcion: Value(
          row.descripcion?.trim().isNotEmpty == true
              ? row.descripcion!.trim()
              : 'Recurrente',
        ),
        tipoTransaccionId: row.tipoTransaccionId,
        categoriaId: row.categoriaId,
        cuentaOrigenId: Value(row.cuentaOrigenId),
        cuentaDestinoId: Value(row.cuentaDestinoId),
        transaccionRecurrenteId: Value(row.id),
        createdAt: now,
        updatedAt: now,
      ),
      metaId: row.metaId,
      deudaId: row.deudaId,
    );
  }

  Future<void> _setEstado(int id, String estado) async {
    await (_db.update(
      _db.transaccionesRecurrentes,
    )..where((t) => t.id.equals(id))).write(
      TransaccionesRecurrentesCompanion(
        estado: Value(estado),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Calcula la siguiente fecha de ejecución respetando el calendario
  /// (meses de distinta duración y años bisiestos).
  DateTime nextExecutionDate(DateTime from, String frecuencia) {
    return _nextDate(from, frecuencia);
  }

  DateTime _nextDate(DateTime from, String frecuencia) {
    switch (frecuencia) {
      case RecurrenceFrequency.diaria:
        return _addDays(from, 1);
      case RecurrenceFrequency.semanal:
        return _addDays(from, 7);
      case RecurrenceFrequency.mensual:
        return _addMonths(from, 1);
      case RecurrenceFrequency.anual:
        return _addMonths(from, 12);
      default:
        return _addMonths(from, 1);
    }
  }

  DateTime _addDays(DateTime date, int days) {
    return DateTime(
      date.year,
      date.month,
      date.day + days,
      date.hour,
      date.minute,
      date.second,
      date.millisecond,
      date.microsecond,
    );
  }

  DateTime _addMonths(DateTime date, int months) {
    final zeroBased = date.month - 1 + months;
    final year = date.year + (zeroBased ~/ 12);
    final month = (zeroBased % 12) + 1;
    final lastDay = DateTime(year, month + 1, 0).day;
    final day = date.day > lastDay ? lastDay : date.day;
    return DateTime(
      year,
      month,
      day,
      date.hour,
      date.minute,
      date.second,
      date.millisecond,
      date.microsecond,
    );
  }

  void _validate({
    required int monto,
    required int tipoTransaccionId,
    required String frecuencia,
    required DateTime fechaInicio,
    required DateTime? fechaFin,
    required int? cuentaOrigenId,
    required int? cuentaDestinoId,
    required int? metaId,
    required int? deudaId,
  }) {
    if (monto <= 0) {
      throw ArgumentError('El monto debe ser mayor a cero.');
    }
    if (!RecurrenceFrequency.all.contains(frecuencia)) {
      throw ArgumentError('Frecuencia no válida.');
    }
    if (fechaFin != null && !fechaFin.isAfter(fechaInicio)) {
      throw ArgumentError(
        'La fecha de finalización debe ser posterior al inicio.',
      );
    }

    const requierenOrigen = {
      DbConstants.tipoEgreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoAporteMeta,
      DbConstants.tipoPrestamoOtorgado,
      DbConstants.tipoPagoDeuda,
    };
    const requierenDestino = {
      DbConstants.tipoIngreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoReembolso,
      DbConstants.tipoRetiroMeta,
      DbConstants.tipoPrestamoRecibido,
      DbConstants.tipoCobroDeuda,
    };

    if (requierenOrigen.contains(tipoTransaccionId) && cuentaOrigenId == null) {
      throw ArgumentError('Selecciona la cuenta de origen.');
    }
    if (requierenDestino.contains(tipoTransaccionId) &&
        cuentaDestinoId == null) {
      throw ArgumentError('Selecciona la cuenta de destino.');
    }
    if (tipoTransaccionId == DbConstants.tipoTransferencia &&
        cuentaOrigenId == cuentaDestinoId) {
      throw ArgumentError(
        'Las cuentas de origen y destino deben ser distintas.',
      );
    }
    if ((tipoTransaccionId == DbConstants.tipoAporteMeta ||
            tipoTransaccionId == DbConstants.tipoRetiroMeta) &&
        metaId == null) {
      throw ArgumentError('Selecciona la meta de ahorro.');
    }
    if ((tipoTransaccionId == DbConstants.tipoPagoDeuda ||
            tipoTransaccionId == DbConstants.tipoCobroDeuda) &&
        deudaId == null) {
      throw ArgumentError('Selecciona la deuda relacionada.');
    }
  }
}
