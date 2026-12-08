import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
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
  testWidgets('Renderiza CashTrackApp con base de datos en memoria', (
    WidgetTester tester,
  ) async {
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

    expect(find.text('CashTrack'), findsOneWidget);
    expect(find.text('Balance global disponible'), findsOneWidget);
    expect(find.text('Efectivo'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
