import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_providers.dart';

/// Pantalla de ajustes: Cuentas, Categorías, Apariencia, Seguridad (PIN) y Respaldo.
class OptionsScreen extends ConsumerWidget {
  const OptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Opciones')),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.account_balance_wallet_outlined),
            title: Text('Cuentas y medios de pago'),
            subtitle: Text('Administra tus cuentas bancarias y efectivo'),
          ),
          const ListTile(
            leading: Icon(Icons.category_outlined),
            title: Text('Categorías'),
            subtitle: Text('Categorías personalizadas de ingreso y egreso'),
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('Seguridad local (PIN y biometría)'),
            subtitle: Text('Protege el acceso a la aplicación'),
          ),
          const ListTile(
            leading: Icon(Icons.cloud_upload_outlined),
            title: Text('Copia de seguridad en Google Drive'),
            subtitle: Text('Respaldo y restauración opcional en tu cuenta Google'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.brightness_6_outlined),
            title: const Text('Apariencia'),
            trailing: DropdownButton<ThemeMode>(
              value: themeMode,
              underline: const SizedBox.shrink(),
              onChanged: (mode) {
                if (mode != null) {
                  ref.read(themeModeProvider.notifier).setThemeMode(mode);
                }
              },
              items: const [
                DropdownMenuItem(
                  value: ThemeMode.system,
                  child: Text('Sistema'),
                ),
                DropdownMenuItem(
                  value: ThemeMode.light,
                  child: Text('Claro'),
                ),
                DropdownMenuItem(
                  value: ThemeMode.dark,
                  child: Text('Oscuro'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
