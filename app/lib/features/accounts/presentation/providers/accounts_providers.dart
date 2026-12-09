import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/accounts_local_datasource.dart';
import '../../domain/account_models.dart';

/// Fuente de datos local de cuentas.
final accountsLocalDatasourceProvider = Provider<AccountsLocalDatasource>((
  ref,
) {
  return AccountsLocalDatasource(ref.watch(appDatabaseProvider));
});

/// Cuentas activas (estado = ACTIVA), ordenadas alfabéticamente.
final accountsProvider = StreamProvider.autoDispose<List<CuentaRow>>((ref) {
  return ref.watch(accountsLocalDatasourceProvider).watchActiveAccounts();
});

/// Alias semántico para las cuentas activas.
final activeAccountsProvider = accountsProvider;

/// Todas las cuentas, incluidas las inactivas (para el toggle "ver inactivas").
final allAccountsProvider = StreamProvider.autoDispose<List<CuentaRow>>((ref) {
  return ref.watch(accountsLocalDatasourceProvider).watchAllAccounts();
});

/// Resumen derivado del patrimonio de cuentas activas.
final accountsSummaryProvider = Provider<AccountsSummary>((ref) {
  final accounts = ref.watch(accountsProvider).asData?.value ?? const [];
  return AccountsSummary.fromAccounts(accounts);
});
