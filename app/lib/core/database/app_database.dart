import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../constants/app_constants.dart';
import '../constants/db_constants.dart';
import 'converters/epoch_millis_converter.dart';
import 'tables/abonos_deuda_table.dart';
import 'tables/aportes_meta_table.dart';
import 'tables/categorias_table.dart';
import 'tables/configuracion_app_table.dart';
import 'tables/cuentas_table.dart';
import 'tables/deudas_table.dart';
import 'tables/metas_ahorro_table.dart';
import 'tables/presupuestos_table.dart';
import 'tables/reembolsos_table.dart';
import 'tables/tipos_transaccion_table.dart';
import 'tables/transacciones_recurrentes_table.dart';
import 'tables/transacciones_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ConfiguracionApp,
    Cuentas,
    Categorias,
    TiposTransaccion,
    TransaccionesRecurrentes,
    Transacciones,
    Presupuestos,
    MetasAhorro,
    AportesMeta,
    Deudas,
    AbonosDeuda,
    Reembolsos,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => AppConstants.databaseSchemaVersion;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: AppConstants.databaseName);
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _createIndexes();
      await _seedInitialData();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      // Garantiza que las categorías reservadas existan también en bases de
      // datos creadas con versiones anteriores del esquema.
      await _ensureSystemCategories();
    },
  );

  Future<void> _ensureSystemCategories() async {
    final now = DateTime.now();
    await batch((batch) {
      batch.insertAll(
        categorias,
        DbConstants.categoriasSistemaEgreso
            .map(
              (nombre) => CategoriasCompanion.insert(
                nombre: nombre,
                naturaleza: 'EGRESO',
                esPredeterminada: const Value(true),
                esSistema: const Value(true),
                createdAt: now,
              ),
            )
            .toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Future<void> _createIndexes() async {
    const indexStatements = [
      'CREATE INDEX IF NOT EXISTS idx_transacciones_fecha ON transacciones(fecha DESC);',
      'CREATE INDEX IF NOT EXISTS idx_transacciones_categoria_fecha ON transacciones(categoria_id, fecha);',
      'CREATE INDEX IF NOT EXISTS idx_transacciones_tipo_fecha ON transacciones(tipo_transaccion_id, fecha);',
      'CREATE INDEX IF NOT EXISTS idx_transacciones_origen ON transacciones(cuenta_origen_id);',
      'CREATE INDEX IF NOT EXISTS idx_transacciones_destino ON transacciones(cuenta_destino_id);',
      'CREATE INDEX IF NOT EXISTS idx_recurrentes_proxima ON transacciones_recurrentes(estado, fecha_proxima_ejecucion);',
      'CREATE INDEX IF NOT EXISTS idx_reembolsos_original ON reembolsos(transaccion_original_id);',
      'CREATE INDEX IF NOT EXISTS idx_abonos_deuda ON abonos_deuda(deuda_id);',
      'CREATE INDEX IF NOT EXISTS idx_aportes_meta ON aportes_meta(meta_id);',
    ];

    for (final stmt in indexStatements) {
      await customStatement(stmt);
    }
  }

  Future<void> _seedInitialData() async {
    final now = DateTime.now();

    await into(configuracionApp).insert(
      ConfiguracionAppCompanion.insert(id: const Value(1), updatedAt: now),
    );

    await into(cuentas).insert(
      CuentasCompanion.insert(
        nombre: DbConstants.cuentaEfectivoNombre,
        tipoCuenta: 'EFECTIVO',
        saldoActual: const Value(0),
        esPredeterminada: const Value(true),
        estado: const Value('ACTIVA'),
        createdAt: now,
        updatedAt: now,
      ),
    );

    final transactionTypes = [
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoIngreso),
        codigo: 'INGRESO',
        nombre: 'Ingreso',
        afectaReporte: true,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoEgreso),
        codigo: 'EGRESO',
        nombre: 'Egreso',
        afectaReporte: true,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoTransferencia),
        codigo: 'TRANSFERENCIA',
        nombre: 'Transferencia',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoReembolso),
        codigo: 'REEMBOLSO',
        nombre: 'Reembolso',
        afectaReporte: true,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoAporteMeta),
        codigo: 'APORTE_META',
        nombre: 'Aporte a Meta',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoRetiroMeta),
        codigo: 'RETIRO_META',
        nombre: 'Retiro de Meta',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoPrestamoRecibido),
        codigo: 'PRESTAMO_RECIBIDO',
        nombre: 'Préstamo Recibido',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoPrestamoOtorgado),
        codigo: 'PRESTAMO_OTORGADO',
        nombre: 'Préstamo Otorgado',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoPagoDeuda),
        codigo: 'PAGO_DEUDA',
        nombre: 'Pago de Deuda',
        afectaReporte: false,
      ),
      TiposTransaccionCompanion.insert(
        id: const Value(DbConstants.tipoCobroDeuda),
        codigo: 'COBRO_DEUDA',
        nombre: 'Cobro de Deuda',
        afectaReporte: false,
      ),
    ];

    await batch((b) {
      b.insertAll(tiposTransaccion, transactionTypes);
    });

    final seedCategories =
        [
          // Egresos generales
          'Alimentación',
          'Transporte',
          'Vivienda',
          'Entretenimiento',
          'Educación',
          'Ropa',
          'Servicios Públicos',
        ].map(
          (name) => CategoriasCompanion.insert(
            nombre: name,
            naturaleza: 'EGRESO',
            esPredeterminada: const Value(true),
            esSistema: const Value(false),
            createdAt: now,
          ),
        );

    final systemExpenseCategories = DbConstants.categoriasSistemaEgreso.map(
      (name) => CategoriasCompanion.insert(
        nombre: name,
        naturaleza: 'EGRESO',
        esPredeterminada: const Value(true),
        esSistema: const Value(true),
        createdAt: now,
      ),
    );

    final seedIncomeCategories = ['Salario', 'Ventas', 'Otros Ingresos'].map(
      (name) => CategoriasCompanion.insert(
        nombre: name,
        naturaleza: 'INGRESO',
        esPredeterminada: const Value(true),
        esSistema: const Value(false),
        createdAt: now,
      ),
    );

    final systemIncomeCategories = [
      CategoriasCompanion.insert(
        nombre: DbConstants.categoriaAjusteSaldo,
        naturaleza: 'INGRESO',
        esPredeterminada: const Value(true),
        esSistema: const Value(true),
        createdAt: now,
      ),
    ];

    await batch((b) {
      b.insertAll(categorias, [
        ...seedCategories,
        ...systemExpenseCategories,
        ...seedIncomeCategories,
        ...systemIncomeCategories,
      ]);
    });
  }
}
