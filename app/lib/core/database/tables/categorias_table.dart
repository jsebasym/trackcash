import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';

@DataClassName('CategoriaRow')
class Categorias extends Table {
  @override
  String get tableName => 'categorias';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get naturaleza => text()();
  TextColumn get icono => text().nullable()();
  TextColumn get color => text().nullable()();
  BoolColumn get esPredeterminada =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get esSistema => boolean().withDefault(const Constant(false))();
  TextColumn get estado => text().withDefault(const Constant('ACTIVA'))();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();

  @override
  List<Set<Column>> get uniqueKeys => [
    {nombre, naturaleza},
  ];

  @override
  List<String> get customConstraints => [
    "CHECK (naturaleza IN ('INGRESO', 'EGRESO'))",
    "CHECK (estado IN ('ACTIVA', 'INACTIVA'))",
  ];
}
