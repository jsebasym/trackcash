import '../../../core/database/app_database.dart';

/// Fuente de datos local del Dashboard basada en SQLite (Drift).
class DashboardLocalDatasource {
  DashboardLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<CuentaRow>> watchActiveAccounts() {
    return (_db.select(_db.cuentas)
          ..where((t) => t.estado.equals('ACTIVA')))
        .watch();
  }
}
