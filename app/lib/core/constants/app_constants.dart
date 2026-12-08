/// Constantes globales de negocio y seguridad para CashTrack.
class AppConstants {
  AppConstants._();

  static const String appName = 'CashTrack';
  static const String databaseName = 'cashtrack_db';
  static const int databaseSchemaVersion = 1;

  // Seguridad local (RF-01, RF-04)
  static const int minPinLength = 4;
  static const int maxPinLength = 6;
  static const int maxFailedPinAttempts = 5;
  static const Duration pinLockoutDuration = Duration(minutes: 15);

  // Recibos adjuntos (RF-16, RNF-03)
  static const int maxReceiptBytes = 2 * 1024 * 1024; // 2 MB
  static const List<String> allowedReceiptExtensions = ['jpg', 'jpeg', 'png', 'webp'];

  // Umbrales de notificación (RF-30, RF-31, RF-35, RNF-19)
  static const double budgetWarningThreshold = 0.80;
  static const double budgetExceededThreshold = 1.00;
  static const double goalMidThreshold = 0.50;
  static const double goalHighThreshold = 0.80;
  static const double goalCompletedThreshold = 1.00;
}
