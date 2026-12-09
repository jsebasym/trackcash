import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/constants/db_constants.dart';

/// Fuente de datos local para transacciones y recurrencias en SQLite (Drift).
class TransactionsLocalDatasource {
  TransactionsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<TransaccionRow>> watchRecentTransactions() {
    return (_db.select(_db.transacciones)
          ..orderBy([
            (t) => OrderingTerm(expression: t.fecha, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  /// Registra una nueva transacción y actualiza los saldos de las cuentas.
  /// Sigue las reglas del MER Sección 3.4.
  Future<int> createTransaction(TransaccionesCompanion entry) async {
    return _db.transaction(() async {
      // 1. Insertar la transacción
      final id = await _db.into(_db.transacciones).insert(entry);

      final tipoId = entry.tipoTransaccionId.value;
      final monto = entry.monto.value;

      // 2. Lógica de actualización de saldos según el tipo
      if (tipoId == DbConstants.tipoIngreso) {
        // INGRESO: + monto en destino
        if (entry.cuentaDestinoId.present) {
          await _updateBalance(entry.cuentaDestinoId.value!, monto);
        }
      } else if (tipoId == DbConstants.tipoEgreso) {
        // EGRESO: - monto en origen
        if (entry.cuentaOrigenId.present) {
          await _updateBalance(entry.cuentaOrigenId.value!, -monto);
        }
      } else if (tipoId == DbConstants.tipoTransferencia) {
        // TRANSFERENCIA: - origen, + destino
        if (entry.cuentaOrigenId.present && entry.cuentaDestinoId.present) {
          await _updateBalance(entry.cuentaOrigenId.value!, -monto);
          await _updateBalance(entry.cuentaDestinoId.value!, monto);
        }
      }
      
      // Nota: Otros tipos (Reembolsos, Deudas, Metas) se implementarán
      // en sus respectivos módulos siguiendo la matriz del MER.

      return id;
    });
  }

  Future<void> _updateBalance(int cuentaId, int delta) async {
    final query = _db.update(_db.cuentas)..where((t) => t.id.equals(cuentaId));
    
    // Obtenemos el saldo actual para la actualización
    final cuenta = await (_db.select(_db.cuentas)..where((t) => t.id.equals(cuentaId))).getSingle();
    
    await query.write(CuentasCompanion(
      saldoActual: Value(cuenta.saldoActual + delta),
      updatedAt: Value(DateTime.now()),
    ));
  }
}
