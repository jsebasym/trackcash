import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/transactions_local_datasource.dart';

/// Proveedor de la fuente de datos local de transacciones.
final transactionsLocalDatasourceProvider = Provider<TransactionsLocalDatasource>((ref) {
  return TransactionsLocalDatasource(ref.watch(appDatabaseProvider));
});

/// Proveedor de la lista de cuentas activas.
final accountsProvider = FutureProvider<List<CuentaRow>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.cuentas)..where((t) => t.estado.equals('ACTIVA'))).get();
});

/// Proveedor de categorías filtradas por naturaleza (INGRESO/EGRESO).
final categoriesByNatureProvider = FutureProvider.family<List<CategoriaRow>, String>((ref, naturaleza) async {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.categorias)
        ..where((t) => t.naturaleza.equals(naturaleza))
        ..where((t) => t.estado.equals('ACTIVA')))
      .get();
});

/// Proveedor de tipos de transacción.
final transactionTypesProvider = FutureProvider<List<TipoTransaccionRow>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.tiposTransaccion).get();
});
