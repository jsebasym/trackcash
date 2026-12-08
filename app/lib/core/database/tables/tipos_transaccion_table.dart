import 'package:drift/drift.dart';

@DataClassName('TipoTransaccionRow')
class TiposTransaccion extends Table {
  @override
  String get tableName => 'tipos_transaccion';

  IntColumn get id => integer()();
  TextColumn get codigo => text().unique()();
  TextColumn get nombre => text()();
  BoolColumn get afectaReporte => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}
