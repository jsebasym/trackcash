import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:local_auth/local_auth.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/services/secure_storage_service.dart';
import '../domain/local_auth_state.dart';

/// Repositorio local para gestión de PIN (con hash salado) y biometría del SO.
class LocalAuthRepository {
  LocalAuthRepository(
    this._secureStorage, {
    LocalAuthentication? localAuth,
  }) : _localAuth = localAuth ?? LocalAuthentication();

  final SecureStorageService _secureStorage;
  final LocalAuthentication _localAuth;

  Future<LocalAuthState> loadInitialState() async {
    final pinEnabled = await _secureStorage.isPinEnabled();
    final biometricsEnabled = await _secureStorage.isBiometricsEnabled();
    final failedAttempts = await _secureStorage.getFailedAttempts();
    final lockoutUntil = await _secureStorage.getLockoutUntil();

    return LocalAuthState(
      isInitialized: true,
      isPinEnabled: pinEnabled,
      isLocked: pinEnabled,
      isBiometricsEnabled: biometricsEnabled,
      failedAttempts: failedAttempts,
      lockoutUntil: lockoutUntil,
    );
  }

  Future<void> setPin(String pin) async {
    if (pin.length < AppConstants.minPinLength ||
        pin.length > AppConstants.maxPinLength) {
      throw ArgumentError(
        'El PIN debe tener entre ${AppConstants.minPinLength} y ${AppConstants.maxPinLength} dígitos.',
      );
    }
    final salt = _generateSalt();
    final hash = _hashPin(pin, salt);
    await _secureStorage.savePinCredentials(hash: hash, salt: salt);
    await _secureStorage.resetFailedAttempts();
  }

  Future<bool> verifyPin(String pin) async {
    final lockoutUntil = await _secureStorage.getLockoutUntil();
    if (lockoutUntil != null && DateTime.now().isBefore(lockoutUntil)) {
      return false;
    }

    final creds = await _secureStorage.readPinCredentials();
    if (creds.hash == null || creds.salt == null) return false;

    final candidateHash = _hashPin(pin, creds.salt!);
    if (candidateHash == creds.hash) {
      await _secureStorage.resetFailedAttempts();
      return true;
    }

    final attempts = (await _secureStorage.getFailedAttempts()) + 1;
    await _secureStorage.setFailedAttempts(attempts);
    if (attempts >= AppConstants.maxFailedPinAttempts) {
      await _secureStorage.setLockoutUntil(
        DateTime.now().add(AppConstants.pinLockoutDuration),
      );
    }
    return false;
  }

  Future<bool> authenticateWithBiometrics() async {
    final canCheck = await _localAuth.canCheckBiometrics;
    final isSupported = await _localAuth.isDeviceSupported();
    if (!canCheck || !isSupported) return false;

    return _localAuth.authenticate(
      localizedReason: 'Desbloquea CashTrack con tu biometría',
    );
  }

  String _generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPin(String pin, String salt) {
    final bytes = utf8.encode('$salt:$pin');
    return sha256.convert(bytes).toString();
  }
}
