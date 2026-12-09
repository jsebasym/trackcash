import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/account_models.dart';
import '../providers/accounts_providers.dart';
import '../widgets/account_form_sheet.dart';

/// Administración de cuentas bancarias y efectivo.
class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen({super.key});

  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  bool _verInactivas = false;

  Future<void> _abrirFormulario({CuentaRow? account}) async {
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AccountFormSheet(account: account),
    );
  }

  Future<void> _archivar(CuentaRow account) async {
    try {
      await ref
          .read(accountsLocalDatasourceProvider)
          .archiveAccount(account.id);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Cuenta archivada.')));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    }
  }

  Future<void> _restaurar(CuentaRow account) async {
    await ref.read(accountsLocalDatasourceProvider).restoreAccount(account.id);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Cuenta reactivada.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accountsAsync = _verInactivas
        ? ref.watch(allAccountsProvider)
        : ref.watch(accountsProvider);
    final summary = ref.watch(accountsSummaryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cuentas'),
        actions: [
          TextButton(
            onPressed: () => setState(() => _verInactivas = !_verInactivas),
            child: Text(_verInactivas ? 'Ver activas' : 'Ver archivadas'),
          ),
        ],
      ),
      body: accountsAsync.when(
        data: (accounts) {
          final visibles = _verInactivas
              ? accounts.where((a) => !a.esActiva).toList()
              : accounts.where((a) => a.esActiva).toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.section + AppSpacing.gutterXl,
            ),
            children: [
              Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Patrimonio en cuentas activas',
                        style: AppTypography.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        CurrencyFormatter.formatCop(summary.totalBalance),
                        style: AppTypography.headlineLgMobile.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        summary.activeCount == 1
                            ? '1 cuenta activa'
                            : '${summary.activeCount} cuentas activas',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              if (visibles.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.section,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.account_balance_wallet_outlined,
                        size: 56,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(
                        _verInactivas
                            ? 'No hay cuentas archivadas.'
                            : 'Agrega tu primera cuenta.',
                        style: AppTypography.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...visibles.map(
                  (account) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: _AccountCard(
                      account: account,
                      onEdit: () => _abrirFormulario(account: account),
                      onArchive: account.esActiva
                          ? () => _archivar(account)
                          : () => _restaurar(account),
                      archived: _verInactivas,
                    ),
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.pageMargin),
            child: Text('Error al cargar cuentas: $error'),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        tooltip: 'Nueva cuenta',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.account,
    required this.onEdit,
    required this.onArchive,
    required this.archived,
  });

  final CuentaRow account;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final bool archived;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final acento = account.esBanco ? colors.primary : colors.secondary;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterLg),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: acento.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: Icon(
                account.esBanco
                    ? Icons.account_balance_outlined
                    : Icons.payments_outlined,
                color: acento,
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          account.nombre,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (account.esPredeterminada) ...[
                        const SizedBox(width: AppSpacing.gutterSm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterSm,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(AppRadii.full),
                          ),
                          child: Text(
                            'Predeterminada',
                            style: AppTypography.labelSm.copyWith(
                              color: colors.onPrimaryContainer,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    '${account.tipoLabel} · ${account.descripcion}',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.gutterSm),
            Text(
              CurrencyFormatter.formatCop(account.saldoActual),
              style: AppTypography.labelLg.copyWith(
                color: archived ? colors.onSurfaceVariant : colors.onSurface,
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'archive') onArchive();
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'edit', child: Text('Editar')),
                PopupMenuItem(
                  value: 'archive',
                  child: Text(archived ? 'Reactivar' : 'Archivar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
