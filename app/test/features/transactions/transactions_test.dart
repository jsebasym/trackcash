import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' as drift;
import 'package:cashtrack/core/database/app_database.dart';
import 'package:cashtrack/core/constants/db_constants.dart';
import 'package:cashtrack/features/transactions/data/transactions_local_datasource.dart';

void main() {
  late AppDatabase db;
  late TransactionsLocalDatasource dataSource;

  setUp(() async {
    // Usamos una base de datos en memoria para los tests
    db = AppDatabase(NativeDatabase.memory());
    dataSource = TransactionsLocalDatasource(db);

    // Esperamos a que se ejecute el seed inicial (onCreate)
    // El seed ya crea una cuenta por defecto "Efectivo"
  });

  tearDown(() async {
    await db.close();
  });

  test('Debe sumar el saldo al registrar un INGRESO', () async {
    // 1. Obtener la cuenta inicial (Efectivo, saldo 0)
    final cuenta = await (db.select(db.cuentas).getSingle());
    expect(cuenta.saldoActual, 0);

    // 2. Registrar un ingreso de 1000
    await dataSource.createTransaction(TransaccionesCompanion.insert(
      monto: 1000,
      fecha: DateTime.now(),
      tipoTransaccionId: DbConstants.tipoIngreso,
      categoriaId: 1, // Asumiendo que el seed inserta categorías
      cuentaDestinoId: drift.Value(cuenta.id),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    // 3. Verificar que el saldo sea 1000
    final cuentaActualizada = await (db.select(db.cuentas)..where((t) => t.id.equals(cuenta.id))).getSingle();
    expect(cuentaActualizada.saldoActual, 1000);
  });

  test('Debe restar el saldo al registrar un EGRESO', () async {
    final cuenta = await (db.select(db.cuentas).getSingle());
    
    // Primero ingresamos algo para tener saldo
    await (db.update(db.cuentas)..where((t) => t.id.equals(cuenta.id))).write(
      const CuentasCompanion(saldoActual: drift.Value(5000))
    );

    // Registrar egreso de 2000
    await dataSource.createTransaction(TransaccionesCompanion.insert(
      monto: 2000,
      fecha: DateTime.now(),
      tipoTransaccionId: DbConstants.tipoEgreso,
      categoriaId: 1,
      cuentaOrigenId: drift.Value(cuenta.id),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    final cuentaActualizada = await (db.select(db.cuentas)..where((t) => t.id.equals(cuenta.id))).getSingle();
    expect(cuentaActualizada.saldoActual, 3000);
  });

  test('Debe mover saldos al registrar una TRANSFERENCIA', () async {
    // Creamos una segunda cuenta para la transferencia
    final idCuentaDestino = await db.into(db.cuentas).insert(CuentasCompanion.insert(
      nombre: 'Cuenta Banco',
      tipoCuenta: 'BANCO',
      saldoActual: const drift.Value(0),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    final cuentaOrigen = await (db.select(db.cuentas)..where((t) => t.nombre.equals(DbConstants.cuentaEfectivoNombre))).getSingle();
    
    // Saldo inicial de 10000 en origen
    await (db.update(db.cuentas)..where((t) => t.id.equals(cuentaOrigen.id))).write(
      const CuentasCompanion(saldoActual: drift.Value(10000))
    );

    // Transferir 4000
    await dataSource.createTransaction(TransaccionesCompanion.insert(
      monto: 4000,
      fecha: DateTime.now(),
      tipoTransaccionId: DbConstants.tipoTransferencia,
      categoriaId: 1,
      cuentaOrigenId: drift.Value(cuentaOrigen.id),
      cuentaDestinoId: drift.Value(idCuentaDestino),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));

    final origenFinal = await (db.select(db.cuentas)..where((t) => t.id.equals(cuentaOrigen.id))).getSingle();
    final destinoFinal = await (db.select(db.cuentas)..where((t) => t.id.equals(idCuentaDestino))).getSingle();

    expect(origenFinal.saldoActual, 6000);
    expect(destinoFinal.saldoActual, 4000);
  });
}
