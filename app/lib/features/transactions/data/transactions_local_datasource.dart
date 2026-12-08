import '../../../core/database/app_database.dart';

/// Fuente de datos local para transacciones y recurrencias en SQLite (Drift).
class TransactionsLocalDatasource {
  TransactionsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<TransaccionRow>> watchRecentTransactions() {
    return _db.select(_db.transacciones).watch();
  }
}
