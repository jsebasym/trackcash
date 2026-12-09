import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cashtrack/core/constants/db_constants.dart';
import 'package:cashtrack/core/database/app_database.dart';
import 'package:cashtrack/features/transactions/data/recurring_local_datasource.dart';
import 'package:cashtrack/features/transactions/data/transactions_local_datasource.dart';
import 'package:cashtrack/features/transactions/domain/recurring_models.dart';

void main() {
  late AppDatabase db;
  late TransactionsLocalDatasource transactions;
  late RecurringLocalDatasource recurring;

  late int cuentaId;
  late int categoriaId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    transactions = TransactionsLocalDatasource(db);
    recurring = RecurringLocalDatasource(db, transactions);

    final cuenta = await db.select(db.cuentas).getSingle();
    cuentaId = cuenta.id;
    final categorias = await db.select(db.categorias).get();
    categoriaId = categorias
        .firstWhere((c) => c.nombre == 'Servicios Públicos')
        .id;
  });

  tearDown(() async {
    await db.close();
  });

  DateTime startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  test('procesa las ejecuciones vencidas y avanza la próxima fecha', () async {
    final ahora = DateTime.now();
    final inicio = startOfDay(ahora).subtract(const Duration(days: 2));

    await recurring.createRecurring(
      monto: 10000,
      tipoTransaccionId: DbConstants.tipoEgreso,
      categoriaId: categoriaId,
      cuentaOrigenId: cuentaId,
      frecuencia: RecurrenceFrequency.diaria,
      fechaInicio: inicio,
      descripcion: 'Internet',
    );

    final ejecutadas = await recurring.processDue(now: ahora);
    expect(ejecutadas, 3);

    final saldo = (await db.select(db.cuentas).getSingle()).saldoActual;
    expect(saldo, -30000);

    final movimientos = await db.select(db.transacciones).get();
    expect(movimientos, hasLength(3));
    expect(movimientos.every((m) => m.transaccionRecurrenteId != null), isTrue);

    final plantilla = (await recurring.watchRecurrences().first).single;
    expect(
      plantilla.fechaProximaEjecucion,
      startOfDay(ahora).add(const Duration(days: 1)),
    );
    expect(plantilla.estado, 'ACTIVA');
  });

  test('finaliza la recurrencia al superar la fecha de fin', () async {
    final ahora = DateTime.now();
    final inicio = startOfDay(ahora).subtract(const Duration(days: 2));
    final fin = DateTime(ahora.year, ahora.month, ahora.day, 23, 59);

    await recurring.createRecurring(
      monto: 5000,
      tipoTransaccionId: DbConstants.tipoEgreso,
      categoriaId: categoriaId,
      cuentaOrigenId: cuentaId,
      frecuencia: RecurrenceFrequency.diaria,
      fechaInicio: inicio,
      fechaFin: fin,
    );

    await recurring.processDue(now: ahora);

    final plantilla = (await recurring.watchRecurrences().first).single;
    expect(plantilla.estado, 'FINALIZADA');
  });

  test('la frecuencia mensual respeta el último día del mes', () {
    expect(
      recurring.nextExecutionDate(
        DateTime(2025, 1, 31),
        RecurrenceFrequency.mensual,
      ),
      DateTime(2025, 2, 28),
    );
    expect(
      recurring.nextExecutionDate(
        DateTime(2024, 1, 31),
        RecurrenceFrequency.mensual,
      ),
      DateTime(2024, 2, 29),
    );
    expect(
      recurring.nextExecutionDate(
        DateTime(2024, 2, 29),
        RecurrenceFrequency.anual,
      ),
      DateTime(2025, 2, 28),
    );
  });

  test('ejecutar ahora crea el movimiento y evita doble ejecución', () async {
    final ahora = DateTime.now();
    final id = await recurring.createRecurring(
      monto: 20000,
      tipoTransaccionId: DbConstants.tipoEgreso,
      categoriaId: categoriaId,
      cuentaOrigenId: cuentaId,
      frecuencia: RecurrenceFrequency.mensual,
      fechaInicio: ahora,
    );

    await recurring.executeNow(id);

    final movimientos = await db.select(db.transacciones).get();
    expect(movimientos, hasLength(1));
    expect(movimientos.single.transaccionRecurrenteId, id);

    final plantilla = (await recurring.findById(id))!;
    expect(plantilla.fechaProximaEjecucion.isAfter(ahora), isTrue);

    final ejecutadasExtra = await recurring.processDue(now: ahora);
    expect(ejecutadasExtra, 0);
  });

  test('pausar y reanudar no ejecuta mientras está pausada', () async {
    final ahora = DateTime.now();
    final id = await recurring.createRecurring(
      monto: 3000,
      tipoTransaccionId: DbConstants.tipoEgreso,
      categoriaId: categoriaId,
      cuentaOrigenId: cuentaId,
      frecuencia: RecurrenceFrequency.diaria,
      fechaInicio: startOfDay(ahora).subtract(const Duration(days: 1)),
    );

    await recurring.pauseRecurring(id);
    expect(await recurring.processDue(now: ahora), 0);

    await recurring.resumeRecurring(id);
    final despues = DateTime.now().add(const Duration(minutes: 1));
    expect(await recurring.processDue(now: despues), greaterThan(0));
  });
}
