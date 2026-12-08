import 'package:drift/drift.dart';

import 'transacciones_table.dart';

@DataClassName('ReembolsoRow')
class Reembolsos extends Table {
  @override
  String get tableName => 'reembolsos';

  IntColumn get id => integer().autoIncrement()();
  @ReferenceName('reembolsosComoOriginal')
  IntColumn get transaccionOriginalId =>
      integer().references(Transacciones, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('reembolsosComoDevolucion')
  IntColumn get transaccionDevolucionId => integer().unique().references(
    Transacciones,
    #id,
    onDelete: KeyAction.cascade,
  )();
}
