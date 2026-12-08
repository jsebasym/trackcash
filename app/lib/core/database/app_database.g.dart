// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ConfiguracionAppTable extends ConfiguracionApp
    with TableInfo<$ConfiguracionAppTable, ConfiguracionAppRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfiguracionAppTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombrePerfilMeta = const VerificationMeta(
    'nombrePerfil',
  );
  @override
  late final GeneratedColumn<String> nombrePerfil = GeneratedColumn<String>(
    'nombre_perfil',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _googleEmailMeta = const VerificationMeta(
    'googleEmail',
  );
  @override
  late final GeneratedColumn<String> googleEmail = GeneratedColumn<String>(
    'google_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> ultimoRespaldoAt =
      GeneratedColumn<int>(
        'ultimo_respaldo_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $ConfiguracionAppTable.$converterultimoRespaldoAtn,
      );
  static const VerificationMeta _respaldoAutomaticoMeta =
      const VerificationMeta('respaldoAutomatico');
  @override
  late final GeneratedColumn<bool> respaldoAutomatico = GeneratedColumn<bool>(
    'respaldo_automatico',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("respaldo_automatico" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _recordatorioRecurrentesMeta =
      const VerificationMeta('recordatorioRecurrentes');
  @override
  late final GeneratedColumn<bool> recordatorioRecurrentes =
      GeneratedColumn<bool>(
        'recordatorio_recurrentes',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("recordatorio_recurrentes" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _ultimoMesPresupuestoHeredadoMeta =
      const VerificationMeta('ultimoMesPresupuestoHeredado');
  @override
  late final GeneratedColumn<String> ultimoMesPresupuestoHeredado =
      GeneratedColumn<String>(
        'ultimo_mes_presupuesto_heredado',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ConfiguracionAppTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombrePerfil,
    googleEmail,
    ultimoRespaldoAt,
    respaldoAutomatico,
    recordatorioRecurrentes,
    ultimoMesPresupuestoHeredado,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configuracion_app';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConfiguracionAppRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre_perfil')) {
      context.handle(
        _nombrePerfilMeta,
        nombrePerfil.isAcceptableOrUnknown(
          data['nombre_perfil']!,
          _nombrePerfilMeta,
        ),
      );
    }
    if (data.containsKey('google_email')) {
      context.handle(
        _googleEmailMeta,
        googleEmail.isAcceptableOrUnknown(
          data['google_email']!,
          _googleEmailMeta,
        ),
      );
    }
    if (data.containsKey('respaldo_automatico')) {
      context.handle(
        _respaldoAutomaticoMeta,
        respaldoAutomatico.isAcceptableOrUnknown(
          data['respaldo_automatico']!,
          _respaldoAutomaticoMeta,
        ),
      );
    }
    if (data.containsKey('recordatorio_recurrentes')) {
      context.handle(
        _recordatorioRecurrentesMeta,
        recordatorioRecurrentes.isAcceptableOrUnknown(
          data['recordatorio_recurrentes']!,
          _recordatorioRecurrentesMeta,
        ),
      );
    }
    if (data.containsKey('ultimo_mes_presupuesto_heredado')) {
      context.handle(
        _ultimoMesPresupuestoHeredadoMeta,
        ultimoMesPresupuestoHeredado.isAcceptableOrUnknown(
          data['ultimo_mes_presupuesto_heredado']!,
          _ultimoMesPresupuestoHeredadoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConfiguracionAppRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConfiguracionAppRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombrePerfil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_perfil'],
      ),
      googleEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}google_email'],
      ),
      ultimoRespaldoAt: $ConfiguracionAppTable.$converterultimoRespaldoAtn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}ultimo_respaldo_at'],
            ),
          ),
      respaldoAutomatico: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}respaldo_automatico'],
      )!,
      recordatorioRecurrentes: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}recordatorio_recurrentes'],
      )!,
      ultimoMesPresupuestoHeredado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultimo_mes_presupuesto_heredado'],
      ),
      updatedAt: $ConfiguracionAppTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $ConfiguracionAppTable createAlias(String alias) {
    return $ConfiguracionAppTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterultimoRespaldoAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterultimoRespaldoAtn =
      NullAwareTypeConverter.wrap($converterultimoRespaldoAt);
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class ConfiguracionAppRow extends DataClass
    implements Insertable<ConfiguracionAppRow> {
  final int id;
  final String? nombrePerfil;
  final String? googleEmail;
  final DateTime? ultimoRespaldoAt;
  final bool respaldoAutomatico;
  final bool recordatorioRecurrentes;
  final String? ultimoMesPresupuestoHeredado;
  final DateTime updatedAt;
  const ConfiguracionAppRow({
    required this.id,
    this.nombrePerfil,
    this.googleEmail,
    this.ultimoRespaldoAt,
    required this.respaldoAutomatico,
    required this.recordatorioRecurrentes,
    this.ultimoMesPresupuestoHeredado,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nombrePerfil != null) {
      map['nombre_perfil'] = Variable<String>(nombrePerfil);
    }
    if (!nullToAbsent || googleEmail != null) {
      map['google_email'] = Variable<String>(googleEmail);
    }
    if (!nullToAbsent || ultimoRespaldoAt != null) {
      map['ultimo_respaldo_at'] = Variable<int>(
        $ConfiguracionAppTable.$converterultimoRespaldoAtn.toSql(
          ultimoRespaldoAt,
        ),
      );
    }
    map['respaldo_automatico'] = Variable<bool>(respaldoAutomatico);
    map['recordatorio_recurrentes'] = Variable<bool>(recordatorioRecurrentes);
    if (!nullToAbsent || ultimoMesPresupuestoHeredado != null) {
      map['ultimo_mes_presupuesto_heredado'] = Variable<String>(
        ultimoMesPresupuestoHeredado,
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $ConfiguracionAppTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  ConfiguracionAppCompanion toCompanion(bool nullToAbsent) {
    return ConfiguracionAppCompanion(
      id: Value(id),
      nombrePerfil: nombrePerfil == null && nullToAbsent
          ? const Value.absent()
          : Value(nombrePerfil),
      googleEmail: googleEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(googleEmail),
      ultimoRespaldoAt: ultimoRespaldoAt == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoRespaldoAt),
      respaldoAutomatico: Value(respaldoAutomatico),
      recordatorioRecurrentes: Value(recordatorioRecurrentes),
      ultimoMesPresupuestoHeredado:
          ultimoMesPresupuestoHeredado == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoMesPresupuestoHeredado),
      updatedAt: Value(updatedAt),
    );
  }

  factory ConfiguracionAppRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConfiguracionAppRow(
      id: serializer.fromJson<int>(json['id']),
      nombrePerfil: serializer.fromJson<String?>(json['nombrePerfil']),
      googleEmail: serializer.fromJson<String?>(json['googleEmail']),
      ultimoRespaldoAt: serializer.fromJson<DateTime?>(
        json['ultimoRespaldoAt'],
      ),
      respaldoAutomatico: serializer.fromJson<bool>(json['respaldoAutomatico']),
      recordatorioRecurrentes: serializer.fromJson<bool>(
        json['recordatorioRecurrentes'],
      ),
      ultimoMesPresupuestoHeredado: serializer.fromJson<String?>(
        json['ultimoMesPresupuestoHeredado'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombrePerfil': serializer.toJson<String?>(nombrePerfil),
      'googleEmail': serializer.toJson<String?>(googleEmail),
      'ultimoRespaldoAt': serializer.toJson<DateTime?>(ultimoRespaldoAt),
      'respaldoAutomatico': serializer.toJson<bool>(respaldoAutomatico),
      'recordatorioRecurrentes': serializer.toJson<bool>(
        recordatorioRecurrentes,
      ),
      'ultimoMesPresupuestoHeredado': serializer.toJson<String?>(
        ultimoMesPresupuestoHeredado,
      ),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ConfiguracionAppRow copyWith({
    int? id,
    Value<String?> nombrePerfil = const Value.absent(),
    Value<String?> googleEmail = const Value.absent(),
    Value<DateTime?> ultimoRespaldoAt = const Value.absent(),
    bool? respaldoAutomatico,
    bool? recordatorioRecurrentes,
    Value<String?> ultimoMesPresupuestoHeredado = const Value.absent(),
    DateTime? updatedAt,
  }) => ConfiguracionAppRow(
    id: id ?? this.id,
    nombrePerfil: nombrePerfil.present ? nombrePerfil.value : this.nombrePerfil,
    googleEmail: googleEmail.present ? googleEmail.value : this.googleEmail,
    ultimoRespaldoAt: ultimoRespaldoAt.present
        ? ultimoRespaldoAt.value
        : this.ultimoRespaldoAt,
    respaldoAutomatico: respaldoAutomatico ?? this.respaldoAutomatico,
    recordatorioRecurrentes:
        recordatorioRecurrentes ?? this.recordatorioRecurrentes,
    ultimoMesPresupuestoHeredado: ultimoMesPresupuestoHeredado.present
        ? ultimoMesPresupuestoHeredado.value
        : this.ultimoMesPresupuestoHeredado,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ConfiguracionAppRow copyWithCompanion(ConfiguracionAppCompanion data) {
    return ConfiguracionAppRow(
      id: data.id.present ? data.id.value : this.id,
      nombrePerfil: data.nombrePerfil.present
          ? data.nombrePerfil.value
          : this.nombrePerfil,
      googleEmail: data.googleEmail.present
          ? data.googleEmail.value
          : this.googleEmail,
      ultimoRespaldoAt: data.ultimoRespaldoAt.present
          ? data.ultimoRespaldoAt.value
          : this.ultimoRespaldoAt,
      respaldoAutomatico: data.respaldoAutomatico.present
          ? data.respaldoAutomatico.value
          : this.respaldoAutomatico,
      recordatorioRecurrentes: data.recordatorioRecurrentes.present
          ? data.recordatorioRecurrentes.value
          : this.recordatorioRecurrentes,
      ultimoMesPresupuestoHeredado: data.ultimoMesPresupuestoHeredado.present
          ? data.ultimoMesPresupuestoHeredado.value
          : this.ultimoMesPresupuestoHeredado,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracionAppRow(')
          ..write('id: $id, ')
          ..write('nombrePerfil: $nombrePerfil, ')
          ..write('googleEmail: $googleEmail, ')
          ..write('ultimoRespaldoAt: $ultimoRespaldoAt, ')
          ..write('respaldoAutomatico: $respaldoAutomatico, ')
          ..write('recordatorioRecurrentes: $recordatorioRecurrentes, ')
          ..write(
            'ultimoMesPresupuestoHeredado: $ultimoMesPresupuestoHeredado, ',
          )
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombrePerfil,
    googleEmail,
    ultimoRespaldoAt,
    respaldoAutomatico,
    recordatorioRecurrentes,
    ultimoMesPresupuestoHeredado,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfiguracionAppRow &&
          other.id == this.id &&
          other.nombrePerfil == this.nombrePerfil &&
          other.googleEmail == this.googleEmail &&
          other.ultimoRespaldoAt == this.ultimoRespaldoAt &&
          other.respaldoAutomatico == this.respaldoAutomatico &&
          other.recordatorioRecurrentes == this.recordatorioRecurrentes &&
          other.ultimoMesPresupuestoHeredado ==
              this.ultimoMesPresupuestoHeredado &&
          other.updatedAt == this.updatedAt);
}

class ConfiguracionAppCompanion extends UpdateCompanion<ConfiguracionAppRow> {
  final Value<int> id;
  final Value<String?> nombrePerfil;
  final Value<String?> googleEmail;
  final Value<DateTime?> ultimoRespaldoAt;
  final Value<bool> respaldoAutomatico;
  final Value<bool> recordatorioRecurrentes;
  final Value<String?> ultimoMesPresupuestoHeredado;
  final Value<DateTime> updatedAt;
  const ConfiguracionAppCompanion({
    this.id = const Value.absent(),
    this.nombrePerfil = const Value.absent(),
    this.googleEmail = const Value.absent(),
    this.ultimoRespaldoAt = const Value.absent(),
    this.respaldoAutomatico = const Value.absent(),
    this.recordatorioRecurrentes = const Value.absent(),
    this.ultimoMesPresupuestoHeredado = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ConfiguracionAppCompanion.insert({
    this.id = const Value.absent(),
    this.nombrePerfil = const Value.absent(),
    this.googleEmail = const Value.absent(),
    this.ultimoRespaldoAt = const Value.absent(),
    this.respaldoAutomatico = const Value.absent(),
    this.recordatorioRecurrentes = const Value.absent(),
    this.ultimoMesPresupuestoHeredado = const Value.absent(),
    required DateTime updatedAt,
  }) : updatedAt = Value(updatedAt);
  static Insertable<ConfiguracionAppRow> custom({
    Expression<int>? id,
    Expression<String>? nombrePerfil,
    Expression<String>? googleEmail,
    Expression<int>? ultimoRespaldoAt,
    Expression<bool>? respaldoAutomatico,
    Expression<bool>? recordatorioRecurrentes,
    Expression<String>? ultimoMesPresupuestoHeredado,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombrePerfil != null) 'nombre_perfil': nombrePerfil,
      if (googleEmail != null) 'google_email': googleEmail,
      if (ultimoRespaldoAt != null) 'ultimo_respaldo_at': ultimoRespaldoAt,
      if (respaldoAutomatico != null) 'respaldo_automatico': respaldoAutomatico,
      if (recordatorioRecurrentes != null)
        'recordatorio_recurrentes': recordatorioRecurrentes,
      if (ultimoMesPresupuestoHeredado != null)
        'ultimo_mes_presupuesto_heredado': ultimoMesPresupuestoHeredado,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ConfiguracionAppCompanion copyWith({
    Value<int>? id,
    Value<String?>? nombrePerfil,
    Value<String?>? googleEmail,
    Value<DateTime?>? ultimoRespaldoAt,
    Value<bool>? respaldoAutomatico,
    Value<bool>? recordatorioRecurrentes,
    Value<String?>? ultimoMesPresupuestoHeredado,
    Value<DateTime>? updatedAt,
  }) {
    return ConfiguracionAppCompanion(
      id: id ?? this.id,
      nombrePerfil: nombrePerfil ?? this.nombrePerfil,
      googleEmail: googleEmail ?? this.googleEmail,
      ultimoRespaldoAt: ultimoRespaldoAt ?? this.ultimoRespaldoAt,
      respaldoAutomatico: respaldoAutomatico ?? this.respaldoAutomatico,
      recordatorioRecurrentes:
          recordatorioRecurrentes ?? this.recordatorioRecurrentes,
      ultimoMesPresupuestoHeredado:
          ultimoMesPresupuestoHeredado ?? this.ultimoMesPresupuestoHeredado,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombrePerfil.present) {
      map['nombre_perfil'] = Variable<String>(nombrePerfil.value);
    }
    if (googleEmail.present) {
      map['google_email'] = Variable<String>(googleEmail.value);
    }
    if (ultimoRespaldoAt.present) {
      map['ultimo_respaldo_at'] = Variable<int>(
        $ConfiguracionAppTable.$converterultimoRespaldoAtn.toSql(
          ultimoRespaldoAt.value,
        ),
      );
    }
    if (respaldoAutomatico.present) {
      map['respaldo_automatico'] = Variable<bool>(respaldoAutomatico.value);
    }
    if (recordatorioRecurrentes.present) {
      map['recordatorio_recurrentes'] = Variable<bool>(
        recordatorioRecurrentes.value,
      );
    }
    if (ultimoMesPresupuestoHeredado.present) {
      map['ultimo_mes_presupuesto_heredado'] = Variable<String>(
        ultimoMesPresupuestoHeredado.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $ConfiguracionAppTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracionAppCompanion(')
          ..write('id: $id, ')
          ..write('nombrePerfil: $nombrePerfil, ')
          ..write('googleEmail: $googleEmail, ')
          ..write('ultimoRespaldoAt: $ultimoRespaldoAt, ')
          ..write('respaldoAutomatico: $respaldoAutomatico, ')
          ..write('recordatorioRecurrentes: $recordatorioRecurrentes, ')
          ..write(
            'ultimoMesPresupuestoHeredado: $ultimoMesPresupuestoHeredado, ',
          )
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CuentasTable extends Cuentas with TableInfo<$CuentasTable, CuentaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CuentasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entidadBancariaMeta = const VerificationMeta(
    'entidadBancaria',
  );
  @override
  late final GeneratedColumn<String> entidadBancaria = GeneratedColumn<String>(
    'entidad_bancaria',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoCuentaMeta = const VerificationMeta(
    'tipoCuenta',
  );
  @override
  late final GeneratedColumn<String> tipoCuenta = GeneratedColumn<String>(
    'tipo_cuenta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saldoActualMeta = const VerificationMeta(
    'saldoActual',
  );
  @override
  late final GeneratedColumn<int> saldoActual = GeneratedColumn<int>(
    'saldo_actual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _esPredeterminadaMeta = const VerificationMeta(
    'esPredeterminada',
  );
  @override
  late final GeneratedColumn<bool> esPredeterminada = GeneratedColumn<bool>(
    'es_predeterminada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_predeterminada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVA'),
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CuentasTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CuentasTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    entidadBancaria,
    tipoCuenta,
    saldoActual,
    esPredeterminada,
    estado,
    icono,
    color,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cuentas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CuentaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('entidad_bancaria')) {
      context.handle(
        _entidadBancariaMeta,
        entidadBancaria.isAcceptableOrUnknown(
          data['entidad_bancaria']!,
          _entidadBancariaMeta,
        ),
      );
    }
    if (data.containsKey('tipo_cuenta')) {
      context.handle(
        _tipoCuentaMeta,
        tipoCuenta.isAcceptableOrUnknown(data['tipo_cuenta']!, _tipoCuentaMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoCuentaMeta);
    }
    if (data.containsKey('saldo_actual')) {
      context.handle(
        _saldoActualMeta,
        saldoActual.isAcceptableOrUnknown(
          data['saldo_actual']!,
          _saldoActualMeta,
        ),
      );
    }
    if (data.containsKey('es_predeterminada')) {
      context.handle(
        _esPredeterminadaMeta,
        esPredeterminada.isAcceptableOrUnknown(
          data['es_predeterminada']!,
          _esPredeterminadaMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CuentaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CuentaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      entidadBancaria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad_bancaria'],
      ),
      tipoCuenta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_cuenta'],
      )!,
      saldoActual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}saldo_actual'],
      )!,
      esPredeterminada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_predeterminada'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      createdAt: $CuentasTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $CuentasTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $CuentasTable createAlias(String alias) {
    return $CuentasTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class CuentaRow extends DataClass implements Insertable<CuentaRow> {
  final int id;
  final String nombre;
  final String? entidadBancaria;
  final String tipoCuenta;
  final int saldoActual;
  final bool esPredeterminada;
  final String estado;
  final String? icono;
  final String? color;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CuentaRow({
    required this.id,
    required this.nombre,
    this.entidadBancaria,
    required this.tipoCuenta,
    required this.saldoActual,
    required this.esPredeterminada,
    required this.estado,
    this.icono,
    this.color,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || entidadBancaria != null) {
      map['entidad_bancaria'] = Variable<String>(entidadBancaria);
    }
    map['tipo_cuenta'] = Variable<String>(tipoCuenta);
    map['saldo_actual'] = Variable<int>(saldoActual);
    map['es_predeterminada'] = Variable<bool>(esPredeterminada);
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    {
      map['created_at'] = Variable<int>(
        $CuentasTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $CuentasTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  CuentasCompanion toCompanion(bool nullToAbsent) {
    return CuentasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      entidadBancaria: entidadBancaria == null && nullToAbsent
          ? const Value.absent()
          : Value(entidadBancaria),
      tipoCuenta: Value(tipoCuenta),
      saldoActual: Value(saldoActual),
      esPredeterminada: Value(esPredeterminada),
      estado: Value(estado),
      icono: icono == null && nullToAbsent
          ? const Value.absent()
          : Value(icono),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CuentaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CuentaRow(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      entidadBancaria: serializer.fromJson<String?>(json['entidadBancaria']),
      tipoCuenta: serializer.fromJson<String>(json['tipoCuenta']),
      saldoActual: serializer.fromJson<int>(json['saldoActual']),
      esPredeterminada: serializer.fromJson<bool>(json['esPredeterminada']),
      estado: serializer.fromJson<String>(json['estado']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<String?>(json['color']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'entidadBancaria': serializer.toJson<String?>(entidadBancaria),
      'tipoCuenta': serializer.toJson<String>(tipoCuenta),
      'saldoActual': serializer.toJson<int>(saldoActual),
      'esPredeterminada': serializer.toJson<bool>(esPredeterminada),
      'estado': serializer.toJson<String>(estado),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<String?>(color),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CuentaRow copyWith({
    int? id,
    String? nombre,
    Value<String?> entidadBancaria = const Value.absent(),
    String? tipoCuenta,
    int? saldoActual,
    bool? esPredeterminada,
    String? estado,
    Value<String?> icono = const Value.absent(),
    Value<String?> color = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CuentaRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    entidadBancaria: entidadBancaria.present
        ? entidadBancaria.value
        : this.entidadBancaria,
    tipoCuenta: tipoCuenta ?? this.tipoCuenta,
    saldoActual: saldoActual ?? this.saldoActual,
    esPredeterminada: esPredeterminada ?? this.esPredeterminada,
    estado: estado ?? this.estado,
    icono: icono.present ? icono.value : this.icono,
    color: color.present ? color.value : this.color,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CuentaRow copyWithCompanion(CuentasCompanion data) {
    return CuentaRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      entidadBancaria: data.entidadBancaria.present
          ? data.entidadBancaria.value
          : this.entidadBancaria,
      tipoCuenta: data.tipoCuenta.present
          ? data.tipoCuenta.value
          : this.tipoCuenta,
      saldoActual: data.saldoActual.present
          ? data.saldoActual.value
          : this.saldoActual,
      esPredeterminada: data.esPredeterminada.present
          ? data.esPredeterminada.value
          : this.esPredeterminada,
      estado: data.estado.present ? data.estado.value : this.estado,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CuentaRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('entidadBancaria: $entidadBancaria, ')
          ..write('tipoCuenta: $tipoCuenta, ')
          ..write('saldoActual: $saldoActual, ')
          ..write('esPredeterminada: $esPredeterminada, ')
          ..write('estado: $estado, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    entidadBancaria,
    tipoCuenta,
    saldoActual,
    esPredeterminada,
    estado,
    icono,
    color,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CuentaRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.entidadBancaria == this.entidadBancaria &&
          other.tipoCuenta == this.tipoCuenta &&
          other.saldoActual == this.saldoActual &&
          other.esPredeterminada == this.esPredeterminada &&
          other.estado == this.estado &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CuentasCompanion extends UpdateCompanion<CuentaRow> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String?> entidadBancaria;
  final Value<String> tipoCuenta;
  final Value<int> saldoActual;
  final Value<bool> esPredeterminada;
  final Value<String> estado;
  final Value<String?> icono;
  final Value<String?> color;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CuentasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.entidadBancaria = const Value.absent(),
    this.tipoCuenta = const Value.absent(),
    this.saldoActual = const Value.absent(),
    this.esPredeterminada = const Value.absent(),
    this.estado = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CuentasCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.entidadBancaria = const Value.absent(),
    required String tipoCuenta,
    this.saldoActual = const Value.absent(),
    this.esPredeterminada = const Value.absent(),
    this.estado = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nombre = Value(nombre),
       tipoCuenta = Value(tipoCuenta),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CuentaRow> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? entidadBancaria,
    Expression<String>? tipoCuenta,
    Expression<int>? saldoActual,
    Expression<bool>? esPredeterminada,
    Expression<String>? estado,
    Expression<String>? icono,
    Expression<String>? color,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (entidadBancaria != null) 'entidad_bancaria': entidadBancaria,
      if (tipoCuenta != null) 'tipo_cuenta': tipoCuenta,
      if (saldoActual != null) 'saldo_actual': saldoActual,
      if (esPredeterminada != null) 'es_predeterminada': esPredeterminada,
      if (estado != null) 'estado': estado,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CuentasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String?>? entidadBancaria,
    Value<String>? tipoCuenta,
    Value<int>? saldoActual,
    Value<bool>? esPredeterminada,
    Value<String>? estado,
    Value<String?>? icono,
    Value<String?>? color,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CuentasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      entidadBancaria: entidadBancaria ?? this.entidadBancaria,
      tipoCuenta: tipoCuenta ?? this.tipoCuenta,
      saldoActual: saldoActual ?? this.saldoActual,
      esPredeterminada: esPredeterminada ?? this.esPredeterminada,
      estado: estado ?? this.estado,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (entidadBancaria.present) {
      map['entidad_bancaria'] = Variable<String>(entidadBancaria.value);
    }
    if (tipoCuenta.present) {
      map['tipo_cuenta'] = Variable<String>(tipoCuenta.value);
    }
    if (saldoActual.present) {
      map['saldo_actual'] = Variable<int>(saldoActual.value);
    }
    if (esPredeterminada.present) {
      map['es_predeterminada'] = Variable<bool>(esPredeterminada.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $CuentasTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $CuentasTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CuentasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('entidadBancaria: $entidadBancaria, ')
          ..write('tipoCuenta: $tipoCuenta, ')
          ..write('saldoActual: $saldoActual, ')
          ..write('esPredeterminada: $esPredeterminada, ')
          ..write('estado: $estado, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, CategoriaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _naturalezaMeta = const VerificationMeta(
    'naturaleza',
  );
  @override
  late final GeneratedColumn<String> naturaleza = GeneratedColumn<String>(
    'naturaleza',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _esPredeterminadaMeta = const VerificationMeta(
    'esPredeterminada',
  );
  @override
  late final GeneratedColumn<bool> esPredeterminada = GeneratedColumn<bool>(
    'es_predeterminada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_predeterminada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _esSistemaMeta = const VerificationMeta(
    'esSistema',
  );
  @override
  late final GeneratedColumn<bool> esSistema = GeneratedColumn<bool>(
    'es_sistema',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_sistema" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVA'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CategoriasTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    naturaleza,
    icono,
    color,
    esPredeterminada,
    esSistema,
    estado,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoriaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('naturaleza')) {
      context.handle(
        _naturalezaMeta,
        naturaleza.isAcceptableOrUnknown(data['naturaleza']!, _naturalezaMeta),
      );
    } else if (isInserting) {
      context.missing(_naturalezaMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('es_predeterminada')) {
      context.handle(
        _esPredeterminadaMeta,
        esPredeterminada.isAcceptableOrUnknown(
          data['es_predeterminada']!,
          _esPredeterminadaMeta,
        ),
      );
    }
    if (data.containsKey('es_sistema')) {
      context.handle(
        _esSistemaMeta,
        esSistema.isAcceptableOrUnknown(data['es_sistema']!, _esSistemaMeta),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {nombre, naturaleza},
  ];
  @override
  CategoriaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoriaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      naturaleza: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}naturaleza'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      esPredeterminada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_predeterminada'],
      )!,
      esSistema: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_sistema'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      createdAt: $CategoriasTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
}

class CategoriaRow extends DataClass implements Insertable<CategoriaRow> {
  final int id;
  final String nombre;
  final String naturaleza;
  final String? icono;
  final String? color;
  final bool esPredeterminada;
  final bool esSistema;
  final String estado;
  final DateTime createdAt;
  const CategoriaRow({
    required this.id,
    required this.nombre,
    required this.naturaleza,
    this.icono,
    this.color,
    required this.esPredeterminada,
    required this.esSistema,
    required this.estado,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['naturaleza'] = Variable<String>(naturaleza);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['es_predeterminada'] = Variable<bool>(esPredeterminada);
    map['es_sistema'] = Variable<bool>(esSistema);
    map['estado'] = Variable<String>(estado);
    {
      map['created_at'] = Variable<int>(
        $CategoriasTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      naturaleza: Value(naturaleza),
      icono: icono == null && nullToAbsent
          ? const Value.absent()
          : Value(icono),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      esPredeterminada: Value(esPredeterminada),
      esSistema: Value(esSistema),
      estado: Value(estado),
      createdAt: Value(createdAt),
    );
  }

  factory CategoriaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoriaRow(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      naturaleza: serializer.fromJson<String>(json['naturaleza']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<String?>(json['color']),
      esPredeterminada: serializer.fromJson<bool>(json['esPredeterminada']),
      esSistema: serializer.fromJson<bool>(json['esSistema']),
      estado: serializer.fromJson<String>(json['estado']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'naturaleza': serializer.toJson<String>(naturaleza),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<String?>(color),
      'esPredeterminada': serializer.toJson<bool>(esPredeterminada),
      'esSistema': serializer.toJson<bool>(esSistema),
      'estado': serializer.toJson<String>(estado),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CategoriaRow copyWith({
    int? id,
    String? nombre,
    String? naturaleza,
    Value<String?> icono = const Value.absent(),
    Value<String?> color = const Value.absent(),
    bool? esPredeterminada,
    bool? esSistema,
    String? estado,
    DateTime? createdAt,
  }) => CategoriaRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    naturaleza: naturaleza ?? this.naturaleza,
    icono: icono.present ? icono.value : this.icono,
    color: color.present ? color.value : this.color,
    esPredeterminada: esPredeterminada ?? this.esPredeterminada,
    esSistema: esSistema ?? this.esSistema,
    estado: estado ?? this.estado,
    createdAt: createdAt ?? this.createdAt,
  );
  CategoriaRow copyWithCompanion(CategoriasCompanion data) {
    return CategoriaRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      naturaleza: data.naturaleza.present
          ? data.naturaleza.value
          : this.naturaleza,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      esPredeterminada: data.esPredeterminada.present
          ? data.esPredeterminada.value
          : this.esPredeterminada,
      esSistema: data.esSistema.present ? data.esSistema.value : this.esSistema,
      estado: data.estado.present ? data.estado.value : this.estado,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoriaRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('naturaleza: $naturaleza, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('esPredeterminada: $esPredeterminada, ')
          ..write('esSistema: $esSistema, ')
          ..write('estado: $estado, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    naturaleza,
    icono,
    color,
    esPredeterminada,
    esSistema,
    estado,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoriaRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.naturaleza == this.naturaleza &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.esPredeterminada == this.esPredeterminada &&
          other.esSistema == this.esSistema &&
          other.estado == this.estado &&
          other.createdAt == this.createdAt);
}

class CategoriasCompanion extends UpdateCompanion<CategoriaRow> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> naturaleza;
  final Value<String?> icono;
  final Value<String?> color;
  final Value<bool> esPredeterminada;
  final Value<bool> esSistema;
  final Value<String> estado;
  final Value<DateTime> createdAt;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.naturaleza = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.esPredeterminada = const Value.absent(),
    this.esSistema = const Value.absent(),
    this.estado = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CategoriasCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String naturaleza,
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.esPredeterminada = const Value.absent(),
    this.esSistema = const Value.absent(),
    this.estado = const Value.absent(),
    required DateTime createdAt,
  }) : nombre = Value(nombre),
       naturaleza = Value(naturaleza),
       createdAt = Value(createdAt);
  static Insertable<CategoriaRow> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? naturaleza,
    Expression<String>? icono,
    Expression<String>? color,
    Expression<bool>? esPredeterminada,
    Expression<bool>? esSistema,
    Expression<String>? estado,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (naturaleza != null) 'naturaleza': naturaleza,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (esPredeterminada != null) 'es_predeterminada': esPredeterminada,
      if (esSistema != null) 'es_sistema': esSistema,
      if (estado != null) 'estado': estado,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CategoriasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? naturaleza,
    Value<String?>? icono,
    Value<String?>? color,
    Value<bool>? esPredeterminada,
    Value<bool>? esSistema,
    Value<String>? estado,
    Value<DateTime>? createdAt,
  }) {
    return CategoriasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      naturaleza: naturaleza ?? this.naturaleza,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      esPredeterminada: esPredeterminada ?? this.esPredeterminada,
      esSistema: esSistema ?? this.esSistema,
      estado: estado ?? this.estado,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (naturaleza.present) {
      map['naturaleza'] = Variable<String>(naturaleza.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (esPredeterminada.present) {
      map['es_predeterminada'] = Variable<bool>(esPredeterminada.value);
    }
    if (esSistema.present) {
      map['es_sistema'] = Variable<bool>(esSistema.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $CategoriasTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('naturaleza: $naturaleza, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('esPredeterminada: $esPredeterminada, ')
          ..write('esSistema: $esSistema, ')
          ..write('estado: $estado, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TiposTransaccionTable extends TiposTransaccion
    with TableInfo<$TiposTransaccionTable, TipoTransaccionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TiposTransaccionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
    'codigo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _afectaReporteMeta = const VerificationMeta(
    'afectaReporte',
  );
  @override
  late final GeneratedColumn<bool> afectaReporte = GeneratedColumn<bool>(
    'afecta_reporte',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("afecta_reporte" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, codigo, nombre, afectaReporte];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tipos_transaccion';
  @override
  VerificationContext validateIntegrity(
    Insertable<TipoTransaccionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('codigo')) {
      context.handle(
        _codigoMeta,
        codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta),
      );
    } else if (isInserting) {
      context.missing(_codigoMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('afecta_reporte')) {
      context.handle(
        _afectaReporteMeta,
        afectaReporte.isAcceptableOrUnknown(
          data['afecta_reporte']!,
          _afectaReporteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_afectaReporteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TipoTransaccionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TipoTransaccionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      codigo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      afectaReporte: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}afecta_reporte'],
      )!,
    );
  }

  @override
  $TiposTransaccionTable createAlias(String alias) {
    return $TiposTransaccionTable(attachedDatabase, alias);
  }
}

class TipoTransaccionRow extends DataClass
    implements Insertable<TipoTransaccionRow> {
  final int id;
  final String codigo;
  final String nombre;
  final bool afectaReporte;
  const TipoTransaccionRow({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.afectaReporte,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['codigo'] = Variable<String>(codigo);
    map['nombre'] = Variable<String>(nombre);
    map['afecta_reporte'] = Variable<bool>(afectaReporte);
    return map;
  }

  TiposTransaccionCompanion toCompanion(bool nullToAbsent) {
    return TiposTransaccionCompanion(
      id: Value(id),
      codigo: Value(codigo),
      nombre: Value(nombre),
      afectaReporte: Value(afectaReporte),
    );
  }

  factory TipoTransaccionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TipoTransaccionRow(
      id: serializer.fromJson<int>(json['id']),
      codigo: serializer.fromJson<String>(json['codigo']),
      nombre: serializer.fromJson<String>(json['nombre']),
      afectaReporte: serializer.fromJson<bool>(json['afectaReporte']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codigo': serializer.toJson<String>(codigo),
      'nombre': serializer.toJson<String>(nombre),
      'afectaReporte': serializer.toJson<bool>(afectaReporte),
    };
  }

  TipoTransaccionRow copyWith({
    int? id,
    String? codigo,
    String? nombre,
    bool? afectaReporte,
  }) => TipoTransaccionRow(
    id: id ?? this.id,
    codigo: codigo ?? this.codigo,
    nombre: nombre ?? this.nombre,
    afectaReporte: afectaReporte ?? this.afectaReporte,
  );
  TipoTransaccionRow copyWithCompanion(TiposTransaccionCompanion data) {
    return TipoTransaccionRow(
      id: data.id.present ? data.id.value : this.id,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      afectaReporte: data.afectaReporte.present
          ? data.afectaReporte.value
          : this.afectaReporte,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TipoTransaccionRow(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('afectaReporte: $afectaReporte')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, codigo, nombre, afectaReporte);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TipoTransaccionRow &&
          other.id == this.id &&
          other.codigo == this.codigo &&
          other.nombre == this.nombre &&
          other.afectaReporte == this.afectaReporte);
}

class TiposTransaccionCompanion extends UpdateCompanion<TipoTransaccionRow> {
  final Value<int> id;
  final Value<String> codigo;
  final Value<String> nombre;
  final Value<bool> afectaReporte;
  const TiposTransaccionCompanion({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    this.nombre = const Value.absent(),
    this.afectaReporte = const Value.absent(),
  });
  TiposTransaccionCompanion.insert({
    this.id = const Value.absent(),
    required String codigo,
    required String nombre,
    required bool afectaReporte,
  }) : codigo = Value(codigo),
       nombre = Value(nombre),
       afectaReporte = Value(afectaReporte);
  static Insertable<TipoTransaccionRow> custom({
    Expression<int>? id,
    Expression<String>? codigo,
    Expression<String>? nombre,
    Expression<bool>? afectaReporte,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigo != null) 'codigo': codigo,
      if (nombre != null) 'nombre': nombre,
      if (afectaReporte != null) 'afecta_reporte': afectaReporte,
    });
  }

  TiposTransaccionCompanion copyWith({
    Value<int>? id,
    Value<String>? codigo,
    Value<String>? nombre,
    Value<bool>? afectaReporte,
  }) {
    return TiposTransaccionCompanion(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      nombre: nombre ?? this.nombre,
      afectaReporte: afectaReporte ?? this.afectaReporte,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (afectaReporte.present) {
      map['afecta_reporte'] = Variable<bool>(afectaReporte.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TiposTransaccionCompanion(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('afectaReporte: $afectaReporte')
          ..write(')'))
        .toString();
  }
}

class $MetasAhorroTable extends MetasAhorro
    with TableInfo<$MetasAhorroTable, MetaAhorroRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetasAhorroTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _montoObjetivoMeta = const VerificationMeta(
    'montoObjetivo',
  );
  @override
  late final GeneratedColumn<int> montoObjetivo = GeneratedColumn<int>(
    'monto_objetivo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoActualMeta = const VerificationMeta(
    'montoActual',
  );
  @override
  late final GeneratedColumn<int> montoActual = GeneratedColumn<int>(
    'monto_actual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> fechaLimite =
      GeneratedColumn<int>(
        'fecha_limite',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($MetasAhorroTable.$converterfechaLimiten);
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVA'),
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alerta50EnviadaMeta = const VerificationMeta(
    'alerta50Enviada',
  );
  @override
  late final GeneratedColumn<bool> alerta50Enviada = GeneratedColumn<bool>(
    'alerta50_enviada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerta50_enviada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _alerta80EnviadaMeta = const VerificationMeta(
    'alerta80Enviada',
  );
  @override
  late final GeneratedColumn<bool> alerta80Enviada = GeneratedColumn<bool>(
    'alerta80_enviada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerta80_enviada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _alerta100EnviadaMeta = const VerificationMeta(
    'alerta100Enviada',
  );
  @override
  late final GeneratedColumn<bool> alerta100Enviada = GeneratedColumn<bool>(
    'alerta100_enviada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerta100_enviada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MetasAhorroTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MetasAhorroTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    descripcion,
    montoObjetivo,
    montoActual,
    fechaLimite,
    estado,
    icono,
    color,
    alerta50Enviada,
    alerta80Enviada,
    alerta100Enviada,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'metas_ahorro';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetaAhorroRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('monto_objetivo')) {
      context.handle(
        _montoObjetivoMeta,
        montoObjetivo.isAcceptableOrUnknown(
          data['monto_objetivo']!,
          _montoObjetivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoObjetivoMeta);
    }
    if (data.containsKey('monto_actual')) {
      context.handle(
        _montoActualMeta,
        montoActual.isAcceptableOrUnknown(
          data['monto_actual']!,
          _montoActualMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('alerta50_enviada')) {
      context.handle(
        _alerta50EnviadaMeta,
        alerta50Enviada.isAcceptableOrUnknown(
          data['alerta50_enviada']!,
          _alerta50EnviadaMeta,
        ),
      );
    }
    if (data.containsKey('alerta80_enviada')) {
      context.handle(
        _alerta80EnviadaMeta,
        alerta80Enviada.isAcceptableOrUnknown(
          data['alerta80_enviada']!,
          _alerta80EnviadaMeta,
        ),
      );
    }
    if (data.containsKey('alerta100_enviada')) {
      context.handle(
        _alerta100EnviadaMeta,
        alerta100Enviada.isAcceptableOrUnknown(
          data['alerta100_enviada']!,
          _alerta100EnviadaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MetaAhorroRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetaAhorroRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      montoObjetivo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_objetivo'],
      )!,
      montoActual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_actual'],
      )!,
      fechaLimite: $MetasAhorroTable.$converterfechaLimiten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha_limite'],
        ),
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      alerta50Enviada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerta50_enviada'],
      )!,
      alerta80Enviada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerta80_enviada'],
      )!,
      alerta100Enviada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerta100_enviada'],
      )!,
      createdAt: $MetasAhorroTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $MetasAhorroTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $MetasAhorroTable createAlias(String alias) {
    return $MetasAhorroTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterfechaLimite =
      const EpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterfechaLimiten =
      NullAwareTypeConverter.wrap($converterfechaLimite);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class MetaAhorroRow extends DataClass implements Insertable<MetaAhorroRow> {
  final int id;
  final String nombre;
  final String? descripcion;
  final int montoObjetivo;
  final int montoActual;
  final DateTime? fechaLimite;
  final String estado;
  final String? icono;
  final String? color;
  final bool alerta50Enviada;
  final bool alerta80Enviada;
  final bool alerta100Enviada;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MetaAhorroRow({
    required this.id,
    required this.nombre,
    this.descripcion,
    required this.montoObjetivo,
    required this.montoActual,
    this.fechaLimite,
    required this.estado,
    this.icono,
    this.color,
    required this.alerta50Enviada,
    required this.alerta80Enviada,
    required this.alerta100Enviada,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['monto_objetivo'] = Variable<int>(montoObjetivo);
    map['monto_actual'] = Variable<int>(montoActual);
    if (!nullToAbsent || fechaLimite != null) {
      map['fecha_limite'] = Variable<int>(
        $MetasAhorroTable.$converterfechaLimiten.toSql(fechaLimite),
      );
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['alerta50_enviada'] = Variable<bool>(alerta50Enviada);
    map['alerta80_enviada'] = Variable<bool>(alerta80Enviada);
    map['alerta100_enviada'] = Variable<bool>(alerta100Enviada);
    {
      map['created_at'] = Variable<int>(
        $MetasAhorroTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $MetasAhorroTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  MetasAhorroCompanion toCompanion(bool nullToAbsent) {
    return MetasAhorroCompanion(
      id: Value(id),
      nombre: Value(nombre),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      montoObjetivo: Value(montoObjetivo),
      montoActual: Value(montoActual),
      fechaLimite: fechaLimite == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaLimite),
      estado: Value(estado),
      icono: icono == null && nullToAbsent
          ? const Value.absent()
          : Value(icono),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      alerta50Enviada: Value(alerta50Enviada),
      alerta80Enviada: Value(alerta80Enviada),
      alerta100Enviada: Value(alerta100Enviada),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MetaAhorroRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetaAhorroRow(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      montoObjetivo: serializer.fromJson<int>(json['montoObjetivo']),
      montoActual: serializer.fromJson<int>(json['montoActual']),
      fechaLimite: serializer.fromJson<DateTime?>(json['fechaLimite']),
      estado: serializer.fromJson<String>(json['estado']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<String?>(json['color']),
      alerta50Enviada: serializer.fromJson<bool>(json['alerta50Enviada']),
      alerta80Enviada: serializer.fromJson<bool>(json['alerta80Enviada']),
      alerta100Enviada: serializer.fromJson<bool>(json['alerta100Enviada']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'descripcion': serializer.toJson<String?>(descripcion),
      'montoObjetivo': serializer.toJson<int>(montoObjetivo),
      'montoActual': serializer.toJson<int>(montoActual),
      'fechaLimite': serializer.toJson<DateTime?>(fechaLimite),
      'estado': serializer.toJson<String>(estado),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<String?>(color),
      'alerta50Enviada': serializer.toJson<bool>(alerta50Enviada),
      'alerta80Enviada': serializer.toJson<bool>(alerta80Enviada),
      'alerta100Enviada': serializer.toJson<bool>(alerta100Enviada),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MetaAhorroRow copyWith({
    int? id,
    String? nombre,
    Value<String?> descripcion = const Value.absent(),
    int? montoObjetivo,
    int? montoActual,
    Value<DateTime?> fechaLimite = const Value.absent(),
    String? estado,
    Value<String?> icono = const Value.absent(),
    Value<String?> color = const Value.absent(),
    bool? alerta50Enviada,
    bool? alerta80Enviada,
    bool? alerta100Enviada,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MetaAhorroRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    montoObjetivo: montoObjetivo ?? this.montoObjetivo,
    montoActual: montoActual ?? this.montoActual,
    fechaLimite: fechaLimite.present ? fechaLimite.value : this.fechaLimite,
    estado: estado ?? this.estado,
    icono: icono.present ? icono.value : this.icono,
    color: color.present ? color.value : this.color,
    alerta50Enviada: alerta50Enviada ?? this.alerta50Enviada,
    alerta80Enviada: alerta80Enviada ?? this.alerta80Enviada,
    alerta100Enviada: alerta100Enviada ?? this.alerta100Enviada,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MetaAhorroRow copyWithCompanion(MetasAhorroCompanion data) {
    return MetaAhorroRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      montoObjetivo: data.montoObjetivo.present
          ? data.montoObjetivo.value
          : this.montoObjetivo,
      montoActual: data.montoActual.present
          ? data.montoActual.value
          : this.montoActual,
      fechaLimite: data.fechaLimite.present
          ? data.fechaLimite.value
          : this.fechaLimite,
      estado: data.estado.present ? data.estado.value : this.estado,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      alerta50Enviada: data.alerta50Enviada.present
          ? data.alerta50Enviada.value
          : this.alerta50Enviada,
      alerta80Enviada: data.alerta80Enviada.present
          ? data.alerta80Enviada.value
          : this.alerta80Enviada,
      alerta100Enviada: data.alerta100Enviada.present
          ? data.alerta100Enviada.value
          : this.alerta100Enviada,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetaAhorroRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActual: $montoActual, ')
          ..write('fechaLimite: $fechaLimite, ')
          ..write('estado: $estado, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('alerta50Enviada: $alerta50Enviada, ')
          ..write('alerta80Enviada: $alerta80Enviada, ')
          ..write('alerta100Enviada: $alerta100Enviada, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    descripcion,
    montoObjetivo,
    montoActual,
    fechaLimite,
    estado,
    icono,
    color,
    alerta50Enviada,
    alerta80Enviada,
    alerta100Enviada,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetaAhorroRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.descripcion == this.descripcion &&
          other.montoObjetivo == this.montoObjetivo &&
          other.montoActual == this.montoActual &&
          other.fechaLimite == this.fechaLimite &&
          other.estado == this.estado &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.alerta50Enviada == this.alerta50Enviada &&
          other.alerta80Enviada == this.alerta80Enviada &&
          other.alerta100Enviada == this.alerta100Enviada &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MetasAhorroCompanion extends UpdateCompanion<MetaAhorroRow> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String?> descripcion;
  final Value<int> montoObjetivo;
  final Value<int> montoActual;
  final Value<DateTime?> fechaLimite;
  final Value<String> estado;
  final Value<String?> icono;
  final Value<String?> color;
  final Value<bool> alerta50Enviada;
  final Value<bool> alerta80Enviada;
  final Value<bool> alerta100Enviada;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MetasAhorroCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.montoObjetivo = const Value.absent(),
    this.montoActual = const Value.absent(),
    this.fechaLimite = const Value.absent(),
    this.estado = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.alerta50Enviada = const Value.absent(),
    this.alerta80Enviada = const Value.absent(),
    this.alerta100Enviada = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetasAhorroCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.descripcion = const Value.absent(),
    required int montoObjetivo,
    this.montoActual = const Value.absent(),
    this.fechaLimite = const Value.absent(),
    this.estado = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.alerta50Enviada = const Value.absent(),
    this.alerta80Enviada = const Value.absent(),
    this.alerta100Enviada = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nombre = Value(nombre),
       montoObjetivo = Value(montoObjetivo),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MetaAhorroRow> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? descripcion,
    Expression<int>? montoObjetivo,
    Expression<int>? montoActual,
    Expression<int>? fechaLimite,
    Expression<String>? estado,
    Expression<String>? icono,
    Expression<String>? color,
    Expression<bool>? alerta50Enviada,
    Expression<bool>? alerta80Enviada,
    Expression<bool>? alerta100Enviada,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (descripcion != null) 'descripcion': descripcion,
      if (montoObjetivo != null) 'monto_objetivo': montoObjetivo,
      if (montoActual != null) 'monto_actual': montoActual,
      if (fechaLimite != null) 'fecha_limite': fechaLimite,
      if (estado != null) 'estado': estado,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (alerta50Enviada != null) 'alerta50_enviada': alerta50Enviada,
      if (alerta80Enviada != null) 'alerta80_enviada': alerta80Enviada,
      if (alerta100Enviada != null) 'alerta100_enviada': alerta100Enviada,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetasAhorroCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String?>? descripcion,
    Value<int>? montoObjetivo,
    Value<int>? montoActual,
    Value<DateTime?>? fechaLimite,
    Value<String>? estado,
    Value<String?>? icono,
    Value<String?>? color,
    Value<bool>? alerta50Enviada,
    Value<bool>? alerta80Enviada,
    Value<bool>? alerta100Enviada,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MetasAhorroCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      montoObjetivo: montoObjetivo ?? this.montoObjetivo,
      montoActual: montoActual ?? this.montoActual,
      fechaLimite: fechaLimite ?? this.fechaLimite,
      estado: estado ?? this.estado,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      alerta50Enviada: alerta50Enviada ?? this.alerta50Enviada,
      alerta80Enviada: alerta80Enviada ?? this.alerta80Enviada,
      alerta100Enviada: alerta100Enviada ?? this.alerta100Enviada,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (montoObjetivo.present) {
      map['monto_objetivo'] = Variable<int>(montoObjetivo.value);
    }
    if (montoActual.present) {
      map['monto_actual'] = Variable<int>(montoActual.value);
    }
    if (fechaLimite.present) {
      map['fecha_limite'] = Variable<int>(
        $MetasAhorroTable.$converterfechaLimiten.toSql(fechaLimite.value),
      );
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (alerta50Enviada.present) {
      map['alerta50_enviada'] = Variable<bool>(alerta50Enviada.value);
    }
    if (alerta80Enviada.present) {
      map['alerta80_enviada'] = Variable<bool>(alerta80Enviada.value);
    }
    if (alerta100Enviada.present) {
      map['alerta100_enviada'] = Variable<bool>(alerta100Enviada.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $MetasAhorroTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $MetasAhorroTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetasAhorroCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActual: $montoActual, ')
          ..write('fechaLimite: $fechaLimite, ')
          ..write('estado: $estado, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('alerta50Enviada: $alerta50Enviada, ')
          ..write('alerta80Enviada: $alerta80Enviada, ')
          ..write('alerta100Enviada: $alerta100Enviada, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransaccionesTable extends Transacciones
    with TableInfo<$TransaccionesTable, TransaccionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> fecha =
      GeneratedColumn<int>(
        'fecha',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransaccionesTable.$converterfecha);
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rutaReciboMeta = const VerificationMeta(
    'rutaRecibo',
  );
  @override
  late final GeneratedColumn<String> rutaRecibo = GeneratedColumn<String>(
    'ruta_recibo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoTransaccionIdMeta = const VerificationMeta(
    'tipoTransaccionId',
  );
  @override
  late final GeneratedColumn<int> tipoTransaccionId = GeneratedColumn<int>(
    'tipo_transaccion_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tipos_transaccion (id)',
    ),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _cuentaOrigenIdMeta = const VerificationMeta(
    'cuentaOrigenId',
  );
  @override
  late final GeneratedColumn<int> cuentaOrigenId = GeneratedColumn<int>(
    'cuenta_origen_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _cuentaDestinoIdMeta = const VerificationMeta(
    'cuentaDestinoId',
  );
  @override
  late final GeneratedColumn<int> cuentaDestinoId = GeneratedColumn<int>(
    'cuenta_destino_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _transaccionRecurrenteIdMeta =
      const VerificationMeta('transaccionRecurrenteId');
  @override
  late final GeneratedColumn<int> transaccionRecurrenteId =
      GeneratedColumn<int>(
        'transaccion_recurrente_id',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES transacciones_recurrentes (id) ON DELETE SET NULL',
        ),
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransaccionesTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransaccionesTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monto,
    fecha,
    descripcion,
    rutaRecibo,
    tipoTransaccionId,
    categoriaId,
    cuentaOrigenId,
    cuentaDestinoId,
    transaccionRecurrenteId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transacciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaccionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('ruta_recibo')) {
      context.handle(
        _rutaReciboMeta,
        rutaRecibo.isAcceptableOrUnknown(data['ruta_recibo']!, _rutaReciboMeta),
      );
    }
    if (data.containsKey('tipo_transaccion_id')) {
      context.handle(
        _tipoTransaccionIdMeta,
        tipoTransaccionId.isAcceptableOrUnknown(
          data['tipo_transaccion_id']!,
          _tipoTransaccionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoTransaccionIdMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('cuenta_origen_id')) {
      context.handle(
        _cuentaOrigenIdMeta,
        cuentaOrigenId.isAcceptableOrUnknown(
          data['cuenta_origen_id']!,
          _cuentaOrigenIdMeta,
        ),
      );
    }
    if (data.containsKey('cuenta_destino_id')) {
      context.handle(
        _cuentaDestinoIdMeta,
        cuentaDestinoId.isAcceptableOrUnknown(
          data['cuenta_destino_id']!,
          _cuentaDestinoIdMeta,
        ),
      );
    }
    if (data.containsKey('transaccion_recurrente_id')) {
      context.handle(
        _transaccionRecurrenteIdMeta,
        transaccionRecurrenteId.isAcceptableOrUnknown(
          data['transaccion_recurrente_id']!,
          _transaccionRecurrenteIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaccionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaccionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      fecha: $TransaccionesTable.$converterfecha.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha'],
        )!,
      ),
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      rutaRecibo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta_recibo'],
      ),
      tipoTransaccionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo_transaccion_id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      cuentaOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_origen_id'],
      ),
      cuentaDestinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_destino_id'],
      ),
      transaccionRecurrenteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_recurrente_id'],
      ),
      createdAt: $TransaccionesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $TransaccionesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $TransaccionesTable createAlias(String alias) {
    return $TransaccionesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterfecha =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class TransaccionRow extends DataClass implements Insertable<TransaccionRow> {
  final int id;
  final int monto;
  final DateTime fecha;
  final String? descripcion;
  final String? rutaRecibo;
  final int tipoTransaccionId;
  final int categoriaId;
  final int? cuentaOrigenId;
  final int? cuentaDestinoId;
  final int? transaccionRecurrenteId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TransaccionRow({
    required this.id,
    required this.monto,
    required this.fecha,
    this.descripcion,
    this.rutaRecibo,
    required this.tipoTransaccionId,
    required this.categoriaId,
    this.cuentaOrigenId,
    this.cuentaDestinoId,
    this.transaccionRecurrenteId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['monto'] = Variable<int>(monto);
    {
      map['fecha'] = Variable<int>(
        $TransaccionesTable.$converterfecha.toSql(fecha),
      );
    }
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    if (!nullToAbsent || rutaRecibo != null) {
      map['ruta_recibo'] = Variable<String>(rutaRecibo);
    }
    map['tipo_transaccion_id'] = Variable<int>(tipoTransaccionId);
    map['categoria_id'] = Variable<int>(categoriaId);
    if (!nullToAbsent || cuentaOrigenId != null) {
      map['cuenta_origen_id'] = Variable<int>(cuentaOrigenId);
    }
    if (!nullToAbsent || cuentaDestinoId != null) {
      map['cuenta_destino_id'] = Variable<int>(cuentaDestinoId);
    }
    if (!nullToAbsent || transaccionRecurrenteId != null) {
      map['transaccion_recurrente_id'] = Variable<int>(transaccionRecurrenteId);
    }
    {
      map['created_at'] = Variable<int>(
        $TransaccionesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $TransaccionesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  TransaccionesCompanion toCompanion(bool nullToAbsent) {
    return TransaccionesCompanion(
      id: Value(id),
      monto: Value(monto),
      fecha: Value(fecha),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      rutaRecibo: rutaRecibo == null && nullToAbsent
          ? const Value.absent()
          : Value(rutaRecibo),
      tipoTransaccionId: Value(tipoTransaccionId),
      categoriaId: Value(categoriaId),
      cuentaOrigenId: cuentaOrigenId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaOrigenId),
      cuentaDestinoId: cuentaDestinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaDestinoId),
      transaccionRecurrenteId: transaccionRecurrenteId == null && nullToAbsent
          ? const Value.absent()
          : Value(transaccionRecurrenteId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TransaccionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaccionRow(
      id: serializer.fromJson<int>(json['id']),
      monto: serializer.fromJson<int>(json['monto']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      rutaRecibo: serializer.fromJson<String?>(json['rutaRecibo']),
      tipoTransaccionId: serializer.fromJson<int>(json['tipoTransaccionId']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      cuentaOrigenId: serializer.fromJson<int?>(json['cuentaOrigenId']),
      cuentaDestinoId: serializer.fromJson<int?>(json['cuentaDestinoId']),
      transaccionRecurrenteId: serializer.fromJson<int?>(
        json['transaccionRecurrenteId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monto': serializer.toJson<int>(monto),
      'fecha': serializer.toJson<DateTime>(fecha),
      'descripcion': serializer.toJson<String?>(descripcion),
      'rutaRecibo': serializer.toJson<String?>(rutaRecibo),
      'tipoTransaccionId': serializer.toJson<int>(tipoTransaccionId),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'cuentaOrigenId': serializer.toJson<int?>(cuentaOrigenId),
      'cuentaDestinoId': serializer.toJson<int?>(cuentaDestinoId),
      'transaccionRecurrenteId': serializer.toJson<int?>(
        transaccionRecurrenteId,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TransaccionRow copyWith({
    int? id,
    int? monto,
    DateTime? fecha,
    Value<String?> descripcion = const Value.absent(),
    Value<String?> rutaRecibo = const Value.absent(),
    int? tipoTransaccionId,
    int? categoriaId,
    Value<int?> cuentaOrigenId = const Value.absent(),
    Value<int?> cuentaDestinoId = const Value.absent(),
    Value<int?> transaccionRecurrenteId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TransaccionRow(
    id: id ?? this.id,
    monto: monto ?? this.monto,
    fecha: fecha ?? this.fecha,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    rutaRecibo: rutaRecibo.present ? rutaRecibo.value : this.rutaRecibo,
    tipoTransaccionId: tipoTransaccionId ?? this.tipoTransaccionId,
    categoriaId: categoriaId ?? this.categoriaId,
    cuentaOrigenId: cuentaOrigenId.present
        ? cuentaOrigenId.value
        : this.cuentaOrigenId,
    cuentaDestinoId: cuentaDestinoId.present
        ? cuentaDestinoId.value
        : this.cuentaDestinoId,
    transaccionRecurrenteId: transaccionRecurrenteId.present
        ? transaccionRecurrenteId.value
        : this.transaccionRecurrenteId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TransaccionRow copyWithCompanion(TransaccionesCompanion data) {
    return TransaccionRow(
      id: data.id.present ? data.id.value : this.id,
      monto: data.monto.present ? data.monto.value : this.monto,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      rutaRecibo: data.rutaRecibo.present
          ? data.rutaRecibo.value
          : this.rutaRecibo,
      tipoTransaccionId: data.tipoTransaccionId.present
          ? data.tipoTransaccionId.value
          : this.tipoTransaccionId,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      cuentaOrigenId: data.cuentaOrigenId.present
          ? data.cuentaOrigenId.value
          : this.cuentaOrigenId,
      cuentaDestinoId: data.cuentaDestinoId.present
          ? data.cuentaDestinoId.value
          : this.cuentaDestinoId,
      transaccionRecurrenteId: data.transaccionRecurrenteId.present
          ? data.transaccionRecurrenteId.value
          : this.transaccionRecurrenteId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionRow(')
          ..write('id: $id, ')
          ..write('monto: $monto, ')
          ..write('fecha: $fecha, ')
          ..write('descripcion: $descripcion, ')
          ..write('rutaRecibo: $rutaRecibo, ')
          ..write('tipoTransaccionId: $tipoTransaccionId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaOrigenId: $cuentaOrigenId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('transaccionRecurrenteId: $transaccionRecurrenteId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    monto,
    fecha,
    descripcion,
    rutaRecibo,
    tipoTransaccionId,
    categoriaId,
    cuentaOrigenId,
    cuentaDestinoId,
    transaccionRecurrenteId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaccionRow &&
          other.id == this.id &&
          other.monto == this.monto &&
          other.fecha == this.fecha &&
          other.descripcion == this.descripcion &&
          other.rutaRecibo == this.rutaRecibo &&
          other.tipoTransaccionId == this.tipoTransaccionId &&
          other.categoriaId == this.categoriaId &&
          other.cuentaOrigenId == this.cuentaOrigenId &&
          other.cuentaDestinoId == this.cuentaDestinoId &&
          other.transaccionRecurrenteId == this.transaccionRecurrenteId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransaccionesCompanion extends UpdateCompanion<TransaccionRow> {
  final Value<int> id;
  final Value<int> monto;
  final Value<DateTime> fecha;
  final Value<String?> descripcion;
  final Value<String?> rutaRecibo;
  final Value<int> tipoTransaccionId;
  final Value<int> categoriaId;
  final Value<int?> cuentaOrigenId;
  final Value<int?> cuentaDestinoId;
  final Value<int?> transaccionRecurrenteId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TransaccionesCompanion({
    this.id = const Value.absent(),
    this.monto = const Value.absent(),
    this.fecha = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.rutaRecibo = const Value.absent(),
    this.tipoTransaccionId = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.cuentaOrigenId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.transaccionRecurrenteId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TransaccionesCompanion.insert({
    this.id = const Value.absent(),
    required int monto,
    required DateTime fecha,
    this.descripcion = const Value.absent(),
    this.rutaRecibo = const Value.absent(),
    required int tipoTransaccionId,
    required int categoriaId,
    this.cuentaOrigenId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.transaccionRecurrenteId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : monto = Value(monto),
       fecha = Value(fecha),
       tipoTransaccionId = Value(tipoTransaccionId),
       categoriaId = Value(categoriaId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TransaccionRow> custom({
    Expression<int>? id,
    Expression<int>? monto,
    Expression<int>? fecha,
    Expression<String>? descripcion,
    Expression<String>? rutaRecibo,
    Expression<int>? tipoTransaccionId,
    Expression<int>? categoriaId,
    Expression<int>? cuentaOrigenId,
    Expression<int>? cuentaDestinoId,
    Expression<int>? transaccionRecurrenteId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monto != null) 'monto': monto,
      if (fecha != null) 'fecha': fecha,
      if (descripcion != null) 'descripcion': descripcion,
      if (rutaRecibo != null) 'ruta_recibo': rutaRecibo,
      if (tipoTransaccionId != null) 'tipo_transaccion_id': tipoTransaccionId,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (cuentaOrigenId != null) 'cuenta_origen_id': cuentaOrigenId,
      if (cuentaDestinoId != null) 'cuenta_destino_id': cuentaDestinoId,
      if (transaccionRecurrenteId != null)
        'transaccion_recurrente_id': transaccionRecurrenteId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TransaccionesCompanion copyWith({
    Value<int>? id,
    Value<int>? monto,
    Value<DateTime>? fecha,
    Value<String?>? descripcion,
    Value<String?>? rutaRecibo,
    Value<int>? tipoTransaccionId,
    Value<int>? categoriaId,
    Value<int?>? cuentaOrigenId,
    Value<int?>? cuentaDestinoId,
    Value<int?>? transaccionRecurrenteId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TransaccionesCompanion(
      id: id ?? this.id,
      monto: monto ?? this.monto,
      fecha: fecha ?? this.fecha,
      descripcion: descripcion ?? this.descripcion,
      rutaRecibo: rutaRecibo ?? this.rutaRecibo,
      tipoTransaccionId: tipoTransaccionId ?? this.tipoTransaccionId,
      categoriaId: categoriaId ?? this.categoriaId,
      cuentaOrigenId: cuentaOrigenId ?? this.cuentaOrigenId,
      cuentaDestinoId: cuentaDestinoId ?? this.cuentaDestinoId,
      transaccionRecurrenteId:
          transaccionRecurrenteId ?? this.transaccionRecurrenteId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<int>(
        $TransaccionesTable.$converterfecha.toSql(fecha.value),
      );
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (rutaRecibo.present) {
      map['ruta_recibo'] = Variable<String>(rutaRecibo.value);
    }
    if (tipoTransaccionId.present) {
      map['tipo_transaccion_id'] = Variable<int>(tipoTransaccionId.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (cuentaOrigenId.present) {
      map['cuenta_origen_id'] = Variable<int>(cuentaOrigenId.value);
    }
    if (cuentaDestinoId.present) {
      map['cuenta_destino_id'] = Variable<int>(cuentaDestinoId.value);
    }
    if (transaccionRecurrenteId.present) {
      map['transaccion_recurrente_id'] = Variable<int>(
        transaccionRecurrenteId.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $TransaccionesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $TransaccionesTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionesCompanion(')
          ..write('id: $id, ')
          ..write('monto: $monto, ')
          ..write('fecha: $fecha, ')
          ..write('descripcion: $descripcion, ')
          ..write('rutaRecibo: $rutaRecibo, ')
          ..write('tipoTransaccionId: $tipoTransaccionId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaOrigenId: $cuentaOrigenId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('transaccionRecurrenteId: $transaccionRecurrenteId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DeudasTable extends Deudas with TableInfo<$DeudasTable, DeudaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeudasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tipoDeudaMeta = const VerificationMeta(
    'tipoDeuda',
  );
  @override
  late final GeneratedColumn<String> tipoDeuda = GeneratedColumn<String>(
    'tipo_deuda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactoMeta = const VerificationMeta(
    'contacto',
  );
  @override
  late final GeneratedColumn<String> contacto = GeneratedColumn<String>(
    'contacto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoInicialMeta = const VerificationMeta(
    'montoInicial',
  );
  @override
  late final GeneratedColumn<int> montoInicial = GeneratedColumn<int>(
    'monto_inicial',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoRestanteMeta = const VerificationMeta(
    'montoRestante',
  );
  @override
  late final GeneratedColumn<int> montoRestante = GeneratedColumn<int>(
    'monto_restante',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> fechaAdquisicion =
      GeneratedColumn<int>(
        'fecha_adquisicion',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DeudasTable.$converterfechaAdquisicion);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> fechaVencimiento =
      GeneratedColumn<int>(
        'fecha_vencimiento',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($DeudasTable.$converterfechaVencimienton);
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVA'),
  );
  static const VerificationMeta _transaccionOrigenIdMeta =
      const VerificationMeta('transaccionOrigenId');
  @override
  late final GeneratedColumn<int> transaccionOrigenId = GeneratedColumn<int>(
    'transaccion_origen_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transacciones (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DeudasTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DeudasTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tipoDeuda,
    contacto,
    montoInicial,
    montoRestante,
    fechaAdquisicion,
    fechaVencimiento,
    descripcion,
    estado,
    transaccionOrigenId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deudas';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeudaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tipo_deuda')) {
      context.handle(
        _tipoDeudaMeta,
        tipoDeuda.isAcceptableOrUnknown(data['tipo_deuda']!, _tipoDeudaMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoDeudaMeta);
    }
    if (data.containsKey('contacto')) {
      context.handle(
        _contactoMeta,
        contacto.isAcceptableOrUnknown(data['contacto']!, _contactoMeta),
      );
    } else if (isInserting) {
      context.missing(_contactoMeta);
    }
    if (data.containsKey('monto_inicial')) {
      context.handle(
        _montoInicialMeta,
        montoInicial.isAcceptableOrUnknown(
          data['monto_inicial']!,
          _montoInicialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoInicialMeta);
    }
    if (data.containsKey('monto_restante')) {
      context.handle(
        _montoRestanteMeta,
        montoRestante.isAcceptableOrUnknown(
          data['monto_restante']!,
          _montoRestanteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoRestanteMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('transaccion_origen_id')) {
      context.handle(
        _transaccionOrigenIdMeta,
        transaccionOrigenId.isAcceptableOrUnknown(
          data['transaccion_origen_id']!,
          _transaccionOrigenIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeudaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeudaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tipoDeuda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_deuda'],
      )!,
      contacto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contacto'],
      )!,
      montoInicial: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_inicial'],
      )!,
      montoRestante: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_restante'],
      )!,
      fechaAdquisicion: $DeudasTable.$converterfechaAdquisicion.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha_adquisicion'],
        )!,
      ),
      fechaVencimiento: $DeudasTable.$converterfechaVencimienton.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha_vencimiento'],
        ),
      ),
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      transaccionOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_origen_id'],
      ),
      createdAt: $DeudasTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $DeudasTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $DeudasTable createAlias(String alias) {
    return $DeudasTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterfechaAdquisicion =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterfechaVencimiento =
      const EpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterfechaVencimienton =
      NullAwareTypeConverter.wrap($converterfechaVencimiento);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class DeudaRow extends DataClass implements Insertable<DeudaRow> {
  final int id;
  final String tipoDeuda;
  final String contacto;
  final int montoInicial;
  final int montoRestante;
  final DateTime fechaAdquisicion;
  final DateTime? fechaVencimiento;
  final String? descripcion;
  final String estado;
  final int? transaccionOrigenId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DeudaRow({
    required this.id,
    required this.tipoDeuda,
    required this.contacto,
    required this.montoInicial,
    required this.montoRestante,
    required this.fechaAdquisicion,
    this.fechaVencimiento,
    this.descripcion,
    required this.estado,
    this.transaccionOrigenId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tipo_deuda'] = Variable<String>(tipoDeuda);
    map['contacto'] = Variable<String>(contacto);
    map['monto_inicial'] = Variable<int>(montoInicial);
    map['monto_restante'] = Variable<int>(montoRestante);
    {
      map['fecha_adquisicion'] = Variable<int>(
        $DeudasTable.$converterfechaAdquisicion.toSql(fechaAdquisicion),
      );
    }
    if (!nullToAbsent || fechaVencimiento != null) {
      map['fecha_vencimiento'] = Variable<int>(
        $DeudasTable.$converterfechaVencimienton.toSql(fechaVencimiento),
      );
    }
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || transaccionOrigenId != null) {
      map['transaccion_origen_id'] = Variable<int>(transaccionOrigenId);
    }
    {
      map['created_at'] = Variable<int>(
        $DeudasTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $DeudasTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  DeudasCompanion toCompanion(bool nullToAbsent) {
    return DeudasCompanion(
      id: Value(id),
      tipoDeuda: Value(tipoDeuda),
      contacto: Value(contacto),
      montoInicial: Value(montoInicial),
      montoRestante: Value(montoRestante),
      fechaAdquisicion: Value(fechaAdquisicion),
      fechaVencimiento: fechaVencimiento == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaVencimiento),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      estado: Value(estado),
      transaccionOrigenId: transaccionOrigenId == null && nullToAbsent
          ? const Value.absent()
          : Value(transaccionOrigenId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DeudaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeudaRow(
      id: serializer.fromJson<int>(json['id']),
      tipoDeuda: serializer.fromJson<String>(json['tipoDeuda']),
      contacto: serializer.fromJson<String>(json['contacto']),
      montoInicial: serializer.fromJson<int>(json['montoInicial']),
      montoRestante: serializer.fromJson<int>(json['montoRestante']),
      fechaAdquisicion: serializer.fromJson<DateTime>(json['fechaAdquisicion']),
      fechaVencimiento: serializer.fromJson<DateTime?>(
        json['fechaVencimiento'],
      ),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      estado: serializer.fromJson<String>(json['estado']),
      transaccionOrigenId: serializer.fromJson<int?>(
        json['transaccionOrigenId'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tipoDeuda': serializer.toJson<String>(tipoDeuda),
      'contacto': serializer.toJson<String>(contacto),
      'montoInicial': serializer.toJson<int>(montoInicial),
      'montoRestante': serializer.toJson<int>(montoRestante),
      'fechaAdquisicion': serializer.toJson<DateTime>(fechaAdquisicion),
      'fechaVencimiento': serializer.toJson<DateTime?>(fechaVencimiento),
      'descripcion': serializer.toJson<String?>(descripcion),
      'estado': serializer.toJson<String>(estado),
      'transaccionOrigenId': serializer.toJson<int?>(transaccionOrigenId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DeudaRow copyWith({
    int? id,
    String? tipoDeuda,
    String? contacto,
    int? montoInicial,
    int? montoRestante,
    DateTime? fechaAdquisicion,
    Value<DateTime?> fechaVencimiento = const Value.absent(),
    Value<String?> descripcion = const Value.absent(),
    String? estado,
    Value<int?> transaccionOrigenId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DeudaRow(
    id: id ?? this.id,
    tipoDeuda: tipoDeuda ?? this.tipoDeuda,
    contacto: contacto ?? this.contacto,
    montoInicial: montoInicial ?? this.montoInicial,
    montoRestante: montoRestante ?? this.montoRestante,
    fechaAdquisicion: fechaAdquisicion ?? this.fechaAdquisicion,
    fechaVencimiento: fechaVencimiento.present
        ? fechaVencimiento.value
        : this.fechaVencimiento,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    estado: estado ?? this.estado,
    transaccionOrigenId: transaccionOrigenId.present
        ? transaccionOrigenId.value
        : this.transaccionOrigenId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DeudaRow copyWithCompanion(DeudasCompanion data) {
    return DeudaRow(
      id: data.id.present ? data.id.value : this.id,
      tipoDeuda: data.tipoDeuda.present ? data.tipoDeuda.value : this.tipoDeuda,
      contacto: data.contacto.present ? data.contacto.value : this.contacto,
      montoInicial: data.montoInicial.present
          ? data.montoInicial.value
          : this.montoInicial,
      montoRestante: data.montoRestante.present
          ? data.montoRestante.value
          : this.montoRestante,
      fechaAdquisicion: data.fechaAdquisicion.present
          ? data.fechaAdquisicion.value
          : this.fechaAdquisicion,
      fechaVencimiento: data.fechaVencimiento.present
          ? data.fechaVencimiento.value
          : this.fechaVencimiento,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      estado: data.estado.present ? data.estado.value : this.estado,
      transaccionOrigenId: data.transaccionOrigenId.present
          ? data.transaccionOrigenId.value
          : this.transaccionOrigenId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeudaRow(')
          ..write('id: $id, ')
          ..write('tipoDeuda: $tipoDeuda, ')
          ..write('contacto: $contacto, ')
          ..write('montoInicial: $montoInicial, ')
          ..write('montoRestante: $montoRestante, ')
          ..write('fechaAdquisicion: $fechaAdquisicion, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado, ')
          ..write('transaccionOrigenId: $transaccionOrigenId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tipoDeuda,
    contacto,
    montoInicial,
    montoRestante,
    fechaAdquisicion,
    fechaVencimiento,
    descripcion,
    estado,
    transaccionOrigenId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeudaRow &&
          other.id == this.id &&
          other.tipoDeuda == this.tipoDeuda &&
          other.contacto == this.contacto &&
          other.montoInicial == this.montoInicial &&
          other.montoRestante == this.montoRestante &&
          other.fechaAdquisicion == this.fechaAdquisicion &&
          other.fechaVencimiento == this.fechaVencimiento &&
          other.descripcion == this.descripcion &&
          other.estado == this.estado &&
          other.transaccionOrigenId == this.transaccionOrigenId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DeudasCompanion extends UpdateCompanion<DeudaRow> {
  final Value<int> id;
  final Value<String> tipoDeuda;
  final Value<String> contacto;
  final Value<int> montoInicial;
  final Value<int> montoRestante;
  final Value<DateTime> fechaAdquisicion;
  final Value<DateTime?> fechaVencimiento;
  final Value<String?> descripcion;
  final Value<String> estado;
  final Value<int?> transaccionOrigenId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DeudasCompanion({
    this.id = const Value.absent(),
    this.tipoDeuda = const Value.absent(),
    this.contacto = const Value.absent(),
    this.montoInicial = const Value.absent(),
    this.montoRestante = const Value.absent(),
    this.fechaAdquisicion = const Value.absent(),
    this.fechaVencimiento = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.transaccionOrigenId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DeudasCompanion.insert({
    this.id = const Value.absent(),
    required String tipoDeuda,
    required String contacto,
    required int montoInicial,
    required int montoRestante,
    required DateTime fechaAdquisicion,
    this.fechaVencimiento = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.transaccionOrigenId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : tipoDeuda = Value(tipoDeuda),
       contacto = Value(contacto),
       montoInicial = Value(montoInicial),
       montoRestante = Value(montoRestante),
       fechaAdquisicion = Value(fechaAdquisicion),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DeudaRow> custom({
    Expression<int>? id,
    Expression<String>? tipoDeuda,
    Expression<String>? contacto,
    Expression<int>? montoInicial,
    Expression<int>? montoRestante,
    Expression<int>? fechaAdquisicion,
    Expression<int>? fechaVencimiento,
    Expression<String>? descripcion,
    Expression<String>? estado,
    Expression<int>? transaccionOrigenId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tipoDeuda != null) 'tipo_deuda': tipoDeuda,
      if (contacto != null) 'contacto': contacto,
      if (montoInicial != null) 'monto_inicial': montoInicial,
      if (montoRestante != null) 'monto_restante': montoRestante,
      if (fechaAdquisicion != null) 'fecha_adquisicion': fechaAdquisicion,
      if (fechaVencimiento != null) 'fecha_vencimiento': fechaVencimiento,
      if (descripcion != null) 'descripcion': descripcion,
      if (estado != null) 'estado': estado,
      if (transaccionOrigenId != null)
        'transaccion_origen_id': transaccionOrigenId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DeudasCompanion copyWith({
    Value<int>? id,
    Value<String>? tipoDeuda,
    Value<String>? contacto,
    Value<int>? montoInicial,
    Value<int>? montoRestante,
    Value<DateTime>? fechaAdquisicion,
    Value<DateTime?>? fechaVencimiento,
    Value<String?>? descripcion,
    Value<String>? estado,
    Value<int?>? transaccionOrigenId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DeudasCompanion(
      id: id ?? this.id,
      tipoDeuda: tipoDeuda ?? this.tipoDeuda,
      contacto: contacto ?? this.contacto,
      montoInicial: montoInicial ?? this.montoInicial,
      montoRestante: montoRestante ?? this.montoRestante,
      fechaAdquisicion: fechaAdquisicion ?? this.fechaAdquisicion,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      descripcion: descripcion ?? this.descripcion,
      estado: estado ?? this.estado,
      transaccionOrigenId: transaccionOrigenId ?? this.transaccionOrigenId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tipoDeuda.present) {
      map['tipo_deuda'] = Variable<String>(tipoDeuda.value);
    }
    if (contacto.present) {
      map['contacto'] = Variable<String>(contacto.value);
    }
    if (montoInicial.present) {
      map['monto_inicial'] = Variable<int>(montoInicial.value);
    }
    if (montoRestante.present) {
      map['monto_restante'] = Variable<int>(montoRestante.value);
    }
    if (fechaAdquisicion.present) {
      map['fecha_adquisicion'] = Variable<int>(
        $DeudasTable.$converterfechaAdquisicion.toSql(fechaAdquisicion.value),
      );
    }
    if (fechaVencimiento.present) {
      map['fecha_vencimiento'] = Variable<int>(
        $DeudasTable.$converterfechaVencimienton.toSql(fechaVencimiento.value),
      );
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (transaccionOrigenId.present) {
      map['transaccion_origen_id'] = Variable<int>(transaccionOrigenId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $DeudasTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $DeudasTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeudasCompanion(')
          ..write('id: $id, ')
          ..write('tipoDeuda: $tipoDeuda, ')
          ..write('contacto: $contacto, ')
          ..write('montoInicial: $montoInicial, ')
          ..write('montoRestante: $montoRestante, ')
          ..write('fechaAdquisicion: $fechaAdquisicion, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado, ')
          ..write('transaccionOrigenId: $transaccionOrigenId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransaccionesRecurrentesTable extends TransaccionesRecurrentes
    with TableInfo<$TransaccionesRecurrentesTable, TransaccionRecurrenteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionesRecurrentesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoTransaccionIdMeta = const VerificationMeta(
    'tipoTransaccionId',
  );
  @override
  late final GeneratedColumn<int> tipoTransaccionId = GeneratedColumn<int>(
    'tipo_transaccion_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tipos_transaccion (id)',
    ),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _cuentaOrigenIdMeta = const VerificationMeta(
    'cuentaOrigenId',
  );
  @override
  late final GeneratedColumn<int> cuentaOrigenId = GeneratedColumn<int>(
    'cuenta_origen_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _cuentaDestinoIdMeta = const VerificationMeta(
    'cuentaDestinoId',
  );
  @override
  late final GeneratedColumn<int> cuentaDestinoId = GeneratedColumn<int>(
    'cuenta_destino_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _metaIdMeta = const VerificationMeta('metaId');
  @override
  late final GeneratedColumn<int> metaId = GeneratedColumn<int>(
    'meta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES metas_ahorro (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _deudaIdMeta = const VerificationMeta(
    'deudaId',
  );
  @override
  late final GeneratedColumn<int> deudaId = GeneratedColumn<int>(
    'deuda_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deudas (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _frecuenciaMeta = const VerificationMeta(
    'frecuencia',
  );
  @override
  late final GeneratedColumn<String> frecuencia = GeneratedColumn<String>(
    'frecuencia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> fechaInicio =
      GeneratedColumn<int>(
        'fecha_inicio',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $TransaccionesRecurrentesTable.$converterfechaInicio,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int>
  fechaProximaEjecucion =
      GeneratedColumn<int>(
        'fecha_proxima_ejecucion',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $TransaccionesRecurrentesTable.$converterfechaProximaEjecucion,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> fechaFin =
      GeneratedColumn<int>(
        'fecha_fin',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $TransaccionesRecurrentesTable.$converterfechaFinn,
      );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVA'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $TransaccionesRecurrentesTable.$convertercreatedAt,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $TransaccionesRecurrentesTable.$converterupdatedAt,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monto,
    descripcion,
    tipoTransaccionId,
    categoriaId,
    cuentaOrigenId,
    cuentaDestinoId,
    metaId,
    deudaId,
    frecuencia,
    fechaInicio,
    fechaProximaEjecucion,
    fechaFin,
    estado,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transacciones_recurrentes';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaccionRecurrenteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('tipo_transaccion_id')) {
      context.handle(
        _tipoTransaccionIdMeta,
        tipoTransaccionId.isAcceptableOrUnknown(
          data['tipo_transaccion_id']!,
          _tipoTransaccionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoTransaccionIdMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('cuenta_origen_id')) {
      context.handle(
        _cuentaOrigenIdMeta,
        cuentaOrigenId.isAcceptableOrUnknown(
          data['cuenta_origen_id']!,
          _cuentaOrigenIdMeta,
        ),
      );
    }
    if (data.containsKey('cuenta_destino_id')) {
      context.handle(
        _cuentaDestinoIdMeta,
        cuentaDestinoId.isAcceptableOrUnknown(
          data['cuenta_destino_id']!,
          _cuentaDestinoIdMeta,
        ),
      );
    }
    if (data.containsKey('meta_id')) {
      context.handle(
        _metaIdMeta,
        metaId.isAcceptableOrUnknown(data['meta_id']!, _metaIdMeta),
      );
    }
    if (data.containsKey('deuda_id')) {
      context.handle(
        _deudaIdMeta,
        deudaId.isAcceptableOrUnknown(data['deuda_id']!, _deudaIdMeta),
      );
    }
    if (data.containsKey('frecuencia')) {
      context.handle(
        _frecuenciaMeta,
        frecuencia.isAcceptableOrUnknown(data['frecuencia']!, _frecuenciaMeta),
      );
    } else if (isInserting) {
      context.missing(_frecuenciaMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaccionRecurrenteRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaccionRecurrenteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      tipoTransaccionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo_transaccion_id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      cuentaOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_origen_id'],
      ),
      cuentaDestinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_destino_id'],
      ),
      metaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meta_id'],
      ),
      deudaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deuda_id'],
      ),
      frecuencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frecuencia'],
      )!,
      fechaInicio: $TransaccionesRecurrentesTable.$converterfechaInicio.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha_inicio'],
        )!,
      ),
      fechaProximaEjecucion: $TransaccionesRecurrentesTable
          .$converterfechaProximaEjecucion
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}fecha_proxima_ejecucion'],
            )!,
          ),
      fechaFin: $TransaccionesRecurrentesTable.$converterfechaFinn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fecha_fin'],
        ),
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      createdAt: $TransaccionesRecurrentesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $TransaccionesRecurrentesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $TransaccionesRecurrentesTable createAlias(String alias) {
    return $TransaccionesRecurrentesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterfechaInicio =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterfechaProximaEjecucion =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterfechaFin =
      const EpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterfechaFinn =
      NullAwareTypeConverter.wrap($converterfechaFin);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class TransaccionRecurrenteRow extends DataClass
    implements Insertable<TransaccionRecurrenteRow> {
  final int id;
  final int monto;
  final String? descripcion;
  final int tipoTransaccionId;
  final int categoriaId;
  final int? cuentaOrigenId;
  final int? cuentaDestinoId;
  final int? metaId;
  final int? deudaId;
  final String frecuencia;
  final DateTime fechaInicio;
  final DateTime fechaProximaEjecucion;
  final DateTime? fechaFin;
  final String estado;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TransaccionRecurrenteRow({
    required this.id,
    required this.monto,
    this.descripcion,
    required this.tipoTransaccionId,
    required this.categoriaId,
    this.cuentaOrigenId,
    this.cuentaDestinoId,
    this.metaId,
    this.deudaId,
    required this.frecuencia,
    required this.fechaInicio,
    required this.fechaProximaEjecucion,
    this.fechaFin,
    required this.estado,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['tipo_transaccion_id'] = Variable<int>(tipoTransaccionId);
    map['categoria_id'] = Variable<int>(categoriaId);
    if (!nullToAbsent || cuentaOrigenId != null) {
      map['cuenta_origen_id'] = Variable<int>(cuentaOrigenId);
    }
    if (!nullToAbsent || cuentaDestinoId != null) {
      map['cuenta_destino_id'] = Variable<int>(cuentaDestinoId);
    }
    if (!nullToAbsent || metaId != null) {
      map['meta_id'] = Variable<int>(metaId);
    }
    if (!nullToAbsent || deudaId != null) {
      map['deuda_id'] = Variable<int>(deudaId);
    }
    map['frecuencia'] = Variable<String>(frecuencia);
    {
      map['fecha_inicio'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaInicio.toSql(fechaInicio),
      );
    }
    {
      map['fecha_proxima_ejecucion'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaProximaEjecucion.toSql(
          fechaProximaEjecucion,
        ),
      );
    }
    if (!nullToAbsent || fechaFin != null) {
      map['fecha_fin'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaFinn.toSql(fechaFin),
      );
    }
    map['estado'] = Variable<String>(estado);
    {
      map['created_at'] = Variable<int>(
        $TransaccionesRecurrentesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  TransaccionesRecurrentesCompanion toCompanion(bool nullToAbsent) {
    return TransaccionesRecurrentesCompanion(
      id: Value(id),
      monto: Value(monto),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      tipoTransaccionId: Value(tipoTransaccionId),
      categoriaId: Value(categoriaId),
      cuentaOrigenId: cuentaOrigenId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaOrigenId),
      cuentaDestinoId: cuentaDestinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaDestinoId),
      metaId: metaId == null && nullToAbsent
          ? const Value.absent()
          : Value(metaId),
      deudaId: deudaId == null && nullToAbsent
          ? const Value.absent()
          : Value(deudaId),
      frecuencia: Value(frecuencia),
      fechaInicio: Value(fechaInicio),
      fechaProximaEjecucion: Value(fechaProximaEjecucion),
      fechaFin: fechaFin == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaFin),
      estado: Value(estado),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TransaccionRecurrenteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaccionRecurrenteRow(
      id: serializer.fromJson<int>(json['id']),
      monto: serializer.fromJson<int>(json['monto']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      tipoTransaccionId: serializer.fromJson<int>(json['tipoTransaccionId']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      cuentaOrigenId: serializer.fromJson<int?>(json['cuentaOrigenId']),
      cuentaDestinoId: serializer.fromJson<int?>(json['cuentaDestinoId']),
      metaId: serializer.fromJson<int?>(json['metaId']),
      deudaId: serializer.fromJson<int?>(json['deudaId']),
      frecuencia: serializer.fromJson<String>(json['frecuencia']),
      fechaInicio: serializer.fromJson<DateTime>(json['fechaInicio']),
      fechaProximaEjecucion: serializer.fromJson<DateTime>(
        json['fechaProximaEjecucion'],
      ),
      fechaFin: serializer.fromJson<DateTime?>(json['fechaFin']),
      estado: serializer.fromJson<String>(json['estado']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monto': serializer.toJson<int>(monto),
      'descripcion': serializer.toJson<String?>(descripcion),
      'tipoTransaccionId': serializer.toJson<int>(tipoTransaccionId),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'cuentaOrigenId': serializer.toJson<int?>(cuentaOrigenId),
      'cuentaDestinoId': serializer.toJson<int?>(cuentaDestinoId),
      'metaId': serializer.toJson<int?>(metaId),
      'deudaId': serializer.toJson<int?>(deudaId),
      'frecuencia': serializer.toJson<String>(frecuencia),
      'fechaInicio': serializer.toJson<DateTime>(fechaInicio),
      'fechaProximaEjecucion': serializer.toJson<DateTime>(
        fechaProximaEjecucion,
      ),
      'fechaFin': serializer.toJson<DateTime?>(fechaFin),
      'estado': serializer.toJson<String>(estado),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TransaccionRecurrenteRow copyWith({
    int? id,
    int? monto,
    Value<String?> descripcion = const Value.absent(),
    int? tipoTransaccionId,
    int? categoriaId,
    Value<int?> cuentaOrigenId = const Value.absent(),
    Value<int?> cuentaDestinoId = const Value.absent(),
    Value<int?> metaId = const Value.absent(),
    Value<int?> deudaId = const Value.absent(),
    String? frecuencia,
    DateTime? fechaInicio,
    DateTime? fechaProximaEjecucion,
    Value<DateTime?> fechaFin = const Value.absent(),
    String? estado,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TransaccionRecurrenteRow(
    id: id ?? this.id,
    monto: monto ?? this.monto,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    tipoTransaccionId: tipoTransaccionId ?? this.tipoTransaccionId,
    categoriaId: categoriaId ?? this.categoriaId,
    cuentaOrigenId: cuentaOrigenId.present
        ? cuentaOrigenId.value
        : this.cuentaOrigenId,
    cuentaDestinoId: cuentaDestinoId.present
        ? cuentaDestinoId.value
        : this.cuentaDestinoId,
    metaId: metaId.present ? metaId.value : this.metaId,
    deudaId: deudaId.present ? deudaId.value : this.deudaId,
    frecuencia: frecuencia ?? this.frecuencia,
    fechaInicio: fechaInicio ?? this.fechaInicio,
    fechaProximaEjecucion: fechaProximaEjecucion ?? this.fechaProximaEjecucion,
    fechaFin: fechaFin.present ? fechaFin.value : this.fechaFin,
    estado: estado ?? this.estado,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TransaccionRecurrenteRow copyWithCompanion(
    TransaccionesRecurrentesCompanion data,
  ) {
    return TransaccionRecurrenteRow(
      id: data.id.present ? data.id.value : this.id,
      monto: data.monto.present ? data.monto.value : this.monto,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      tipoTransaccionId: data.tipoTransaccionId.present
          ? data.tipoTransaccionId.value
          : this.tipoTransaccionId,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      cuentaOrigenId: data.cuentaOrigenId.present
          ? data.cuentaOrigenId.value
          : this.cuentaOrigenId,
      cuentaDestinoId: data.cuentaDestinoId.present
          ? data.cuentaDestinoId.value
          : this.cuentaDestinoId,
      metaId: data.metaId.present ? data.metaId.value : this.metaId,
      deudaId: data.deudaId.present ? data.deudaId.value : this.deudaId,
      frecuencia: data.frecuencia.present
          ? data.frecuencia.value
          : this.frecuencia,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
      fechaProximaEjecucion: data.fechaProximaEjecucion.present
          ? data.fechaProximaEjecucion.value
          : this.fechaProximaEjecucion,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      estado: data.estado.present ? data.estado.value : this.estado,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionRecurrenteRow(')
          ..write('id: $id, ')
          ..write('monto: $monto, ')
          ..write('descripcion: $descripcion, ')
          ..write('tipoTransaccionId: $tipoTransaccionId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaOrigenId: $cuentaOrigenId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('metaId: $metaId, ')
          ..write('deudaId: $deudaId, ')
          ..write('frecuencia: $frecuencia, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaProximaEjecucion: $fechaProximaEjecucion, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('estado: $estado, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    monto,
    descripcion,
    tipoTransaccionId,
    categoriaId,
    cuentaOrigenId,
    cuentaDestinoId,
    metaId,
    deudaId,
    frecuencia,
    fechaInicio,
    fechaProximaEjecucion,
    fechaFin,
    estado,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaccionRecurrenteRow &&
          other.id == this.id &&
          other.monto == this.monto &&
          other.descripcion == this.descripcion &&
          other.tipoTransaccionId == this.tipoTransaccionId &&
          other.categoriaId == this.categoriaId &&
          other.cuentaOrigenId == this.cuentaOrigenId &&
          other.cuentaDestinoId == this.cuentaDestinoId &&
          other.metaId == this.metaId &&
          other.deudaId == this.deudaId &&
          other.frecuencia == this.frecuencia &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaProximaEjecucion == this.fechaProximaEjecucion &&
          other.fechaFin == this.fechaFin &&
          other.estado == this.estado &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransaccionesRecurrentesCompanion
    extends UpdateCompanion<TransaccionRecurrenteRow> {
  final Value<int> id;
  final Value<int> monto;
  final Value<String?> descripcion;
  final Value<int> tipoTransaccionId;
  final Value<int> categoriaId;
  final Value<int?> cuentaOrigenId;
  final Value<int?> cuentaDestinoId;
  final Value<int?> metaId;
  final Value<int?> deudaId;
  final Value<String> frecuencia;
  final Value<DateTime> fechaInicio;
  final Value<DateTime> fechaProximaEjecucion;
  final Value<DateTime?> fechaFin;
  final Value<String> estado;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TransaccionesRecurrentesCompanion({
    this.id = const Value.absent(),
    this.monto = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.tipoTransaccionId = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.cuentaOrigenId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.metaId = const Value.absent(),
    this.deudaId = const Value.absent(),
    this.frecuencia = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaProximaEjecucion = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.estado = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TransaccionesRecurrentesCompanion.insert({
    this.id = const Value.absent(),
    required int monto,
    this.descripcion = const Value.absent(),
    required int tipoTransaccionId,
    required int categoriaId,
    this.cuentaOrigenId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.metaId = const Value.absent(),
    this.deudaId = const Value.absent(),
    required String frecuencia,
    required DateTime fechaInicio,
    required DateTime fechaProximaEjecucion,
    this.fechaFin = const Value.absent(),
    this.estado = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : monto = Value(monto),
       tipoTransaccionId = Value(tipoTransaccionId),
       categoriaId = Value(categoriaId),
       frecuencia = Value(frecuencia),
       fechaInicio = Value(fechaInicio),
       fechaProximaEjecucion = Value(fechaProximaEjecucion),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TransaccionRecurrenteRow> custom({
    Expression<int>? id,
    Expression<int>? monto,
    Expression<String>? descripcion,
    Expression<int>? tipoTransaccionId,
    Expression<int>? categoriaId,
    Expression<int>? cuentaOrigenId,
    Expression<int>? cuentaDestinoId,
    Expression<int>? metaId,
    Expression<int>? deudaId,
    Expression<String>? frecuencia,
    Expression<int>? fechaInicio,
    Expression<int>? fechaProximaEjecucion,
    Expression<int>? fechaFin,
    Expression<String>? estado,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monto != null) 'monto': monto,
      if (descripcion != null) 'descripcion': descripcion,
      if (tipoTransaccionId != null) 'tipo_transaccion_id': tipoTransaccionId,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (cuentaOrigenId != null) 'cuenta_origen_id': cuentaOrigenId,
      if (cuentaDestinoId != null) 'cuenta_destino_id': cuentaDestinoId,
      if (metaId != null) 'meta_id': metaId,
      if (deudaId != null) 'deuda_id': deudaId,
      if (frecuencia != null) 'frecuencia': frecuencia,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaProximaEjecucion != null)
        'fecha_proxima_ejecucion': fechaProximaEjecucion,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (estado != null) 'estado': estado,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TransaccionesRecurrentesCompanion copyWith({
    Value<int>? id,
    Value<int>? monto,
    Value<String?>? descripcion,
    Value<int>? tipoTransaccionId,
    Value<int>? categoriaId,
    Value<int?>? cuentaOrigenId,
    Value<int?>? cuentaDestinoId,
    Value<int?>? metaId,
    Value<int?>? deudaId,
    Value<String>? frecuencia,
    Value<DateTime>? fechaInicio,
    Value<DateTime>? fechaProximaEjecucion,
    Value<DateTime?>? fechaFin,
    Value<String>? estado,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TransaccionesRecurrentesCompanion(
      id: id ?? this.id,
      monto: monto ?? this.monto,
      descripcion: descripcion ?? this.descripcion,
      tipoTransaccionId: tipoTransaccionId ?? this.tipoTransaccionId,
      categoriaId: categoriaId ?? this.categoriaId,
      cuentaOrigenId: cuentaOrigenId ?? this.cuentaOrigenId,
      cuentaDestinoId: cuentaDestinoId ?? this.cuentaDestinoId,
      metaId: metaId ?? this.metaId,
      deudaId: deudaId ?? this.deudaId,
      frecuencia: frecuencia ?? this.frecuencia,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaProximaEjecucion:
          fechaProximaEjecucion ?? this.fechaProximaEjecucion,
      fechaFin: fechaFin ?? this.fechaFin,
      estado: estado ?? this.estado,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (tipoTransaccionId.present) {
      map['tipo_transaccion_id'] = Variable<int>(tipoTransaccionId.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (cuentaOrigenId.present) {
      map['cuenta_origen_id'] = Variable<int>(cuentaOrigenId.value);
    }
    if (cuentaDestinoId.present) {
      map['cuenta_destino_id'] = Variable<int>(cuentaDestinoId.value);
    }
    if (metaId.present) {
      map['meta_id'] = Variable<int>(metaId.value);
    }
    if (deudaId.present) {
      map['deuda_id'] = Variable<int>(deudaId.value);
    }
    if (frecuencia.present) {
      map['frecuencia'] = Variable<String>(frecuencia.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaInicio.toSql(
          fechaInicio.value,
        ),
      );
    }
    if (fechaProximaEjecucion.present) {
      map['fecha_proxima_ejecucion'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaProximaEjecucion.toSql(
          fechaProximaEjecucion.value,
        ),
      );
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterfechaFinn.toSql(
          fechaFin.value,
        ),
      );
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $TransaccionesRecurrentesTable.$convertercreatedAt.toSql(
          createdAt.value,
        ),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $TransaccionesRecurrentesTable.$converterupdatedAt.toSql(
          updatedAt.value,
        ),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionesRecurrentesCompanion(')
          ..write('id: $id, ')
          ..write('monto: $monto, ')
          ..write('descripcion: $descripcion, ')
          ..write('tipoTransaccionId: $tipoTransaccionId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaOrigenId: $cuentaOrigenId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('metaId: $metaId, ')
          ..write('deudaId: $deudaId, ')
          ..write('frecuencia: $frecuencia, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaProximaEjecucion: $fechaProximaEjecucion, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('estado: $estado, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PresupuestosTable extends Presupuestos
    with TableInfo<$PresupuestosTable, PresupuestoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PresupuestosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _mesMeta = const VerificationMeta('mes');
  @override
  late final GeneratedColumn<int> mes = GeneratedColumn<int>(
    'mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anioMeta = const VerificationMeta('anio');
  @override
  late final GeneratedColumn<int> anio = GeneratedColumn<int>(
    'anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoLimiteMeta = const VerificationMeta(
    'montoLimite',
  );
  @override
  late final GeneratedColumn<int> montoLimite = GeneratedColumn<int>(
    'monto_limite',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alerta80EnviadaMeta = const VerificationMeta(
    'alerta80Enviada',
  );
  @override
  late final GeneratedColumn<bool> alerta80Enviada = GeneratedColumn<bool>(
    'alerta80_enviada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerta80_enviada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _alerta100EnviadaMeta = const VerificationMeta(
    'alerta100Enviada',
  );
  @override
  late final GeneratedColumn<bool> alerta100Enviada = GeneratedColumn<bool>(
    'alerta100_enviada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerta100_enviada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _heredadoDeIdMeta = const VerificationMeta(
    'heredadoDeId',
  );
  @override
  late final GeneratedColumn<int> heredadoDeId = GeneratedColumn<int>(
    'heredado_de_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES presupuestos (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PresupuestosTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PresupuestosTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoriaId,
    mes,
    anio,
    montoLimite,
    alerta80Enviada,
    alerta100Enviada,
    heredadoDeId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'presupuestos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PresupuestoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('mes')) {
      context.handle(
        _mesMeta,
        mes.isAcceptableOrUnknown(data['mes']!, _mesMeta),
      );
    } else if (isInserting) {
      context.missing(_mesMeta);
    }
    if (data.containsKey('anio')) {
      context.handle(
        _anioMeta,
        anio.isAcceptableOrUnknown(data['anio']!, _anioMeta),
      );
    } else if (isInserting) {
      context.missing(_anioMeta);
    }
    if (data.containsKey('monto_limite')) {
      context.handle(
        _montoLimiteMeta,
        montoLimite.isAcceptableOrUnknown(
          data['monto_limite']!,
          _montoLimiteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoLimiteMeta);
    }
    if (data.containsKey('alerta80_enviada')) {
      context.handle(
        _alerta80EnviadaMeta,
        alerta80Enviada.isAcceptableOrUnknown(
          data['alerta80_enviada']!,
          _alerta80EnviadaMeta,
        ),
      );
    }
    if (data.containsKey('alerta100_enviada')) {
      context.handle(
        _alerta100EnviadaMeta,
        alerta100Enviada.isAcceptableOrUnknown(
          data['alerta100_enviada']!,
          _alerta100EnviadaMeta,
        ),
      );
    }
    if (data.containsKey('heredado_de_id')) {
      context.handle(
        _heredadoDeIdMeta,
        heredadoDeId.isAcceptableOrUnknown(
          data['heredado_de_id']!,
          _heredadoDeIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {categoriaId, mes, anio},
  ];
  @override
  PresupuestoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PresupuestoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      mes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mes'],
      )!,
      anio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anio'],
      )!,
      montoLimite: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_limite'],
      )!,
      alerta80Enviada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerta80_enviada'],
      )!,
      alerta100Enviada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerta100_enviada'],
      )!,
      heredadoDeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}heredado_de_id'],
      ),
      createdAt: $PresupuestosTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $PresupuestosTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $PresupuestosTable createAlias(String alias) {
    return $PresupuestosTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const EpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const EpochMillisConverter();
}

class PresupuestoRow extends DataClass implements Insertable<PresupuestoRow> {
  final int id;
  final int categoriaId;
  final int mes;
  final int anio;
  final int montoLimite;
  final bool alerta80Enviada;
  final bool alerta100Enviada;
  final int? heredadoDeId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PresupuestoRow({
    required this.id,
    required this.categoriaId,
    required this.mes,
    required this.anio,
    required this.montoLimite,
    required this.alerta80Enviada,
    required this.alerta100Enviada,
    this.heredadoDeId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['categoria_id'] = Variable<int>(categoriaId);
    map['mes'] = Variable<int>(mes);
    map['anio'] = Variable<int>(anio);
    map['monto_limite'] = Variable<int>(montoLimite);
    map['alerta80_enviada'] = Variable<bool>(alerta80Enviada);
    map['alerta100_enviada'] = Variable<bool>(alerta100Enviada);
    if (!nullToAbsent || heredadoDeId != null) {
      map['heredado_de_id'] = Variable<int>(heredadoDeId);
    }
    {
      map['created_at'] = Variable<int>(
        $PresupuestosTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $PresupuestosTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  PresupuestosCompanion toCompanion(bool nullToAbsent) {
    return PresupuestosCompanion(
      id: Value(id),
      categoriaId: Value(categoriaId),
      mes: Value(mes),
      anio: Value(anio),
      montoLimite: Value(montoLimite),
      alerta80Enviada: Value(alerta80Enviada),
      alerta100Enviada: Value(alerta100Enviada),
      heredadoDeId: heredadoDeId == null && nullToAbsent
          ? const Value.absent()
          : Value(heredadoDeId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PresupuestoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PresupuestoRow(
      id: serializer.fromJson<int>(json['id']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      mes: serializer.fromJson<int>(json['mes']),
      anio: serializer.fromJson<int>(json['anio']),
      montoLimite: serializer.fromJson<int>(json['montoLimite']),
      alerta80Enviada: serializer.fromJson<bool>(json['alerta80Enviada']),
      alerta100Enviada: serializer.fromJson<bool>(json['alerta100Enviada']),
      heredadoDeId: serializer.fromJson<int?>(json['heredadoDeId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'mes': serializer.toJson<int>(mes),
      'anio': serializer.toJson<int>(anio),
      'montoLimite': serializer.toJson<int>(montoLimite),
      'alerta80Enviada': serializer.toJson<bool>(alerta80Enviada),
      'alerta100Enviada': serializer.toJson<bool>(alerta100Enviada),
      'heredadoDeId': serializer.toJson<int?>(heredadoDeId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PresupuestoRow copyWith({
    int? id,
    int? categoriaId,
    int? mes,
    int? anio,
    int? montoLimite,
    bool? alerta80Enviada,
    bool? alerta100Enviada,
    Value<int?> heredadoDeId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PresupuestoRow(
    id: id ?? this.id,
    categoriaId: categoriaId ?? this.categoriaId,
    mes: mes ?? this.mes,
    anio: anio ?? this.anio,
    montoLimite: montoLimite ?? this.montoLimite,
    alerta80Enviada: alerta80Enviada ?? this.alerta80Enviada,
    alerta100Enviada: alerta100Enviada ?? this.alerta100Enviada,
    heredadoDeId: heredadoDeId.present ? heredadoDeId.value : this.heredadoDeId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PresupuestoRow copyWithCompanion(PresupuestosCompanion data) {
    return PresupuestoRow(
      id: data.id.present ? data.id.value : this.id,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      mes: data.mes.present ? data.mes.value : this.mes,
      anio: data.anio.present ? data.anio.value : this.anio,
      montoLimite: data.montoLimite.present
          ? data.montoLimite.value
          : this.montoLimite,
      alerta80Enviada: data.alerta80Enviada.present
          ? data.alerta80Enviada.value
          : this.alerta80Enviada,
      alerta100Enviada: data.alerta100Enviada.present
          ? data.alerta100Enviada.value
          : this.alerta100Enviada,
      heredadoDeId: data.heredadoDeId.present
          ? data.heredadoDeId.value
          : this.heredadoDeId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PresupuestoRow(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('mes: $mes, ')
          ..write('anio: $anio, ')
          ..write('montoLimite: $montoLimite, ')
          ..write('alerta80Enviada: $alerta80Enviada, ')
          ..write('alerta100Enviada: $alerta100Enviada, ')
          ..write('heredadoDeId: $heredadoDeId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoriaId,
    mes,
    anio,
    montoLimite,
    alerta80Enviada,
    alerta100Enviada,
    heredadoDeId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PresupuestoRow &&
          other.id == this.id &&
          other.categoriaId == this.categoriaId &&
          other.mes == this.mes &&
          other.anio == this.anio &&
          other.montoLimite == this.montoLimite &&
          other.alerta80Enviada == this.alerta80Enviada &&
          other.alerta100Enviada == this.alerta100Enviada &&
          other.heredadoDeId == this.heredadoDeId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PresupuestosCompanion extends UpdateCompanion<PresupuestoRow> {
  final Value<int> id;
  final Value<int> categoriaId;
  final Value<int> mes;
  final Value<int> anio;
  final Value<int> montoLimite;
  final Value<bool> alerta80Enviada;
  final Value<bool> alerta100Enviada;
  final Value<int?> heredadoDeId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PresupuestosCompanion({
    this.id = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.mes = const Value.absent(),
    this.anio = const Value.absent(),
    this.montoLimite = const Value.absent(),
    this.alerta80Enviada = const Value.absent(),
    this.alerta100Enviada = const Value.absent(),
    this.heredadoDeId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PresupuestosCompanion.insert({
    this.id = const Value.absent(),
    required int categoriaId,
    required int mes,
    required int anio,
    required int montoLimite,
    this.alerta80Enviada = const Value.absent(),
    this.alerta100Enviada = const Value.absent(),
    this.heredadoDeId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : categoriaId = Value(categoriaId),
       mes = Value(mes),
       anio = Value(anio),
       montoLimite = Value(montoLimite),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PresupuestoRow> custom({
    Expression<int>? id,
    Expression<int>? categoriaId,
    Expression<int>? mes,
    Expression<int>? anio,
    Expression<int>? montoLimite,
    Expression<bool>? alerta80Enviada,
    Expression<bool>? alerta100Enviada,
    Expression<int>? heredadoDeId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (mes != null) 'mes': mes,
      if (anio != null) 'anio': anio,
      if (montoLimite != null) 'monto_limite': montoLimite,
      if (alerta80Enviada != null) 'alerta80_enviada': alerta80Enviada,
      if (alerta100Enviada != null) 'alerta100_enviada': alerta100Enviada,
      if (heredadoDeId != null) 'heredado_de_id': heredadoDeId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PresupuestosCompanion copyWith({
    Value<int>? id,
    Value<int>? categoriaId,
    Value<int>? mes,
    Value<int>? anio,
    Value<int>? montoLimite,
    Value<bool>? alerta80Enviada,
    Value<bool>? alerta100Enviada,
    Value<int?>? heredadoDeId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PresupuestosCompanion(
      id: id ?? this.id,
      categoriaId: categoriaId ?? this.categoriaId,
      mes: mes ?? this.mes,
      anio: anio ?? this.anio,
      montoLimite: montoLimite ?? this.montoLimite,
      alerta80Enviada: alerta80Enviada ?? this.alerta80Enviada,
      alerta100Enviada: alerta100Enviada ?? this.alerta100Enviada,
      heredadoDeId: heredadoDeId ?? this.heredadoDeId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (mes.present) {
      map['mes'] = Variable<int>(mes.value);
    }
    if (anio.present) {
      map['anio'] = Variable<int>(anio.value);
    }
    if (montoLimite.present) {
      map['monto_limite'] = Variable<int>(montoLimite.value);
    }
    if (alerta80Enviada.present) {
      map['alerta80_enviada'] = Variable<bool>(alerta80Enviada.value);
    }
    if (alerta100Enviada.present) {
      map['alerta100_enviada'] = Variable<bool>(alerta100Enviada.value);
    }
    if (heredadoDeId.present) {
      map['heredado_de_id'] = Variable<int>(heredadoDeId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $PresupuestosTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $PresupuestosTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PresupuestosCompanion(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('mes: $mes, ')
          ..write('anio: $anio, ')
          ..write('montoLimite: $montoLimite, ')
          ..write('alerta80Enviada: $alerta80Enviada, ')
          ..write('alerta100Enviada: $alerta100Enviada, ')
          ..write('heredadoDeId: $heredadoDeId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AportesMetaTable extends AportesMeta
    with TableInfo<$AportesMetaTable, AporteMetaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AportesMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _transaccionIdMeta = const VerificationMeta(
    'transaccionId',
  );
  @override
  late final GeneratedColumn<int> transaccionId = GeneratedColumn<int>(
    'transaccion_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES transacciones (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _metaIdMeta = const VerificationMeta('metaId');
  @override
  late final GeneratedColumn<int> metaId = GeneratedColumn<int>(
    'meta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES metas_ahorro (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, transaccionId, metaId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aportes_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AporteMetaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaccion_id')) {
      context.handle(
        _transaccionIdMeta,
        transaccionId.isAcceptableOrUnknown(
          data['transaccion_id']!,
          _transaccionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaccionIdMeta);
    }
    if (data.containsKey('meta_id')) {
      context.handle(
        _metaIdMeta,
        metaId.isAcceptableOrUnknown(data['meta_id']!, _metaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_metaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AporteMetaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AporteMetaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transaccionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_id'],
      )!,
      metaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meta_id'],
      )!,
    );
  }

  @override
  $AportesMetaTable createAlias(String alias) {
    return $AportesMetaTable(attachedDatabase, alias);
  }
}

class AporteMetaRow extends DataClass implements Insertable<AporteMetaRow> {
  final int id;
  final int transaccionId;
  final int metaId;
  const AporteMetaRow({
    required this.id,
    required this.transaccionId,
    required this.metaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaccion_id'] = Variable<int>(transaccionId);
    map['meta_id'] = Variable<int>(metaId);
    return map;
  }

  AportesMetaCompanion toCompanion(bool nullToAbsent) {
    return AportesMetaCompanion(
      id: Value(id),
      transaccionId: Value(transaccionId),
      metaId: Value(metaId),
    );
  }

  factory AporteMetaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AporteMetaRow(
      id: serializer.fromJson<int>(json['id']),
      transaccionId: serializer.fromJson<int>(json['transaccionId']),
      metaId: serializer.fromJson<int>(json['metaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaccionId': serializer.toJson<int>(transaccionId),
      'metaId': serializer.toJson<int>(metaId),
    };
  }

  AporteMetaRow copyWith({int? id, int? transaccionId, int? metaId}) =>
      AporteMetaRow(
        id: id ?? this.id,
        transaccionId: transaccionId ?? this.transaccionId,
        metaId: metaId ?? this.metaId,
      );
  AporteMetaRow copyWithCompanion(AportesMetaCompanion data) {
    return AporteMetaRow(
      id: data.id.present ? data.id.value : this.id,
      transaccionId: data.transaccionId.present
          ? data.transaccionId.value
          : this.transaccionId,
      metaId: data.metaId.present ? data.metaId.value : this.metaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AporteMetaRow(')
          ..write('id: $id, ')
          ..write('transaccionId: $transaccionId, ')
          ..write('metaId: $metaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, transaccionId, metaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AporteMetaRow &&
          other.id == this.id &&
          other.transaccionId == this.transaccionId &&
          other.metaId == this.metaId);
}

class AportesMetaCompanion extends UpdateCompanion<AporteMetaRow> {
  final Value<int> id;
  final Value<int> transaccionId;
  final Value<int> metaId;
  const AportesMetaCompanion({
    this.id = const Value.absent(),
    this.transaccionId = const Value.absent(),
    this.metaId = const Value.absent(),
  });
  AportesMetaCompanion.insert({
    this.id = const Value.absent(),
    required int transaccionId,
    required int metaId,
  }) : transaccionId = Value(transaccionId),
       metaId = Value(metaId);
  static Insertable<AporteMetaRow> custom({
    Expression<int>? id,
    Expression<int>? transaccionId,
    Expression<int>? metaId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transaccionId != null) 'transaccion_id': transaccionId,
      if (metaId != null) 'meta_id': metaId,
    });
  }

  AportesMetaCompanion copyWith({
    Value<int>? id,
    Value<int>? transaccionId,
    Value<int>? metaId,
  }) {
    return AportesMetaCompanion(
      id: id ?? this.id,
      transaccionId: transaccionId ?? this.transaccionId,
      metaId: metaId ?? this.metaId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transaccionId.present) {
      map['transaccion_id'] = Variable<int>(transaccionId.value);
    }
    if (metaId.present) {
      map['meta_id'] = Variable<int>(metaId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AportesMetaCompanion(')
          ..write('id: $id, ')
          ..write('transaccionId: $transaccionId, ')
          ..write('metaId: $metaId')
          ..write(')'))
        .toString();
  }
}

class $AbonosDeudaTable extends AbonosDeuda
    with TableInfo<$AbonosDeudaTable, AbonoDeudaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbonosDeudaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _transaccionIdMeta = const VerificationMeta(
    'transaccionId',
  );
  @override
  late final GeneratedColumn<int> transaccionId = GeneratedColumn<int>(
    'transaccion_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES transacciones (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _deudaIdMeta = const VerificationMeta(
    'deudaId',
  );
  @override
  late final GeneratedColumn<int> deudaId = GeneratedColumn<int>(
    'deuda_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deudas (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, transaccionId, deudaId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abonos_deuda';
  @override
  VerificationContext validateIntegrity(
    Insertable<AbonoDeudaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaccion_id')) {
      context.handle(
        _transaccionIdMeta,
        transaccionId.isAcceptableOrUnknown(
          data['transaccion_id']!,
          _transaccionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaccionIdMeta);
    }
    if (data.containsKey('deuda_id')) {
      context.handle(
        _deudaIdMeta,
        deudaId.isAcceptableOrUnknown(data['deuda_id']!, _deudaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deudaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AbonoDeudaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AbonoDeudaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transaccionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_id'],
      )!,
      deudaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deuda_id'],
      )!,
    );
  }

  @override
  $AbonosDeudaTable createAlias(String alias) {
    return $AbonosDeudaTable(attachedDatabase, alias);
  }
}

class AbonoDeudaRow extends DataClass implements Insertable<AbonoDeudaRow> {
  final int id;
  final int transaccionId;
  final int deudaId;
  const AbonoDeudaRow({
    required this.id,
    required this.transaccionId,
    required this.deudaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaccion_id'] = Variable<int>(transaccionId);
    map['deuda_id'] = Variable<int>(deudaId);
    return map;
  }

  AbonosDeudaCompanion toCompanion(bool nullToAbsent) {
    return AbonosDeudaCompanion(
      id: Value(id),
      transaccionId: Value(transaccionId),
      deudaId: Value(deudaId),
    );
  }

  factory AbonoDeudaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AbonoDeudaRow(
      id: serializer.fromJson<int>(json['id']),
      transaccionId: serializer.fromJson<int>(json['transaccionId']),
      deudaId: serializer.fromJson<int>(json['deudaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaccionId': serializer.toJson<int>(transaccionId),
      'deudaId': serializer.toJson<int>(deudaId),
    };
  }

  AbonoDeudaRow copyWith({int? id, int? transaccionId, int? deudaId}) =>
      AbonoDeudaRow(
        id: id ?? this.id,
        transaccionId: transaccionId ?? this.transaccionId,
        deudaId: deudaId ?? this.deudaId,
      );
  AbonoDeudaRow copyWithCompanion(AbonosDeudaCompanion data) {
    return AbonoDeudaRow(
      id: data.id.present ? data.id.value : this.id,
      transaccionId: data.transaccionId.present
          ? data.transaccionId.value
          : this.transaccionId,
      deudaId: data.deudaId.present ? data.deudaId.value : this.deudaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AbonoDeudaRow(')
          ..write('id: $id, ')
          ..write('transaccionId: $transaccionId, ')
          ..write('deudaId: $deudaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, transaccionId, deudaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AbonoDeudaRow &&
          other.id == this.id &&
          other.transaccionId == this.transaccionId &&
          other.deudaId == this.deudaId);
}

class AbonosDeudaCompanion extends UpdateCompanion<AbonoDeudaRow> {
  final Value<int> id;
  final Value<int> transaccionId;
  final Value<int> deudaId;
  const AbonosDeudaCompanion({
    this.id = const Value.absent(),
    this.transaccionId = const Value.absent(),
    this.deudaId = const Value.absent(),
  });
  AbonosDeudaCompanion.insert({
    this.id = const Value.absent(),
    required int transaccionId,
    required int deudaId,
  }) : transaccionId = Value(transaccionId),
       deudaId = Value(deudaId);
  static Insertable<AbonoDeudaRow> custom({
    Expression<int>? id,
    Expression<int>? transaccionId,
    Expression<int>? deudaId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transaccionId != null) 'transaccion_id': transaccionId,
      if (deudaId != null) 'deuda_id': deudaId,
    });
  }

  AbonosDeudaCompanion copyWith({
    Value<int>? id,
    Value<int>? transaccionId,
    Value<int>? deudaId,
  }) {
    return AbonosDeudaCompanion(
      id: id ?? this.id,
      transaccionId: transaccionId ?? this.transaccionId,
      deudaId: deudaId ?? this.deudaId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transaccionId.present) {
      map['transaccion_id'] = Variable<int>(transaccionId.value);
    }
    if (deudaId.present) {
      map['deuda_id'] = Variable<int>(deudaId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbonosDeudaCompanion(')
          ..write('id: $id, ')
          ..write('transaccionId: $transaccionId, ')
          ..write('deudaId: $deudaId')
          ..write(')'))
        .toString();
  }
}

class $ReembolsosTable extends Reembolsos
    with TableInfo<$ReembolsosTable, ReembolsoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReembolsosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _transaccionOriginalIdMeta =
      const VerificationMeta('transaccionOriginalId');
  @override
  late final GeneratedColumn<int> transaccionOriginalId = GeneratedColumn<int>(
    'transaccion_original_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transacciones (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _transaccionDevolucionIdMeta =
      const VerificationMeta('transaccionDevolucionId');
  @override
  late final GeneratedColumn<int> transaccionDevolucionId =
      GeneratedColumn<int>(
        'transaccion_devolucion_id',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'UNIQUE REFERENCES transacciones (id) ON DELETE CASCADE',
        ),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transaccionOriginalId,
    transaccionDevolucionId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reembolsos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReembolsoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaccion_original_id')) {
      context.handle(
        _transaccionOriginalIdMeta,
        transaccionOriginalId.isAcceptableOrUnknown(
          data['transaccion_original_id']!,
          _transaccionOriginalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaccionOriginalIdMeta);
    }
    if (data.containsKey('transaccion_devolucion_id')) {
      context.handle(
        _transaccionDevolucionIdMeta,
        transaccionDevolucionId.isAcceptableOrUnknown(
          data['transaccion_devolucion_id']!,
          _transaccionDevolucionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaccionDevolucionIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReembolsoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReembolsoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transaccionOriginalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_original_id'],
      )!,
      transaccionDevolucionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaccion_devolucion_id'],
      )!,
    );
  }

  @override
  $ReembolsosTable createAlias(String alias) {
    return $ReembolsosTable(attachedDatabase, alias);
  }
}

class ReembolsoRow extends DataClass implements Insertable<ReembolsoRow> {
  final int id;
  final int transaccionOriginalId;
  final int transaccionDevolucionId;
  const ReembolsoRow({
    required this.id,
    required this.transaccionOriginalId,
    required this.transaccionDevolucionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaccion_original_id'] = Variable<int>(transaccionOriginalId);
    map['transaccion_devolucion_id'] = Variable<int>(transaccionDevolucionId);
    return map;
  }

  ReembolsosCompanion toCompanion(bool nullToAbsent) {
    return ReembolsosCompanion(
      id: Value(id),
      transaccionOriginalId: Value(transaccionOriginalId),
      transaccionDevolucionId: Value(transaccionDevolucionId),
    );
  }

  factory ReembolsoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReembolsoRow(
      id: serializer.fromJson<int>(json['id']),
      transaccionOriginalId: serializer.fromJson<int>(
        json['transaccionOriginalId'],
      ),
      transaccionDevolucionId: serializer.fromJson<int>(
        json['transaccionDevolucionId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaccionOriginalId': serializer.toJson<int>(transaccionOriginalId),
      'transaccionDevolucionId': serializer.toJson<int>(
        transaccionDevolucionId,
      ),
    };
  }

  ReembolsoRow copyWith({
    int? id,
    int? transaccionOriginalId,
    int? transaccionDevolucionId,
  }) => ReembolsoRow(
    id: id ?? this.id,
    transaccionOriginalId: transaccionOriginalId ?? this.transaccionOriginalId,
    transaccionDevolucionId:
        transaccionDevolucionId ?? this.transaccionDevolucionId,
  );
  ReembolsoRow copyWithCompanion(ReembolsosCompanion data) {
    return ReembolsoRow(
      id: data.id.present ? data.id.value : this.id,
      transaccionOriginalId: data.transaccionOriginalId.present
          ? data.transaccionOriginalId.value
          : this.transaccionOriginalId,
      transaccionDevolucionId: data.transaccionDevolucionId.present
          ? data.transaccionDevolucionId.value
          : this.transaccionDevolucionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReembolsoRow(')
          ..write('id: $id, ')
          ..write('transaccionOriginalId: $transaccionOriginalId, ')
          ..write('transaccionDevolucionId: $transaccionDevolucionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, transaccionOriginalId, transaccionDevolucionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReembolsoRow &&
          other.id == this.id &&
          other.transaccionOriginalId == this.transaccionOriginalId &&
          other.transaccionDevolucionId == this.transaccionDevolucionId);
}

class ReembolsosCompanion extends UpdateCompanion<ReembolsoRow> {
  final Value<int> id;
  final Value<int> transaccionOriginalId;
  final Value<int> transaccionDevolucionId;
  const ReembolsosCompanion({
    this.id = const Value.absent(),
    this.transaccionOriginalId = const Value.absent(),
    this.transaccionDevolucionId = const Value.absent(),
  });
  ReembolsosCompanion.insert({
    this.id = const Value.absent(),
    required int transaccionOriginalId,
    required int transaccionDevolucionId,
  }) : transaccionOriginalId = Value(transaccionOriginalId),
       transaccionDevolucionId = Value(transaccionDevolucionId);
  static Insertable<ReembolsoRow> custom({
    Expression<int>? id,
    Expression<int>? transaccionOriginalId,
    Expression<int>? transaccionDevolucionId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transaccionOriginalId != null)
        'transaccion_original_id': transaccionOriginalId,
      if (transaccionDevolucionId != null)
        'transaccion_devolucion_id': transaccionDevolucionId,
    });
  }

  ReembolsosCompanion copyWith({
    Value<int>? id,
    Value<int>? transaccionOriginalId,
    Value<int>? transaccionDevolucionId,
  }) {
    return ReembolsosCompanion(
      id: id ?? this.id,
      transaccionOriginalId:
          transaccionOriginalId ?? this.transaccionOriginalId,
      transaccionDevolucionId:
          transaccionDevolucionId ?? this.transaccionDevolucionId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transaccionOriginalId.present) {
      map['transaccion_original_id'] = Variable<int>(
        transaccionOriginalId.value,
      );
    }
    if (transaccionDevolucionId.present) {
      map['transaccion_devolucion_id'] = Variable<int>(
        transaccionDevolucionId.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReembolsosCompanion(')
          ..write('id: $id, ')
          ..write('transaccionOriginalId: $transaccionOriginalId, ')
          ..write('transaccionDevolucionId: $transaccionDevolucionId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ConfiguracionAppTable configuracionApp = $ConfiguracionAppTable(
    this,
  );
  late final $CuentasTable cuentas = $CuentasTable(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $TiposTransaccionTable tiposTransaccion = $TiposTransaccionTable(
    this,
  );
  late final $MetasAhorroTable metasAhorro = $MetasAhorroTable(this);
  late final $TransaccionesTable transacciones = $TransaccionesTable(this);
  late final $DeudasTable deudas = $DeudasTable(this);
  late final $TransaccionesRecurrentesTable transaccionesRecurrentes =
      $TransaccionesRecurrentesTable(this);
  late final $PresupuestosTable presupuestos = $PresupuestosTable(this);
  late final $AportesMetaTable aportesMeta = $AportesMetaTable(this);
  late final $AbonosDeudaTable abonosDeuda = $AbonosDeudaTable(this);
  late final $ReembolsosTable reembolsos = $ReembolsosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    configuracionApp,
    cuentas,
    categorias,
    tiposTransaccion,
    metasAhorro,
    transacciones,
    deudas,
    transaccionesRecurrentes,
    presupuestos,
    aportesMeta,
    abonosDeuda,
    reembolsos,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones_recurrentes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transacciones', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('deudas', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'metas_ahorro',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('transacciones_recurrentes', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'deudas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('transacciones_recurrentes', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'presupuestos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('presupuestos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('aportes_meta', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'metas_ahorro',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('aportes_meta', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('abonos_deuda', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'deudas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('abonos_deuda', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reembolsos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transacciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reembolsos', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ConfiguracionAppTableCreateCompanionBuilder =
    ConfiguracionAppCompanion Function({
      Value<int> id,
      Value<String?> nombrePerfil,
      Value<String?> googleEmail,
      Value<DateTime?> ultimoRespaldoAt,
      Value<bool> respaldoAutomatico,
      Value<bool> recordatorioRecurrentes,
      Value<String?> ultimoMesPresupuestoHeredado,
      required DateTime updatedAt,
    });
typedef $$ConfiguracionAppTableUpdateCompanionBuilder =
    ConfiguracionAppCompanion Function({
      Value<int> id,
      Value<String?> nombrePerfil,
      Value<String?> googleEmail,
      Value<DateTime?> ultimoRespaldoAt,
      Value<bool> respaldoAutomatico,
      Value<bool> recordatorioRecurrentes,
      Value<String?> ultimoMesPresupuestoHeredado,
      Value<DateTime> updatedAt,
    });

class $$ConfiguracionAppTableFilterComposer
    extends Composer<_$AppDatabase, $ConfiguracionAppTable> {
  $$ConfiguracionAppTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get googleEmail => $composableBuilder(
    column: $table.googleEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int>
  get ultimoRespaldoAt => $composableBuilder(
    column: $table.ultimoRespaldoAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get respaldoAutomatico => $composableBuilder(
    column: $table.respaldoAutomatico,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get recordatorioRecurrentes => $composableBuilder(
    column: $table.recordatorioRecurrentes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimoMesPresupuestoHeredado => $composableBuilder(
    column: $table.ultimoMesPresupuestoHeredado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$ConfiguracionAppTableOrderingComposer
    extends Composer<_$AppDatabase, $ConfiguracionAppTable> {
  $$ConfiguracionAppTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get googleEmail => $composableBuilder(
    column: $table.googleEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ultimoRespaldoAt => $composableBuilder(
    column: $table.ultimoRespaldoAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get respaldoAutomatico => $composableBuilder(
    column: $table.respaldoAutomatico,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get recordatorioRecurrentes => $composableBuilder(
    column: $table.recordatorioRecurrentes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimoMesPresupuestoHeredado =>
      $composableBuilder(
        column: $table.ultimoMesPresupuestoHeredado,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConfiguracionAppTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConfiguracionAppTable> {
  $$ConfiguracionAppTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get googleEmail => $composableBuilder(
    column: $table.googleEmail,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get ultimoRespaldoAt =>
      $composableBuilder(
        column: $table.ultimoRespaldoAt,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get respaldoAutomatico => $composableBuilder(
    column: $table.respaldoAutomatico,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get recordatorioRecurrentes => $composableBuilder(
    column: $table.recordatorioRecurrentes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ultimoMesPresupuestoHeredado =>
      $composableBuilder(
        column: $table.ultimoMesPresupuestoHeredado,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ConfiguracionAppTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConfiguracionAppTable,
          ConfiguracionAppRow,
          $$ConfiguracionAppTableFilterComposer,
          $$ConfiguracionAppTableOrderingComposer,
          $$ConfiguracionAppTableAnnotationComposer,
          $$ConfiguracionAppTableCreateCompanionBuilder,
          $$ConfiguracionAppTableUpdateCompanionBuilder,
          (
            ConfiguracionAppRow,
            BaseReferences<
              _$AppDatabase,
              $ConfiguracionAppTable,
              ConfiguracionAppRow
            >,
          ),
          ConfiguracionAppRow,
          PrefetchHooks Function()
        > {
  $$ConfiguracionAppTableTableManager(
    _$AppDatabase db,
    $ConfiguracionAppTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConfiguracionAppTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConfiguracionAppTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConfiguracionAppTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nombrePerfil = const Value.absent(),
                Value<String?> googleEmail = const Value.absent(),
                Value<DateTime?> ultimoRespaldoAt = const Value.absent(),
                Value<bool> respaldoAutomatico = const Value.absent(),
                Value<bool> recordatorioRecurrentes = const Value.absent(),
                Value<String?> ultimoMesPresupuestoHeredado =
                    const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ConfiguracionAppCompanion(
                id: id,
                nombrePerfil: nombrePerfil,
                googleEmail: googleEmail,
                ultimoRespaldoAt: ultimoRespaldoAt,
                respaldoAutomatico: respaldoAutomatico,
                recordatorioRecurrentes: recordatorioRecurrentes,
                ultimoMesPresupuestoHeredado: ultimoMesPresupuestoHeredado,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nombrePerfil = const Value.absent(),
                Value<String?> googleEmail = const Value.absent(),
                Value<DateTime?> ultimoRespaldoAt = const Value.absent(),
                Value<bool> respaldoAutomatico = const Value.absent(),
                Value<bool> recordatorioRecurrentes = const Value.absent(),
                Value<String?> ultimoMesPresupuestoHeredado =
                    const Value.absent(),
                required DateTime updatedAt,
              }) => ConfiguracionAppCompanion.insert(
                id: id,
                nombrePerfil: nombrePerfil,
                googleEmail: googleEmail,
                ultimoRespaldoAt: ultimoRespaldoAt,
                respaldoAutomatico: respaldoAutomatico,
                recordatorioRecurrentes: recordatorioRecurrentes,
                ultimoMesPresupuestoHeredado: ultimoMesPresupuestoHeredado,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConfiguracionAppTable, ConfiguracionAppRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ConfiguracionAppTable,
                    ConfiguracionAppRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConfiguracionAppTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConfiguracionAppTable,
      ConfiguracionAppRow,
      $$ConfiguracionAppTableFilterComposer,
      $$ConfiguracionAppTableOrderingComposer,
      $$ConfiguracionAppTableAnnotationComposer,
      $$ConfiguracionAppTableCreateCompanionBuilder,
      $$ConfiguracionAppTableUpdateCompanionBuilder,
      (
        ConfiguracionAppRow,
        BaseReferences<
          _$AppDatabase,
          $ConfiguracionAppTable,
          ConfiguracionAppRow
        >,
      ),
      ConfiguracionAppRow,
      PrefetchHooks Function()
    >;
typedef $$CuentasTableCreateCompanionBuilder =
    CuentasCompanion Function({
      Value<int> id,
      required String nombre,
      Value<String?> entidadBancaria,
      required String tipoCuenta,
      Value<int> saldoActual,
      Value<bool> esPredeterminada,
      Value<String> estado,
      Value<String?> icono,
      Value<String?> color,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$CuentasTableUpdateCompanionBuilder =
    CuentasCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String?> entidadBancaria,
      Value<String> tipoCuenta,
      Value<int> saldoActual,
      Value<bool> esPredeterminada,
      Value<String> estado,
      Value<String?> icono,
      Value<String?> color,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CuentasTableReferences
    extends BaseReferences<_$AppDatabase, $CuentasTable, CuentaRow> {
  $$CuentasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransaccionesTable, List<TransaccionRow>>
  _transaccionesComoOrigenTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transacciones,
        aliasName: 'cuentas__id__transacciones__cuenta_origen_id',
      );

  $$TransaccionesTableProcessedTableManager get transaccionesComoOrigen {
    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.cuentaOrigenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesComoOrigenTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransaccionesTable, List<TransaccionRow>>
  _transaccionesComoDestinoTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transacciones,
        aliasName: 'cuentas__id__transacciones__cuenta_destino_id',
      );

  $$TransaccionesTableProcessedTableManager get transaccionesComoDestino {
    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.cuentaDestinoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesComoDestinoTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _recurrentesComoOrigenTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaccionesRecurrentes,
        aliasName: 'cuentas__id__transacciones_recurrentes__cuenta_origen_id',
      );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get recurrentesComoOrigen {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.cuentaOrigenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurrentesComoOrigenTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _recurrentesComoDestinoTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaccionesRecurrentes,
        aliasName: 'cuentas__id__transacciones_recurrentes__cuenta_destino_id',
      );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get recurrentesComoDestino {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.cuentaDestinoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurrentesComoDestinoTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CuentasTableFilterComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidadBancaria => $composableBuilder(
    column: $table.entidadBancaria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoCuenta => $composableBuilder(
    column: $table.tipoCuenta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> transaccionesComoOrigen(
    Expression<bool> Function($$TransaccionesTableFilterComposer f) f,
  ) {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.cuentaOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transaccionesComoDestino(
    Expression<bool> Function($$TransaccionesTableFilterComposer f) f,
  ) {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.cuentaDestinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recurrentesComoOrigen(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.cuentaOrigenId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> recurrentesComoDestino(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.cuentaDestinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CuentasTableOrderingComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidadBancaria => $composableBuilder(
    column: $table.entidadBancaria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoCuenta => $composableBuilder(
    column: $table.tipoCuenta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CuentasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get entidadBancaria => $composableBuilder(
    column: $table.entidadBancaria,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoCuenta => $composableBuilder(
    column: $table.tipoCuenta,
    builder: (column) => column,
  );

  GeneratedColumn<int> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transaccionesComoOrigen<T extends Object>(
    Expression<T> Function($$TransaccionesTableAnnotationComposer a) f,
  ) {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.cuentaOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transaccionesComoDestino<T extends Object>(
    Expression<T> Function($$TransaccionesTableAnnotationComposer a) f,
  ) {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.cuentaDestinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recurrentesComoOrigen<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.cuentaOrigenId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recurrentesComoDestino<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.cuentaDestinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CuentasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CuentasTable,
          CuentaRow,
          $$CuentasTableFilterComposer,
          $$CuentasTableOrderingComposer,
          $$CuentasTableAnnotationComposer,
          $$CuentasTableCreateCompanionBuilder,
          $$CuentasTableUpdateCompanionBuilder,
          (CuentaRow, $$CuentasTableReferences),
          CuentaRow,
          PrefetchHooks Function({
            bool transaccionesComoOrigen,
            bool transaccionesComoDestino,
            bool recurrentesComoOrigen,
            bool recurrentesComoDestino,
          })
        > {
  $$CuentasTableTableManager(_$AppDatabase db, $CuentasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CuentasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CuentasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CuentasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> entidadBancaria = const Value.absent(),
                Value<String> tipoCuenta = const Value.absent(),
                Value<int> saldoActual = const Value.absent(),
                Value<bool> esPredeterminada = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CuentasCompanion(
                id: id,
                nombre: nombre,
                entidadBancaria: entidadBancaria,
                tipoCuenta: tipoCuenta,
                saldoActual: saldoActual,
                esPredeterminada: esPredeterminada,
                estado: estado,
                icono: icono,
                color: color,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<String?> entidadBancaria = const Value.absent(),
                required String tipoCuenta,
                Value<int> saldoActual = const Value.absent(),
                Value<bool> esPredeterminada = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => CuentasCompanion.insert(
                id: id,
                nombre: nombre,
                entidadBancaria: entidadBancaria,
                tipoCuenta: tipoCuenta,
                saldoActual: saldoActual,
                esPredeterminada: esPredeterminada,
                estado: estado,
                icono: icono,
                color: color,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CuentasTable, CuentaRow>(table),
                  $$CuentasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionesComoOrigen = false,
                transaccionesComoDestino = false,
                recurrentesComoOrigen = false,
                recurrentesComoDestino = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesComoOrigen) db.transacciones,
                    if (transaccionesComoDestino) db.transacciones,
                    if (recurrentesComoOrigen) db.transaccionesRecurrentes,
                    if (recurrentesComoDestino) db.transaccionesRecurrentes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesComoOrigen)
                        await $_getPrefetchedDataByColumns<
                          CuentaRow,
                          $CuentasTable,
                          TransaccionRow,
                          $TransaccionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CuentasTableReferences
                              ._transaccionesComoOrigenTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CuentasTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesComoOrigen,
                          currentColumn: 'id',
                          referencedColumn: 'cuenta_origen_id',
                          typedResults: items,
                        ),
                      if (transaccionesComoDestino)
                        await $_getPrefetchedDataByColumns<
                          CuentaRow,
                          $CuentasTable,
                          TransaccionRow,
                          $TransaccionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CuentasTableReferences
                              ._transaccionesComoDestinoTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CuentasTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesComoDestino,
                          currentColumn: 'id',
                          referencedColumn: 'cuenta_destino_id',
                          typedResults: items,
                        ),
                      if (recurrentesComoOrigen)
                        await $_getPrefetchedDataByColumns<
                          CuentaRow,
                          $CuentasTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CuentasTableReferences
                              ._recurrentesComoOrigenTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CuentasTableReferences(
                                db,
                                table,
                                p0,
                              ).recurrentesComoOrigen,
                          currentColumn: 'id',
                          referencedColumn: 'cuenta_origen_id',
                          typedResults: items,
                        ),
                      if (recurrentesComoDestino)
                        await $_getPrefetchedDataByColumns<
                          CuentaRow,
                          $CuentasTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CuentasTableReferences
                              ._recurrentesComoDestinoTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CuentasTableReferences(
                                db,
                                table,
                                p0,
                              ).recurrentesComoDestino,
                          currentColumn: 'id',
                          referencedColumn: 'cuenta_destino_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CuentasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CuentasTable,
      CuentaRow,
      $$CuentasTableFilterComposer,
      $$CuentasTableOrderingComposer,
      $$CuentasTableAnnotationComposer,
      $$CuentasTableCreateCompanionBuilder,
      $$CuentasTableUpdateCompanionBuilder,
      (CuentaRow, $$CuentasTableReferences),
      CuentaRow,
      PrefetchHooks Function({
        bool transaccionesComoOrigen,
        bool transaccionesComoDestino,
        bool recurrentesComoOrigen,
        bool recurrentesComoDestino,
      })
    >;
typedef $$CategoriasTableCreateCompanionBuilder =
    CategoriasCompanion Function({
      Value<int> id,
      required String nombre,
      required String naturaleza,
      Value<String?> icono,
      Value<String?> color,
      Value<bool> esPredeterminada,
      Value<bool> esSistema,
      Value<String> estado,
      required DateTime createdAt,
    });
typedef $$CategoriasTableUpdateCompanionBuilder =
    CategoriasCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String> naturaleza,
      Value<String?> icono,
      Value<String?> color,
      Value<bool> esPredeterminada,
      Value<bool> esSistema,
      Value<String> estado,
      Value<DateTime> createdAt,
    });

final class $$CategoriasTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriasTable, CategoriaRow> {
  $$CategoriasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransaccionesTable, List<TransaccionRow>>
  _transaccionesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transacciones,
    aliasName: 'categorias__id__transacciones__categoria_id',
  );

  $$TransaccionesTableProcessedTableManager get transaccionesRefs {
    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transaccionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _transaccionesRecurrentesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaccionesRecurrentes,
        aliasName: 'categorias__id__transacciones_recurrentes__categoria_id',
      );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get transaccionesRecurrentesRefs {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesRecurrentesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PresupuestosTable, List<PresupuestoRow>>
  _presupuestosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.presupuestos,
    aliasName: 'categorias__id__presupuestos__categoria_id',
  );

  $$PresupuestosTableProcessedTableManager get presupuestosRefs {
    final manager = $$PresupuestosTableTableManager(
      $_db,
      $_db.presupuestos,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_presupuestosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get naturaleza => $composableBuilder(
    column: $table.naturaleza,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esSistema => $composableBuilder(
    column: $table.esSistema,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> transaccionesRefs(
    Expression<bool> Function($$TransaccionesTableFilterComposer f) f,
  ) {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transaccionesRecurrentesRefs(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.categoriaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> presupuestosRefs(
    Expression<bool> Function($$PresupuestosTableFilterComposer f) f,
  ) {
    final $$PresupuestosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.presupuestos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PresupuestosTableFilterComposer(
            $db: $db,
            $table: $db.presupuestos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get naturaleza => $composableBuilder(
    column: $table.naturaleza,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esSistema => $composableBuilder(
    column: $table.esSistema,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get naturaleza => $composableBuilder(
    column: $table.naturaleza,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get esPredeterminada => $composableBuilder(
    column: $table.esPredeterminada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get esSistema =>
      $composableBuilder(column: $table.esSistema, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> transaccionesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesTableAnnotationComposer a) f,
  ) {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transaccionesRecurrentesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.categoriaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> presupuestosRefs<T extends Object>(
    Expression<T> Function($$PresupuestosTableAnnotationComposer a) f,
  ) {
    final $$PresupuestosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.presupuestos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PresupuestosTableAnnotationComposer(
            $db: $db,
            $table: $db.presupuestos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriasTable,
          CategoriaRow,
          $$CategoriasTableFilterComposer,
          $$CategoriasTableOrderingComposer,
          $$CategoriasTableAnnotationComposer,
          $$CategoriasTableCreateCompanionBuilder,
          $$CategoriasTableUpdateCompanionBuilder,
          (CategoriaRow, $$CategoriasTableReferences),
          CategoriaRow,
          PrefetchHooks Function({
            bool transaccionesRefs,
            bool transaccionesRecurrentesRefs,
            bool presupuestosRefs,
          })
        > {
  $$CategoriasTableTableManager(_$AppDatabase db, $CategoriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> naturaleza = const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<bool> esPredeterminada = const Value.absent(),
                Value<bool> esSistema = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CategoriasCompanion(
                id: id,
                nombre: nombre,
                naturaleza: naturaleza,
                icono: icono,
                color: color,
                esPredeterminada: esPredeterminada,
                esSistema: esSistema,
                estado: estado,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String naturaleza,
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<bool> esPredeterminada = const Value.absent(),
                Value<bool> esSistema = const Value.absent(),
                Value<String> estado = const Value.absent(),
                required DateTime createdAt,
              }) => CategoriasCompanion.insert(
                id: id,
                nombre: nombre,
                naturaleza: naturaleza,
                icono: icono,
                color: color,
                esPredeterminada: esPredeterminada,
                esSistema: esSistema,
                estado: estado,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriasTable, CategoriaRow>(table),
                  $$CategoriasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionesRefs = false,
                transaccionesRecurrentesRefs = false,
                presupuestosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesRefs) db.transacciones,
                    if (transaccionesRecurrentesRefs)
                      db.transaccionesRecurrentes,
                    if (presupuestosRefs) db.presupuestos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoriaRow,
                          $CategoriasTable,
                          TransaccionRow,
                          $TransaccionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableReferences
                              ._transaccionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'categoria_id',
                          typedResults: items,
                        ),
                      if (transaccionesRecurrentesRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoriaRow,
                          $CategoriasTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableReferences
                              ._transaccionesRecurrentesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRecurrentesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'categoria_id',
                          typedResults: items,
                        ),
                      if (presupuestosRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoriaRow,
                          $CategoriasTable,
                          PresupuestoRow,
                          $PresupuestosTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableReferences
                              ._presupuestosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableReferences(
                                db,
                                table,
                                p0,
                              ).presupuestosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'categoria_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriasTable,
      CategoriaRow,
      $$CategoriasTableFilterComposer,
      $$CategoriasTableOrderingComposer,
      $$CategoriasTableAnnotationComposer,
      $$CategoriasTableCreateCompanionBuilder,
      $$CategoriasTableUpdateCompanionBuilder,
      (CategoriaRow, $$CategoriasTableReferences),
      CategoriaRow,
      PrefetchHooks Function({
        bool transaccionesRefs,
        bool transaccionesRecurrentesRefs,
        bool presupuestosRefs,
      })
    >;
typedef $$TiposTransaccionTableCreateCompanionBuilder =
    TiposTransaccionCompanion Function({
      Value<int> id,
      required String codigo,
      required String nombre,
      required bool afectaReporte,
    });
typedef $$TiposTransaccionTableUpdateCompanionBuilder =
    TiposTransaccionCompanion Function({
      Value<int> id,
      Value<String> codigo,
      Value<String> nombre,
      Value<bool> afectaReporte,
    });

final class $$TiposTransaccionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TiposTransaccionTable,
          TipoTransaccionRow
        > {
  $$TiposTransaccionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$TransaccionesTable, List<TransaccionRow>>
  _transaccionesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transacciones,
    aliasName: 'tipos_transaccion__id__transacciones__tipo_transaccion_id',
  );

  $$TransaccionesTableProcessedTableManager get transaccionesRefs {
    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.tipoTransaccionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transaccionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _transaccionesRecurrentesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.transaccionesRecurrentes,
    aliasName:
        'tipos_transaccion__id__transacciones_recurrentes__tipo_transaccion_id',
  );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get transaccionesRecurrentesRefs {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.tipoTransaccionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesRecurrentesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TiposTransaccionTableFilterComposer
    extends Composer<_$AppDatabase, $TiposTransaccionTable> {
  $$TiposTransaccionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get afectaReporte => $composableBuilder(
    column: $table.afectaReporte,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transaccionesRefs(
    Expression<bool> Function($$TransaccionesTableFilterComposer f) f,
  ) {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.tipoTransaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transaccionesRecurrentesRefs(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.tipoTransaccionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TiposTransaccionTableOrderingComposer
    extends Composer<_$AppDatabase, $TiposTransaccionTable> {
  $$TiposTransaccionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get afectaReporte => $composableBuilder(
    column: $table.afectaReporte,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TiposTransaccionTableAnnotationComposer
    extends Composer<_$AppDatabase, $TiposTransaccionTable> {
  $$TiposTransaccionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<bool> get afectaReporte => $composableBuilder(
    column: $table.afectaReporte,
    builder: (column) => column,
  );

  Expression<T> transaccionesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesTableAnnotationComposer a) f,
  ) {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.tipoTransaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transaccionesRecurrentesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.tipoTransaccionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TiposTransaccionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TiposTransaccionTable,
          TipoTransaccionRow,
          $$TiposTransaccionTableFilterComposer,
          $$TiposTransaccionTableOrderingComposer,
          $$TiposTransaccionTableAnnotationComposer,
          $$TiposTransaccionTableCreateCompanionBuilder,
          $$TiposTransaccionTableUpdateCompanionBuilder,
          (TipoTransaccionRow, $$TiposTransaccionTableReferences),
          TipoTransaccionRow,
          PrefetchHooks Function({
            bool transaccionesRefs,
            bool transaccionesRecurrentesRefs,
          })
        > {
  $$TiposTransaccionTableTableManager(
    _$AppDatabase db,
    $TiposTransaccionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TiposTransaccionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TiposTransaccionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TiposTransaccionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> codigo = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<bool> afectaReporte = const Value.absent(),
              }) => TiposTransaccionCompanion(
                id: id,
                codigo: codigo,
                nombre: nombre,
                afectaReporte: afectaReporte,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String codigo,
                required String nombre,
                required bool afectaReporte,
              }) => TiposTransaccionCompanion.insert(
                id: id,
                codigo: codigo,
                nombre: nombre,
                afectaReporte: afectaReporte,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TiposTransaccionTable, TipoTransaccionRow>(
                    table,
                  ),
                  $$TiposTransaccionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionesRefs = false,
                transaccionesRecurrentesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesRefs) db.transacciones,
                    if (transaccionesRecurrentesRefs)
                      db.transaccionesRecurrentes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesRefs)
                        await $_getPrefetchedDataByColumns<
                          TipoTransaccionRow,
                          $TiposTransaccionTable,
                          TransaccionRow,
                          $TransaccionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TiposTransaccionTableReferences
                              ._transaccionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TiposTransaccionTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tipo_transaccion_id',
                          typedResults: items,
                        ),
                      if (transaccionesRecurrentesRefs)
                        await $_getPrefetchedDataByColumns<
                          TipoTransaccionRow,
                          $TiposTransaccionTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TiposTransaccionTableReferences
                              ._transaccionesRecurrentesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TiposTransaccionTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRecurrentesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tipo_transaccion_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TiposTransaccionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TiposTransaccionTable,
      TipoTransaccionRow,
      $$TiposTransaccionTableFilterComposer,
      $$TiposTransaccionTableOrderingComposer,
      $$TiposTransaccionTableAnnotationComposer,
      $$TiposTransaccionTableCreateCompanionBuilder,
      $$TiposTransaccionTableUpdateCompanionBuilder,
      (TipoTransaccionRow, $$TiposTransaccionTableReferences),
      TipoTransaccionRow,
      PrefetchHooks Function({
        bool transaccionesRefs,
        bool transaccionesRecurrentesRefs,
      })
    >;
typedef $$MetasAhorroTableCreateCompanionBuilder =
    MetasAhorroCompanion Function({
      Value<int> id,
      required String nombre,
      Value<String?> descripcion,
      required int montoObjetivo,
      Value<int> montoActual,
      Value<DateTime?> fechaLimite,
      Value<String> estado,
      Value<String?> icono,
      Value<String?> color,
      Value<bool> alerta50Enviada,
      Value<bool> alerta80Enviada,
      Value<bool> alerta100Enviada,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$MetasAhorroTableUpdateCompanionBuilder =
    MetasAhorroCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String?> descripcion,
      Value<int> montoObjetivo,
      Value<int> montoActual,
      Value<DateTime?> fechaLimite,
      Value<String> estado,
      Value<String?> icono,
      Value<String?> color,
      Value<bool> alerta50Enviada,
      Value<bool> alerta80Enviada,
      Value<bool> alerta100Enviada,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$MetasAhorroTableReferences
    extends BaseReferences<_$AppDatabase, $MetasAhorroTable, MetaAhorroRow> {
  $$MetasAhorroTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _transaccionesRecurrentesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaccionesRecurrentes,
        aliasName: 'metas_ahorro__id__transacciones_recurrentes__meta_id',
      );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get transaccionesRecurrentesRefs {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.metaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesRecurrentesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AportesMetaTable, List<AporteMetaRow>>
  _aportesMetaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.aportesMeta,
    aliasName: 'metas_ahorro__id__aportes_meta__meta_id',
  );

  $$AportesMetaTableProcessedTableManager get aportesMetaRefs {
    final manager = $$AportesMetaTableTableManager(
      $_db,
      $_db.aportesMeta,
    ).filter((f) => f.metaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_aportesMetaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MetasAhorroTableFilterComposer
    extends Composer<_$AppDatabase, $MetasAhorroTable> {
  $$MetasAhorroTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get fechaLimite =>
      $composableBuilder(
        column: $table.fechaLimite,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alerta50Enviada => $composableBuilder(
    column: $table.alerta50Enviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> transaccionesRecurrentesRefs(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.metaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> aportesMetaRefs(
    Expression<bool> Function($$AportesMetaTableFilterComposer f) f,
  ) {
    final $$AportesMetaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aportesMeta,
      getReferencedColumn: (t) => t.metaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AportesMetaTableFilterComposer(
            $db: $db,
            $table: $db.aportesMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MetasAhorroTableOrderingComposer
    extends Composer<_$AppDatabase, $MetasAhorroTable> {
  $$MetasAhorroTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaLimite => $composableBuilder(
    column: $table.fechaLimite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alerta50Enviada => $composableBuilder(
    column: $table.alerta50Enviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetasAhorroTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetasAhorroTable> {
  $$MetasAhorroTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get fechaLimite =>
      $composableBuilder(
        column: $table.fechaLimite,
        builder: (column) => column,
      );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get alerta50Enviada => $composableBuilder(
    column: $table.alerta50Enviada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transaccionesRecurrentesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.metaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> aportesMetaRefs<T extends Object>(
    Expression<T> Function($$AportesMetaTableAnnotationComposer a) f,
  ) {
    final $$AportesMetaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aportesMeta,
      getReferencedColumn: (t) => t.metaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AportesMetaTableAnnotationComposer(
            $db: $db,
            $table: $db.aportesMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MetasAhorroTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetasAhorroTable,
          MetaAhorroRow,
          $$MetasAhorroTableFilterComposer,
          $$MetasAhorroTableOrderingComposer,
          $$MetasAhorroTableAnnotationComposer,
          $$MetasAhorroTableCreateCompanionBuilder,
          $$MetasAhorroTableUpdateCompanionBuilder,
          (MetaAhorroRow, $$MetasAhorroTableReferences),
          MetaAhorroRow,
          PrefetchHooks Function({
            bool transaccionesRecurrentesRefs,
            bool aportesMetaRefs,
          })
        > {
  $$MetasAhorroTableTableManager(_$AppDatabase db, $MetasAhorroTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetasAhorroTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetasAhorroTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetasAhorroTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<int> montoObjetivo = const Value.absent(),
                Value<int> montoActual = const Value.absent(),
                Value<DateTime?> fechaLimite = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<bool> alerta50Enviada = const Value.absent(),
                Value<bool> alerta80Enviada = const Value.absent(),
                Value<bool> alerta100Enviada = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MetasAhorroCompanion(
                id: id,
                nombre: nombre,
                descripcion: descripcion,
                montoObjetivo: montoObjetivo,
                montoActual: montoActual,
                fechaLimite: fechaLimite,
                estado: estado,
                icono: icono,
                color: color,
                alerta50Enviada: alerta50Enviada,
                alerta80Enviada: alerta80Enviada,
                alerta100Enviada: alerta100Enviada,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<String?> descripcion = const Value.absent(),
                required int montoObjetivo,
                Value<int> montoActual = const Value.absent(),
                Value<DateTime?> fechaLimite = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<bool> alerta50Enviada = const Value.absent(),
                Value<bool> alerta80Enviada = const Value.absent(),
                Value<bool> alerta100Enviada = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => MetasAhorroCompanion.insert(
                id: id,
                nombre: nombre,
                descripcion: descripcion,
                montoObjetivo: montoObjetivo,
                montoActual: montoActual,
                fechaLimite: fechaLimite,
                estado: estado,
                icono: icono,
                color: color,
                alerta50Enviada: alerta50Enviada,
                alerta80Enviada: alerta80Enviada,
                alerta100Enviada: alerta100Enviada,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MetasAhorroTable, MetaAhorroRow>(table),
                  $$MetasAhorroTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionesRecurrentesRefs = false,
                aportesMetaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesRecurrentesRefs)
                      db.transaccionesRecurrentes,
                    if (aportesMetaRefs) db.aportesMeta,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesRecurrentesRefs)
                        await $_getPrefetchedDataByColumns<
                          MetaAhorroRow,
                          $MetasAhorroTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MetasAhorroTableReferences
                              ._transaccionesRecurrentesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MetasAhorroTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRecurrentesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meta_id',
                          typedResults: items,
                        ),
                      if (aportesMetaRefs)
                        await $_getPrefetchedDataByColumns<
                          MetaAhorroRow,
                          $MetasAhorroTable,
                          AporteMetaRow,
                          $AportesMetaTable
                        >(
                          currentTable: table,
                          referencedTable: $$MetasAhorroTableReferences
                              ._aportesMetaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MetasAhorroTableReferences(
                                db,
                                table,
                                p0,
                              ).aportesMetaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meta_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MetasAhorroTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetasAhorroTable,
      MetaAhorroRow,
      $$MetasAhorroTableFilterComposer,
      $$MetasAhorroTableOrderingComposer,
      $$MetasAhorroTableAnnotationComposer,
      $$MetasAhorroTableCreateCompanionBuilder,
      $$MetasAhorroTableUpdateCompanionBuilder,
      (MetaAhorroRow, $$MetasAhorroTableReferences),
      MetaAhorroRow,
      PrefetchHooks Function({
        bool transaccionesRecurrentesRefs,
        bool aportesMetaRefs,
      })
    >;
typedef $$TransaccionesTableCreateCompanionBuilder =
    TransaccionesCompanion Function({
      Value<int> id,
      required int monto,
      required DateTime fecha,
      Value<String?> descripcion,
      Value<String?> rutaRecibo,
      required int tipoTransaccionId,
      required int categoriaId,
      Value<int?> cuentaOrigenId,
      Value<int?> cuentaDestinoId,
      Value<int?> transaccionRecurrenteId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$TransaccionesTableUpdateCompanionBuilder =
    TransaccionesCompanion Function({
      Value<int> id,
      Value<int> monto,
      Value<DateTime> fecha,
      Value<String?> descripcion,
      Value<String?> rutaRecibo,
      Value<int> tipoTransaccionId,
      Value<int> categoriaId,
      Value<int?> cuentaOrigenId,
      Value<int?> cuentaDestinoId,
      Value<int?> transaccionRecurrenteId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$TransaccionesTableReferences
    extends BaseReferences<_$AppDatabase, $TransaccionesTable, TransaccionRow> {
  $$TransaccionesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TiposTransaccionTable _tipoTransaccionIdTable(_$AppDatabase db) => db
      .tiposTransaccion
      .createAlias('transacciones__tipo_transaccion_id__tipos_transaccion__id');

  $$TiposTransaccionTableProcessedTableManager get tipoTransaccionId {
    final $_column = $_itemColumn<int>('tipo_transaccion_id')!;

    final manager = $$TiposTransaccionTableTableManager(
      $_db,
      $_db.tiposTransaccion,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tipoTransaccionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) =>
      db.categorias.createAlias('transacciones__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableManager(
      $_db,
      $_db.categorias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CuentasTable _cuentaOrigenIdTable(_$AppDatabase db) =>
      db.cuentas.createAlias('transacciones__cuenta_origen_id__cuentas__id');

  $$CuentasTableProcessedTableManager? get cuentaOrigenId {
    final $_column = $_itemColumn<int>('cuenta_origen_id');
    if ($_column == null) return null;
    final manager = $$CuentasTableTableManager(
      $_db,
      $_db.cuentas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CuentasTable _cuentaDestinoIdTable(_$AppDatabase db) =>
      db.cuentas.createAlias('transacciones__cuenta_destino_id__cuentas__id');

  $$CuentasTableProcessedTableManager? get cuentaDestinoId {
    final $_column = $_itemColumn<int>('cuenta_destino_id');
    if ($_column == null) return null;
    final manager = $$CuentasTableTableManager(
      $_db,
      $_db.cuentas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransaccionesRecurrentesTable _transaccionRecurrenteIdTable(
    _$AppDatabase db,
  ) => db.transaccionesRecurrentes.createAlias(
    'transacciones__transaccion_recurrente_id__transacciones_recurrentes__id',
  );

  $$TransaccionesRecurrentesTableProcessedTableManager?
  get transaccionRecurrenteId {
    final $_column = $_itemColumn<int>('transaccion_recurrente_id');
    if ($_column == null) return null;
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _transaccionRecurrenteIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DeudasTable, List<DeudaRow>> _deudasRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.deudas,
    aliasName: 'transacciones__id__deudas__transaccion_origen_id',
  );

  $$DeudasTableProcessedTableManager get deudasRefs {
    final manager = $$DeudasTableTableManager($_db, $_db.deudas).filter(
      (f) => f.transaccionOrigenId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_deudasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AportesMetaTable, List<AporteMetaRow>>
  _aportesMetaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.aportesMeta,
    aliasName: 'transacciones__id__aportes_meta__transaccion_id',
  );

  $$AportesMetaTableProcessedTableManager get aportesMetaRefs {
    final manager = $$AportesMetaTableTableManager(
      $_db,
      $_db.aportesMeta,
    ).filter((f) => f.transaccionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_aportesMetaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AbonosDeudaTable, List<AbonoDeudaRow>>
  _abonosDeudaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.abonosDeuda,
    aliasName: 'transacciones__id__abonos_deuda__transaccion_id',
  );

  $$AbonosDeudaTableProcessedTableManager get abonosDeudaRefs {
    final manager = $$AbonosDeudaTableTableManager(
      $_db,
      $_db.abonosDeuda,
    ).filter((f) => f.transaccionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_abonosDeudaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReembolsosTable, List<ReembolsoRow>>
  _reembolsosComoOriginalTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reembolsos,
        aliasName: 'transacciones__id__reembolsos__transaccion_original_id',
      );

  $$ReembolsosTableProcessedTableManager get reembolsosComoOriginal {
    final manager = $$ReembolsosTableTableManager($_db, $_db.reembolsos).filter(
      (f) => f.transaccionOriginalId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _reembolsosComoOriginalTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReembolsosTable, List<ReembolsoRow>>
  _reembolsosComoDevolucionTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reembolsos,
        aliasName: 'transacciones__id__reembolsos__transaccion_devolucion_id',
      );

  $$ReembolsosTableProcessedTableManager get reembolsosComoDevolucion {
    final manager = $$ReembolsosTableTableManager($_db, $_db.reembolsos).filter(
      (f) => f.transaccionDevolucionId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _reembolsosComoDevolucionTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransaccionesTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get fecha =>
      $composableBuilder(
        column: $table.fecha,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rutaRecibo => $composableBuilder(
    column: $table.rutaRecibo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$TiposTransaccionTableFilterComposer get tipoTransaccionId {
    final $$TiposTransaccionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableFilterComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableFilterComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaOrigenId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableFilterComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaDestinoId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableFilterComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesRecurrentesTableFilterComposer get transaccionRecurrenteId {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.transaccionRecurrenteId,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> deudasRefs(
    Expression<bool> Function($$DeudasTableFilterComposer f) f,
  ) {
    final $$DeudasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.transaccionOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableFilterComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> aportesMetaRefs(
    Expression<bool> Function($$AportesMetaTableFilterComposer f) f,
  ) {
    final $$AportesMetaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aportesMeta,
      getReferencedColumn: (t) => t.transaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AportesMetaTableFilterComposer(
            $db: $db,
            $table: $db.aportesMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> abonosDeudaRefs(
    Expression<bool> Function($$AbonosDeudaTableFilterComposer f) f,
  ) {
    final $$AbonosDeudaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.abonosDeuda,
      getReferencedColumn: (t) => t.transaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AbonosDeudaTableFilterComposer(
            $db: $db,
            $table: $db.abonosDeuda,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reembolsosComoOriginal(
    Expression<bool> Function($$ReembolsosTableFilterComposer f) f,
  ) {
    final $$ReembolsosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reembolsos,
      getReferencedColumn: (t) => t.transaccionOriginalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReembolsosTableFilterComposer(
            $db: $db,
            $table: $db.reembolsos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reembolsosComoDevolucion(
    Expression<bool> Function($$ReembolsosTableFilterComposer f) f,
  ) {
    final $$ReembolsosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reembolsos,
      getReferencedColumn: (t) => t.transaccionDevolucionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReembolsosTableFilterComposer(
            $db: $db,
            $table: $db.reembolsos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransaccionesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rutaRecibo => $composableBuilder(
    column: $table.rutaRecibo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TiposTransaccionTableOrderingComposer get tipoTransaccionId {
    final $$TiposTransaccionTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableOrderingComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableOrderingComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaOrigenId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableOrderingComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaDestinoId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableOrderingComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesRecurrentesTableOrderingComposer get transaccionRecurrenteId {
    final $$TransaccionesRecurrentesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.transaccionRecurrenteId,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableOrderingComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TransaccionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rutaRecibo => $composableBuilder(
    column: $table.rutaRecibo,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TiposTransaccionTableAnnotationComposer get tipoTransaccionId {
    final $$TiposTransaccionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableAnnotationComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableAnnotationComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaOrigenId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableAnnotationComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaDestinoId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableAnnotationComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesRecurrentesTableAnnotationComposer
  get transaccionRecurrenteId {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.transaccionRecurrenteId,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> deudasRefs<T extends Object>(
    Expression<T> Function($$DeudasTableAnnotationComposer a) f,
  ) {
    final $$DeudasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.transaccionOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableAnnotationComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> aportesMetaRefs<T extends Object>(
    Expression<T> Function($$AportesMetaTableAnnotationComposer a) f,
  ) {
    final $$AportesMetaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aportesMeta,
      getReferencedColumn: (t) => t.transaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AportesMetaTableAnnotationComposer(
            $db: $db,
            $table: $db.aportesMeta,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> abonosDeudaRefs<T extends Object>(
    Expression<T> Function($$AbonosDeudaTableAnnotationComposer a) f,
  ) {
    final $$AbonosDeudaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.abonosDeuda,
      getReferencedColumn: (t) => t.transaccionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AbonosDeudaTableAnnotationComposer(
            $db: $db,
            $table: $db.abonosDeuda,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reembolsosComoOriginal<T extends Object>(
    Expression<T> Function($$ReembolsosTableAnnotationComposer a) f,
  ) {
    final $$ReembolsosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reembolsos,
      getReferencedColumn: (t) => t.transaccionOriginalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReembolsosTableAnnotationComposer(
            $db: $db,
            $table: $db.reembolsos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reembolsosComoDevolucion<T extends Object>(
    Expression<T> Function($$ReembolsosTableAnnotationComposer a) f,
  ) {
    final $$ReembolsosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reembolsos,
      getReferencedColumn: (t) => t.transaccionDevolucionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReembolsosTableAnnotationComposer(
            $db: $db,
            $table: $db.reembolsos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransaccionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionesTable,
          TransaccionRow,
          $$TransaccionesTableFilterComposer,
          $$TransaccionesTableOrderingComposer,
          $$TransaccionesTableAnnotationComposer,
          $$TransaccionesTableCreateCompanionBuilder,
          $$TransaccionesTableUpdateCompanionBuilder,
          (TransaccionRow, $$TransaccionesTableReferences),
          TransaccionRow,
          PrefetchHooks Function({
            bool tipoTransaccionId,
            bool categoriaId,
            bool cuentaOrigenId,
            bool cuentaDestinoId,
            bool transaccionRecurrenteId,
            bool deudasRefs,
            bool aportesMetaRefs,
            bool abonosDeudaRefs,
            bool reembolsosComoOriginal,
            bool reembolsosComoDevolucion,
          })
        > {
  $$TransaccionesTableTableManager(_$AppDatabase db, $TransaccionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaccionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransaccionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<String?> rutaRecibo = const Value.absent(),
                Value<int> tipoTransaccionId = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<int?> cuentaOrigenId = const Value.absent(),
                Value<int?> cuentaDestinoId = const Value.absent(),
                Value<int?> transaccionRecurrenteId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransaccionesCompanion(
                id: id,
                monto: monto,
                fecha: fecha,
                descripcion: descripcion,
                rutaRecibo: rutaRecibo,
                tipoTransaccionId: tipoTransaccionId,
                categoriaId: categoriaId,
                cuentaOrigenId: cuentaOrigenId,
                cuentaDestinoId: cuentaDestinoId,
                transaccionRecurrenteId: transaccionRecurrenteId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monto,
                required DateTime fecha,
                Value<String?> descripcion = const Value.absent(),
                Value<String?> rutaRecibo = const Value.absent(),
                required int tipoTransaccionId,
                required int categoriaId,
                Value<int?> cuentaOrigenId = const Value.absent(),
                Value<int?> cuentaDestinoId = const Value.absent(),
                Value<int?> transaccionRecurrenteId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => TransaccionesCompanion.insert(
                id: id,
                monto: monto,
                fecha: fecha,
                descripcion: descripcion,
                rutaRecibo: rutaRecibo,
                tipoTransaccionId: tipoTransaccionId,
                categoriaId: categoriaId,
                cuentaOrigenId: cuentaOrigenId,
                cuentaDestinoId: cuentaDestinoId,
                transaccionRecurrenteId: transaccionRecurrenteId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransaccionesTable, TransaccionRow>(table),
                  $$TransaccionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tipoTransaccionId = false,
                categoriaId = false,
                cuentaOrigenId = false,
                cuentaDestinoId = false,
                transaccionRecurrenteId = false,
                deudasRefs = false,
                aportesMetaRefs = false,
                abonosDeudaRefs = false,
                reembolsosComoOriginal = false,
                reembolsosComoDevolucion = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (deudasRefs) db.deudas,
                    if (aportesMetaRefs) db.aportesMeta,
                    if (abonosDeudaRefs) db.abonosDeuda,
                    if (reembolsosComoOriginal) db.reembolsos,
                    if (reembolsosComoDevolucion) db.reembolsos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (tipoTransaccionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tipoTransaccionId,
                                    referencedTable:
                                        $$TransaccionesTableReferences
                                            ._tipoTransaccionIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesTableReferences
                                            ._tipoTransaccionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable:
                                        $$TransaccionesTableReferences
                                            ._categoriaIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesTableReferences
                                            ._categoriaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (cuentaOrigenId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaOrigenId,
                                    referencedTable:
                                        $$TransaccionesTableReferences
                                            ._cuentaOrigenIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesTableReferences
                                            ._cuentaOrigenIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (cuentaDestinoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaDestinoId,
                                    referencedTable:
                                        $$TransaccionesTableReferences
                                            ._cuentaDestinoIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesTableReferences
                                            ._cuentaDestinoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (transaccionRecurrenteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn:
                                        table.transaccionRecurrenteId,
                                    referencedTable:
                                        $$TransaccionesTableReferences
                                            ._transaccionRecurrenteIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesTableReferences
                                            ._transaccionRecurrenteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (deudasRefs)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRow,
                          $TransaccionesTable,
                          DeudaRow,
                          $DeudasTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransaccionesTableReferences
                              ._deudasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesTableReferences(
                                db,
                                table,
                                p0,
                              ).deudasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_origen_id',
                          typedResults: items,
                        ),
                      if (aportesMetaRefs)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRow,
                          $TransaccionesTable,
                          AporteMetaRow,
                          $AportesMetaTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransaccionesTableReferences
                              ._aportesMetaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesTableReferences(
                                db,
                                table,
                                p0,
                              ).aportesMetaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_id',
                          typedResults: items,
                        ),
                      if (abonosDeudaRefs)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRow,
                          $TransaccionesTable,
                          AbonoDeudaRow,
                          $AbonosDeudaTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransaccionesTableReferences
                              ._abonosDeudaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesTableReferences(
                                db,
                                table,
                                p0,
                              ).abonosDeudaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_id',
                          typedResults: items,
                        ),
                      if (reembolsosComoOriginal)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRow,
                          $TransaccionesTable,
                          ReembolsoRow,
                          $ReembolsosTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransaccionesTableReferences
                              ._reembolsosComoOriginalTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesTableReferences(
                                db,
                                table,
                                p0,
                              ).reembolsosComoOriginal,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_original_id',
                          typedResults: items,
                        ),
                      if (reembolsosComoDevolucion)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRow,
                          $TransaccionesTable,
                          ReembolsoRow,
                          $ReembolsosTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransaccionesTableReferences
                              ._reembolsosComoDevolucionTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesTableReferences(
                                db,
                                table,
                                p0,
                              ).reembolsosComoDevolucion,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_devolucion_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransaccionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionesTable,
      TransaccionRow,
      $$TransaccionesTableFilterComposer,
      $$TransaccionesTableOrderingComposer,
      $$TransaccionesTableAnnotationComposer,
      $$TransaccionesTableCreateCompanionBuilder,
      $$TransaccionesTableUpdateCompanionBuilder,
      (TransaccionRow, $$TransaccionesTableReferences),
      TransaccionRow,
      PrefetchHooks Function({
        bool tipoTransaccionId,
        bool categoriaId,
        bool cuentaOrigenId,
        bool cuentaDestinoId,
        bool transaccionRecurrenteId,
        bool deudasRefs,
        bool aportesMetaRefs,
        bool abonosDeudaRefs,
        bool reembolsosComoOriginal,
        bool reembolsosComoDevolucion,
      })
    >;
typedef $$DeudasTableCreateCompanionBuilder =
    DeudasCompanion Function({
      Value<int> id,
      required String tipoDeuda,
      required String contacto,
      required int montoInicial,
      required int montoRestante,
      required DateTime fechaAdquisicion,
      Value<DateTime?> fechaVencimiento,
      Value<String?> descripcion,
      Value<String> estado,
      Value<int?> transaccionOrigenId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DeudasTableUpdateCompanionBuilder =
    DeudasCompanion Function({
      Value<int> id,
      Value<String> tipoDeuda,
      Value<String> contacto,
      Value<int> montoInicial,
      Value<int> montoRestante,
      Value<DateTime> fechaAdquisicion,
      Value<DateTime?> fechaVencimiento,
      Value<String?> descripcion,
      Value<String> estado,
      Value<int?> transaccionOrigenId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DeudasTableReferences
    extends BaseReferences<_$AppDatabase, $DeudasTable, DeudaRow> {
  $$DeudasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TransaccionesTable _transaccionOrigenIdTable(_$AppDatabase db) => db
      .transacciones
      .createAlias('deudas__transaccion_origen_id__transacciones__id');

  $$TransaccionesTableProcessedTableManager? get transaccionOrigenId {
    final $_column = $_itemColumn<int>('transaccion_origen_id');
    if ($_column == null) return null;
    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transaccionOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $TransaccionesRecurrentesTable,
    List<TransaccionRecurrenteRow>
  >
  _transaccionesRecurrentesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaccionesRecurrentes,
        aliasName: 'deudas__id__transacciones_recurrentes__deuda_id',
      );

  $$TransaccionesRecurrentesTableProcessedTableManager
  get transaccionesRecurrentesRefs {
    final manager = $$TransaccionesRecurrentesTableTableManager(
      $_db,
      $_db.transaccionesRecurrentes,
    ).filter((f) => f.deudaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaccionesRecurrentesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AbonosDeudaTable, List<AbonoDeudaRow>>
  _abonosDeudaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.abonosDeuda,
    aliasName: 'deudas__id__abonos_deuda__deuda_id',
  );

  $$AbonosDeudaTableProcessedTableManager get abonosDeudaRefs {
    final manager = $$AbonosDeudaTableTableManager(
      $_db,
      $_db.abonosDeuda,
    ).filter((f) => f.deudaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_abonosDeudaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DeudasTableFilterComposer
    extends Composer<_$AppDatabase, $DeudasTable> {
  $$DeudasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoDeuda => $composableBuilder(
    column: $table.tipoDeuda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contacto => $composableBuilder(
    column: $table.contacto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoInicial => $composableBuilder(
    column: $table.montoInicial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoRestante => $composableBuilder(
    column: $table.montoRestante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int>
  get fechaAdquisicion => $composableBuilder(
    column: $table.fechaAdquisicion,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int>
  get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$TransaccionesTableFilterComposer get transaccionOrigenId {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOrigenId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transaccionesRecurrentesRefs(
    Expression<bool> Function($$TransaccionesRecurrentesTableFilterComposer f)
    f,
  ) {
    final $$TransaccionesRecurrentesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.deudaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableFilterComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> abonosDeudaRefs(
    Expression<bool> Function($$AbonosDeudaTableFilterComposer f) f,
  ) {
    final $$AbonosDeudaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.abonosDeuda,
      getReferencedColumn: (t) => t.deudaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AbonosDeudaTableFilterComposer(
            $db: $db,
            $table: $db.abonosDeuda,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeudasTableOrderingComposer
    extends Composer<_$AppDatabase, $DeudasTable> {
  $$DeudasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoDeuda => $composableBuilder(
    column: $table.tipoDeuda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contacto => $composableBuilder(
    column: $table.contacto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoInicial => $composableBuilder(
    column: $table.montoInicial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoRestante => $composableBuilder(
    column: $table.montoRestante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaAdquisicion => $composableBuilder(
    column: $table.fechaAdquisicion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransaccionesTableOrderingComposer get transaccionOrigenId {
    final $$TransaccionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOrigenId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableOrderingComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeudasTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeudasTable> {
  $$DeudasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipoDeuda =>
      $composableBuilder(column: $table.tipoDeuda, builder: (column) => column);

  GeneratedColumn<String> get contacto =>
      $composableBuilder(column: $table.contacto, builder: (column) => column);

  GeneratedColumn<int> get montoInicial => $composableBuilder(
    column: $table.montoInicial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoRestante => $composableBuilder(
    column: $table.montoRestante,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get fechaAdquisicion =>
      $composableBuilder(
        column: $table.fechaAdquisicion,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime?, int> get fechaVencimiento =>
      $composableBuilder(
        column: $table.fechaVencimiento,
        builder: (column) => column,
      );

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TransaccionesTableAnnotationComposer get transaccionOrigenId {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOrigenId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transaccionesRecurrentesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesRecurrentesTableAnnotationComposer a)
    f,
  ) {
    final $$TransaccionesRecurrentesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaccionesRecurrentes,
          getReferencedColumn: (t) => t.deudaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: $db,
                $table: $db.transaccionesRecurrentes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> abonosDeudaRefs<T extends Object>(
    Expression<T> Function($$AbonosDeudaTableAnnotationComposer a) f,
  ) {
    final $$AbonosDeudaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.abonosDeuda,
      getReferencedColumn: (t) => t.deudaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AbonosDeudaTableAnnotationComposer(
            $db: $db,
            $table: $db.abonosDeuda,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeudasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeudasTable,
          DeudaRow,
          $$DeudasTableFilterComposer,
          $$DeudasTableOrderingComposer,
          $$DeudasTableAnnotationComposer,
          $$DeudasTableCreateCompanionBuilder,
          $$DeudasTableUpdateCompanionBuilder,
          (DeudaRow, $$DeudasTableReferences),
          DeudaRow,
          PrefetchHooks Function({
            bool transaccionOrigenId,
            bool transaccionesRecurrentesRefs,
            bool abonosDeudaRefs,
          })
        > {
  $$DeudasTableTableManager(_$AppDatabase db, $DeudasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeudasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeudasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeudasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tipoDeuda = const Value.absent(),
                Value<String> contacto = const Value.absent(),
                Value<int> montoInicial = const Value.absent(),
                Value<int> montoRestante = const Value.absent(),
                Value<DateTime> fechaAdquisicion = const Value.absent(),
                Value<DateTime?> fechaVencimiento = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int?> transaccionOrigenId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DeudasCompanion(
                id: id,
                tipoDeuda: tipoDeuda,
                contacto: contacto,
                montoInicial: montoInicial,
                montoRestante: montoRestante,
                fechaAdquisicion: fechaAdquisicion,
                fechaVencimiento: fechaVencimiento,
                descripcion: descripcion,
                estado: estado,
                transaccionOrigenId: transaccionOrigenId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tipoDeuda,
                required String contacto,
                required int montoInicial,
                required int montoRestante,
                required DateTime fechaAdquisicion,
                Value<DateTime?> fechaVencimiento = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int?> transaccionOrigenId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DeudasCompanion.insert(
                id: id,
                tipoDeuda: tipoDeuda,
                contacto: contacto,
                montoInicial: montoInicial,
                montoRestante: montoRestante,
                fechaAdquisicion: fechaAdquisicion,
                fechaVencimiento: fechaVencimiento,
                descripcion: descripcion,
                estado: estado,
                transaccionOrigenId: transaccionOrigenId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeudasTable, DeudaRow>(table),
                  $$DeudasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionOrigenId = false,
                transaccionesRecurrentesRefs = false,
                abonosDeudaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesRecurrentesRefs)
                      db.transaccionesRecurrentes,
                    if (abonosDeudaRefs) db.abonosDeuda,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (transaccionOrigenId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.transaccionOrigenId,
                                    referencedTable: $$DeudasTableReferences
                                        ._transaccionOrigenIdTable(db),
                                    referencedColumn: $$DeudasTableReferences
                                        ._transaccionOrigenIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesRecurrentesRefs)
                        await $_getPrefetchedDataByColumns<
                          DeudaRow,
                          $DeudasTable,
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeudasTableReferences
                              ._transaccionesRecurrentesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeudasTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRecurrentesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'deuda_id',
                          typedResults: items,
                        ),
                      if (abonosDeudaRefs)
                        await $_getPrefetchedDataByColumns<
                          DeudaRow,
                          $DeudasTable,
                          AbonoDeudaRow,
                          $AbonosDeudaTable
                        >(
                          currentTable: table,
                          referencedTable: $$DeudasTableReferences
                              ._abonosDeudaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeudasTableReferences(
                                db,
                                table,
                                p0,
                              ).abonosDeudaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'deuda_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DeudasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeudasTable,
      DeudaRow,
      $$DeudasTableFilterComposer,
      $$DeudasTableOrderingComposer,
      $$DeudasTableAnnotationComposer,
      $$DeudasTableCreateCompanionBuilder,
      $$DeudasTableUpdateCompanionBuilder,
      (DeudaRow, $$DeudasTableReferences),
      DeudaRow,
      PrefetchHooks Function({
        bool transaccionOrigenId,
        bool transaccionesRecurrentesRefs,
        bool abonosDeudaRefs,
      })
    >;
typedef $$TransaccionesRecurrentesTableCreateCompanionBuilder =
    TransaccionesRecurrentesCompanion Function({
      Value<int> id,
      required int monto,
      Value<String?> descripcion,
      required int tipoTransaccionId,
      required int categoriaId,
      Value<int?> cuentaOrigenId,
      Value<int?> cuentaDestinoId,
      Value<int?> metaId,
      Value<int?> deudaId,
      required String frecuencia,
      required DateTime fechaInicio,
      required DateTime fechaProximaEjecucion,
      Value<DateTime?> fechaFin,
      Value<String> estado,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$TransaccionesRecurrentesTableUpdateCompanionBuilder =
    TransaccionesRecurrentesCompanion Function({
      Value<int> id,
      Value<int> monto,
      Value<String?> descripcion,
      Value<int> tipoTransaccionId,
      Value<int> categoriaId,
      Value<int?> cuentaOrigenId,
      Value<int?> cuentaDestinoId,
      Value<int?> metaId,
      Value<int?> deudaId,
      Value<String> frecuencia,
      Value<DateTime> fechaInicio,
      Value<DateTime> fechaProximaEjecucion,
      Value<DateTime?> fechaFin,
      Value<String> estado,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$TransaccionesRecurrentesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransaccionesRecurrentesTable,
          TransaccionRecurrenteRow
        > {
  $$TransaccionesRecurrentesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TiposTransaccionTable _tipoTransaccionIdTable(_$AppDatabase db) =>
      db.tiposTransaccion.createAlias(
        'transacciones_recurrentes__tipo_transaccion_id__tipos_transaccion__id',
      );

  $$TiposTransaccionTableProcessedTableManager get tipoTransaccionId {
    final $_column = $_itemColumn<int>('tipo_transaccion_id')!;

    final manager = $$TiposTransaccionTableTableManager(
      $_db,
      $_db.tiposTransaccion,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tipoTransaccionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) => db.categorias
      .createAlias('transacciones_recurrentes__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableManager(
      $_db,
      $_db.categorias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CuentasTable _cuentaOrigenIdTable(_$AppDatabase db) => db.cuentas
      .createAlias('transacciones_recurrentes__cuenta_origen_id__cuentas__id');

  $$CuentasTableProcessedTableManager? get cuentaOrigenId {
    final $_column = $_itemColumn<int>('cuenta_origen_id');
    if ($_column == null) return null;
    final manager = $$CuentasTableTableManager(
      $_db,
      $_db.cuentas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CuentasTable _cuentaDestinoIdTable(_$AppDatabase db) => db.cuentas
      .createAlias('transacciones_recurrentes__cuenta_destino_id__cuentas__id');

  $$CuentasTableProcessedTableManager? get cuentaDestinoId {
    final $_column = $_itemColumn<int>('cuenta_destino_id');
    if ($_column == null) return null;
    final manager = $$CuentasTableTableManager(
      $_db,
      $_db.cuentas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MetasAhorroTable _metaIdTable(_$AppDatabase db) => db.metasAhorro
      .createAlias('transacciones_recurrentes__meta_id__metas_ahorro__id');

  $$MetasAhorroTableProcessedTableManager? get metaId {
    final $_column = $_itemColumn<int>('meta_id');
    if ($_column == null) return null;
    final manager = $$MetasAhorroTableTableManager(
      $_db,
      $_db.metasAhorro,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_metaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DeudasTable _deudaIdTable(_$AppDatabase db) =>
      db.deudas.createAlias('transacciones_recurrentes__deuda_id__deudas__id');

  $$DeudasTableProcessedTableManager? get deudaId {
    final $_column = $_itemColumn<int>('deuda_id');
    if ($_column == null) return null;
    final manager = $$DeudasTableTableManager(
      $_db,
      $_db.deudas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deudaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TransaccionesTable, List<TransaccionRow>>
  _transaccionesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transacciones,
    aliasName:
        'transacciones_recurrentes__id__transacciones__transaccion_recurrente_id',
  );

  $$TransaccionesTableProcessedTableManager get transaccionesRefs {
    final manager = $$TransaccionesTableTableManager($_db, $_db.transacciones)
        .filter(
          (f) =>
              f.transaccionRecurrenteId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_transaccionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransaccionesRecurrentesTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionesRecurrentesTable> {
  $$TransaccionesRecurrentesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frecuencia => $composableBuilder(
    column: $table.frecuencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get fechaInicio =>
      $composableBuilder(
        column: $table.fechaInicio,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int>
  get fechaProximaEjecucion => $composableBuilder(
    column: $table.fechaProximaEjecucion,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get fechaFin =>
      $composableBuilder(
        column: $table.fechaFin,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$TiposTransaccionTableFilterComposer get tipoTransaccionId {
    final $$TiposTransaccionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableFilterComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableFilterComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaOrigenId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableFilterComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaDestinoId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableFilterComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableFilterComposer get metaId {
    final $$MetasAhorroTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableFilterComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableFilterComposer get deudaId {
    final $$DeudasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableFilterComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transaccionesRefs(
    Expression<bool> Function($$TransaccionesTableFilterComposer f) f,
  ) {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.transaccionRecurrenteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransaccionesRecurrentesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionesRecurrentesTable> {
  $$TransaccionesRecurrentesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frecuencia => $composableBuilder(
    column: $table.frecuencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaProximaEjecucion => $composableBuilder(
    column: $table.fechaProximaEjecucion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TiposTransaccionTableOrderingComposer get tipoTransaccionId {
    final $$TiposTransaccionTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableOrderingComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableOrderingComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaOrigenId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableOrderingComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaDestinoId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableOrderingComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableOrderingComposer get metaId {
    final $$MetasAhorroTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableOrderingComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableOrderingComposer get deudaId {
    final $$DeudasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableOrderingComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransaccionesRecurrentesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionesRecurrentesTable> {
  $$TransaccionesRecurrentesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frecuencia => $composableBuilder(
    column: $table.frecuencia,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get fechaInicio =>
      $composableBuilder(
        column: $table.fechaInicio,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, int> get fechaProximaEjecucion =>
      $composableBuilder(
        column: $table.fechaProximaEjecucion,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime?, int> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TiposTransaccionTableAnnotationComposer get tipoTransaccionId {
    final $$TiposTransaccionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoTransaccionId,
      referencedTable: $db.tiposTransaccion,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TiposTransaccionTableAnnotationComposer(
            $db: $db,
            $table: $db.tiposTransaccion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableAnnotationComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaOrigenId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaOrigenId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableAnnotationComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaDestinoId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaDestinoId,
      referencedTable: $db.cuentas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CuentasTableAnnotationComposer(
            $db: $db,
            $table: $db.cuentas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableAnnotationComposer get metaId {
    final $$MetasAhorroTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableAnnotationComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableAnnotationComposer get deudaId {
    final $$DeudasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableAnnotationComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transaccionesRefs<T extends Object>(
    Expression<T> Function($$TransaccionesTableAnnotationComposer a) f,
  ) {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.transaccionRecurrenteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransaccionesRecurrentesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionesRecurrentesTable,
          TransaccionRecurrenteRow,
          $$TransaccionesRecurrentesTableFilterComposer,
          $$TransaccionesRecurrentesTableOrderingComposer,
          $$TransaccionesRecurrentesTableAnnotationComposer,
          $$TransaccionesRecurrentesTableCreateCompanionBuilder,
          $$TransaccionesRecurrentesTableUpdateCompanionBuilder,
          (TransaccionRecurrenteRow, $$TransaccionesRecurrentesTableReferences),
          TransaccionRecurrenteRow,
          PrefetchHooks Function({
            bool tipoTransaccionId,
            bool categoriaId,
            bool cuentaOrigenId,
            bool cuentaDestinoId,
            bool metaId,
            bool deudaId,
            bool transaccionesRefs,
          })
        > {
  $$TransaccionesRecurrentesTableTableManager(
    _$AppDatabase db,
    $TransaccionesRecurrentesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionesRecurrentesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TransaccionesRecurrentesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransaccionesRecurrentesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<int> tipoTransaccionId = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<int?> cuentaOrigenId = const Value.absent(),
                Value<int?> cuentaDestinoId = const Value.absent(),
                Value<int?> metaId = const Value.absent(),
                Value<int?> deudaId = const Value.absent(),
                Value<String> frecuencia = const Value.absent(),
                Value<DateTime> fechaInicio = const Value.absent(),
                Value<DateTime> fechaProximaEjecucion = const Value.absent(),
                Value<DateTime?> fechaFin = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransaccionesRecurrentesCompanion(
                id: id,
                monto: monto,
                descripcion: descripcion,
                tipoTransaccionId: tipoTransaccionId,
                categoriaId: categoriaId,
                cuentaOrigenId: cuentaOrigenId,
                cuentaDestinoId: cuentaDestinoId,
                metaId: metaId,
                deudaId: deudaId,
                frecuencia: frecuencia,
                fechaInicio: fechaInicio,
                fechaProximaEjecucion: fechaProximaEjecucion,
                fechaFin: fechaFin,
                estado: estado,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monto,
                Value<String?> descripcion = const Value.absent(),
                required int tipoTransaccionId,
                required int categoriaId,
                Value<int?> cuentaOrigenId = const Value.absent(),
                Value<int?> cuentaDestinoId = const Value.absent(),
                Value<int?> metaId = const Value.absent(),
                Value<int?> deudaId = const Value.absent(),
                required String frecuencia,
                required DateTime fechaInicio,
                required DateTime fechaProximaEjecucion,
                Value<DateTime?> fechaFin = const Value.absent(),
                Value<String> estado = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => TransaccionesRecurrentesCompanion.insert(
                id: id,
                monto: monto,
                descripcion: descripcion,
                tipoTransaccionId: tipoTransaccionId,
                categoriaId: categoriaId,
                cuentaOrigenId: cuentaOrigenId,
                cuentaDestinoId: cuentaDestinoId,
                metaId: metaId,
                deudaId: deudaId,
                frecuencia: frecuencia,
                fechaInicio: fechaInicio,
                fechaProximaEjecucion: fechaProximaEjecucion,
                fechaFin: fechaFin,
                estado: estado,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TransaccionesRecurrentesTable,
                    TransaccionRecurrenteRow
                  >(table),
                  $$TransaccionesRecurrentesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tipoTransaccionId = false,
                categoriaId = false,
                cuentaOrigenId = false,
                cuentaDestinoId = false,
                metaId = false,
                deudaId = false,
                transaccionesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaccionesRefs) db.transacciones,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (tipoTransaccionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tipoTransaccionId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._tipoTransaccionIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._tipoTransaccionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._categoriaIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._categoriaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (cuentaOrigenId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaOrigenId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._cuentaOrigenIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._cuentaOrigenIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (cuentaDestinoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaDestinoId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._cuentaDestinoIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._cuentaDestinoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (metaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.metaId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._metaIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._metaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (deudaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.deudaId,
                                    referencedTable:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._deudaIdTable(db),
                                    referencedColumn:
                                        $$TransaccionesRecurrentesTableReferences
                                            ._deudaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaccionesRefs)
                        await $_getPrefetchedDataByColumns<
                          TransaccionRecurrenteRow,
                          $TransaccionesRecurrentesTable,
                          TransaccionRow,
                          $TransaccionesTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$TransaccionesRecurrentesTableReferences
                                  ._transaccionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaccionesRecurrentesTableReferences(
                                db,
                                table,
                                p0,
                              ).transaccionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'transaccion_recurrente_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransaccionesRecurrentesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionesRecurrentesTable,
      TransaccionRecurrenteRow,
      $$TransaccionesRecurrentesTableFilterComposer,
      $$TransaccionesRecurrentesTableOrderingComposer,
      $$TransaccionesRecurrentesTableAnnotationComposer,
      $$TransaccionesRecurrentesTableCreateCompanionBuilder,
      $$TransaccionesRecurrentesTableUpdateCompanionBuilder,
      (TransaccionRecurrenteRow, $$TransaccionesRecurrentesTableReferences),
      TransaccionRecurrenteRow,
      PrefetchHooks Function({
        bool tipoTransaccionId,
        bool categoriaId,
        bool cuentaOrigenId,
        bool cuentaDestinoId,
        bool metaId,
        bool deudaId,
        bool transaccionesRefs,
      })
    >;
typedef $$PresupuestosTableCreateCompanionBuilder =
    PresupuestosCompanion Function({
      Value<int> id,
      required int categoriaId,
      required int mes,
      required int anio,
      required int montoLimite,
      Value<bool> alerta80Enviada,
      Value<bool> alerta100Enviada,
      Value<int?> heredadoDeId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$PresupuestosTableUpdateCompanionBuilder =
    PresupuestosCompanion Function({
      Value<int> id,
      Value<int> categoriaId,
      Value<int> mes,
      Value<int> anio,
      Value<int> montoLimite,
      Value<bool> alerta80Enviada,
      Value<bool> alerta100Enviada,
      Value<int?> heredadoDeId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$PresupuestosTableReferences
    extends BaseReferences<_$AppDatabase, $PresupuestosTable, PresupuestoRow> {
  $$PresupuestosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) =>
      db.categorias.createAlias('presupuestos__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableManager(
      $_db,
      $_db.categorias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PresupuestosTable _heredadoDeIdTable(_$AppDatabase db) => db
      .presupuestos
      .createAlias('presupuestos__heredado_de_id__presupuestos__id');

  $$PresupuestosTableProcessedTableManager? get heredadoDeId {
    final $_column = $_itemColumn<int>('heredado_de_id');
    if ($_column == null) return null;
    final manager = $$PresupuestosTableTableManager(
      $_db,
      $_db.presupuestos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_heredadoDeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PresupuestosTableFilterComposer
    extends Composer<_$AppDatabase, $PresupuestosTable> {
  $$PresupuestosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mes => $composableBuilder(
    column: $table.mes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoLimite => $composableBuilder(
    column: $table.montoLimite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableFilterComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PresupuestosTableFilterComposer get heredadoDeId {
    final $$PresupuestosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.heredadoDeId,
      referencedTable: $db.presupuestos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PresupuestosTableFilterComposer(
            $db: $db,
            $table: $db.presupuestos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PresupuestosTableOrderingComposer
    extends Composer<_$AppDatabase, $PresupuestosTable> {
  $$PresupuestosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mes => $composableBuilder(
    column: $table.mes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoLimite => $composableBuilder(
    column: $table.montoLimite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableOrderingComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PresupuestosTableOrderingComposer get heredadoDeId {
    final $$PresupuestosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.heredadoDeId,
      referencedTable: $db.presupuestos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PresupuestosTableOrderingComposer(
            $db: $db,
            $table: $db.presupuestos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PresupuestosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PresupuestosTable> {
  $$PresupuestosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get mes =>
      $composableBuilder(column: $table.mes, builder: (column) => column);

  GeneratedColumn<int> get anio =>
      $composableBuilder(column: $table.anio, builder: (column) => column);

  GeneratedColumn<int> get montoLimite => $composableBuilder(
    column: $table.montoLimite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alerta80Enviada => $composableBuilder(
    column: $table.alerta80Enviada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alerta100Enviada => $composableBuilder(
    column: $table.alerta100Enviada,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableAnnotationComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PresupuestosTableAnnotationComposer get heredadoDeId {
    final $$PresupuestosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.heredadoDeId,
      referencedTable: $db.presupuestos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PresupuestosTableAnnotationComposer(
            $db: $db,
            $table: $db.presupuestos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PresupuestosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PresupuestosTable,
          PresupuestoRow,
          $$PresupuestosTableFilterComposer,
          $$PresupuestosTableOrderingComposer,
          $$PresupuestosTableAnnotationComposer,
          $$PresupuestosTableCreateCompanionBuilder,
          $$PresupuestosTableUpdateCompanionBuilder,
          (PresupuestoRow, $$PresupuestosTableReferences),
          PresupuestoRow,
          PrefetchHooks Function({bool categoriaId, bool heredadoDeId})
        > {
  $$PresupuestosTableTableManager(_$AppDatabase db, $PresupuestosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PresupuestosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PresupuestosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PresupuestosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<int> mes = const Value.absent(),
                Value<int> anio = const Value.absent(),
                Value<int> montoLimite = const Value.absent(),
                Value<bool> alerta80Enviada = const Value.absent(),
                Value<bool> alerta100Enviada = const Value.absent(),
                Value<int?> heredadoDeId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PresupuestosCompanion(
                id: id,
                categoriaId: categoriaId,
                mes: mes,
                anio: anio,
                montoLimite: montoLimite,
                alerta80Enviada: alerta80Enviada,
                alerta100Enviada: alerta100Enviada,
                heredadoDeId: heredadoDeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoriaId,
                required int mes,
                required int anio,
                required int montoLimite,
                Value<bool> alerta80Enviada = const Value.absent(),
                Value<bool> alerta100Enviada = const Value.absent(),
                Value<int?> heredadoDeId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => PresupuestosCompanion.insert(
                id: id,
                categoriaId: categoriaId,
                mes: mes,
                anio: anio,
                montoLimite: montoLimite,
                alerta80Enviada: alerta80Enviada,
                alerta100Enviada: alerta100Enviada,
                heredadoDeId: heredadoDeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PresupuestosTable, PresupuestoRow>(table),
                  $$PresupuestosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoriaId = false, heredadoDeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (categoriaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoriaId,
                                referencedTable: $$PresupuestosTableReferences
                                    ._categoriaIdTable(db),
                                referencedColumn: $$PresupuestosTableReferences
                                    ._categoriaIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (heredadoDeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.heredadoDeId,
                                referencedTable: $$PresupuestosTableReferences
                                    ._heredadoDeIdTable(db),
                                referencedColumn: $$PresupuestosTableReferences
                                    ._heredadoDeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PresupuestosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PresupuestosTable,
      PresupuestoRow,
      $$PresupuestosTableFilterComposer,
      $$PresupuestosTableOrderingComposer,
      $$PresupuestosTableAnnotationComposer,
      $$PresupuestosTableCreateCompanionBuilder,
      $$PresupuestosTableUpdateCompanionBuilder,
      (PresupuestoRow, $$PresupuestosTableReferences),
      PresupuestoRow,
      PrefetchHooks Function({bool categoriaId, bool heredadoDeId})
    >;
typedef $$AportesMetaTableCreateCompanionBuilder =
    AportesMetaCompanion Function({
      Value<int> id,
      required int transaccionId,
      required int metaId,
    });
typedef $$AportesMetaTableUpdateCompanionBuilder =
    AportesMetaCompanion Function({
      Value<int> id,
      Value<int> transaccionId,
      Value<int> metaId,
    });

final class $$AportesMetaTableReferences
    extends BaseReferences<_$AppDatabase, $AportesMetaTable, AporteMetaRow> {
  $$AportesMetaTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TransaccionesTable _transaccionIdTable(_$AppDatabase db) => db
      .transacciones
      .createAlias('aportes_meta__transaccion_id__transacciones__id');

  $$TransaccionesTableProcessedTableManager get transaccionId {
    final $_column = $_itemColumn<int>('transaccion_id')!;

    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transaccionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MetasAhorroTable _metaIdTable(_$AppDatabase db) =>
      db.metasAhorro.createAlias('aportes_meta__meta_id__metas_ahorro__id');

  $$MetasAhorroTableProcessedTableManager get metaId {
    final $_column = $_itemColumn<int>('meta_id')!;

    final manager = $$MetasAhorroTableTableManager(
      $_db,
      $_db.metasAhorro,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_metaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AportesMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AportesMetaTable> {
  $$AportesMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$TransaccionesTableFilterComposer get transaccionId {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableFilterComposer get metaId {
    final $$MetasAhorroTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableFilterComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AportesMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AportesMetaTable> {
  $$AportesMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransaccionesTableOrderingComposer get transaccionId {
    final $$TransaccionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableOrderingComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableOrderingComposer get metaId {
    final $$MetasAhorroTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableOrderingComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AportesMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AportesMetaTable> {
  $$AportesMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$TransaccionesTableAnnotationComposer get transaccionId {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MetasAhorroTableAnnotationComposer get metaId {
    final $$MetasAhorroTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metaId,
      referencedTable: $db.metasAhorro,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MetasAhorroTableAnnotationComposer(
            $db: $db,
            $table: $db.metasAhorro,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AportesMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AportesMetaTable,
          AporteMetaRow,
          $$AportesMetaTableFilterComposer,
          $$AportesMetaTableOrderingComposer,
          $$AportesMetaTableAnnotationComposer,
          $$AportesMetaTableCreateCompanionBuilder,
          $$AportesMetaTableUpdateCompanionBuilder,
          (AporteMetaRow, $$AportesMetaTableReferences),
          AporteMetaRow,
          PrefetchHooks Function({bool transaccionId, bool metaId})
        > {
  $$AportesMetaTableTableManager(_$AppDatabase db, $AportesMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AportesMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AportesMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AportesMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> transaccionId = const Value.absent(),
                Value<int> metaId = const Value.absent(),
              }) => AportesMetaCompanion(
                id: id,
                transaccionId: transaccionId,
                metaId: metaId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int transaccionId,
                required int metaId,
              }) => AportesMetaCompanion.insert(
                id: id,
                transaccionId: transaccionId,
                metaId: metaId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AportesMetaTable, AporteMetaRow>(table),
                  $$AportesMetaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transaccionId = false, metaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (transaccionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.transaccionId,
                                referencedTable: $$AportesMetaTableReferences
                                    ._transaccionIdTable(db),
                                referencedColumn: $$AportesMetaTableReferences
                                    ._transaccionIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (metaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.metaId,
                                referencedTable: $$AportesMetaTableReferences
                                    ._metaIdTable(db),
                                referencedColumn: $$AportesMetaTableReferences
                                    ._metaIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AportesMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AportesMetaTable,
      AporteMetaRow,
      $$AportesMetaTableFilterComposer,
      $$AportesMetaTableOrderingComposer,
      $$AportesMetaTableAnnotationComposer,
      $$AportesMetaTableCreateCompanionBuilder,
      $$AportesMetaTableUpdateCompanionBuilder,
      (AporteMetaRow, $$AportesMetaTableReferences),
      AporteMetaRow,
      PrefetchHooks Function({bool transaccionId, bool metaId})
    >;
typedef $$AbonosDeudaTableCreateCompanionBuilder =
    AbonosDeudaCompanion Function({
      Value<int> id,
      required int transaccionId,
      required int deudaId,
    });
typedef $$AbonosDeudaTableUpdateCompanionBuilder =
    AbonosDeudaCompanion Function({
      Value<int> id,
      Value<int> transaccionId,
      Value<int> deudaId,
    });

final class $$AbonosDeudaTableReferences
    extends BaseReferences<_$AppDatabase, $AbonosDeudaTable, AbonoDeudaRow> {
  $$AbonosDeudaTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TransaccionesTable _transaccionIdTable(_$AppDatabase db) => db
      .transacciones
      .createAlias('abonos_deuda__transaccion_id__transacciones__id');

  $$TransaccionesTableProcessedTableManager get transaccionId {
    final $_column = $_itemColumn<int>('transaccion_id')!;

    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transaccionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DeudasTable _deudaIdTable(_$AppDatabase db) =>
      db.deudas.createAlias('abonos_deuda__deuda_id__deudas__id');

  $$DeudasTableProcessedTableManager get deudaId {
    final $_column = $_itemColumn<int>('deuda_id')!;

    final manager = $$DeudasTableTableManager(
      $_db,
      $_db.deudas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deudaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AbonosDeudaTableFilterComposer
    extends Composer<_$AppDatabase, $AbonosDeudaTable> {
  $$AbonosDeudaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$TransaccionesTableFilterComposer get transaccionId {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableFilterComposer get deudaId {
    final $$DeudasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableFilterComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosDeudaTableOrderingComposer
    extends Composer<_$AppDatabase, $AbonosDeudaTable> {
  $$AbonosDeudaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransaccionesTableOrderingComposer get transaccionId {
    final $$TransaccionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableOrderingComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableOrderingComposer get deudaId {
    final $$DeudasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableOrderingComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosDeudaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbonosDeudaTable> {
  $$AbonosDeudaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$TransaccionesTableAnnotationComposer get transaccionId {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeudasTableAnnotationComposer get deudaId {
    final $$DeudasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deudaId,
      referencedTable: $db.deudas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeudasTableAnnotationComposer(
            $db: $db,
            $table: $db.deudas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AbonosDeudaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AbonosDeudaTable,
          AbonoDeudaRow,
          $$AbonosDeudaTableFilterComposer,
          $$AbonosDeudaTableOrderingComposer,
          $$AbonosDeudaTableAnnotationComposer,
          $$AbonosDeudaTableCreateCompanionBuilder,
          $$AbonosDeudaTableUpdateCompanionBuilder,
          (AbonoDeudaRow, $$AbonosDeudaTableReferences),
          AbonoDeudaRow,
          PrefetchHooks Function({bool transaccionId, bool deudaId})
        > {
  $$AbonosDeudaTableTableManager(_$AppDatabase db, $AbonosDeudaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbonosDeudaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbonosDeudaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbonosDeudaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> transaccionId = const Value.absent(),
                Value<int> deudaId = const Value.absent(),
              }) => AbonosDeudaCompanion(
                id: id,
                transaccionId: transaccionId,
                deudaId: deudaId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int transaccionId,
                required int deudaId,
              }) => AbonosDeudaCompanion.insert(
                id: id,
                transaccionId: transaccionId,
                deudaId: deudaId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AbonosDeudaTable, AbonoDeudaRow>(table),
                  $$AbonosDeudaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transaccionId = false, deudaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (transaccionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.transaccionId,
                                referencedTable: $$AbonosDeudaTableReferences
                                    ._transaccionIdTable(db),
                                referencedColumn: $$AbonosDeudaTableReferences
                                    ._transaccionIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (deudaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.deudaId,
                                referencedTable: $$AbonosDeudaTableReferences
                                    ._deudaIdTable(db),
                                referencedColumn: $$AbonosDeudaTableReferences
                                    ._deudaIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AbonosDeudaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AbonosDeudaTable,
      AbonoDeudaRow,
      $$AbonosDeudaTableFilterComposer,
      $$AbonosDeudaTableOrderingComposer,
      $$AbonosDeudaTableAnnotationComposer,
      $$AbonosDeudaTableCreateCompanionBuilder,
      $$AbonosDeudaTableUpdateCompanionBuilder,
      (AbonoDeudaRow, $$AbonosDeudaTableReferences),
      AbonoDeudaRow,
      PrefetchHooks Function({bool transaccionId, bool deudaId})
    >;
typedef $$ReembolsosTableCreateCompanionBuilder =
    ReembolsosCompanion Function({
      Value<int> id,
      required int transaccionOriginalId,
      required int transaccionDevolucionId,
    });
typedef $$ReembolsosTableUpdateCompanionBuilder =
    ReembolsosCompanion Function({
      Value<int> id,
      Value<int> transaccionOriginalId,
      Value<int> transaccionDevolucionId,
    });

final class $$ReembolsosTableReferences
    extends BaseReferences<_$AppDatabase, $ReembolsosTable, ReembolsoRow> {
  $$ReembolsosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TransaccionesTable _transaccionOriginalIdTable(_$AppDatabase db) => db
      .transacciones
      .createAlias('reembolsos__transaccion_original_id__transacciones__id');

  $$TransaccionesTableProcessedTableManager get transaccionOriginalId {
    final $_column = $_itemColumn<int>('transaccion_original_id')!;

    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _transaccionOriginalIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransaccionesTable _transaccionDevolucionIdTable(_$AppDatabase db) =>
      db.transacciones.createAlias(
        'reembolsos__transaccion_devolucion_id__transacciones__id',
      );

  $$TransaccionesTableProcessedTableManager get transaccionDevolucionId {
    final $_column = $_itemColumn<int>('transaccion_devolucion_id')!;

    final manager = $$TransaccionesTableTableManager(
      $_db,
      $_db.transacciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _transaccionDevolucionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReembolsosTableFilterComposer
    extends Composer<_$AppDatabase, $ReembolsosTable> {
  $$ReembolsosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$TransaccionesTableFilterComposer get transaccionOriginalId {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOriginalId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesTableFilterComposer get transaccionDevolucionId {
    final $$TransaccionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionDevolucionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableFilterComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReembolsosTableOrderingComposer
    extends Composer<_$AppDatabase, $ReembolsosTable> {
  $$ReembolsosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransaccionesTableOrderingComposer get transaccionOriginalId {
    final $$TransaccionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOriginalId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableOrderingComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesTableOrderingComposer get transaccionDevolucionId {
    final $$TransaccionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionDevolucionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableOrderingComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReembolsosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReembolsosTable> {
  $$ReembolsosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$TransaccionesTableAnnotationComposer get transaccionOriginalId {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionOriginalId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransaccionesTableAnnotationComposer get transaccionDevolucionId {
    final $$TransaccionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaccionDevolucionId,
      referencedTable: $db.transacciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaccionesTableAnnotationComposer(
            $db: $db,
            $table: $db.transacciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReembolsosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReembolsosTable,
          ReembolsoRow,
          $$ReembolsosTableFilterComposer,
          $$ReembolsosTableOrderingComposer,
          $$ReembolsosTableAnnotationComposer,
          $$ReembolsosTableCreateCompanionBuilder,
          $$ReembolsosTableUpdateCompanionBuilder,
          (ReembolsoRow, $$ReembolsosTableReferences),
          ReembolsoRow,
          PrefetchHooks Function({
            bool transaccionOriginalId,
            bool transaccionDevolucionId,
          })
        > {
  $$ReembolsosTableTableManager(_$AppDatabase db, $ReembolsosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReembolsosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReembolsosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReembolsosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> transaccionOriginalId = const Value.absent(),
                Value<int> transaccionDevolucionId = const Value.absent(),
              }) => ReembolsosCompanion(
                id: id,
                transaccionOriginalId: transaccionOriginalId,
                transaccionDevolucionId: transaccionDevolucionId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int transaccionOriginalId,
                required int transaccionDevolucionId,
              }) => ReembolsosCompanion.insert(
                id: id,
                transaccionOriginalId: transaccionOriginalId,
                transaccionDevolucionId: transaccionDevolucionId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReembolsosTable, ReembolsoRow>(table),
                  $$ReembolsosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transaccionOriginalId = false,
                transaccionDevolucionId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (transaccionOriginalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.transaccionOriginalId,
                                    referencedTable: $$ReembolsosTableReferences
                                        ._transaccionOriginalIdTable(db),
                                    referencedColumn:
                                        $$ReembolsosTableReferences
                                            ._transaccionOriginalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (transaccionDevolucionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn:
                                        table.transaccionDevolucionId,
                                    referencedTable: $$ReembolsosTableReferences
                                        ._transaccionDevolucionIdTable(db),
                                    referencedColumn:
                                        $$ReembolsosTableReferences
                                            ._transaccionDevolucionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$ReembolsosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReembolsosTable,
      ReembolsoRow,
      $$ReembolsosTableFilterComposer,
      $$ReembolsosTableOrderingComposer,
      $$ReembolsosTableAnnotationComposer,
      $$ReembolsosTableCreateCompanionBuilder,
      $$ReembolsosTableUpdateCompanionBuilder,
      (ReembolsoRow, $$ReembolsosTableReferences),
      ReembolsoRow,
      PrefetchHooks Function({
        bool transaccionOriginalId,
        bool transaccionDevolucionId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ConfiguracionAppTableTableManager get configuracionApp =>
      $$ConfiguracionAppTableTableManager(_db, _db.configuracionApp);
  $$CuentasTableTableManager get cuentas =>
      $$CuentasTableTableManager(_db, _db.cuentas);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$TiposTransaccionTableTableManager get tiposTransaccion =>
      $$TiposTransaccionTableTableManager(_db, _db.tiposTransaccion);
  $$MetasAhorroTableTableManager get metasAhorro =>
      $$MetasAhorroTableTableManager(_db, _db.metasAhorro);
  $$TransaccionesTableTableManager get transacciones =>
      $$TransaccionesTableTableManager(_db, _db.transacciones);
  $$DeudasTableTableManager get deudas =>
      $$DeudasTableTableManager(_db, _db.deudas);
  $$TransaccionesRecurrentesTableTableManager get transaccionesRecurrentes =>
      $$TransaccionesRecurrentesTableTableManager(
        _db,
        _db.transaccionesRecurrentes,
      );
  $$PresupuestosTableTableManager get presupuestos =>
      $$PresupuestosTableTableManager(_db, _db.presupuestos);
  $$AportesMetaTableTableManager get aportesMeta =>
      $$AportesMetaTableTableManager(_db, _db.aportesMeta);
  $$AbonosDeudaTableTableManager get abonosDeuda =>
      $$AbonosDeudaTableTableManager(_db, _db.abonosDeuda);
  $$ReembolsosTableTableManager get reembolsos =>
      $$ReembolsosTableTableManager(_db, _db.reembolsos);
}
