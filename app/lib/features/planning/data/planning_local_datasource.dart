import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Fuente de datos local para presupuestos, metas de ahorro y deudas.
class PlanningLocalDatasource {
  PlanningLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<PresupuestoRow>> watchBudgets(int month, int year) {
    return (_db.select(_db.presupuestos)
          ..where((t) => t.mes.equals(month) & t.anio.equals(year)))
        .watch();
  }

  Stream<List<MetaAhorroRow>> watchActiveGoals() {
    return (_db.select(_db.metasAhorro)
          ..where((t) => t.estado.equals('ACTIVA')))
        .watch();
  }

  Stream<List<DeudaRow>> watchActiveDebts() {
    return (_db.select(_db.deudas)
          ..where((t) => t.estado.equals('ACTIVA')))
        .watch();
  }
}
