import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/recurring_local_datasource.dart';
import '../../data/transactions_local_datasource.dart';
import '../../domain/recurring_models.dart';

/// Fuente de datos local de recurrencias (usa el motor contable local).
final recurringLocalDatasourceProvider = Provider<RecurringLocalDatasource>((
  ref,
) {
  final db = ref.watch(appDatabaseProvider);
  return RecurringLocalDatasource(db, TransactionsLocalDatasource(db));
});

final recurrencesProvider =
    StreamProvider.autoDispose<List<TransaccionRecurrenteRow>>((ref) {
      return ref.watch(recurringLocalDatasourceProvider).watchRecurrences();
    });

final activeRecurrencesProvider =
    StreamProvider.autoDispose<List<TransaccionRecurrenteRow>>((ref) {
      return ref
          .watch(recurringLocalDatasourceProvider)
          .watchActiveRecurrences();
    });

final recurringSummaryProvider = Provider.autoDispose<RecurringSummary>((ref) {
  final rows = ref.watch(recurrencesProvider).asData?.value ?? const [];
  return RecurringSummary.fromRecurrences(rows);
});

/// Ejecuta el procesamiento de recurrencias vencidas al reanudar la app.
final processDueRecurrencesProvider = FutureProvider.autoDispose<int>((ref) {
  return ref.watch(recurringLocalDatasourceProvider).processDue();
});
