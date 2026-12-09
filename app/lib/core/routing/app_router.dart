import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/domain/local_auth_provider.dart';
import '../../features/auth/presentation/screens/lock_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/options/presentation/screens/options_screen.dart';
import '../../features/options/presentation/screens/categories_screen.dart';
import '../../features/accounts/presentation/screens/accounts_screen.dart';
import '../../features/planning/presentation/screens/planning_screen.dart';
import '../../features/transactions/presentation/screens/balance_adjustment_screen.dart';
import '../../features/transactions/presentation/screens/transaction_form_screen.dart';
import '../../features/transactions/presentation/screens/transactions_screen.dart';
import '../../features/transactions/presentation/screens/recurring_transactions_screen.dart';
import '../widgets/app_scaffold.dart';

/// Proveedor del enrutador principal con guard de bloqueo local (PIN / Biometría).
final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(localAuthProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isOnLock = state.matchedLocation == '/lock';
      if (authState.isLocked && !isOnLock) {
        return '/lock';
      }
      if (!authState.isLocked && isOnLock) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/lock', builder: (context, state) => const LockScreen()),
      GoRoute(
        path: '/transactions/new',
        builder: (context, state) {
          final tipoId = int.parse(state.uri.queryParameters['tipoId'] ?? '1');
          return TransactionFormScreen(tipoTransaccionId: tipoId);
        },
      ),
      GoRoute(
        path: '/transactions/adjust-balance',
        builder: (context, state) => const BalanceAdjustmentScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/transactions',
                builder: (context, state) => const TransactionsScreen(),
                routes: [
                  GoRoute(
                    path: 'recurring',
                    builder: (context, state) =>
                        const RecurringTransactionsScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/planning',
                builder: (context, state) => const PlanningScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/options',
                builder: (context, state) => const OptionsScreen(),
                routes: [
                  GoRoute(
                    path: 'accounts',
                    builder: (context, state) => const AccountsScreen(),
                  ),
                  GoRoute(
                    path: 'categories',
                    builder: (context, state) => const CategoriesScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
