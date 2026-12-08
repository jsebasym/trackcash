/// Estado de seguridad local (PIN y biometría en el dispositivo).
class LocalAuthState {
  const LocalAuthState({
    this.isInitialized = false,
    this.isPinEnabled = false,
    this.isLocked = false,
    this.isBiometricsEnabled = false,
    this.failedAttempts = 0,
    this.lockoutUntil,
  });

  final bool isInitialized;
  final bool isPinEnabled;
  final bool isLocked;
  final bool isBiometricsEnabled;
  final int failedAttempts;
  final DateTime? lockoutUntil;

  bool get isCurrentlyLockedOut =>
      lockoutUntil != null && DateTime.now().isBefore(lockoutUntil!);

  LocalAuthState copyWith({
    bool? isInitialized,
    bool? isPinEnabled,
    bool? isLocked,
    bool? isBiometricsEnabled,
    int? failedAttempts,
    DateTime? lockoutUntil,
    bool clearLockout = false,
  }) {
    return LocalAuthState(
      isInitialized: isInitialized ?? this.isInitialized,
      isPinEnabled: isPinEnabled ?? this.isPinEnabled,
      isLocked: isLocked ?? this.isLocked,
      isBiometricsEnabled: isBiometricsEnabled ?? this.isBiometricsEnabled,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockoutUntil: clearLockout ? null : (lockoutUntil ?? this.lockoutUntil),
    );
  }
}
