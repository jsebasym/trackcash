import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/db_constants.dart';
import '../theme/app_design_system.dart';

/// Contenedor principal con barra de navegación inferior personalizada:
/// Inicio, Transacciones, FAB (+), Planeación y Ajustes.
class AppScaffold extends StatelessWidget {
  const AppScaffold({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelectBranch(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }

  void _openQuickRegisterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => const _QuickMovementSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          border: Border(top: BorderSide(color: colors.outlineVariant)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterSm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _NavBarItem(
                      icon: Icons.home_outlined,
                      selectedIcon: Icons.home_rounded,
                      label: 'Inicio',
                      selected: currentIndex == 0,
                      onTap: () => _onSelectBranch(0),
                    ),
                  ),
                  Expanded(
                    child: _NavBarItem(
                      icon: Icons.swap_horiz_rounded,
                      selectedIcon: Icons.swap_horiz_rounded,
                      label: 'Transacciones',
                      selected: currentIndex == 1,
                      onTap: () => _onSelectBranch(1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterXs,
                    ),
                    child: _CenterAddFab(
                      onPressed: () => _openQuickRegisterSheet(context),
                    ),
                  ),
                  Expanded(
                    child: _NavBarItem(
                      icon: Icons.pie_chart_outline_rounded,
                      selectedIcon: Icons.pie_chart_rounded,
                      label: 'Planeación',
                      selected: currentIndex == 2,
                      onTap: () => _onSelectBranch(2),
                    ),
                  ),
                  Expanded(
                    child: _NavBarItem(
                      icon: Icons.tune_rounded,
                      selectedIcon: Icons.tune_rounded,
                      label: 'Ajustes',
                      selected: currentIndex == 3,
                      onTap: () => _onSelectBranch(3),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foregroundColor = selected ? colors.primary : colors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterXs),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: AppMotion.stateChangeDuration,
              curve: AppMotion.stateChangeCurve,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterMd,
                vertical: AppSpacing.gutterXs,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? colors.primaryContainer
                    : AppColors.transparent,
                borderRadius: BorderRadius.circular(AppRadii.full),
              ),
              child: Icon(
                selected ? selectedIcon : icon,
                size: 22,
                color: selected ? colors.onPrimaryContainer : foregroundColor,
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm.copyWith(
                color: foregroundColor,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CenterAddFab extends StatelessWidget {
  const _CenterAddFab({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Tooltip(
      message: 'Registrar movimiento',
      child: Material(
        color: colors.primary,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 52,
            height: 52,
            child: Icon(Icons.add_rounded, size: 28, color: colors.onPrimary),
          ),
        ),
      ),
    );
  }
}

class _QuickMovementSheet extends StatefulWidget {
  const _QuickMovementSheet();

  @override
  State<_QuickMovementSheet> createState() => _QuickMovementSheetState();
}

class _QuickMovementSheetState extends State<_QuickMovementSheet> {
  bool _verOtros = false;

  void _handleAction(BuildContext context, int tipoId) {
    Navigator.of(context).pop();
    context.push('/transactions/new?tipoId=$tipoId');
  }

  void _handleAdjustment(BuildContext context) {
    Navigator.of(context).pop();
    context.push('/transactions/adjust-balance');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final semantic = context.semanticColors;
    final sinAnimacion = MediaQuery.disableAnimationsOf(context);

    return SafeArea(
      top: false,
      child: AnimatedSize(
        duration: sinAnimacion ? Duration.zero : AppMotion.surfaceEnterDuration,
        curve: AppMotion.surfaceEnterCurve,
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            0,
            AppSpacing.pageMargin,
            AppSpacing.gutterXl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_verOtros)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _verOtros = false),
                      icon: const Icon(Icons.arrow_back_rounded),
                      tooltip: 'Volver',
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: AppSpacing.gutterXs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Otros movimientos',
                            style: AppTypography.headlineMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterXs),
                          Text(
                            'Metas, deudas y ajustes de saldo.',
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else ...[
                Text(
                  'Registrar movimiento',
                  style: AppTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                Text(
                  'Elige el tipo de operación para añadirlo a tus cuentas.',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.gutterLg),
              if (!_verOtros) ...[
                _QuickActionTile(
                  icon: Icons.arrow_upward_rounded,
                  iconBackground: AppColors.errorContainer,
                  iconColor: AppColors.onErrorContainer,
                  title: 'Registrar gasto',
                  subtitle: 'Egreso en efectivo o cuenta bancaria',
                  onTap: () => _handleAction(context, DbConstants.tipoEgreso),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.arrow_downward_rounded,
                  iconBackground: semantic.successContainer,
                  iconColor: semantic.onSuccessContainer,
                  title: 'Registrar ingreso',
                  subtitle: 'Salario, ventas u otros ingresos',
                  onTap: () => _handleAction(context, DbConstants.tipoIngreso),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.sync_alt_rounded,
                  iconBackground: colors.primaryContainer,
                  iconColor: colors.onPrimaryContainer,
                  title: 'Transferir entre cuentas',
                  subtitle: 'Movimiento interno sin afectar tus reportes',
                  onTap: () =>
                      _handleAction(context, DbConstants.tipoTransferencia),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.apps_rounded,
                  iconBackground: colors.surfaceContainer,
                  iconColor: colors.onSurface,
                  title: 'Otros movimientos',
                  subtitle: 'Metas, deudas y ajustes de saldo',
                  onTap: () => setState(() => _verOtros = true),
                ),
              ] else ...[
                _QuickActionTile(
                  icon: Icons.savings_outlined,
                  iconBackground: colors.secondaryContainer,
                  iconColor: colors.onSecondaryContainer,
                  title: 'Aporte a meta',
                  subtitle: 'Reserva dinero hacia un objetivo de ahorro',
                  onTap: () =>
                      _handleAction(context, DbConstants.tipoAporteMeta),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.arrow_upward_rounded,
                  iconBackground: AppColors.errorContainer,
                  iconColor: AppColors.onErrorContainer,
                  title: 'Abono a deuda',
                  subtitle: 'Registra un pago a una deuda por pagar',
                  onTap: () =>
                      _handleAction(context, DbConstants.tipoPagoDeuda),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.arrow_downward_rounded,
                  iconBackground: semantic.successContainer,
                  iconColor: semantic.onSuccessContainer,
                  title: 'Cobro de deuda',
                  subtitle: 'Registra un pago que te hacen',
                  onTap: () =>
                      _handleAction(context, DbConstants.tipoCobroDeuda),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                _QuickActionTile(
                  icon: Icons.tune_rounded,
                  iconBackground: colors.primaryContainer,
                  iconColor: colors.onPrimaryContainer,
                  title: 'Ajuste de saldo',
                  subtitle: 'Iguala una cuenta con su saldo real',
                  onTap: () => _handleAdjustment(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
