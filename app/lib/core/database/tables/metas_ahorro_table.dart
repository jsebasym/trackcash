import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';

@DataClassName('MetaAhorroRow')
class MetasAhorro extends Table {
  @override
  String get tableName => 'metas_ahorro';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get descripcion => text().nullable()();
  IntColumn get montoObjetivo => integer()();
  IntColumn get montoActual => integer().withDefault(const Constant(0))();
  IntColumn get fechaLimite =>
      integer().nullable().map(const EpochMillisConverter())();
  TextColumn get estado => text().withDefault(const Constant('ACTIVA'))();
  TextColumn get icono => text().nullable()();
  TextColumn get color => text().nullable()();
  BoolColumn get alerta50Enviada =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get alerta80Enviada =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get alerta100Enviada =>
      boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<String> get customConstraints => [
    'CHECK (monto_objetivo > 0)',
    'CHECK (monto_actual >= 0)',
    "CHECK (estado IN ('ACTIVA', 'COMPLETADA', 'ARCHIVADA'))",
  ];
}
