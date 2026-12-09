import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/transactions_local_datasource.dart';

// Reexporta el proveedor de cuentas activas para que las pantallas de
// movimientos puedan seguir importando este único archivo.
export '../../../accounts/presentation/providers/accounts_providers.dart'
    show accountsProvider, activeAccountsProvider, allAccountsProvider;

/// Proveedor de la fuente de datos local de transacciones.
final transactionsLocalDatasourceProvider =
    Provider<TransactionsLocalDatasource>((ref) {
      return TransactionsLocalDatasource(ref.watch(appDatabaseProvider));
    });

/// Historial completo de movimientos (más recientes primero).
final recentTransactionsProvider =
    StreamProvider.autoDispose<List<TransaccionRow>>((ref) {
      return ref
          .watch(transactionsLocalDatasourceProvider)
          .watchRecentTransactions();
    });

/// Movimientos de un mes concreto. La familia recibe un [DateTime] que
/// representa cualquier día del mes a consultar.
final transactionsInMonthProvider = StreamProvider.autoDispose
    .family<List<TransaccionRow>, DateTime>((ref, date) {
      return ref
          .watch(transactionsLocalDatasourceProvider)
          .watchTransactionsInMonth(date.month, date.year);
    });

/// Proveedor de categorías filtradas por naturaleza (INGRESO/EGRESO).
final categoriesByNatureProvider = StreamProvider.autoDispose
    .family<List<CategoriaRow>, String>((ref, naturaleza) {
      final db = ref.watch(appDatabaseProvider);
      return (db.select(db.categorias)
            ..where((t) => t.naturaleza.equals(naturaleza))
            ..where((t) => t.estado.equals('ACTIVA'))
            ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
          .watch();
    });

/// Todas las categorías activas (ingresos y egresos).
final allCategoriesProvider = StreamProvider.autoDispose<List<CategoriaRow>>((
  ref,
) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.categorias)
        ..where((t) => t.estado.equals('ACTIVA'))
        ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
      .watch();
});

/// Proveedor de tipos de transacción.
final transactionTypesProvider = FutureProvider<List<TipoTransaccionRow>>((
  ref,
) async {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.tiposTransaccion).get();
});
