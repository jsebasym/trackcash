import 'package:drift/drift.dart';

import '../converters/epoch_millis_converter.dart';
import 'categorias_table.dart';
import 'cuentas_table.dart';
import 'tipos_transaccion_table.dart';
import 'transacciones_recurrentes_table.dart';

@DataClassName('TransaccionRow')
class Transacciones extends Table {
  @override
  String get tableName => 'transacciones';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get monto => integer()();
  IntColumn get fecha => integer().map(const EpochMillisConverter())();
  TextColumn get descripcion => text().nullable()();
  TextColumn get rutaRecibo => text().nullable()();
  IntColumn get tipoTransaccionId =>
      integer().references(TiposTransaccion, #id)();
  IntColumn get categoriaId => integer().references(Categorias, #id)();
  @ReferenceName('transaccionesComoOrigen')
  IntColumn get cuentaOrigenId =>
      integer().nullable().references(Cuentas, #id)();
  @ReferenceName('transaccionesComoDestino')
  IntColumn get cuentaDestinoId =>
      integer().nullable().references(Cuentas, #id)();
  IntColumn get transaccionRecurrenteId => integer().nullable().references(
    TransaccionesRecurrentes,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get createdAt => integer().map(const EpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const EpochMillisConverter())();

  @override
  List<String> get customConstraints => ['CHECK (monto > 0)'];
}
