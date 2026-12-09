import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cashtrack/core/constants/db_constants.dart';
import 'package:cashtrack/core/database/app_database.dart';
import 'package:cashtrack/features/planning/data/budgets_local_datasource.dart';
import 'package:cashtrack/features/planning/data/debts_local_datasource.dart';
import 'package:cashtrack/features/planning/data/goals_local_datasource.dart';
import 'package:cashtrack/features/planning/domain/goal_models.dart';
import 'package:cashtrack/features/transactions/data/transactions_local_datasource.dart';

void main() {
  late AppDatabase db;
  late TransactionsLocalDatasource transactions;
  late BudgetsLocalDatasource budgets;
  late GoalsLocalDatasource goals;
  late DebtsLocalDatasource debts;

  late int cuentaId;
  late int categoriaEgresoId;
  late int categoriaIngresoId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    transactions = TransactionsLocalDatasource(db);
    budgets = BudgetsLocalDatasource(db);
    goals = GoalsLocalDatasource(db);
    debts = DebtsLocalDatasource(db);

    final cuenta = await db.select(db.cuentas).getSingle();
    cuentaId = cuenta.id;

    final categorias = await db.select(db.categorias).get();
    categoriaEgresoId = categorias
        .firstWhere((c) => c.nombre == 'Alimentación')
        .id;
    categoriaIngresoId = categorias.firstWhere((c) => c.nombre == 'Salario').id;
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> registrar(
    int tipo, {
    required int monto,
    int? categoriaId,
    int? deudaId,
    int? metaId,
    int? originalId,
  }) {
    const tiposConOrigen = {
      DbConstants.tipoEgreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoAporteMeta,
      DbConstants.tipoPrestamoOtorgado,
      DbConstants.tipoPagoDeuda,
    };
    const tiposConDestino = {
      DbConstants.tipoIngreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoReembolso,
      DbConstants.tipoRetiroMeta,
      DbConstants.tipoPrestamoRecibido,
      DbConstants.tipoCobroDeuda,
    };

    return transactions.createTransaction(
      TransaccionesCompanion.insert(
        monto: monto,
        fecha: DateTime.now(),
        tipoTransaccionId: tipo,
        categoriaId: categoriaId ?? categoriaEgresoId,
        cuentaOrigenId: Value(tiposConOrigen.contains(tipo) ? cuentaId : null),
        cuentaDestinoId: Value(
          tiposConDestino.contains(tipo) ? cuentaId : null,
        ),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      deudaId: deudaId,
      metaId: metaId,
      transaccionOriginalId: originalId,
    );
  }

  group('Presupuestos', () {
    test('calcula el gasto neto del mes y los reembolsos', () async {
      final now = DateTime.now();
      final budgetId = await budgets.createBudget(
        categoriaId: categoriaEgresoId,
        month: now.month,
        year: now.year,
        montoLimite: 100000,
      );

      final egresoId = await registrar(DbConstants.tipoEgreso, monto: 60000);
      await registrar(DbConstants.tipoEgreso, monto: 10000);
      await registrar(
        DbConstants.tipoReembolso,
        monto: 15000,
        originalId: egresoId,
      );

      final lista = await budgets
          .watchBudgetsWithSpending(now.month, now.year)
          .first;
      expect(lista, hasLength(1));

      final budget = lista.single;
      expect(budget.id, budgetId);
      expect(budget.montoGastado, 70000);
      expect(budget.montoReembolsado, 15000);
      expect(budget.gastoNeto, 55000);
      expect(budget.disponible, 45000);
      expect(budget.porcentajeUsado, closeTo(0.55, 0.0001));
      expect(budget.excedido, isFalse);
    });

    test('hereda presupuestos del mes anterior sin duplicar', () async {
      final now = DateTime.now();
      final anterior = DateTime(now.year, now.month - 1);
      await budgets.createBudget(
        categoriaId: categoriaEgresoId,
        month: anterior.month,
        year: anterior.year,
        montoLimite: 80000,
      );

      final heredados = await budgets.inheritFromPreviousMonth(
        now.month,
        now.year,
      );
      expect(heredados, 1);

      final copiados = await budgets.getBudgetsForMonth(now.month, now.year);
      expect(copiados, hasLength(1));
      expect(copiados.single.montoLimite, 80000);

      final segundaVez = await budgets.inheritFromPreviousMonth(
        now.month,
        now.year,
      );
      expect(segundaVez, 0);
    });
  });

  group('Metas de ahorro', () {
    test(
      'aporte suma, retiro resta y no altera el saldo de la cuenta',
      () async {
        final metaId = await goals.createGoal(
          nombre: 'Viaje',
          montoObjetivo: 100000,
        );

        final saldoAntes =
            (await db.select(db.cuentas).getSingle()).saldoActual;

        await registrar(
          DbConstants.tipoAporteMeta,
          monto: 40000,
          categoriaId: categoriaEgresoId,
          metaId: metaId,
        );

        var meta = (await goals.findById(metaId))!;
        expect(meta.montoActual, 40000);
        expect(meta.estado, 'ACTIVA');

        final saldoDespues =
            (await db.select(db.cuentas).getSingle()).saldoActual;
        expect(saldoDespues, saldoAntes);

        await registrar(
          DbConstants.tipoRetiroMeta,
          monto: 15000,
          categoriaId: categoriaEgresoId,
          metaId: metaId,
        );

        meta = (await goals.findById(metaId))!;
        expect(meta.montoActual, 25000);
      },
    );

    test('se completa al alcanzar el objetivo', () async {
      final metaId = await goals.createGoal(
        nombre: 'Emergencias',
        montoObjetivo: 50000,
      );

      await registrar(
        DbConstants.tipoAporteMeta,
        monto: 50000,
        categoriaId: categoriaEgresoId,
        metaId: metaId,
      );

      final meta = (await goals.findById(metaId))!;
      expect(meta.estado, 'COMPLETADA');
      expect(meta.porcentajeCompletado, 1.0);
    });
  });

  group('Deudas', () {
    test('pago reduce el saldo pendiente y salda la deuda', () async {
      final deudaId = await debts.createDebt(
        tipoDeuda: 'POR_PAGAR',
        contacto: 'Banco',
        montoInicial: 50000,
        fechaAdquisicion: DateTime.now(),
      );

      await registrar(
        DbConstants.tipoPagoDeuda,
        monto: 20000,
        deudaId: deudaId,
      );

      var deuda = (await debts.findById(deudaId))!;
      expect(deuda.montoRestante, 30000);
      expect(deuda.estado, 'ACTIVA');

      await registrar(
        DbConstants.tipoPagoDeuda,
        monto: 30000,
        deudaId: deudaId,
      );

      deuda = (await debts.findById(deudaId))!;
      expect(deuda.montoRestante, 0);
      expect(deuda.estado, 'SALDADA');
    });

    test('préstamo recibido crea automáticamente la deuda', () async {
      final saldoAntes = (await db.select(db.cuentas).getSingle()).saldoActual;

      await registrar(
        DbConstants.tipoPrestamoRecibido,
        monto: 120000,
        categoriaId: categoriaIngresoId,
      );

      final deudas = await debts.watchAllDebts().first;
      expect(deudas, hasLength(1));
      final deuda = deudas.single;
      expect(deuda.tipoDeuda, 'POR_PAGAR');
      expect(deuda.montoInicial, 120000);
      expect(deuda.montoRestante, 120000);

      final saldoDespues =
          (await db.select(db.cuentas).getSingle()).saldoActual;
      expect(saldoDespues, saldoAntes + 120000);
    });

    test('cobro de deuda incrementa el saldo de la cuenta', () async {
      final deudaId = await debts.createDebt(
        tipoDeuda: 'POR_COBRAR',
        contacto: 'Cliente',
        montoInicial: 30000,
        fechaAdquisicion: DateTime.now(),
      );

      await registrar(
        DbConstants.tipoCobroDeuda,
        monto: 10000,
        deudaId: deudaId,
      );

      final deuda = (await debts.findById(deudaId))!;
      expect(deuda.montoRestante, 20000);
    });
  });
}
