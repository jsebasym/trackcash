import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';

@DataClassName('CuentaRow')
class Cuentas extends Table {
  @override
  String get tableName => 'cuentas';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get entidadBancaria => text().nullable()();
  TextColumn get tipoCuenta => text()();
  IntColumn get saldoActual => integer().withDefault(const Constant(0))();
  BoolColumn get esPredeterminada =>
      boolean().withDefault(const Constant(false))();
  TextColumn get estado => text().withDefault(const Constant('ACTIVA'))();
  TextColumn get icono => text().nullable()();
  TextColumn get color => text().nullable()();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<String> get customConstraints => [
    "CHECK (tipo_cuenta IN ('BANCO', 'EFECTIVO'))",
    "CHECK (estado IN ('ACTIVA', 'INACTIVA'))",
  ];
}
