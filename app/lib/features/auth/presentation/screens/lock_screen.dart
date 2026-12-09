import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_design_system.dart';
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
    final colors = context.colors;
    final authState = ref.watch(localAuthProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.gutterXl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, size: 56, color: colors.primary),
                  const SizedBox(height: AppSpacing.gutterLg),
                  Text(
                    'CashTrack bloqueado',
                    style: AppTypography.headlineLgMobile.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Text(
                    'Ingresa tu PIN local para continuar.',
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyMd.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  TextField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    maxLength: 6,
                    decoration: InputDecoration(
                      labelText: 'PIN',
                      errorText: _errorMessage,
                    ),
                    onSubmitted: (_) => _submitPin(),
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  FilledButton(
                    onPressed: authState.isCurrentlyLockedOut
                        ? null
                        : _submitPin,
                    child: const Text('Desbloquear'),
                  ),
                  if (authState.isBiometricsEnabled) ...[
                    const SizedBox(height: AppSpacing.gutterMd),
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
