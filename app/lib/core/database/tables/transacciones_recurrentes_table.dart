import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';
import 'categorias_table.dart';
import 'cuentas_table.dart';
import 'deudas_table.dart';
import 'metas_ahorro_table.dart';
import 'tipos_transaccion_table.dart';

@DataClassName('TransaccionRecurrenteRow')
class TransaccionesRecurrentes extends Table {
  @override
  String get tableName => 'transacciones_recurrentes';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get monto => integer()();
  TextColumn get descripcion => text().nullable()();
  IntColumn get tipoTransaccionId =>
      integer().references(TiposTransaccion, #id)();
  IntColumn get categoriaId => integer().references(Categorias, #id)();
  @ReferenceName('recurrentesComoOrigen')
  IntColumn get cuentaOrigenId =>
      integer().nullable().references(Cuentas, #id)();
  @ReferenceName('recurrentesComoDestino')
  IntColumn get cuentaDestinoId =>
      integer().nullable().references(Cuentas, #id)();
  IntColumn get metaId => integer().nullable().references(
    MetasAhorro,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get deudaId =>
      integer().nullable().references(Deudas, #id, onDelete: KeyAction.setNull)();
  TextColumn get frecuencia => text()();
  IntColumn get fechaInicio => integer().map(const EpochMillisConverter())();
  IntColumn get fechaProximaEjecucion =>
      integer().map(const EpochMillisConverter())();
  IntColumn get fechaFin =>
      integer().nullable().map(const EpochMillisConverter())();
  TextColumn get estado => text().withDefault(const Constant('ACTIVA'))();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<String> get customConstraints => [
    'CHECK (monto > 0)',
    "CHECK (frecuencia IN ('DIARIA', 'SEMANAL', 'MENSUAL', 'ANUAL'))",
    "CHECK (estado IN ('ACTIVA', 'PAUSADA', 'FINALIZADA'))",
  ];
}
