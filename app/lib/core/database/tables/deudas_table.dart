import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';
import 'transacciones_table.dart';

@DataClassName('DeudaRow')
class Deudas extends Table {
  @override
  String get tableName => 'deudas';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get tipoDeuda => text()();
  TextColumn get contacto => text()();
  IntColumn get montoInicial => integer()();
  IntColumn get montoRestante => integer()();
  IntColumn get fechaAdquisicion =>
      integer().map(const EpochMillisConverter())();
  IntColumn get fechaVencimiento =>
      integer().nullable().map(const EpochMillisConverter())();
  TextColumn get descripcion => text().nullable()();
  TextColumn get estado => text().withDefault(const Constant('ACTIVA'))();
  IntColumn get transaccionOrigenId => integer().nullable().references(
    Transacciones,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<String> get customConstraints => [
    "CHECK (tipo_deuda IN ('POR_PAGAR', 'POR_COBRAR'))",
    'CHECK (monto_inicial > 0)',
    'CHECK (monto_restante >= 0)',
    "CHECK (estado IN ('ACTIVA', 'SALDADA'))",
  ];
}
