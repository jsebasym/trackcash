import 'package:drift/drift.dart';

import '../../../core/constants/db_constants.dart';
import '../../../core/database/app_database.dart';

/// Fuente de datos local para transacciones y su motor contable (SQLite/Drift).
///
/// Implementa la matriz de comportamiento de `tipos_transaccion` definida en
/// el MER §3.4. Todas las operaciones que afectan saldos, metas y deudas se
/// ejecutan dentro de una transacción atómica para garantizar consistencia
/// (RNF-09).
class TransactionsLocalDatasource {
  TransactionsLocalDatasource(this._db);

  final AppDatabase _db;

  Stream<List<TransaccionRow>> watchRecentTransactions() {
    return (_db.select(_db.transacciones)..orderBy([
          (t) => OrderingTerm(expression: t.fecha, mode: OrderingMode.desc),
        ]))
        .watch();
  }

  /// Movimientos de un mes calendario concreto, más recientes primero.
  Stream<List<TransaccionRow>> watchTransactionsInMonth(int month, int year) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 1);
    final startMs = start.millisecondsSinceEpoch;
    final endMs = end.millisecondsSinceEpoch;
    return (_db.select(_db.transacciones)
          ..where(
            (t) =>
                t.fecha.isBiggerOrEqualValue(startMs) &
                t.fecha.isSmallerThanValue(endMs),
          )
          ..orderBy([
            (t) => OrderingTerm(expression: t.fecha, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<TransaccionRow?> findById(int id) {
    return (_db.select(
      _db.transacciones,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// Registra un movimiento y aplica su efecto contable.
  ///
  /// [metaId], [deudaId] y [transaccionOriginalId] corresponden a las
  /// operaciones especiales (metas, deudas y reembolsos). [contactoNombre]
  /// se usa cuando un préstamo (tipo 7 u 8) crea automáticamente una deuda.
  Future<int> createTransaction(
    TransaccionesCompanion entry, {
    int? metaId,
    int? deudaId,
    int? transaccionOriginalId,
    String contactoNombre = '',
  }) {
    return _db.transaction(() async {
      final tipo = entry.tipoTransaccionId.value;
      final monto = entry.monto.value;
      final montoFinal = monto;
      if (montoFinal <= 0) {
        throw ArgumentError('El monto debe ser mayor a cero.');
      }

      var finalEntry = entry;

      // Un reembolso hereda la categoría del egreso original para que la
      // restitución del presupuesto ocurra sobre la misma categoría (RF-21).
      if (tipo == DbConstants.tipoReembolso) {
        if (transaccionOriginalId == null) {
          throw ArgumentError('El reembolso requiere el movimiento original.');
        }
        final original = await findById(transaccionOriginalId);
        if (original == null) {
          throw StateError('El movimiento original no existe.');
        }
        if (original.tipoTransaccionId != DbConstants.tipoEgreso) {
          throw ArgumentError('Solo se puede reembolsar un egreso.');
        }
        final yaDevuelto = await _totalRefunded(original.id);
        if (yaDevuelto + montoFinal > original.monto) {
          throw ArgumentError(
            'El reembolso supera el monto disponible del movimiento original.',
          );
        }
        finalEntry = entry.copyWith(categoriaId: Value(original.categoriaId));
      }

      await _validateAccounts(
        tipo: tipo,
        cuentaOrigenId: entry.cuentaOrigenId.value,
        cuentaDestinoId: entry.cuentaDestinoId.value,
      );

      if (tipo == DbConstants.tipoAporteMeta ||
          tipo == DbConstants.tipoRetiroMeta) {
        if (metaId == null) {
          throw ArgumentError('Selecciona la meta de ahorro.');
        }
        final meta = await _findMeta(metaId);
        if (meta == null) {
          throw StateError('La meta de ahorro no existe.');
        }
        if (tipo == DbConstants.tipoRetiroMeta &&
            montoFinal > meta.montoActual) {
          throw ArgumentError(
            'No puedes retirar más de lo acumulado en la meta.',
          );
        }
      }

      if (tipo == DbConstants.tipoPagoDeuda ||
          tipo == DbConstants.tipoCobroDeuda) {
        if (deudaId == null) {
          throw ArgumentError('Selecciona la deuda relacionada.');
        }
        final deuda = await _findDebt(deudaId);
        if (deuda == null) {
          throw StateError('La deuda no existe.');
        }
        if (deuda.estado != 'ACTIVA') {
          throw StateError('La deuda ya está saldada.');
        }
        if (montoFinal > deuda.montoRestante) {
          throw ArgumentError(
            'El abono no puede superar el saldo pendiente de la deuda.',
          );
        }
        final tipoEsperado = tipo == DbConstants.tipoPagoDeuda
            ? 'POR_PAGAR'
            : 'POR_COBRAR';
        if (deuda.tipoDeuda != tipoEsperado) {
          throw ArgumentError(
            tipo == DbConstants.tipoPagoDeuda
                ? 'Selecciona una deuda por pagar.'
                : 'Selecciona una deuda por cobrar.',
          );
        }
      }

      if ((tipo == DbConstants.tipoPrestamoRecibido ||
              tipo == DbConstants.tipoPrestamoOtorgado) &&
          deudaId != null) {
        final deuda = await _findDebt(deudaId);
        if (deuda == null) {
          throw StateError('La deuda no existe.');
        }
        final tipoEsperado = tipo == DbConstants.tipoPrestamoRecibido
            ? 'POR_PAGAR'
            : 'POR_COBRAR';
        if (deuda.tipoDeuda != tipoEsperado) {
          throw ArgumentError(
            'La deuda seleccionada no corresponde al préstamo.',
          );
        }
      }

      // 1. Insertar la transacción
      final id = await _db.into(_db.transacciones).insert(finalEntry);

      // 2. Aplicar el efecto contable
      await _applyEffects(
        transaccionId: id,
        tipo: tipo,
        monto: montoFinal,
        fecha: entry.fecha.value,
        descripcion: entry.descripcion.value,
        cuentaOrigenId: entry.cuentaOrigenId.value,
        cuentaDestinoId: entry.cuentaDestinoId.value,
        metaId: metaId,
        deudaId: deudaId,
        transaccionOriginalId: transaccionOriginalId,
        contactoNombre: contactoNombre,
      );

      return id;
    });
  }

  /// Revierte por completo el efecto contable de un movimiento y lo elimina.
  Future<void> deleteTransaction(int id) {
    return _db.transaction(() async {
      final tx = await findById(id);
      if (tx == null) {
        throw StateError('El movimiento no existe.');
      }

      final monto = tx.monto;

      switch (tx.tipoTransaccionId) {
        case DbConstants.tipoIngreso:
          if (tx.cuentaDestinoId != null) {
            await _updateBalance(tx.cuentaDestinoId!, -monto);
          }
        case DbConstants.tipoEgreso:
          if (tx.cuentaOrigenId != null) {
            await _updateBalance(tx.cuentaOrigenId!, monto);
          }
        case DbConstants.tipoTransferencia:
          if (tx.cuentaOrigenId != null) {
            await _updateBalance(tx.cuentaOrigenId!, monto);
          }
          if (tx.cuentaDestinoId != null) {
            await _updateBalance(tx.cuentaDestinoId!, -monto);
          }
        case DbConstants.tipoReembolso:
          if (tx.cuentaDestinoId != null) {
            await _updateBalance(tx.cuentaDestinoId!, -monto);
          }
        case DbConstants.tipoAporteMeta:
          final metaId = await _metaIdForTransaction(id);
          if (metaId != null) {
            final meta = await _findMeta(metaId);
            if (meta != null) {
              final nuevo = (meta.montoActual - monto)
                  .clamp(0, meta.montoObjetivo)
                  .toInt();
              await _writeMeta(
                meta,
                nuevo,
                nuevo < meta.montoObjetivo ? 'ACTIVA' : meta.estado,
              );
            }
          }
        case DbConstants.tipoRetiroMeta:
          final metaId = await _metaIdForTransaction(id);
          if (metaId != null) {
            final meta = await _findMeta(metaId);
            if (meta != null) {
              final nuevo = (meta.montoActual + monto)
                  .clamp(0, 1 << 62)
                  .toInt();
              await _writeMeta(
                meta,
                nuevo,
                nuevo >= meta.montoObjetivo ? 'COMPLETADA' : 'ACTIVA',
              );
            }
          }
        case DbConstants.tipoPrestamoRecibido:
          if (tx.cuentaDestinoId != null) {
            await _updateBalance(tx.cuentaDestinoId!, -monto);
          }
          await _revertDebtCreationOrRefinance(id, monto, restarRestante: true);
        case DbConstants.tipoPrestamoOtorgado:
          if (tx.cuentaOrigenId != null) {
            await _updateBalance(tx.cuentaOrigenId!, monto);
          }
          await _revertDebtCreationOrRefinance(id, monto, restarRestante: true);
        case DbConstants.tipoPagoDeuda:
          if (tx.cuentaOrigenId != null) {
            await _updateBalance(tx.cuentaOrigenId!, monto);
          }
          await _restoreDebtBalance(id, monto);
        case DbConstants.tipoCobroDeuda:
          if (tx.cuentaDestinoId != null) {
            await _updateBalance(tx.cuentaDestinoId!, -monto);
          }
          await _restoreDebtBalance(id, monto);
      }

      // Las tablas puente (aportes_meta, abonos_deuda, reembolsos) se eliminan
      // en cascada por la FK con ON DELETE CASCADE.
      await (_db.delete(_db.transacciones)..where((t) => t.id.equals(id))).go();
    });
  }

  // ── Motor contable ────────────────────────────────────────────────────────

  Future<void> _applyEffects({
    required int transaccionId,
    required int tipo,
    required int monto,
    required DateTime fecha,
    required String? descripcion,
    required int? cuentaOrigenId,
    required int? cuentaDestinoId,
    required int? metaId,
    required int? deudaId,
    required int? transaccionOriginalId,
    required String contactoNombre,
  }) async {
    switch (tipo) {
      case DbConstants.tipoIngreso:
        await _updateBalance(cuentaDestinoId!, monto);
      case DbConstants.tipoEgreso:
        await _updateBalance(cuentaOrigenId!, -monto);
      case DbConstants.tipoTransferencia:
        await _updateBalance(cuentaOrigenId!, -monto);
        await _updateBalance(cuentaDestinoId!, monto);
      case DbConstants.tipoReembolso:
        await _updateBalance(cuentaDestinoId!, monto);
        await _db
            .into(_db.reembolsos)
            .insert(
              ReembolsosCompanion.insert(
                transaccionOriginalId: transaccionOriginalId!,
                transaccionDevolucionId: transaccionId,
              ),
            );
      case DbConstants.tipoAporteMeta:
        // El MER mantiene intacto el saldo real de la cuenta: el dinero sigue
        // en el banco/efectivo pero queda comprometido en la meta. El balance
        // disponible se calcula como cuentas activas - metas activas.
        final meta = (await _findMeta(metaId!))!;
        final nuevo = meta.montoActual + monto;
        await _writeMeta(
          meta,
          nuevo,
          nuevo >= meta.montoObjetivo ? 'COMPLETADA' : meta.estado,
        );
        await _db
            .into(_db.aportesMeta)
            .insert(
              AportesMetaCompanion.insert(
                transaccionId: transaccionId,
                metaId: metaId,
              ),
            );
      case DbConstants.tipoRetiroMeta:
        final meta = (await _findMeta(metaId!))!;
        final nuevo = (meta.montoActual - monto)
            .clamp(0, meta.montoObjetivo)
            .toInt();
        await _writeMeta(
          meta,
          nuevo,
          nuevo < meta.montoObjetivo ? 'ACTIVA' : meta.estado,
        );
        await _db
            .into(_db.aportesMeta)
            .insert(
              AportesMetaCompanion.insert(
                transaccionId: transaccionId,
                metaId: metaId,
              ),
            );
      case DbConstants.tipoPrestamoRecibido:
        await _updateBalance(cuentaDestinoId!, monto);
        await _applyLoanDebt(
          transaccionId: transaccionId,
          tipoPrestamo: tipo,
          deudaId: deudaId,
          monto: monto,
          fecha: fecha,
          descripcion: descripcion,
          contactoNombre: contactoNombre,
        );
      case DbConstants.tipoPrestamoOtorgado:
        await _updateBalance(cuentaOrigenId!, -monto);
        await _applyLoanDebt(
          transaccionId: transaccionId,
          tipoPrestamo: tipo,
          deudaId: deudaId,
          monto: monto,
          fecha: fecha,
          descripcion: descripcion,
          contactoNombre: contactoNombre,
        );
      case DbConstants.tipoPagoDeuda:
        await _updateBalance(cuentaOrigenId!, -monto);
        await _applyDebtPayment(
          transaccionId: transaccionId,
          deudaId: deudaId!,
          monto: monto,
        );
      case DbConstants.tipoCobroDeuda:
        await _updateBalance(cuentaDestinoId!, monto);
        await _applyDebtPayment(
          transaccionId: transaccionId,
          deudaId: deudaId!,
          monto: monto,
        );
    }
  }

  Future<void> _applyLoanDebt({
    required int transaccionId,
    required int tipoPrestamo,
    required int? deudaId,
    required int monto,
    required DateTime fecha,
    required String? descripcion,
    required String contactoNombre,
  }) async {
    final esRecibido = tipoPrestamo == DbConstants.tipoPrestamoRecibido;

    if (deudaId != null) {
      // Caso 3: refinanciar una deuda existente (suma al saldo pendiente).
      final deuda = (await _findDebt(deudaId))!;
      await (_db.update(_db.deudas)..where((t) => t.id.equals(deudaId))).write(
        DeudasCompanion(
          montoInicial: Value(deuda.montoInicial + monto),
          montoRestante: Value(deuda.montoRestante + monto),
          updatedAt: Value(DateTime.now()),
        ),
      );
      await _db
          .into(_db.abonosDeuda)
          .insert(
            AbonosDeudaCompanion.insert(
              transaccionId: transaccionId,
              deudaId: deudaId,
            ),
          );
      return;
    }

    // Caso 2: crear automáticamente la deuda asociada al préstamo.
    final contacto = contactoNombre.trim().isEmpty
        ? 'Sin contacto'
        : contactoNombre.trim();
    final nuevaDeudaId = await _db
        .into(_db.deudas)
        .insert(
          DeudasCompanion.insert(
            tipoDeuda: esRecibido ? 'POR_PAGAR' : 'POR_COBRAR',
            contacto: contacto,
            montoInicial: monto,
            montoRestante: monto,
            fechaAdquisicion: fecha,
            descripcion: Value(
              descripcion?.trim().isNotEmpty == true
                  ? descripcion!.trim()
                  : null,
            ),
            transaccionOrigenId: Value(transaccionId),
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );

    await _db
        .into(_db.abonosDeuda)
        .insert(
          AbonosDeudaCompanion.insert(
            transaccionId: transaccionId,
            deudaId: nuevaDeudaId,
          ),
        );
  }

  Future<void> _applyDebtPayment({
    required int transaccionId,
    required int deudaId,
    required int monto,
  }) async {
    final deuda = (await _findDebt(deudaId))!;
    final nuevo = (deuda.montoRestante - monto)
        .clamp(0, deuda.montoInicial)
        .toInt();
    await (_db.update(_db.deudas)..where((t) => t.id.equals(deudaId))).write(
      DeudasCompanion(
        montoRestante: Value(nuevo),
        estado: Value(nuevo <= 0 ? 'SALDADA' : 'ACTIVA'),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await _db
        .into(_db.abonosDeuda)
        .insert(
          AbonosDeudaCompanion.insert(
            transaccionId: transaccionId,
            deudaId: deudaId,
          ),
        );
  }

  Future<void> _revertDebtCreationOrRefinance(
    int transaccionId,
    int monto, {
    required bool restarRestante,
  }) async {
    final deudaId = await _debtIdForTransaction(transaccionId);
    if (deudaId == null) return;
    final deuda = await _findDebt(deudaId);
    if (deuda == null) return;

    final esDeudaCreada =
        deuda.transaccionOrigenId == transaccionId &&
        deuda.montoInicial == monto;

    if (esDeudaCreada) {
      final otrosAbonos = await _countDebtPayments(
        deudaId,
        excludingTx: transaccionId,
      );
      if (otrosAbonos > 0) {
        throw StateError(
          'No se puede eliminar este préstamo porque la deuda ya tiene abonos registrados.',
        );
      }
      await (_db.delete(_db.deudas)..where((t) => t.id.equals(deudaId))).go();
      return;
    }

    if (deuda.montoRestante < monto) {
      throw StateError(
        'No se puede eliminar este préstamo porque la deuda ya fue abonada.',
      );
    }

    await (_db.update(_db.deudas)..where((t) => t.id.equals(deudaId))).write(
      DeudasCompanion(
        montoInicial: Value(
          (deuda.montoInicial - monto).clamp(0, 1 << 62).toInt(),
        ),
        montoRestante: Value(
          restarRestante
              ? (deuda.montoRestante - monto).clamp(0, 1 << 62).toInt()
              : deuda.montoRestante,
        ),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> _restoreDebtBalance(int transaccionId, int monto) async {
    final deudaId = await _debtIdForTransaction(transaccionId);
    if (deudaId == null) return;
    final deuda = await _findDebt(deudaId);
    if (deuda == null) return;
    final nuevo = (deuda.montoRestante + monto)
        .clamp(0, deuda.montoInicial)
        .toInt();
    await (_db.update(_db.deudas)..where((t) => t.id.equals(deudaId))).write(
      DeudasCompanion(
        montoRestante: Value(nuevo),
        estado: Value(nuevo > 0 ? 'ACTIVA' : 'SALDADA'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // ── Validaciones de cuentas ───────────────────────────────────────────────

  Future<void> _validateAccounts({
    required int tipo,
    required int? cuentaOrigenId,
    required int? cuentaDestinoId,
  }) async {
    const requierenOrigen = {
      DbConstants.tipoEgreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoAporteMeta,
      DbConstants.tipoPrestamoOtorgado,
      DbConstants.tipoPagoDeuda,
    };
    const requierenDestino = {
      DbConstants.tipoIngreso,
      DbConstants.tipoTransferencia,
      DbConstants.tipoReembolso,
      DbConstants.tipoRetiroMeta,
      DbConstants.tipoPrestamoRecibido,
      DbConstants.tipoCobroDeuda,
    };

    if (requierenOrigen.contains(tipo) && cuentaOrigenId == null) {
      throw ArgumentError('Selecciona la cuenta de origen.');
    }
    if (requierenDestino.contains(tipo) && cuentaDestinoId == null) {
      throw ArgumentError('Selecciona la cuenta de destino.');
    }
    if (tipo == DbConstants.tipoTransferencia &&
        cuentaOrigenId == cuentaDestinoId) {
      throw ArgumentError(
        'Las cuentas de origen y destino deben ser distintas.',
      );
    }

    if (cuentaOrigenId != null && await _findAccount(cuentaOrigenId) == null) {
      throw StateError('La cuenta de origen no existe.');
    }
    if (cuentaDestinoId != null &&
        await _findAccount(cuentaDestinoId) == null) {
      throw StateError('La cuenta de destino no existe.');
    }
  }

  // ── Utilidades de persistencia ────────────────────────────────────────────

  Future<void> _updateBalance(int cuentaId, int delta) async {
    final cuenta = await _findAccount(cuentaId);
    if (cuenta == null) {
      throw StateError('La cuenta no existe.');
    }
    await (_db.update(_db.cuentas)..where((t) => t.id.equals(cuentaId))).write(
      CuentasCompanion(
        saldoActual: Value(cuenta.saldoActual + delta),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<CuentaRow?> _findAccount(int id) {
    return (_db.select(
      _db.cuentas,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<MetaAhorroRow?> _findMeta(int id) {
    return (_db.select(
      _db.metasAhorro,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<DeudaRow?> _findDebt(int id) {
    return (_db.select(
      _db.deudas,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> _writeMeta(MetaAhorroRow meta, int montoActual, String estado) {
    return (_db.update(
      _db.metasAhorro,
    )..where((t) => t.id.equals(meta.id))).write(
      MetasAhorroCompanion(
        montoActual: Value(montoActual),
        estado: Value(estado),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int?> _metaIdForTransaction(int transaccionId) async {
    final row = await (_db.select(
      _db.aportesMeta,
    )..where((t) => t.transaccionId.equals(transaccionId))).getSingleOrNull();
    return row?.metaId;
  }

  Future<int?> _debtIdForTransaction(int transaccionId) async {
    final row = await (_db.select(
      _db.abonosDeuda,
    )..where((t) => t.transaccionId.equals(transaccionId))).getSingleOrNull();
    return row?.deudaId;
  }

  Future<int> _countDebtPayments(
    int deudaId, {
    required int excludingTx,
  }) async {
    final rows =
        await (_db.select(_db.abonosDeuda)..where(
              (t) =>
                  t.deudaId.equals(deudaId) &
                  t.transaccionId.equals(excludingTx).not(),
            ))
            .get();
    return rows.length;
  }

  Future<int> _totalRefunded(int originalId) async {
    final query = _db.select(_db.transacciones).join([
      innerJoin(
        _db.reembolsos,
        _db.reembolsos.transaccionDevolucionId.equalsExp(_db.transacciones.id),
      ),
    ])..where(_db.reembolsos.transaccionOriginalId.equals(originalId));

    final rows = await query.get();
    return rows.fold<int>(
      0,
      (sum, row) => sum + row.readTable(_db.transacciones).monto,
    );
  }
}
