import '../../../core/database/app_database.dart';

/// Fuente de datos local para configuración, cuentas, categorías y respaldo.
class OptionsLocalDatasource {
  OptionsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<ConfiguracionAppRow?> watchAppConfig() {
    return (_db.select(_db.configuracionApp)
          ..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }
}
