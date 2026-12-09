import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cashtrack/core/constants/db_constants.dart';
import 'package:cashtrack/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('ejecuta seed inicial completo al crear la base de datos', () async {
    final config = await (db.select(
      db.configuracionApp,
    )..where((t) => t.id.equals(1))).getSingle();
    expect(config.id, 1);
    expect(config.respaldoAutomatico, isFalse);
    expect(config.recordatorioRecurrentes, isTrue);

    final accounts = await db.select(db.cuentas).get();
    expect(accounts, hasLength(1));
    expect(accounts.first.nombre, DbConstants.cuentaEfectivoNombre);
    expect(accounts.first.tipoCuenta, 'EFECTIVO');
    expect(accounts.first.esPredeterminada, isTrue);
    expect(accounts.first.saldoActual, 0);

    final types = await db.select(db.tiposTransaccion).get();
    expect(types, hasLength(10));
    final reportTypes = types.where((t) => t.afectaReporte).map((t) => t.id);
    expect(reportTypes, unorderedEquals([1, 2, 4]));

    final categories = await db.select(db.categorias).get();
    final systemEgresos = categories.where(
      (c) => c.naturaleza == 'EGRESO' && c.esSistema,
    );
    expect(systemEgresos, hasLength(5));
    expect(
      systemEgresos.map((c) => c.nombre),
      containsAll([
        DbConstants.categoriaAhorro,
        DbConstants.categoriaOtros,
        DbConstants.categoriaAjusteSaldo,
        DbConstants.categoriaTransferencias,
        DbConstants.categoriaDeudas,
      ]),
    );
    expect(
      categories.where((c) => c.naturaleza == 'INGRESO' && c.esSistema),
      hasLength(1),
    );
  });

  test('activa PRAGMA foreign_keys y crea los índices de optimización', () async {
    final fkResult = await db.customSelect('PRAGMA foreign_keys;').getSingle();
    expect(fkResult.read<int>('foreign_keys'), 1);

    final indexes = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' AND name LIKE 'idx_%';",
        )
        .get();
    final indexNames = indexes.map((row) => row.read<String>('name')).toList();

    expect(
      indexNames,
      containsAll([
        'idx_transacciones_fecha',
        'idx_transacciones_categoria_fecha',
        'idx_transacciones_tipo_fecha',
        'idx_transacciones_origen',
        'idx_transacciones_destino',
        'idx_recurrentes_proxima',
        'idx_reembolsos_original',
        'idx_abonos_deuda',
        'idx_aportes_meta',
      ]),
    );
  });

  test('rechaza montos no positivos y referencias inválidas por CHECK/FK', () async {
    final now = DateTime.now();

    await expectLater(
      () => db.into(db.transacciones).insert(
        TransaccionesCompanion.insert(
          monto: 0,
          fecha: now,
          tipoTransaccionId: DbConstants.tipoIngreso,
          categoriaId: 1,
          cuentaDestinoId: const Value(1),
          createdAt: now,
          updatedAt: now,
        ),
      ),
      throwsException,
    );

    await expectLater(
      () => db.into(db.transacciones).insert(
        TransaccionesCompanion.insert(
          monto: 10000,
          fecha: now,
          tipoTransaccionId: DbConstants.tipoIngreso,
          categoriaId: 9999,
          cuentaDestinoId: const Value(1),
          createdAt: now,
          updatedAt: now,
        ),
      ),
      throwsException,
    );
  });
}
