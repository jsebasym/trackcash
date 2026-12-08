import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/local_auth_provider.dart';

/// Pantalla de desbloqueo local mediante PIN o biometría.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _pinController = TextEditingController();
  String? _errorMessage;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _submitPin() async {
    final ok = await ref
        .read(localAuthProvider.notifier)
        .unlockWithPin(_pinController.text.trim());
    if (!ok && mounted) {
      setState(() {
        _errorMessage = 'PIN incorrecto o acceso bloqueado temporalmente.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(localAuthProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 56),
                  const SizedBox(height: 16),
                  Text(
                    'CashTrack bloqueado',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ingresa tu PIN local para continuar.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    maxLength: 6,
                    decoration: InputDecoration(
                      labelText: 'PIN',
                      errorText: _errorMessage,
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _submitPin(),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: authState.isCurrentlyLockedOut
                        ? null
                        : _submitPin,
                    child: const Text('Desbloquear'),
                  ),
                  if (authState.isBiometricsEnabled) ...[
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: () => ref
                          .read(localAuthProvider.notifier)
                          .unlockWithBiometrics(),
                      icon: const Icon(Icons.fingerprint),
                      label: const Text('Usar biometría'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
