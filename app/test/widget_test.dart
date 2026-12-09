import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:cashtrack/core/database/app_database.dart';
import 'package:cashtrack/core/providers/app_providers.dart';
import 'package:cashtrack/core/services/secure_storage_service.dart';
import 'package:cashtrack/main.dart';

class _FakeSecureStorageService extends SecureStorageService {
  @override
  Future<bool> isPinEnabled() async => false;

  @override
  Future<bool> isBiometricsEnabled() async => false;

  @override
  Future<int> getFailedAttempts() async => 0;

  @override
  Future<DateTime?> getLockoutUntil() async => null;

  @override
  Future<bool> isAutoLockOnBackgroundEnabled() async => false;
}

void main() {
  testWidgets(
    'Renderiza CashTrackApp con BottomNavBar (Inicio, Transacciones, FAB +, Planeación, Ajustes)',
    (WidgetTester tester) async {
      await initializeDateFormatting('es_CO');
      final db = AppDatabase(NativeDatabase.memory());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            secureStorageServiceProvider.overrideWithValue(
              _FakeSecureStorageService(),
            ),
          ],
          child: const CashTrackApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Balance disponible en cuentas'), findsOneWidget);
      expect(find.text('1 cuenta activa'), findsOneWidget);

      // BottomNavBar items + FAB (+)
      expect(find.text('Inicio'), findsNWidgets(2)); // AppBar + NavBar
      expect(find.text('Transacciones'), findsOneWidget);
      expect(find.text('Planeación'), findsOneWidget);
      expect(find.text('Ajustes'), findsOneWidget);
      expect(find.byIcon(Icons.add_rounded), findsOneWidget);

      // Tapping FAB (+) opens quick movement bottom sheet
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Registrar movimiento'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
      await db.close();
    },
  );
}
