import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';
import 'categorias_table.dart';

@DataClassName('PresupuestoRow')
class Presupuestos extends Table {
  @override
  String get tableName => 'presupuestos';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoriaId => integer().references(Categorias, #id)();
  IntColumn get mes => integer()();
  IntColumn get anio => integer()();
  IntColumn get montoLimite => integer()();
  BoolColumn get alerta80Enviada =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get alerta100Enviada =>
      boolean().withDefault(const Constant(false))();
  IntColumn get heredadoDeId => integer().nullable().references(
    Presupuestos,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<Set<Column>> get uniqueKeys => [
    {categoriaId, mes, anio},
  ];

  @override
  List<String> get customConstraints => [
    'CHECK (mes BETWEEN 1 AND 12)',
    'CHECK (anio >= 2020)',
    'CHECK (monto_limite > 0)',
  ];
}
