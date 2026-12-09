import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Fuente de datos local para la gestión de cuentas (bancos y efectivo).
///
/// Reglas de negocio (MER §3.2 / SRS RF-11, RF-12):
/// - El saldo de una cuenta NUNCA se edita directamente desde ajustes; solo
///   cambia como consecuencia de movimientos contables.
/// - Las cuentas no se eliminan: se archivan para preservar el historial.
/// - La cuenta predeterminada de efectivo no puede archivarse.
class AccountsLocalDatasource {
  AccountsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<CuentaRow>> watchActiveAccounts() {
    return (_db.select(_db.cuentas)
          ..where((t) => t.estado.equals('ACTIVA'))
          ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
        .watch();
  }

  Stream<List<CuentaRow>> watchAllAccounts() {
    return (_db.select(_db.cuentas)..orderBy([
          (t) => OrderingTerm.asc(t.estado),
          (t) => OrderingTerm.asc(t.nombre),
        ]))
        .watch();
  }

  Future<List<CuentaRow>> getActiveAccounts() {
    return (_db.select(_db.cuentas)
          ..where((t) => t.estado.equals('ACTIVA'))
          ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
        .get();
  }

  Future<CuentaRow?> findById(int id) {
    return (_db.select(
      _db.cuentas,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> createAccount({
    required String nombre,
    required String tipoCuenta,
    int saldoInicial = 0,
    String? entidadBancaria,
    String? icono,
    String? color,
  }) {
    final nombreLimpio = nombre.trim();
    if (nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la cuenta es obligatorio.');
    }
    if (tipoCuenta != 'BANCO' && tipoCuenta != 'EFECTIVO') {
      throw ArgumentError('Tipo de cuenta no válido.');
    }

    final now = DateTime.now();
    return _db
        .into(_db.cuentas)
        .insert(
          CuentasCompanion.insert(
            nombre: nombreLimpio,
            tipoCuenta: tipoCuenta,
            saldoActual: Value(saldoInicial),
            entidadBancaria: Value(
              tipoCuenta == 'BANCO' ? entidadBancaria?.trim() : null,
            ),
            icono: Value(icono),
            color: Value(color),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  /// Permite editar únicamente los metadatos de la cuenta. El saldo queda
  /// fuera a propósito para respetar la integridad contable.
  Future<void> updateAccount(
    int id, {
    String? nombre,
    String? tipoCuenta,
    String? entidadBancaria,
    String? icono,
    String? color,
  }) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La cuenta no existe.');
    }

    final nombreLimpio = nombre?.trim();
    if (nombreLimpio != null && nombreLimpio.isEmpty) {
      throw ArgumentError('El nombre de la cuenta es obligatorio.');
    }
    if (tipoCuenta != null &&
        tipoCuenta != 'BANCO' &&
        tipoCuenta != 'EFECTIVO') {
      throw ArgumentError('Tipo de cuenta no válido.');
    }

    final tipoFinal = tipoCuenta ?? actual.tipoCuenta;

    await (_db.update(_db.cuentas)..where((t) => t.id.equals(id))).write(
      CuentasCompanion(
        nombre: nombreLimpio == null
            ? const Value.absent()
            : Value(nombreLimpio),
        tipoCuenta: tipoCuenta == null
            ? const Value.absent()
            : Value(tipoCuenta),
        entidadBancaria: Value(
          tipoFinal == 'BANCO'
              ? (entidadBancaria?.trim() ?? actual.entidadBancaria)
              : null,
        ),
        icono: icono == null ? const Value.absent() : Value(icono),
        color: color == null ? const Value.absent() : Value(color),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> archiveAccount(int id) async {
    final actual = await findById(id);
    if (actual == null) {
      throw StateError('La cuenta no existe.');
    }
    if (actual.esPredeterminada) {
      throw StateError(
        'La cuenta de efectivo predeterminada no se puede archivar.',
      );
    }
    await (_db.update(_db.cuentas)..where((t) => t.id.equals(id))).write(
      CuentasCompanion(
        estado: const Value('INACTIVA'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> restoreAccount(int id) async {
    await (_db.update(_db.cuentas)..where((t) => t.id.equals(id))).write(
      CuentasCompanion(
        estado: const Value('ACTIVA'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
