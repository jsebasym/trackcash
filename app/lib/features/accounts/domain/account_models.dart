import '../../../core/database/app_database.dart';

/// Extensiones de presentación para las cuentas almacenadas en SQLite.
extension CuentaRowX on CuentaRow {
  bool get esActiva => estado == 'ACTIVA';

  bool get esBanco => tipoCuenta == 'BANCO';

  /// Etiqueta legible del tipo de cuenta para la interfaz.
  String get tipoLabel => esBanco ? 'Banco' : 'Efectivo';

  /// Descripción secundaria usada en el dashboard y listados.
  String get descripcion => esBanco
      ? (entidadBancaria?.trim().isNotEmpty == true
            ? entidadBancaria!.trim()
            : 'Cuenta bancaria')
      : 'Efectivo local';
}

/// Resumen agregado de las cuentas activas.
class AccountsSummary {
  const AccountsSummary({
    required this.totalBalance,
    required this.activeCount,
  });

  final int totalBalance;
  final int activeCount;

  factory AccountsSummary.fromAccounts(Iterable<CuentaRow> accounts) {
    final activas = accounts.where((c) => c.esActiva);
    return AccountsSummary(
      totalBalance: activas.fold<int>(
        0,
        (sum, cuenta) => sum + cuenta.saldoActual,
      ),
      activeCount: activas.length,
    );
  }
}
