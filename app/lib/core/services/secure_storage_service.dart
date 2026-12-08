import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Servicio de almacenamiento seguro en Keystore (Android) / Keychain (iOS).
/// Resguarda únicamente secretos de acceso local (PIN hash, sal, bloqueo y biometría).
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _pinHashKey = 'cashtrack_pin_hash';
  static const _pinSaltKey = 'cashtrack_pin_salt';
  static const _pinEnabledKey = 'cashtrack_pin_enabled';
  static const _biometricsEnabledKey = 'cashtrack_biometrics_enabled';
  static const _autoLockBackgroundKey = 'cashtrack_auto_lock_bg';
  static const _failedAttemptsKey = 'cashtrack_failed_attempts';
  static const _lockoutUntilKey = 'cashtrack_lockout_until';

  Future<void> savePinCredentials({
    required String hash,
    required String salt,
  }) async {
    await _storage.write(key: _pinHashKey, value: hash);
    await _storage.write(key: _pinSaltKey, value: salt);
    await _storage.write(key: _pinEnabledKey, value: 'true');
  }

  Future<({String? hash, String? salt})> readPinCredentials() async {
    final hash = await _storage.read(key: _pinHashKey);
    final salt = await _storage.read(key: _pinSaltKey);
    return (hash: hash, salt: salt);
  }

  Future<void> clearPinCredentials() async {
    await _storage.delete(key: _pinHashKey);
    await _storage.delete(key: _pinSaltKey);
    await _storage.write(key: _pinEnabledKey, value: 'false');
    await _storage.write(key: _biometricsEnabledKey, value: 'false');
    await resetFailedAttempts();
  }

  Future<bool> isPinEnabled() async {
    return (await _storage.read(key: _pinEnabledKey)) == 'true';
  }

  Future<void> setBiometricsEnabled(bool enabled) async {
    await _storage.write(
      key: _biometricsEnabledKey,
      value: enabled ? 'true' : 'false',
    );
  }

  Future<bool> isBiometricsEnabled() async {
    return (await _storage.read(key: _biometricsEnabledKey)) == 'true';
  }

  Future<void> setAutoLockOnBackground(bool enabled) async {
    await _storage.write(
      key: _autoLockBackgroundKey,
      value: enabled ? 'true' : 'false',
    );
  }

  Future<bool> isAutoLockOnBackgroundEnabled() async {
    final value = await _storage.read(key: _autoLockBackgroundKey);
    return value == null || value == 'true';
  }

  Future<int> getFailedAttempts() async {
    final raw = await _storage.read(key: _failedAttemptsKey);
    return int.tryParse(raw ?? '') ?? 0;
  }

  Future<void> setFailedAttempts(int attempts) async {
    await _storage.write(key: _failedAttemptsKey, value: attempts.toString());
  }

  Future<void> resetFailedAttempts() async {
    await _storage.delete(key: _failedAttemptsKey);
    await _storage.delete(key: _lockoutUntilKey);
  }

  Future<DateTime?> getLockoutUntil() async {
    final raw = await _storage.read(key: _lockoutUntilKey);
    final millis = int.tryParse(raw ?? '');
    if (millis == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> setLockoutUntil(DateTime until) async {
    await _storage.write(
      key: _lockoutUntilKey,
      value: until.millisecondsSinceEpoch.toString(),
    );
  }
}
