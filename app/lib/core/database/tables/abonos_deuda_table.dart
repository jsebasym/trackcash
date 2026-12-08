import 'package:drift/drift.dart';

import 'deudas_table.dart';
import 'transacciones_table.dart';

@DataClassName('AbonoDeudaRow')
class AbonosDeuda extends Table {
  @override
  String get tableName => 'abonos_deuda';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get transaccionId => integer().unique().references(
    Transacciones,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get deudaId =>
      integer().references(Deudas, #id, onDelete: KeyAction.cascade)();
}
