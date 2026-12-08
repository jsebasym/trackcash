import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';

@DataClassName('ConfiguracionAppRow')
class ConfiguracionApp extends Table {
  @override
  String get tableName => 'configuracion_app';

  IntColumn get id => integer()();
  TextColumn get nombrePerfil => text().nullable()();
  TextColumn get googleEmail => text().nullable()();
  IntColumn get ultimoRespaldoAt =>
      integer().nullable().map(const EpochMillisConverter())();
  BoolColumn get respaldoAutomatico =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get recordatorioRecurrentes =>
      boolean().withDefault(const Constant(true))();
  TextColumn get ultimoMesPresupuestoHeredado => text().nullable()();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}
