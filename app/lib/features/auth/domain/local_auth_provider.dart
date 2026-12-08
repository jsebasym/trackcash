import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../data/local_auth_repository.dart';
import 'local_auth_state.dart';

final localAuthRepositoryProvider = Provider<LocalAuthRepository>((ref) {
  return LocalAuthRepository(
    ref.watch(secureStorageServiceProvider),
  );
});

class LocalAuthNotifier extends Notifier<LocalAuthState> {
  @override
  LocalAuthState build() {
    _init();
    return const LocalAuthState();
  }

  Future<void> _init() async {
    final repo = ref.read(localAuthRepositoryProvider);
    state = await repo.loadInitialState();
  }

  Future<bool> unlockWithPin(String pin) async {
    final repo = ref.read(localAuthRepositoryProvider);
    final success = await repo.verifyPin(pin);
    if (success) {
      state = state.copyWith(
        isLocked: false,
        failedAttempts: 0,
        clearLockout: true,
      );
      return true;
    }

    final refreshed = await repo.loadInitialState();
    state = refreshed.copyWith(isLocked: true);
    return false;
  }

  Future<bool> unlockWithBiometrics() async {
    final repo = ref.read(localAuthRepositoryProvider);
    final success = await repo.authenticateWithBiometrics();
    if (success) {
      state = state.copyWith(
        isLocked: false,
        failedAttempts: 0,
        clearLockout: true,
      );
    }
    return success;
  }

  void lockIfEnabled() {
    if (state.isPinEnabled) {
      state = state.copyWith(isLocked: true);
    }
  }
}

final localAuthProvider = NotifierProvider<LocalAuthNotifier, LocalAuthState>(
  LocalAuthNotifier.new,
);
