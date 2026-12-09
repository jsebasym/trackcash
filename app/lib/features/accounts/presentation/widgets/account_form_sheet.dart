import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_design_system.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../providers/accounts_providers.dart';

/// Formulario de creación y edición de cuentas.
class AccountFormSheet extends ConsumerStatefulWidget {
  const AccountFormSheet({super.key, this.account});

  final CuentaRow? account;

  bool get isEditing => account != null;

  @override
  ConsumerState<AccountFormSheet> createState() => _AccountFormSheetState();
}

class _AccountFormSheetState extends ConsumerState<AccountFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _entidadCtrl;
  late final TextEditingController _saldoCtrl;
  late String _tipo;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final account = widget.account;
    _nombreCtrl = TextEditingController(text: account?.nombre ?? '');
    _entidadCtrl = TextEditingController(text: account?.entidadBancaria ?? '');
    _saldoCtrl = TextEditingController(
      text: account == null || account.saldoActual == 0
          ? ''
          : account.saldoActual.toString(),
    );
    _tipo = account?.tipoCuenta ?? 'EFECTIVO';
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _entidadCtrl.dispose();
    _saldoCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final ds = ref.read(accountsLocalDatasourceProvider);
      if (widget.isEditing) {
        await ds.updateAccount(
          widget.account!.id,
          nombre: _nombreCtrl.text,
          tipoCuenta: _tipo,
          entidadBancaria: _entidadCtrl.text,
        );
      } else {
        final saldo = CurrencyFormatter.parseCop(_saldoCtrl.text) ?? 0;
        await ds.createAccount(
          nombre: _nombreCtrl.text,
          tipoCuenta: _tipo,
          saldoInicial: saldo,
          entidadBancaria: _entidadCtrl.text,
        );
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error.toString().replaceFirst('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isEditing = widget.isEditing;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadii.xl),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.gutterMd,
          AppSpacing.pageMargin,
          AppSpacing.gutterXl,
        ),
        child: SafeArea(
          top: false,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.outlineVariant,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text(
                    isEditing ? 'Editar cuenta' : 'Nueva cuenta',
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Row(
                    children: [
                      Expanded(
                        child: _TipoCuentaChip(
                          label: 'Efectivo',
                          icon: Icons.payments_outlined,
                          selected: _tipo == 'EFECTIVO',
                          onTap: () => setState(() => _tipo = 'EFECTIVO'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: _TipoCuentaChip(
                          label: 'Banco / Digital',
                          icon: Icons.account_balance_outlined,
                          selected: _tipo == 'BANCO',
                          onTap: () => setState(() => _tipo = 'BANCO'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  TextFormField(
                    controller: _nombreCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de la cuenta',
                      hintText: 'Ej. Cuenta de ahorros, Efectivo',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Nombre requerido'
                        : null,
                  ),
                  if (_tipo == 'BANCO') ...[
                    const SizedBox(height: AppSpacing.gutterMd),
                    TextFormField(
                      controller: _entidadCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Entidad (opcional)',
                        hintText: 'Ej. Bancolombia, Nequi',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                  if (!isEditing) ...[
                    const SizedBox(height: AppSpacing.gutterMd),
                    TextFormField(
                      controller: _saldoCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Saldo inicial (opcional)',
                        prefixText: r'$ ',
                        border: OutlineInputBorder(),
                        helperText:
                            'Después de crear la cuenta, el saldo solo cambia con movimientos.',
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: AppSpacing.gutterMd),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.gutterMd),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppRadii.base),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Expanded(
                            child: Text(
                              'El saldo actual (${CurrencyFormatter.formatCop(widget.account!.saldoActual)}) '
                              'solo se modifica mediante movimientos.',
                              style: AppTypography.bodySm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.gutterMd),
                    Text(
                      _error!,
                      style: AppTypography.bodySm.copyWith(color: colors.error),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.gutterXl),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(isEditing ? 'Guardar cambios' : 'Crear cuenta'),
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

class _TipoCuentaChip extends StatelessWidget {
  const _TipoCuentaChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? colors.primary : colors.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: AnimatedContainer(
        duration: AppMotion.stateChangeDuration,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterLg),
        decoration: BoxDecoration(
          color: selected
              ? colors.primary.withValues(alpha: 0.1)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: foreground),
            const SizedBox(height: AppSpacing.gutterXs),
            Text(
              label,
              style: AppTypography.labelSm.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}
