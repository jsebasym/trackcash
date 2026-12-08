/// Estado de opciones locales (tema, seguridad y estado de respaldo en Drive).
class AppOptionsSummary {
  const AppOptionsSummary({
    this.googleEmail,
    this.lastBackupAt,
    this.autoBackupEnabled = false,
  });

  final String? googleEmail;
  final DateTime? lastBackupAt;
  final bool autoBackupEnabled;
}
