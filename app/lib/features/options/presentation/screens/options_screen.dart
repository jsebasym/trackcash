import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_design_system.dart';

/// Pantalla de ajustes: Cuentas, Categorías, Apariencia, Seguridad (PIN) y Respaldo.
class OptionsScreen extends ConsumerWidget {
  const OptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pageMargin,
          vertical: AppSpacing.gutterLg,
        ),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.account_balance_wallet_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                  title: const Text('Cuentas y medios de pago'),
                  subtitle: const Text(
                    'Administra tus cuentas bancarias y efectivo',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/options/accounts'),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(
                    Icons.category_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                  title: const Text('Categorías'),
                  subtitle: const Text(
                    'Categorías personalizadas de ingreso y egreso',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/options/categories'),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(
                    Icons.lock_outline,
                    color: colors.onSurfaceVariant,
                  ),
                  title: const Text('Seguridad local (PIN y biometría)'),
                  subtitle: const Text('Protege el acceso a la aplicación'),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(
                    Icons.cloud_upload_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                  title: const Text('Copia de seguridad en Google Drive'),
                  subtitle: const Text(
                    'Respaldo y restauración opcional en tu cuenta Google',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Card(
            child: ListTile(
              leading: Icon(
                Icons.brightness_6_outlined,
                color: colors.onSurfaceVariant,
              ),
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
          ),
        ],
      ),
    );
  }
}
