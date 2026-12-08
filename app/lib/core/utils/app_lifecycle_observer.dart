import 'package:flutter/widgets.dart';

/// Observador global del ciclo de vida de la app para disparar bloqueo en
/// segundo plano y verificación de transacciones recurrentes al reanudar.
class AppLifecycleObserver extends WidgetsBindingObserver {
  AppLifecycleObserver({
    this.onResumed,
    this.onPaused,
  });

  final VoidCallback? onResumed;
  final VoidCallback? onPaused;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        onResumed?.call();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        onPaused?.call();
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }
}
