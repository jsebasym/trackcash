import 'package:drift/drift.dart';

import 'metas_ahorro_table.dart';
import 'transacciones_table.dart';

@DataClassName('AporteMetaRow')
class AportesMeta extends Table {
  @override
  String get tableName => 'aportes_meta';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get transaccionId => integer().unique().references(
    Transacciones,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get metaId =>
      integer().references(MetasAhorro, #id, onDelete: KeyAction.cascade)();
}
