/// Constantes de catálogos e identificadores fijos de la base de datos SQLite.
class DbConstants {
  DbConstants._();

  // IDs fijos de tipos_transaccion (MER Sección 3.4)
  static const int tipoIngreso = 1;
  static const int tipoEgreso = 2;
  static const int tipoTransferencia = 3;
  static const int tipoReembolso = 4;
  static const int tipoAporteMeta = 5;
  static const int tipoRetiroMeta = 6;
  static const int tipoPrestamoRecibido = 7;
  static const int tipoPrestamoOtorgado = 8;
  static const int tipoPagoDeuda = 9;
  static const int tipoCobroDeuda = 10;

  // Nombres reservados del sistema (RF-07, RF-24)
  static const String cuentaEfectivoNombre = 'Efectivo';
  static const String categoriaAhorro = 'Ahorro';
  static const String categoriaOtros = 'Otros';
  static const String categoriaAjusteSaldo = 'Ajuste de Saldo';
  static const String categoriaTransferencias = 'Transferencias';
  static const String categoriaDeudas = 'Deudas';

  /// Categorías de sistema que deben existir siempre para clasificar los
  /// movimientos especiales (transferencias, aportes, deudas, reembolsos).
  static const List<String> categoriasSistemaEgreso = [
    categoriaAhorro,
    categoriaOtros,
    categoriaAjusteSaldo,
    categoriaTransferencias,
    categoriaDeudas,
  ];
}
