// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProgramasTable extends Programas
    with TableInfo<$ProgramasTable, ProgramaEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
      'codigo', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomesComunsMeta =
      const VerificationMeta('nomesComuns');
  @override
  late final GeneratedColumn<String> nomesComuns = GeneratedColumn<String>(
      'nomes_comuns', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nomeCientificoMeta =
      const VerificationMeta('nomeCientifico');
  @override
  late final GeneratedColumn<String> nomeCientifico = GeneratedColumn<String>(
      'nome_cientifico', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncMeta =
      const VerificationMeta('lastSync');
  @override
  late final GeneratedColumn<DateTime> lastSync = GeneratedColumn<DateTime>(
      'last_sync', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, codigo, nome, nomesComuns, nomeCientifico, lastSync];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programas';
  @override
  VerificationContext validateIntegrity(Insertable<ProgramaEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('codigo')) {
      context.handle(_codigoMeta,
          codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('nomes_comuns')) {
      context.handle(
          _nomesComunsMeta,
          nomesComuns.isAcceptableOrUnknown(
              data['nomes_comuns']!, _nomesComunsMeta));
    }
    if (data.containsKey('nome_cientifico')) {
      context.handle(
          _nomeCientificoMeta,
          nomeCientifico.isAcceptableOrUnknown(
              data['nome_cientifico']!, _nomeCientificoMeta));
    }
    if (data.containsKey('last_sync')) {
      context.handle(_lastSyncMeta,
          lastSync.isAcceptableOrUnknown(data['last_sync']!, _lastSyncMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramaEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramaEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      codigo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}codigo']),
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      nomesComuns: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nomes_comuns']),
      nomeCientifico: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_cientifico']),
      lastSync: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_sync']),
    );
  }

  @override
  $ProgramasTable createAlias(String alias) {
    return $ProgramasTable(attachedDatabase, alias);
  }
}

class ProgramaEntity extends DataClass implements Insertable<ProgramaEntity> {
  final String id;
  final String? codigo;
  final String nome;
  final String? nomesComuns;
  final String? nomeCientifico;
  final DateTime? lastSync;
  const ProgramaEntity(
      {required this.id,
      this.codigo,
      required this.nome,
      this.nomesComuns,
      this.nomeCientifico,
      this.lastSync});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || codigo != null) {
      map['codigo'] = Variable<String>(codigo);
    }
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || nomesComuns != null) {
      map['nomes_comuns'] = Variable<String>(nomesComuns);
    }
    if (!nullToAbsent || nomeCientifico != null) {
      map['nome_cientifico'] = Variable<String>(nomeCientifico);
    }
    if (!nullToAbsent || lastSync != null) {
      map['last_sync'] = Variable<DateTime>(lastSync);
    }
    return map;
  }

  ProgramasCompanion toCompanion(bool nullToAbsent) {
    return ProgramasCompanion(
      id: Value(id),
      codigo:
          codigo == null && nullToAbsent ? const Value.absent() : Value(codigo),
      nome: Value(nome),
      nomesComuns: nomesComuns == null && nullToAbsent
          ? const Value.absent()
          : Value(nomesComuns),
      nomeCientifico: nomeCientifico == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeCientifico),
      lastSync: lastSync == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSync),
    );
  }

  factory ProgramaEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramaEntity(
      id: serializer.fromJson<String>(json['id']),
      codigo: serializer.fromJson<String?>(json['codigo']),
      nome: serializer.fromJson<String>(json['nome']),
      nomesComuns: serializer.fromJson<String?>(json['nomesComuns']),
      nomeCientifico: serializer.fromJson<String?>(json['nomeCientifico']),
      lastSync: serializer.fromJson<DateTime?>(json['lastSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'codigo': serializer.toJson<String?>(codigo),
      'nome': serializer.toJson<String>(nome),
      'nomesComuns': serializer.toJson<String?>(nomesComuns),
      'nomeCientifico': serializer.toJson<String?>(nomeCientifico),
      'lastSync': serializer.toJson<DateTime?>(lastSync),
    };
  }

  ProgramaEntity copyWith(
          {String? id,
          Value<String?> codigo = const Value.absent(),
          String? nome,
          Value<String?> nomesComuns = const Value.absent(),
          Value<String?> nomeCientifico = const Value.absent(),
          Value<DateTime?> lastSync = const Value.absent()}) =>
      ProgramaEntity(
        id: id ?? this.id,
        codigo: codigo.present ? codigo.value : this.codigo,
        nome: nome ?? this.nome,
        nomesComuns: nomesComuns.present ? nomesComuns.value : this.nomesComuns,
        nomeCientifico:
            nomeCientifico.present ? nomeCientifico.value : this.nomeCientifico,
        lastSync: lastSync.present ? lastSync.value : this.lastSync,
      );
  ProgramaEntity copyWithCompanion(ProgramasCompanion data) {
    return ProgramaEntity(
      id: data.id.present ? data.id.value : this.id,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      nome: data.nome.present ? data.nome.value : this.nome,
      nomesComuns:
          data.nomesComuns.present ? data.nomesComuns.value : this.nomesComuns,
      nomeCientifico: data.nomeCientifico.present
          ? data.nomeCientifico.value
          : this.nomeCientifico,
      lastSync: data.lastSync.present ? data.lastSync.value : this.lastSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramaEntity(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nome: $nome, ')
          ..write('nomesComuns: $nomesComuns, ')
          ..write('nomeCientifico: $nomeCientifico, ')
          ..write('lastSync: $lastSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, codigo, nome, nomesComuns, nomeCientifico, lastSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramaEntity &&
          other.id == this.id &&
          other.codigo == this.codigo &&
          other.nome == this.nome &&
          other.nomesComuns == this.nomesComuns &&
          other.nomeCientifico == this.nomeCientifico &&
          other.lastSync == this.lastSync);
}

class ProgramasCompanion extends UpdateCompanion<ProgramaEntity> {
  final Value<String> id;
  final Value<String?> codigo;
  final Value<String> nome;
  final Value<String?> nomesComuns;
  final Value<String?> nomeCientifico;
  final Value<DateTime?> lastSync;
  final Value<int> rowid;
  const ProgramasCompanion({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    this.nome = const Value.absent(),
    this.nomesComuns = const Value.absent(),
    this.nomeCientifico = const Value.absent(),
    this.lastSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgramasCompanion.insert({
    required String id,
    this.codigo = const Value.absent(),
    required String nome,
    this.nomesComuns = const Value.absent(),
    this.nomeCientifico = const Value.absent(),
    this.lastSync = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nome = Value(nome);
  static Insertable<ProgramaEntity> custom({
    Expression<String>? id,
    Expression<String>? codigo,
    Expression<String>? nome,
    Expression<String>? nomesComuns,
    Expression<String>? nomeCientifico,
    Expression<DateTime>? lastSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigo != null) 'codigo': codigo,
      if (nome != null) 'nome': nome,
      if (nomesComuns != null) 'nomes_comuns': nomesComuns,
      if (nomeCientifico != null) 'nome_cientifico': nomeCientifico,
      if (lastSync != null) 'last_sync': lastSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgramasCompanion copyWith(
      {Value<String>? id,
      Value<String?>? codigo,
      Value<String>? nome,
      Value<String?>? nomesComuns,
      Value<String?>? nomeCientifico,
      Value<DateTime?>? lastSync,
      Value<int>? rowid}) {
    return ProgramasCompanion(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      nome: nome ?? this.nome,
      nomesComuns: nomesComuns ?? this.nomesComuns,
      nomeCientifico: nomeCientifico ?? this.nomeCientifico,
      lastSync: lastSync ?? this.lastSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (nomesComuns.present) {
      map['nomes_comuns'] = Variable<String>(nomesComuns.value);
    }
    if (nomeCientifico.present) {
      map['nome_cientifico'] = Variable<String>(nomeCientifico.value);
    }
    if (lastSync.present) {
      map['last_sync'] = Variable<DateTime>(lastSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramasCompanion(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('nome: $nome, ')
          ..write('nomesComuns: $nomesComuns, ')
          ..write('nomeCientifico: $nomeCientifico, ')
          ..write('lastSync: $lastSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HospedeirosTable extends Hospedeiros
    with TableInfo<$HospedeirosTable, HospedeiroEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HospedeirosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idProgramaMeta =
      const VerificationMeta('idPrograma');
  @override
  late final GeneratedColumn<String> idPrograma = GeneratedColumn<String>(
      'id_programa', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES programas (id)'));
  static const VerificationMeta _nomeComumMeta =
      const VerificationMeta('nomeComum');
  @override
  late final GeneratedColumn<String> nomeComum = GeneratedColumn<String>(
      'nome_comum', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeCientificoMeta =
      const VerificationMeta('nomeCientifico');
  @override
  late final GeneratedColumn<String> nomeCientifico = GeneratedColumn<String>(
      'nome_cientifico', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, idPrograma, nomeComum, nomeCientifico];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hospedeiros';
  @override
  VerificationContext validateIntegrity(Insertable<HospedeiroEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_programa')) {
      context.handle(
          _idProgramaMeta,
          idPrograma.isAcceptableOrUnknown(
              data['id_programa']!, _idProgramaMeta));
    } else if (isInserting) {
      context.missing(_idProgramaMeta);
    }
    if (data.containsKey('nome_comum')) {
      context.handle(_nomeComumMeta,
          nomeComum.isAcceptableOrUnknown(data['nome_comum']!, _nomeComumMeta));
    } else if (isInserting) {
      context.missing(_nomeComumMeta);
    }
    if (data.containsKey('nome_cientifico')) {
      context.handle(
          _nomeCientificoMeta,
          nomeCientifico.isAcceptableOrUnknown(
              data['nome_cientifico']!, _nomeCientificoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HospedeiroEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HospedeiroEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      idPrograma: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_programa'])!,
      nomeComum: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_comum'])!,
      nomeCientifico: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_cientifico']),
    );
  }

  @override
  $HospedeirosTable createAlias(String alias) {
    return $HospedeirosTable(attachedDatabase, alias);
  }
}

class HospedeiroEntity extends DataClass
    implements Insertable<HospedeiroEntity> {
  final String id;
  final String idPrograma;
  final String nomeComum;
  final String? nomeCientifico;
  const HospedeiroEntity(
      {required this.id,
      required this.idPrograma,
      required this.nomeComum,
      this.nomeCientifico});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_programa'] = Variable<String>(idPrograma);
    map['nome_comum'] = Variable<String>(nomeComum);
    if (!nullToAbsent || nomeCientifico != null) {
      map['nome_cientifico'] = Variable<String>(nomeCientifico);
    }
    return map;
  }

  HospedeirosCompanion toCompanion(bool nullToAbsent) {
    return HospedeirosCompanion(
      id: Value(id),
      idPrograma: Value(idPrograma),
      nomeComum: Value(nomeComum),
      nomeCientifico: nomeCientifico == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeCientifico),
    );
  }

  factory HospedeiroEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HospedeiroEntity(
      id: serializer.fromJson<String>(json['id']),
      idPrograma: serializer.fromJson<String>(json['idPrograma']),
      nomeComum: serializer.fromJson<String>(json['nomeComum']),
      nomeCientifico: serializer.fromJson<String?>(json['nomeCientifico']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idPrograma': serializer.toJson<String>(idPrograma),
      'nomeComum': serializer.toJson<String>(nomeComum),
      'nomeCientifico': serializer.toJson<String?>(nomeCientifico),
    };
  }

  HospedeiroEntity copyWith(
          {String? id,
          String? idPrograma,
          String? nomeComum,
          Value<String?> nomeCientifico = const Value.absent()}) =>
      HospedeiroEntity(
        id: id ?? this.id,
        idPrograma: idPrograma ?? this.idPrograma,
        nomeComum: nomeComum ?? this.nomeComum,
        nomeCientifico:
            nomeCientifico.present ? nomeCientifico.value : this.nomeCientifico,
      );
  HospedeiroEntity copyWithCompanion(HospedeirosCompanion data) {
    return HospedeiroEntity(
      id: data.id.present ? data.id.value : this.id,
      idPrograma:
          data.idPrograma.present ? data.idPrograma.value : this.idPrograma,
      nomeComum: data.nomeComum.present ? data.nomeComum.value : this.nomeComum,
      nomeCientifico: data.nomeCientifico.present
          ? data.nomeCientifico.value
          : this.nomeCientifico,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HospedeiroEntity(')
          ..write('id: $id, ')
          ..write('idPrograma: $idPrograma, ')
          ..write('nomeComum: $nomeComum, ')
          ..write('nomeCientifico: $nomeCientifico')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idPrograma, nomeComum, nomeCientifico);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HospedeiroEntity &&
          other.id == this.id &&
          other.idPrograma == this.idPrograma &&
          other.nomeComum == this.nomeComum &&
          other.nomeCientifico == this.nomeCientifico);
}

class HospedeirosCompanion extends UpdateCompanion<HospedeiroEntity> {
  final Value<String> id;
  final Value<String> idPrograma;
  final Value<String> nomeComum;
  final Value<String?> nomeCientifico;
  final Value<int> rowid;
  const HospedeirosCompanion({
    this.id = const Value.absent(),
    this.idPrograma = const Value.absent(),
    this.nomeComum = const Value.absent(),
    this.nomeCientifico = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HospedeirosCompanion.insert({
    required String id,
    required String idPrograma,
    required String nomeComum,
    this.nomeCientifico = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        idPrograma = Value(idPrograma),
        nomeComum = Value(nomeComum);
  static Insertable<HospedeiroEntity> custom({
    Expression<String>? id,
    Expression<String>? idPrograma,
    Expression<String>? nomeComum,
    Expression<String>? nomeCientifico,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idPrograma != null) 'id_programa': idPrograma,
      if (nomeComum != null) 'nome_comum': nomeComum,
      if (nomeCientifico != null) 'nome_cientifico': nomeCientifico,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HospedeirosCompanion copyWith(
      {Value<String>? id,
      Value<String>? idPrograma,
      Value<String>? nomeComum,
      Value<String?>? nomeCientifico,
      Value<int>? rowid}) {
    return HospedeirosCompanion(
      id: id ?? this.id,
      idPrograma: idPrograma ?? this.idPrograma,
      nomeComum: nomeComum ?? this.nomeComum,
      nomeCientifico: nomeCientifico ?? this.nomeCientifico,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idPrograma.present) {
      map['id_programa'] = Variable<String>(idPrograma.value);
    }
    if (nomeComum.present) {
      map['nome_comum'] = Variable<String>(nomeComum.value);
    }
    if (nomeCientifico.present) {
      map['nome_cientifico'] = Variable<String>(nomeCientifico.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HospedeirosCompanion(')
          ..write('id: $id, ')
          ..write('idPrograma: $idPrograma, ')
          ..write('nomeComum: $nomeComum, ')
          ..write('nomeCientifico: $nomeCientifico, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NormasTable extends Normas with TableInfo<$NormasTable, NormaEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NormasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idProgramaMeta =
      const VerificationMeta('idPrograma');
  @override
  late final GeneratedColumn<String> idPrograma = GeneratedColumn<String>(
      'id_programa', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES programas (id)'));
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
      'numero', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _anoMeta = const VerificationMeta('ano');
  @override
  late final GeneratedColumn<int> ano = GeneratedColumn<int>(
      'ano', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _urlDocumentoMeta =
      const VerificationMeta('urlDocumento');
  @override
  late final GeneratedColumn<String> urlDocumento = GeneratedColumn<String>(
      'url_documento', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _textoIntegralMeta =
      const VerificationMeta('textoIntegral');
  @override
  late final GeneratedColumn<String> textoIntegral = GeneratedColumn<String>(
      'texto_integral', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _atualizadoEmMeta =
      const VerificationMeta('atualizadoEm');
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
      'atualizado_em', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _needsUpdateMeta =
      const VerificationMeta('needsUpdate');
  @override
  late final GeneratedColumn<bool> needsUpdate = GeneratedColumn<bool>(
      'needs_update', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("needs_update" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        idPrograma,
        numero,
        ano,
        descricao,
        urlDocumento,
        textoIntegral,
        atualizadoEm,
        needsUpdate
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'normas';
  @override
  VerificationContext validateIntegrity(Insertable<NormaEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_programa')) {
      context.handle(
          _idProgramaMeta,
          idPrograma.isAcceptableOrUnknown(
              data['id_programa']!, _idProgramaMeta));
    } else if (isInserting) {
      context.missing(_idProgramaMeta);
    }
    if (data.containsKey('numero')) {
      context.handle(_numeroMeta,
          numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta));
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    if (data.containsKey('ano')) {
      context.handle(
          _anoMeta, ano.isAcceptableOrUnknown(data['ano']!, _anoMeta));
    } else if (isInserting) {
      context.missing(_anoMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('url_documento')) {
      context.handle(
          _urlDocumentoMeta,
          urlDocumento.isAcceptableOrUnknown(
              data['url_documento']!, _urlDocumentoMeta));
    }
    if (data.containsKey('texto_integral')) {
      context.handle(
          _textoIntegralMeta,
          textoIntegral.isAcceptableOrUnknown(
              data['texto_integral']!, _textoIntegralMeta));
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
          _atualizadoEmMeta,
          atualizadoEm.isAcceptableOrUnknown(
              data['atualizado_em']!, _atualizadoEmMeta));
    }
    if (data.containsKey('needs_update')) {
      context.handle(
          _needsUpdateMeta,
          needsUpdate.isAcceptableOrUnknown(
              data['needs_update']!, _needsUpdateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NormaEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NormaEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      idPrograma: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_programa'])!,
      numero: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}numero'])!,
      ano: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ano'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      urlDocumento: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}url_documento']),
      textoIntegral: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}texto_integral']),
      atualizadoEm: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}atualizado_em']),
      needsUpdate: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}needs_update'])!,
    );
  }

  @override
  $NormasTable createAlias(String alias) {
    return $NormasTable(attachedDatabase, alias);
  }
}

class NormaEntity extends DataClass implements Insertable<NormaEntity> {
  final String id;
  final String idPrograma;
  final String numero;
  final int ano;
  final String descricao;
  final String? urlDocumento;
  final String? textoIntegral;
  final DateTime? atualizadoEm;
  final bool needsUpdate;
  const NormaEntity(
      {required this.id,
      required this.idPrograma,
      required this.numero,
      required this.ano,
      required this.descricao,
      this.urlDocumento,
      this.textoIntegral,
      this.atualizadoEm,
      required this.needsUpdate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_programa'] = Variable<String>(idPrograma);
    map['numero'] = Variable<String>(numero);
    map['ano'] = Variable<int>(ano);
    map['descricao'] = Variable<String>(descricao);
    if (!nullToAbsent || urlDocumento != null) {
      map['url_documento'] = Variable<String>(urlDocumento);
    }
    if (!nullToAbsent || textoIntegral != null) {
      map['texto_integral'] = Variable<String>(textoIntegral);
    }
    if (!nullToAbsent || atualizadoEm != null) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    }
    map['needs_update'] = Variable<bool>(needsUpdate);
    return map;
  }

  NormasCompanion toCompanion(bool nullToAbsent) {
    return NormasCompanion(
      id: Value(id),
      idPrograma: Value(idPrograma),
      numero: Value(numero),
      ano: Value(ano),
      descricao: Value(descricao),
      urlDocumento: urlDocumento == null && nullToAbsent
          ? const Value.absent()
          : Value(urlDocumento),
      textoIntegral: textoIntegral == null && nullToAbsent
          ? const Value.absent()
          : Value(textoIntegral),
      atualizadoEm: atualizadoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(atualizadoEm),
      needsUpdate: Value(needsUpdate),
    );
  }

  factory NormaEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NormaEntity(
      id: serializer.fromJson<String>(json['id']),
      idPrograma: serializer.fromJson<String>(json['idPrograma']),
      numero: serializer.fromJson<String>(json['numero']),
      ano: serializer.fromJson<int>(json['ano']),
      descricao: serializer.fromJson<String>(json['descricao']),
      urlDocumento: serializer.fromJson<String?>(json['urlDocumento']),
      textoIntegral: serializer.fromJson<String?>(json['textoIntegral']),
      atualizadoEm: serializer.fromJson<DateTime?>(json['atualizadoEm']),
      needsUpdate: serializer.fromJson<bool>(json['needsUpdate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idPrograma': serializer.toJson<String>(idPrograma),
      'numero': serializer.toJson<String>(numero),
      'ano': serializer.toJson<int>(ano),
      'descricao': serializer.toJson<String>(descricao),
      'urlDocumento': serializer.toJson<String?>(urlDocumento),
      'textoIntegral': serializer.toJson<String?>(textoIntegral),
      'atualizadoEm': serializer.toJson<DateTime?>(atualizadoEm),
      'needsUpdate': serializer.toJson<bool>(needsUpdate),
    };
  }

  NormaEntity copyWith(
          {String? id,
          String? idPrograma,
          String? numero,
          int? ano,
          String? descricao,
          Value<String?> urlDocumento = const Value.absent(),
          Value<String?> textoIntegral = const Value.absent(),
          Value<DateTime?> atualizadoEm = const Value.absent(),
          bool? needsUpdate}) =>
      NormaEntity(
        id: id ?? this.id,
        idPrograma: idPrograma ?? this.idPrograma,
        numero: numero ?? this.numero,
        ano: ano ?? this.ano,
        descricao: descricao ?? this.descricao,
        urlDocumento:
            urlDocumento.present ? urlDocumento.value : this.urlDocumento,
        textoIntegral:
            textoIntegral.present ? textoIntegral.value : this.textoIntegral,
        atualizadoEm:
            atualizadoEm.present ? atualizadoEm.value : this.atualizadoEm,
        needsUpdate: needsUpdate ?? this.needsUpdate,
      );
  NormaEntity copyWithCompanion(NormasCompanion data) {
    return NormaEntity(
      id: data.id.present ? data.id.value : this.id,
      idPrograma:
          data.idPrograma.present ? data.idPrograma.value : this.idPrograma,
      numero: data.numero.present ? data.numero.value : this.numero,
      ano: data.ano.present ? data.ano.value : this.ano,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      urlDocumento: data.urlDocumento.present
          ? data.urlDocumento.value
          : this.urlDocumento,
      textoIntegral: data.textoIntegral.present
          ? data.textoIntegral.value
          : this.textoIntegral,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      needsUpdate:
          data.needsUpdate.present ? data.needsUpdate.value : this.needsUpdate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NormaEntity(')
          ..write('id: $id, ')
          ..write('idPrograma: $idPrograma, ')
          ..write('numero: $numero, ')
          ..write('ano: $ano, ')
          ..write('descricao: $descricao, ')
          ..write('urlDocumento: $urlDocumento, ')
          ..write('textoIntegral: $textoIntegral, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('needsUpdate: $needsUpdate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idPrograma, numero, ano, descricao,
      urlDocumento, textoIntegral, atualizadoEm, needsUpdate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NormaEntity &&
          other.id == this.id &&
          other.idPrograma == this.idPrograma &&
          other.numero == this.numero &&
          other.ano == this.ano &&
          other.descricao == this.descricao &&
          other.urlDocumento == this.urlDocumento &&
          other.textoIntegral == this.textoIntegral &&
          other.atualizadoEm == this.atualizadoEm &&
          other.needsUpdate == this.needsUpdate);
}

class NormasCompanion extends UpdateCompanion<NormaEntity> {
  final Value<String> id;
  final Value<String> idPrograma;
  final Value<String> numero;
  final Value<int> ano;
  final Value<String> descricao;
  final Value<String?> urlDocumento;
  final Value<String?> textoIntegral;
  final Value<DateTime?> atualizadoEm;
  final Value<bool> needsUpdate;
  final Value<int> rowid;
  const NormasCompanion({
    this.id = const Value.absent(),
    this.idPrograma = const Value.absent(),
    this.numero = const Value.absent(),
    this.ano = const Value.absent(),
    this.descricao = const Value.absent(),
    this.urlDocumento = const Value.absent(),
    this.textoIntegral = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.needsUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NormasCompanion.insert({
    required String id,
    required String idPrograma,
    required String numero,
    required int ano,
    required String descricao,
    this.urlDocumento = const Value.absent(),
    this.textoIntegral = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.needsUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        idPrograma = Value(idPrograma),
        numero = Value(numero),
        ano = Value(ano),
        descricao = Value(descricao);
  static Insertable<NormaEntity> custom({
    Expression<String>? id,
    Expression<String>? idPrograma,
    Expression<String>? numero,
    Expression<int>? ano,
    Expression<String>? descricao,
    Expression<String>? urlDocumento,
    Expression<String>? textoIntegral,
    Expression<DateTime>? atualizadoEm,
    Expression<bool>? needsUpdate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idPrograma != null) 'id_programa': idPrograma,
      if (numero != null) 'numero': numero,
      if (ano != null) 'ano': ano,
      if (descricao != null) 'descricao': descricao,
      if (urlDocumento != null) 'url_documento': urlDocumento,
      if (textoIntegral != null) 'texto_integral': textoIntegral,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (needsUpdate != null) 'needs_update': needsUpdate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NormasCompanion copyWith(
      {Value<String>? id,
      Value<String>? idPrograma,
      Value<String>? numero,
      Value<int>? ano,
      Value<String>? descricao,
      Value<String?>? urlDocumento,
      Value<String?>? textoIntegral,
      Value<DateTime?>? atualizadoEm,
      Value<bool>? needsUpdate,
      Value<int>? rowid}) {
    return NormasCompanion(
      id: id ?? this.id,
      idPrograma: idPrograma ?? this.idPrograma,
      numero: numero ?? this.numero,
      ano: ano ?? this.ano,
      descricao: descricao ?? this.descricao,
      urlDocumento: urlDocumento ?? this.urlDocumento,
      textoIntegral: textoIntegral ?? this.textoIntegral,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      needsUpdate: needsUpdate ?? this.needsUpdate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idPrograma.present) {
      map['id_programa'] = Variable<String>(idPrograma.value);
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (ano.present) {
      map['ano'] = Variable<int>(ano.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (urlDocumento.present) {
      map['url_documento'] = Variable<String>(urlDocumento.value);
    }
    if (textoIntegral.present) {
      map['texto_integral'] = Variable<String>(textoIntegral.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (needsUpdate.present) {
      map['needs_update'] = Variable<bool>(needsUpdate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NormasCompanion(')
          ..write('id: $id, ')
          ..write('idPrograma: $idPrograma, ')
          ..write('numero: $numero, ')
          ..write('ano: $ano, ')
          ..write('descricao: $descricao, ')
          ..write('urlDocumento: $urlDocumento, ')
          ..write('textoIntegral: $textoIntegral, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('needsUpdate: $needsUpdate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrgaosTiposTable extends OrgaosTipos
    with TableInfo<$OrgaosTiposTable, OrgaoTipoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrgaosTiposTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, nome];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orgaos_tipos';
  @override
  VerificationContext validateIntegrity(Insertable<OrgaoTipoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrgaoTipoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrgaoTipoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
    );
  }

  @override
  $OrgaosTiposTable createAlias(String alias) {
    return $OrgaosTiposTable(attachedDatabase, alias);
  }
}

class OrgaoTipoEntity extends DataClass implements Insertable<OrgaoTipoEntity> {
  final String id;
  final String? nome;
  const OrgaoTipoEntity({required this.id, this.nome});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    return map;
  }

  OrgaosTiposCompanion toCompanion(bool nullToAbsent) {
    return OrgaosTiposCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
    );
  }

  factory OrgaoTipoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrgaoTipoEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
    };
  }

  OrgaoTipoEntity copyWith(
          {String? id, Value<String?> nome = const Value.absent()}) =>
      OrgaoTipoEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
      );
  OrgaoTipoEntity copyWithCompanion(OrgaosTiposCompanion data) {
    return OrgaoTipoEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrgaoTipoEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrgaoTipoEntity &&
          other.id == this.id &&
          other.nome == this.nome);
}

class OrgaosTiposCompanion extends UpdateCompanion<OrgaoTipoEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<int> rowid;
  const OrgaosTiposCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrgaosTiposCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<OrgaoTipoEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrgaosTiposCompanion copyWith(
      {Value<String>? id, Value<String?>? nome, Value<int>? rowid}) {
    return OrgaosTiposCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrgaosTiposCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrgaosTable extends Orgaos with TableInfo<$OrgaosTable, OrgaoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrgaosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cnpjMeta = const VerificationMeta('cnpj');
  @override
  late final GeneratedColumn<String> cnpj = GeneratedColumn<String>(
      'cnpj', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
      'uf', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tipoOrgaoIdMeta =
      const VerificationMeta('tipoOrgaoId');
  @override
  late final GeneratedColumn<String> tipoOrgaoId = GeneratedColumn<String>(
      'tipo_orgao_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES orgaos_tipos (id)'));
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, nome, sigla, cnpj, uf, tipoOrgaoId, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orgaos';
  @override
  VerificationContext validateIntegrity(Insertable<OrgaoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    }
    if (data.containsKey('cnpj')) {
      context.handle(
          _cnpjMeta, cnpj.isAcceptableOrUnknown(data['cnpj']!, _cnpjMeta));
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('tipo_orgao_id')) {
      context.handle(
          _tipoOrgaoIdMeta,
          tipoOrgaoId.isAcceptableOrUnknown(
              data['tipo_orgao_id']!, _tipoOrgaoIdMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrgaoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrgaoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla']),
      cnpj: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cnpj']),
      uf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf']),
      tipoOrgaoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo_orgao_id']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo']),
    );
  }

  @override
  $OrgaosTable createAlias(String alias) {
    return $OrgaosTable(attachedDatabase, alias);
  }
}

class OrgaoEntity extends DataClass implements Insertable<OrgaoEntity> {
  final String id;
  final String? nome;
  final String? sigla;
  final String? cnpj;
  final String? uf;
  final String? tipoOrgaoId;
  final bool? ativo;
  const OrgaoEntity(
      {required this.id,
      this.nome,
      this.sigla,
      this.cnpj,
      this.uf,
      this.tipoOrgaoId,
      this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    if (!nullToAbsent || sigla != null) {
      map['sigla'] = Variable<String>(sigla);
    }
    if (!nullToAbsent || cnpj != null) {
      map['cnpj'] = Variable<String>(cnpj);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || tipoOrgaoId != null) {
      map['tipo_orgao_id'] = Variable<String>(tipoOrgaoId);
    }
    if (!nullToAbsent || ativo != null) {
      map['ativo'] = Variable<bool>(ativo);
    }
    return map;
  }

  OrgaosCompanion toCompanion(bool nullToAbsent) {
    return OrgaosCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
      sigla:
          sigla == null && nullToAbsent ? const Value.absent() : Value(sigla),
      cnpj: cnpj == null && nullToAbsent ? const Value.absent() : Value(cnpj),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      tipoOrgaoId: tipoOrgaoId == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoOrgaoId),
      ativo:
          ativo == null && nullToAbsent ? const Value.absent() : Value(ativo),
    );
  }

  factory OrgaoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrgaoEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
      sigla: serializer.fromJson<String?>(json['sigla']),
      cnpj: serializer.fromJson<String?>(json['cnpj']),
      uf: serializer.fromJson<String?>(json['uf']),
      tipoOrgaoId: serializer.fromJson<String?>(json['tipoOrgaoId']),
      ativo: serializer.fromJson<bool?>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
      'sigla': serializer.toJson<String?>(sigla),
      'cnpj': serializer.toJson<String?>(cnpj),
      'uf': serializer.toJson<String?>(uf),
      'tipoOrgaoId': serializer.toJson<String?>(tipoOrgaoId),
      'ativo': serializer.toJson<bool?>(ativo),
    };
  }

  OrgaoEntity copyWith(
          {String? id,
          Value<String?> nome = const Value.absent(),
          Value<String?> sigla = const Value.absent(),
          Value<String?> cnpj = const Value.absent(),
          Value<String?> uf = const Value.absent(),
          Value<String?> tipoOrgaoId = const Value.absent(),
          Value<bool?> ativo = const Value.absent()}) =>
      OrgaoEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
        sigla: sigla.present ? sigla.value : this.sigla,
        cnpj: cnpj.present ? cnpj.value : this.cnpj,
        uf: uf.present ? uf.value : this.uf,
        tipoOrgaoId: tipoOrgaoId.present ? tipoOrgaoId.value : this.tipoOrgaoId,
        ativo: ativo.present ? ativo.value : this.ativo,
      );
  OrgaoEntity copyWithCompanion(OrgaosCompanion data) {
    return OrgaoEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      cnpj: data.cnpj.present ? data.cnpj.value : this.cnpj,
      uf: data.uf.present ? data.uf.value : this.uf,
      tipoOrgaoId:
          data.tipoOrgaoId.present ? data.tipoOrgaoId.value : this.tipoOrgaoId,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrgaoEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('cnpj: $cnpj, ')
          ..write('uf: $uf, ')
          ..write('tipoOrgaoId: $tipoOrgaoId, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, sigla, cnpj, uf, tipoOrgaoId, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrgaoEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.sigla == this.sigla &&
          other.cnpj == this.cnpj &&
          other.uf == this.uf &&
          other.tipoOrgaoId == this.tipoOrgaoId &&
          other.ativo == this.ativo);
}

class OrgaosCompanion extends UpdateCompanion<OrgaoEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<String?> sigla;
  final Value<String?> cnpj;
  final Value<String?> uf;
  final Value<String?> tipoOrgaoId;
  final Value<bool?> ativo;
  final Value<int> rowid;
  const OrgaosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.uf = const Value.absent(),
    this.tipoOrgaoId = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrgaosCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.uf = const Value.absent(),
    this.tipoOrgaoId = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<OrgaoEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? sigla,
    Expression<String>? cnpj,
    Expression<String>? uf,
    Expression<String>? tipoOrgaoId,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (sigla != null) 'sigla': sigla,
      if (cnpj != null) 'cnpj': cnpj,
      if (uf != null) 'uf': uf,
      if (tipoOrgaoId != null) 'tipo_orgao_id': tipoOrgaoId,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrgaosCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nome,
      Value<String?>? sigla,
      Value<String?>? cnpj,
      Value<String?>? uf,
      Value<String?>? tipoOrgaoId,
      Value<bool?>? ativo,
      Value<int>? rowid}) {
    return OrgaosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      sigla: sigla ?? this.sigla,
      cnpj: cnpj ?? this.cnpj,
      uf: uf ?? this.uf,
      tipoOrgaoId: tipoOrgaoId ?? this.tipoOrgaoId,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (cnpj.present) {
      map['cnpj'] = Variable<String>(cnpj.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (tipoOrgaoId.present) {
      map['tipo_orgao_id'] = Variable<String>(tipoOrgaoId.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrgaosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('cnpj: $cnpj, ')
          ..write('uf: $uf, ')
          ..write('tipoOrgaoId: $tipoOrgaoId, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnidadesTable extends Unidades
    with TableInfo<$UnidadesTable, UnidadeEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnidadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idOrgaoMeta =
      const VerificationMeta('idOrgao');
  @override
  late final GeneratedColumn<String> idOrgao = GeneratedColumn<String>(
      'id_orgao', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES orgaos (id)'));
  static const VerificationMeta _municipioMeta =
      const VerificationMeta('municipio');
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
      'municipio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
      'uf', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, nome, sigla, idOrgao, municipio, uf, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unidades';
  @override
  VerificationContext validateIntegrity(Insertable<UnidadeEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    }
    if (data.containsKey('id_orgao')) {
      context.handle(_idOrgaoMeta,
          idOrgao.isAcceptableOrUnknown(data['id_orgao']!, _idOrgaoMeta));
    }
    if (data.containsKey('municipio')) {
      context.handle(_municipioMeta,
          municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta));
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UnidadeEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UnidadeEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla']),
      idOrgao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_orgao']),
      municipio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio']),
      uf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo']),
    );
  }

  @override
  $UnidadesTable createAlias(String alias) {
    return $UnidadesTable(attachedDatabase, alias);
  }
}

class UnidadeEntity extends DataClass implements Insertable<UnidadeEntity> {
  final String id;
  final String? nome;
  final String? sigla;
  final String? idOrgao;
  final String? municipio;
  final String? uf;
  final bool? ativo;
  const UnidadeEntity(
      {required this.id,
      this.nome,
      this.sigla,
      this.idOrgao,
      this.municipio,
      this.uf,
      this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    if (!nullToAbsent || sigla != null) {
      map['sigla'] = Variable<String>(sigla);
    }
    if (!nullToAbsent || idOrgao != null) {
      map['id_orgao'] = Variable<String>(idOrgao);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || ativo != null) {
      map['ativo'] = Variable<bool>(ativo);
    }
    return map;
  }

  UnidadesCompanion toCompanion(bool nullToAbsent) {
    return UnidadesCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
      sigla:
          sigla == null && nullToAbsent ? const Value.absent() : Value(sigla),
      idOrgao: idOrgao == null && nullToAbsent
          ? const Value.absent()
          : Value(idOrgao),
      municipio: municipio == null && nullToAbsent
          ? const Value.absent()
          : Value(municipio),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      ativo:
          ativo == null && nullToAbsent ? const Value.absent() : Value(ativo),
    );
  }

  factory UnidadeEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UnidadeEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
      sigla: serializer.fromJson<String?>(json['sigla']),
      idOrgao: serializer.fromJson<String?>(json['idOrgao']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      uf: serializer.fromJson<String?>(json['uf']),
      ativo: serializer.fromJson<bool?>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
      'sigla': serializer.toJson<String?>(sigla),
      'idOrgao': serializer.toJson<String?>(idOrgao),
      'municipio': serializer.toJson<String?>(municipio),
      'uf': serializer.toJson<String?>(uf),
      'ativo': serializer.toJson<bool?>(ativo),
    };
  }

  UnidadeEntity copyWith(
          {String? id,
          Value<String?> nome = const Value.absent(),
          Value<String?> sigla = const Value.absent(),
          Value<String?> idOrgao = const Value.absent(),
          Value<String?> municipio = const Value.absent(),
          Value<String?> uf = const Value.absent(),
          Value<bool?> ativo = const Value.absent()}) =>
      UnidadeEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
        sigla: sigla.present ? sigla.value : this.sigla,
        idOrgao: idOrgao.present ? idOrgao.value : this.idOrgao,
        municipio: municipio.present ? municipio.value : this.municipio,
        uf: uf.present ? uf.value : this.uf,
        ativo: ativo.present ? ativo.value : this.ativo,
      );
  UnidadeEntity copyWithCompanion(UnidadesCompanion data) {
    return UnidadeEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      idOrgao: data.idOrgao.present ? data.idOrgao.value : this.idOrgao,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      uf: data.uf.present ? data.uf.value : this.uf,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UnidadeEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('idOrgao: $idOrgao, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, sigla, idOrgao, municipio, uf, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnidadeEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.sigla == this.sigla &&
          other.idOrgao == this.idOrgao &&
          other.municipio == this.municipio &&
          other.uf == this.uf &&
          other.ativo == this.ativo);
}

class UnidadesCompanion extends UpdateCompanion<UnidadeEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<String?> sigla;
  final Value<String?> idOrgao;
  final Value<String?> municipio;
  final Value<String?> uf;
  final Value<bool?> ativo;
  final Value<int> rowid;
  const UnidadesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnidadesCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<UnidadeEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? sigla,
    Expression<String>? idOrgao,
    Expression<String>? municipio,
    Expression<String>? uf,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (sigla != null) 'sigla': sigla,
      if (idOrgao != null) 'id_orgao': idOrgao,
      if (municipio != null) 'municipio': municipio,
      if (uf != null) 'uf': uf,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnidadesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nome,
      Value<String?>? sigla,
      Value<String?>? idOrgao,
      Value<String?>? municipio,
      Value<String?>? uf,
      Value<bool?>? ativo,
      Value<int>? rowid}) {
    return UnidadesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      sigla: sigla ?? this.sigla,
      idOrgao: idOrgao ?? this.idOrgao,
      municipio: municipio ?? this.municipio,
      uf: uf ?? this.uf,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (idOrgao.present) {
      map['id_orgao'] = Variable<String>(idOrgao.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnidadesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('idOrgao: $idOrgao, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CargosTable extends Cargos with TableInfo<$CargosTable, CargoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CargosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [id, nome, sigla, descricao, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cargos';
  @override
  VerificationContext validateIntegrity(Insertable<CargoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CargoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CargoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla']),
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo']),
    );
  }

  @override
  $CargosTable createAlias(String alias) {
    return $CargosTable(attachedDatabase, alias);
  }
}

class CargoEntity extends DataClass implements Insertable<CargoEntity> {
  final String id;
  final String? nome;
  final String? sigla;
  final String? descricao;
  final bool? ativo;
  const CargoEntity(
      {required this.id, this.nome, this.sigla, this.descricao, this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    if (!nullToAbsent || sigla != null) {
      map['sigla'] = Variable<String>(sigla);
    }
    if (!nullToAbsent || descricao != null) {
      map['descricao'] = Variable<String>(descricao);
    }
    if (!nullToAbsent || ativo != null) {
      map['ativo'] = Variable<bool>(ativo);
    }
    return map;
  }

  CargosCompanion toCompanion(bool nullToAbsent) {
    return CargosCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
      sigla:
          sigla == null && nullToAbsent ? const Value.absent() : Value(sigla),
      descricao: descricao == null && nullToAbsent
          ? const Value.absent()
          : Value(descricao),
      ativo:
          ativo == null && nullToAbsent ? const Value.absent() : Value(ativo),
    );
  }

  factory CargoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CargoEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
      sigla: serializer.fromJson<String?>(json['sigla']),
      descricao: serializer.fromJson<String?>(json['descricao']),
      ativo: serializer.fromJson<bool?>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
      'sigla': serializer.toJson<String?>(sigla),
      'descricao': serializer.toJson<String?>(descricao),
      'ativo': serializer.toJson<bool?>(ativo),
    };
  }

  CargoEntity copyWith(
          {String? id,
          Value<String?> nome = const Value.absent(),
          Value<String?> sigla = const Value.absent(),
          Value<String?> descricao = const Value.absent(),
          Value<bool?> ativo = const Value.absent()}) =>
      CargoEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
        sigla: sigla.present ? sigla.value : this.sigla,
        descricao: descricao.present ? descricao.value : this.descricao,
        ativo: ativo.present ? ativo.value : this.ativo,
      );
  CargoEntity copyWithCompanion(CargosCompanion data) {
    return CargoEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CargoEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('descricao: $descricao, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, sigla, descricao, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CargoEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.sigla == this.sigla &&
          other.descricao == this.descricao &&
          other.ativo == this.ativo);
}

class CargosCompanion extends UpdateCompanion<CargoEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<String?> sigla;
  final Value<String?> descricao;
  final Value<bool?> ativo;
  final Value<int> rowid;
  const CargosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.descricao = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CargosCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.descricao = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<CargoEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? sigla,
    Expression<String>? descricao,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (sigla != null) 'sigla': sigla,
      if (descricao != null) 'descricao': descricao,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CargosCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nome,
      Value<String?>? sigla,
      Value<String?>? descricao,
      Value<bool?>? ativo,
      Value<int>? rowid}) {
    return CargosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      sigla: sigla ?? this.sigla,
      descricao: descricao ?? this.descricao,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CargosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('descricao: $descricao, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FormacoesTable extends Formacoes
    with TableInfo<$FormacoesTable, FormacaoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FormacoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nivelMeta = const VerificationMeta('nivel');
  @override
  late final GeneratedColumn<String> nivel = GeneratedColumn<String>(
      'nivel', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [id, nome, sigla, nivel, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'formacoes';
  @override
  VerificationContext validateIntegrity(Insertable<FormacaoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    }
    if (data.containsKey('nivel')) {
      context.handle(
          _nivelMeta, nivel.isAcceptableOrUnknown(data['nivel']!, _nivelMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FormacaoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FormacaoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla']),
      nivel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nivel']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo']),
    );
  }

  @override
  $FormacoesTable createAlias(String alias) {
    return $FormacoesTable(attachedDatabase, alias);
  }
}

class FormacaoEntity extends DataClass implements Insertable<FormacaoEntity> {
  final String id;
  final String? nome;
  final String? sigla;
  final String? nivel;
  final bool? ativo;
  const FormacaoEntity(
      {required this.id, this.nome, this.sigla, this.nivel, this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    if (!nullToAbsent || sigla != null) {
      map['sigla'] = Variable<String>(sigla);
    }
    if (!nullToAbsent || nivel != null) {
      map['nivel'] = Variable<String>(nivel);
    }
    if (!nullToAbsent || ativo != null) {
      map['ativo'] = Variable<bool>(ativo);
    }
    return map;
  }

  FormacoesCompanion toCompanion(bool nullToAbsent) {
    return FormacoesCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
      sigla:
          sigla == null && nullToAbsent ? const Value.absent() : Value(sigla),
      nivel:
          nivel == null && nullToAbsent ? const Value.absent() : Value(nivel),
      ativo:
          ativo == null && nullToAbsent ? const Value.absent() : Value(ativo),
    );
  }

  factory FormacaoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FormacaoEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
      sigla: serializer.fromJson<String?>(json['sigla']),
      nivel: serializer.fromJson<String?>(json['nivel']),
      ativo: serializer.fromJson<bool?>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
      'sigla': serializer.toJson<String?>(sigla),
      'nivel': serializer.toJson<String?>(nivel),
      'ativo': serializer.toJson<bool?>(ativo),
    };
  }

  FormacaoEntity copyWith(
          {String? id,
          Value<String?> nome = const Value.absent(),
          Value<String?> sigla = const Value.absent(),
          Value<String?> nivel = const Value.absent(),
          Value<bool?> ativo = const Value.absent()}) =>
      FormacaoEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
        sigla: sigla.present ? sigla.value : this.sigla,
        nivel: nivel.present ? nivel.value : this.nivel,
        ativo: ativo.present ? ativo.value : this.ativo,
      );
  FormacaoEntity copyWithCompanion(FormacoesCompanion data) {
    return FormacaoEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      nivel: data.nivel.present ? data.nivel.value : this.nivel,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FormacaoEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('nivel: $nivel, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, sigla, nivel, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FormacaoEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.sigla == this.sigla &&
          other.nivel == this.nivel &&
          other.ativo == this.ativo);
}

class FormacoesCompanion extends UpdateCompanion<FormacaoEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<String?> sigla;
  final Value<String?> nivel;
  final Value<bool?> ativo;
  final Value<int> rowid;
  const FormacoesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.nivel = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FormacoesCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.nivel = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<FormacaoEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? sigla,
    Expression<String>? nivel,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (sigla != null) 'sigla': sigla,
      if (nivel != null) 'nivel': nivel,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FormacoesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nome,
      Value<String?>? sigla,
      Value<String?>? nivel,
      Value<bool?>? ativo,
      Value<int>? rowid}) {
    return FormacoesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      sigla: sigla ?? this.sigla,
      nivel: nivel ?? this.nivel,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (nivel.present) {
      map['nivel'] = Variable<String>(nivel.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FormacoesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('nivel: $nivel, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LaboratoriosTable extends Laboratorios
    with TableInfo<$LaboratoriosTable, LaboratorioEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LaboratoriosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cnpjMeta = const VerificationMeta('cnpj');
  @override
  late final GeneratedColumn<String> cnpj = GeneratedColumn<String>(
      'cnpj', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _municipioMeta =
      const VerificationMeta('municipio');
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
      'municipio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
      'uf', aliasedName, true,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 2, maxTextLength: 2),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
      'tipo', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, nome, sigla, cnpj, municipio, uf, tipo, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'laboratorios';
  @override
  VerificationContext validateIntegrity(Insertable<LaboratorioEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    }
    if (data.containsKey('cnpj')) {
      context.handle(
          _cnpjMeta, cnpj.isAcceptableOrUnknown(data['cnpj']!, _cnpjMeta));
    }
    if (data.containsKey('municipio')) {
      context.handle(_municipioMeta,
          municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta));
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('tipo')) {
      context.handle(
          _tipoMeta, tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LaboratorioEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LaboratorioEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome']),
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla']),
      cnpj: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cnpj']),
      municipio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio']),
      uf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf']),
      tipo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo']),
    );
  }

  @override
  $LaboratoriosTable createAlias(String alias) {
    return $LaboratoriosTable(attachedDatabase, alias);
  }
}

class LaboratorioEntity extends DataClass
    implements Insertable<LaboratorioEntity> {
  final String id;
  final String? nome;
  final String? sigla;
  final String? cnpj;
  final String? municipio;
  final String? uf;
  final String? tipo;
  final bool? ativo;
  const LaboratorioEntity(
      {required this.id,
      this.nome,
      this.sigla,
      this.cnpj,
      this.municipio,
      this.uf,
      this.tipo,
      this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nome != null) {
      map['nome'] = Variable<String>(nome);
    }
    if (!nullToAbsent || sigla != null) {
      map['sigla'] = Variable<String>(sigla);
    }
    if (!nullToAbsent || cnpj != null) {
      map['cnpj'] = Variable<String>(cnpj);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || tipo != null) {
      map['tipo'] = Variable<String>(tipo);
    }
    if (!nullToAbsent || ativo != null) {
      map['ativo'] = Variable<bool>(ativo);
    }
    return map;
  }

  LaboratoriosCompanion toCompanion(bool nullToAbsent) {
    return LaboratoriosCompanion(
      id: Value(id),
      nome: nome == null && nullToAbsent ? const Value.absent() : Value(nome),
      sigla:
          sigla == null && nullToAbsent ? const Value.absent() : Value(sigla),
      cnpj: cnpj == null && nullToAbsent ? const Value.absent() : Value(cnpj),
      municipio: municipio == null && nullToAbsent
          ? const Value.absent()
          : Value(municipio),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      tipo: tipo == null && nullToAbsent ? const Value.absent() : Value(tipo),
      ativo:
          ativo == null && nullToAbsent ? const Value.absent() : Value(ativo),
    );
  }

  factory LaboratorioEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LaboratorioEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String?>(json['nome']),
      sigla: serializer.fromJson<String?>(json['sigla']),
      cnpj: serializer.fromJson<String?>(json['cnpj']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      uf: serializer.fromJson<String?>(json['uf']),
      tipo: serializer.fromJson<String?>(json['tipo']),
      ativo: serializer.fromJson<bool?>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String?>(nome),
      'sigla': serializer.toJson<String?>(sigla),
      'cnpj': serializer.toJson<String?>(cnpj),
      'municipio': serializer.toJson<String?>(municipio),
      'uf': serializer.toJson<String?>(uf),
      'tipo': serializer.toJson<String?>(tipo),
      'ativo': serializer.toJson<bool?>(ativo),
    };
  }

  LaboratorioEntity copyWith(
          {String? id,
          Value<String?> nome = const Value.absent(),
          Value<String?> sigla = const Value.absent(),
          Value<String?> cnpj = const Value.absent(),
          Value<String?> municipio = const Value.absent(),
          Value<String?> uf = const Value.absent(),
          Value<String?> tipo = const Value.absent(),
          Value<bool?> ativo = const Value.absent()}) =>
      LaboratorioEntity(
        id: id ?? this.id,
        nome: nome.present ? nome.value : this.nome,
        sigla: sigla.present ? sigla.value : this.sigla,
        cnpj: cnpj.present ? cnpj.value : this.cnpj,
        municipio: municipio.present ? municipio.value : this.municipio,
        uf: uf.present ? uf.value : this.uf,
        tipo: tipo.present ? tipo.value : this.tipo,
        ativo: ativo.present ? ativo.value : this.ativo,
      );
  LaboratorioEntity copyWithCompanion(LaboratoriosCompanion data) {
    return LaboratorioEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      cnpj: data.cnpj.present ? data.cnpj.value : this.cnpj,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      uf: data.uf.present ? data.uf.value : this.uf,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LaboratorioEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('cnpj: $cnpj, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('tipo: $tipo, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, sigla, cnpj, municipio, uf, tipo, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LaboratorioEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.sigla == this.sigla &&
          other.cnpj == this.cnpj &&
          other.municipio == this.municipio &&
          other.uf == this.uf &&
          other.tipo == this.tipo &&
          other.ativo == this.ativo);
}

class LaboratoriosCompanion extends UpdateCompanion<LaboratorioEntity> {
  final Value<String> id;
  final Value<String?> nome;
  final Value<String?> sigla;
  final Value<String?> cnpj;
  final Value<String?> municipio;
  final Value<String?> uf;
  final Value<String?> tipo;
  final Value<bool?> ativo;
  final Value<int> rowid;
  const LaboratoriosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.tipo = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LaboratoriosCompanion.insert({
    required String id,
    this.nome = const Value.absent(),
    this.sigla = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.tipo = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<LaboratorioEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? sigla,
    Expression<String>? cnpj,
    Expression<String>? municipio,
    Expression<String>? uf,
    Expression<String>? tipo,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (sigla != null) 'sigla': sigla,
      if (cnpj != null) 'cnpj': cnpj,
      if (municipio != null) 'municipio': municipio,
      if (uf != null) 'uf': uf,
      if (tipo != null) 'tipo': tipo,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LaboratoriosCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nome,
      Value<String?>? sigla,
      Value<String?>? cnpj,
      Value<String?>? municipio,
      Value<String?>? uf,
      Value<String?>? tipo,
      Value<bool?>? ativo,
      Value<int>? rowid}) {
    return LaboratoriosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      sigla: sigla ?? this.sigla,
      cnpj: cnpj ?? this.cnpj,
      municipio: municipio ?? this.municipio,
      uf: uf ?? this.uf,
      tipo: tipo ?? this.tipo,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (cnpj.present) {
      map['cnpj'] = Variable<String>(cnpj.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LaboratoriosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('sigla: $sigla, ')
          ..write('cnpj: $cnpj, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('tipo: $tipo, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EstadosTable extends Estados
    with TableInfo<$EstadosTable, EstadoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EstadosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 2, maxTextLength: 2),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, sigla, nome];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'estados';
  @override
  VerificationContext validateIntegrity(Insertable<EstadoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    } else if (isInserting) {
      context.missing(_siglaMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EstadoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EstadoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
    );
  }

  @override
  $EstadosTable createAlias(String alias) {
    return $EstadosTable(attachedDatabase, alias);
  }
}

class EstadoEntity extends DataClass implements Insertable<EstadoEntity> {
  final String id;
  final String sigla;
  final String nome;
  const EstadoEntity(
      {required this.id, required this.sigla, required this.nome});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sigla'] = Variable<String>(sigla);
    map['nome'] = Variable<String>(nome);
    return map;
  }

  EstadosCompanion toCompanion(bool nullToAbsent) {
    return EstadosCompanion(
      id: Value(id),
      sigla: Value(sigla),
      nome: Value(nome),
    );
  }

  factory EstadoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EstadoEntity(
      id: serializer.fromJson<String>(json['id']),
      sigla: serializer.fromJson<String>(json['sigla']),
      nome: serializer.fromJson<String>(json['nome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sigla': serializer.toJson<String>(sigla),
      'nome': serializer.toJson<String>(nome),
    };
  }

  EstadoEntity copyWith({String? id, String? sigla, String? nome}) =>
      EstadoEntity(
        id: id ?? this.id,
        sigla: sigla ?? this.sigla,
        nome: nome ?? this.nome,
      );
  EstadoEntity copyWithCompanion(EstadosCompanion data) {
    return EstadoEntity(
      id: data.id.present ? data.id.value : this.id,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
      nome: data.nome.present ? data.nome.value : this.nome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EstadoEntity(')
          ..write('id: $id, ')
          ..write('sigla: $sigla, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sigla, nome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EstadoEntity &&
          other.id == this.id &&
          other.sigla == this.sigla &&
          other.nome == this.nome);
}

class EstadosCompanion extends UpdateCompanion<EstadoEntity> {
  final Value<String> id;
  final Value<String> sigla;
  final Value<String> nome;
  final Value<int> rowid;
  const EstadosCompanion({
    this.id = const Value.absent(),
    this.sigla = const Value.absent(),
    this.nome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EstadosCompanion.insert({
    required String id,
    required String sigla,
    required String nome,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        sigla = Value(sigla),
        nome = Value(nome);
  static Insertable<EstadoEntity> custom({
    Expression<String>? id,
    Expression<String>? sigla,
    Expression<String>? nome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sigla != null) 'sigla': sigla,
      if (nome != null) 'nome': nome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EstadosCompanion copyWith(
      {Value<String>? id,
      Value<String>? sigla,
      Value<String>? nome,
      Value<int>? rowid}) {
    return EstadosCompanion(
      id: id ?? this.id,
      sigla: sigla ?? this.sigla,
      nome: nome ?? this.nome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EstadosCompanion(')
          ..write('id: $id, ')
          ..write('sigla: $sigla, ')
          ..write('nome: $nome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MunicipiosTable extends Municipios
    with TableInfo<$MunicipiosTable, MunicipioEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MunicipiosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ufIdMeta = const VerificationMeta('ufId');
  @override
  late final GeneratedColumn<String> ufId = GeneratedColumn<String>(
      'uf_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES estados (id)'));
  @override
  List<GeneratedColumn> get $columns => [id, nome, ufId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'municipios';
  @override
  VerificationContext validateIntegrity(Insertable<MunicipioEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('uf_id')) {
      context.handle(
          _ufIdMeta, ufId.isAcceptableOrUnknown(data['uf_id']!, _ufIdMeta));
    } else if (isInserting) {
      context.missing(_ufIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MunicipioEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MunicipioEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      ufId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf_id'])!,
    );
  }

  @override
  $MunicipiosTable createAlias(String alias) {
    return $MunicipiosTable(attachedDatabase, alias);
  }
}

class MunicipioEntity extends DataClass implements Insertable<MunicipioEntity> {
  final String id;
  final String nome;
  final String ufId;
  const MunicipioEntity(
      {required this.id, required this.nome, required this.ufId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    map['uf_id'] = Variable<String>(ufId);
    return map;
  }

  MunicipiosCompanion toCompanion(bool nullToAbsent) {
    return MunicipiosCompanion(
      id: Value(id),
      nome: Value(nome),
      ufId: Value(ufId),
    );
  }

  factory MunicipioEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MunicipioEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      ufId: serializer.fromJson<String>(json['ufId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'ufId': serializer.toJson<String>(ufId),
    };
  }

  MunicipioEntity copyWith({String? id, String? nome, String? ufId}) =>
      MunicipioEntity(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        ufId: ufId ?? this.ufId,
      );
  MunicipioEntity copyWithCompanion(MunicipiosCompanion data) {
    return MunicipioEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      ufId: data.ufId.present ? data.ufId.value : this.ufId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MunicipioEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('ufId: $ufId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, ufId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MunicipioEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.ufId == this.ufId);
}

class MunicipiosCompanion extends UpdateCompanion<MunicipioEntity> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String> ufId;
  final Value<int> rowid;
  const MunicipiosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.ufId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MunicipiosCompanion.insert({
    required String id,
    required String nome,
    required String ufId,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nome = Value(nome),
        ufId = Value(ufId);
  static Insertable<MunicipioEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? ufId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (ufId != null) 'uf_id': ufId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MunicipiosCompanion copyWith(
      {Value<String>? id,
      Value<String>? nome,
      Value<String>? ufId,
      Value<int>? rowid}) {
    return MunicipiosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      ufId: ufId ?? this.ufId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (ufId.present) {
      map['uf_id'] = Variable<String>(ufId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MunicipiosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('ufId: $ufId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProdutoresTable extends Produtores
    with TableInfo<$ProdutoresTable, ProdutorEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProdutoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nCadastroMeta =
      const VerificationMeta('nCadastro');
  @override
  late final GeneratedColumn<String> nCadastro = GeneratedColumn<String>(
      'n_cadastro', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cpfCnpjMeta =
      const VerificationMeta('cpfCnpj');
  @override
  late final GeneratedColumn<String> cpfCnpj = GeneratedColumn<String>(
      'cpf_cnpj', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rgIeMeta = const VerificationMeta('rgIe');
  @override
  late final GeneratedColumn<String> rgIe = GeneratedColumn<String>(
      'rg_ie', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _telefoneMeta =
      const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
      'telefone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cepMeta = const VerificationMeta('cep');
  @override
  late final GeneratedColumn<String> cep = GeneratedColumn<String>(
      'cep', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _enderecoMeta =
      const VerificationMeta('endereco');
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
      'endereco', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
      'bairro', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ufIdMeta = const VerificationMeta('ufId');
  @override
  late final GeneratedColumn<String> ufId = GeneratedColumn<String>(
      'uf_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES estados (id)'));
  static const VerificationMeta _municipioIdMeta =
      const VerificationMeta('municipioId');
  @override
  late final GeneratedColumn<String> municipioId = GeneratedColumn<String>(
      'municipio_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES municipios (id)'));
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
      'uf', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _municipioMeta =
      const VerificationMeta('municipio');
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
      'municipio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nome,
        nCadastro,
        cpfCnpj,
        rgIe,
        telefone,
        email,
        cep,
        endereco,
        bairro,
        ufId,
        municipioId,
        uf,
        municipio,
        ativo
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'produtores';
  @override
  VerificationContext validateIntegrity(Insertable<ProdutorEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('n_cadastro')) {
      context.handle(_nCadastroMeta,
          nCadastro.isAcceptableOrUnknown(data['n_cadastro']!, _nCadastroMeta));
    }
    if (data.containsKey('cpf_cnpj')) {
      context.handle(_cpfCnpjMeta,
          cpfCnpj.isAcceptableOrUnknown(data['cpf_cnpj']!, _cpfCnpjMeta));
    } else if (isInserting) {
      context.missing(_cpfCnpjMeta);
    }
    if (data.containsKey('rg_ie')) {
      context.handle(
          _rgIeMeta, rgIe.isAcceptableOrUnknown(data['rg_ie']!, _rgIeMeta));
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta,
          telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('cep')) {
      context.handle(
          _cepMeta, cep.isAcceptableOrUnknown(data['cep']!, _cepMeta));
    }
    if (data.containsKey('endereco')) {
      context.handle(_enderecoMeta,
          endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta));
    }
    if (data.containsKey('bairro')) {
      context.handle(_bairroMeta,
          bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta));
    }
    if (data.containsKey('uf_id')) {
      context.handle(
          _ufIdMeta, ufId.isAcceptableOrUnknown(data['uf_id']!, _ufIdMeta));
    }
    if (data.containsKey('municipio_id')) {
      context.handle(
          _municipioIdMeta,
          municipioId.isAcceptableOrUnknown(
              data['municipio_id']!, _municipioIdMeta));
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('municipio')) {
      context.handle(_municipioMeta,
          municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProdutorEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProdutorEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      nCadastro: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}n_cadastro']),
      cpfCnpj: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cpf_cnpj'])!,
      rgIe: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rg_ie']),
      telefone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telefone']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      cep: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cep']),
      endereco: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}endereco']),
      bairro: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bairro']),
      ufId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf_id']),
      municipioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio_id']),
      uf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf']),
      municipio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo'])!,
    );
  }

  @override
  $ProdutoresTable createAlias(String alias) {
    return $ProdutoresTable(attachedDatabase, alias);
  }
}

class ProdutorEntity extends DataClass implements Insertable<ProdutorEntity> {
  final String id;
  final String nome;
  final String? nCadastro;
  final String cpfCnpj;
  final String? rgIe;
  final String? telefone;
  final String? email;
  final String? cep;
  final String? endereco;
  final String? bairro;
  final String? ufId;
  final String? municipioId;
  final String? uf;
  final String? municipio;
  final bool ativo;
  const ProdutorEntity(
      {required this.id,
      required this.nome,
      this.nCadastro,
      required this.cpfCnpj,
      this.rgIe,
      this.telefone,
      this.email,
      this.cep,
      this.endereco,
      this.bairro,
      this.ufId,
      this.municipioId,
      this.uf,
      this.municipio,
      required this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || nCadastro != null) {
      map['n_cadastro'] = Variable<String>(nCadastro);
    }
    map['cpf_cnpj'] = Variable<String>(cpfCnpj);
    if (!nullToAbsent || rgIe != null) {
      map['rg_ie'] = Variable<String>(rgIe);
    }
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || cep != null) {
      map['cep'] = Variable<String>(cep);
    }
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    if (!nullToAbsent || bairro != null) {
      map['bairro'] = Variable<String>(bairro);
    }
    if (!nullToAbsent || ufId != null) {
      map['uf_id'] = Variable<String>(ufId);
    }
    if (!nullToAbsent || municipioId != null) {
      map['municipio_id'] = Variable<String>(municipioId);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    map['ativo'] = Variable<bool>(ativo);
    return map;
  }

  ProdutoresCompanion toCompanion(bool nullToAbsent) {
    return ProdutoresCompanion(
      id: Value(id),
      nome: Value(nome),
      nCadastro: nCadastro == null && nullToAbsent
          ? const Value.absent()
          : Value(nCadastro),
      cpfCnpj: Value(cpfCnpj),
      rgIe: rgIe == null && nullToAbsent ? const Value.absent() : Value(rgIe),
      telefone: telefone == null && nullToAbsent
          ? const Value.absent()
          : Value(telefone),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      cep: cep == null && nullToAbsent ? const Value.absent() : Value(cep),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
      bairro:
          bairro == null && nullToAbsent ? const Value.absent() : Value(bairro),
      ufId: ufId == null && nullToAbsent ? const Value.absent() : Value(ufId),
      municipioId: municipioId == null && nullToAbsent
          ? const Value.absent()
          : Value(municipioId),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      municipio: municipio == null && nullToAbsent
          ? const Value.absent()
          : Value(municipio),
      ativo: Value(ativo),
    );
  }

  factory ProdutorEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProdutorEntity(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      nCadastro: serializer.fromJson<String?>(json['nCadastro']),
      cpfCnpj: serializer.fromJson<String>(json['cpfCnpj']),
      rgIe: serializer.fromJson<String?>(json['rgIe']),
      telefone: serializer.fromJson<String?>(json['telefone']),
      email: serializer.fromJson<String?>(json['email']),
      cep: serializer.fromJson<String?>(json['cep']),
      endereco: serializer.fromJson<String?>(json['endereco']),
      bairro: serializer.fromJson<String?>(json['bairro']),
      ufId: serializer.fromJson<String?>(json['ufId']),
      municipioId: serializer.fromJson<String?>(json['municipioId']),
      uf: serializer.fromJson<String?>(json['uf']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      ativo: serializer.fromJson<bool>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'nCadastro': serializer.toJson<String?>(nCadastro),
      'cpfCnpj': serializer.toJson<String>(cpfCnpj),
      'rgIe': serializer.toJson<String?>(rgIe),
      'telefone': serializer.toJson<String?>(telefone),
      'email': serializer.toJson<String?>(email),
      'cep': serializer.toJson<String?>(cep),
      'endereco': serializer.toJson<String?>(endereco),
      'bairro': serializer.toJson<String?>(bairro),
      'ufId': serializer.toJson<String?>(ufId),
      'municipioId': serializer.toJson<String?>(municipioId),
      'uf': serializer.toJson<String?>(uf),
      'municipio': serializer.toJson<String?>(municipio),
      'ativo': serializer.toJson<bool>(ativo),
    };
  }

  ProdutorEntity copyWith(
          {String? id,
          String? nome,
          Value<String?> nCadastro = const Value.absent(),
          String? cpfCnpj,
          Value<String?> rgIe = const Value.absent(),
          Value<String?> telefone = const Value.absent(),
          Value<String?> email = const Value.absent(),
          Value<String?> cep = const Value.absent(),
          Value<String?> endereco = const Value.absent(),
          Value<String?> bairro = const Value.absent(),
          Value<String?> ufId = const Value.absent(),
          Value<String?> municipioId = const Value.absent(),
          Value<String?> uf = const Value.absent(),
          Value<String?> municipio = const Value.absent(),
          bool? ativo}) =>
      ProdutorEntity(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        nCadastro: nCadastro.present ? nCadastro.value : this.nCadastro,
        cpfCnpj: cpfCnpj ?? this.cpfCnpj,
        rgIe: rgIe.present ? rgIe.value : this.rgIe,
        telefone: telefone.present ? telefone.value : this.telefone,
        email: email.present ? email.value : this.email,
        cep: cep.present ? cep.value : this.cep,
        endereco: endereco.present ? endereco.value : this.endereco,
        bairro: bairro.present ? bairro.value : this.bairro,
        ufId: ufId.present ? ufId.value : this.ufId,
        municipioId: municipioId.present ? municipioId.value : this.municipioId,
        uf: uf.present ? uf.value : this.uf,
        municipio: municipio.present ? municipio.value : this.municipio,
        ativo: ativo ?? this.ativo,
      );
  ProdutorEntity copyWithCompanion(ProdutoresCompanion data) {
    return ProdutorEntity(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      nCadastro: data.nCadastro.present ? data.nCadastro.value : this.nCadastro,
      cpfCnpj: data.cpfCnpj.present ? data.cpfCnpj.value : this.cpfCnpj,
      rgIe: data.rgIe.present ? data.rgIe.value : this.rgIe,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      email: data.email.present ? data.email.value : this.email,
      cep: data.cep.present ? data.cep.value : this.cep,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      ufId: data.ufId.present ? data.ufId.value : this.ufId,
      municipioId:
          data.municipioId.present ? data.municipioId.value : this.municipioId,
      uf: data.uf.present ? data.uf.value : this.uf,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProdutorEntity(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('nCadastro: $nCadastro, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('rgIe: $rgIe, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('cep: $cep, ')
          ..write('endereco: $endereco, ')
          ..write('bairro: $bairro, ')
          ..write('ufId: $ufId, ')
          ..write('municipioId: $municipioId, ')
          ..write('uf: $uf, ')
          ..write('municipio: $municipio, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, nCadastro, cpfCnpj, rgIe, telefone,
      email, cep, endereco, bairro, ufId, municipioId, uf, municipio, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProdutorEntity &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.nCadastro == this.nCadastro &&
          other.cpfCnpj == this.cpfCnpj &&
          other.rgIe == this.rgIe &&
          other.telefone == this.telefone &&
          other.email == this.email &&
          other.cep == this.cep &&
          other.endereco == this.endereco &&
          other.bairro == this.bairro &&
          other.ufId == this.ufId &&
          other.municipioId == this.municipioId &&
          other.uf == this.uf &&
          other.municipio == this.municipio &&
          other.ativo == this.ativo);
}

class ProdutoresCompanion extends UpdateCompanion<ProdutorEntity> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String?> nCadastro;
  final Value<String> cpfCnpj;
  final Value<String?> rgIe;
  final Value<String?> telefone;
  final Value<String?> email;
  final Value<String?> cep;
  final Value<String?> endereco;
  final Value<String?> bairro;
  final Value<String?> ufId;
  final Value<String?> municipioId;
  final Value<String?> uf;
  final Value<String?> municipio;
  final Value<bool> ativo;
  final Value<int> rowid;
  const ProdutoresCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.nCadastro = const Value.absent(),
    this.cpfCnpj = const Value.absent(),
    this.rgIe = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.cep = const Value.absent(),
    this.endereco = const Value.absent(),
    this.bairro = const Value.absent(),
    this.ufId = const Value.absent(),
    this.municipioId = const Value.absent(),
    this.uf = const Value.absent(),
    this.municipio = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProdutoresCompanion.insert({
    required String id,
    required String nome,
    this.nCadastro = const Value.absent(),
    required String cpfCnpj,
    this.rgIe = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.cep = const Value.absent(),
    this.endereco = const Value.absent(),
    this.bairro = const Value.absent(),
    this.ufId = const Value.absent(),
    this.municipioId = const Value.absent(),
    this.uf = const Value.absent(),
    this.municipio = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nome = Value(nome),
        cpfCnpj = Value(cpfCnpj);
  static Insertable<ProdutorEntity> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? nCadastro,
    Expression<String>? cpfCnpj,
    Expression<String>? rgIe,
    Expression<String>? telefone,
    Expression<String>? email,
    Expression<String>? cep,
    Expression<String>? endereco,
    Expression<String>? bairro,
    Expression<String>? ufId,
    Expression<String>? municipioId,
    Expression<String>? uf,
    Expression<String>? municipio,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (nCadastro != null) 'n_cadastro': nCadastro,
      if (cpfCnpj != null) 'cpf_cnpj': cpfCnpj,
      if (rgIe != null) 'rg_ie': rgIe,
      if (telefone != null) 'telefone': telefone,
      if (email != null) 'email': email,
      if (cep != null) 'cep': cep,
      if (endereco != null) 'endereco': endereco,
      if (bairro != null) 'bairro': bairro,
      if (ufId != null) 'uf_id': ufId,
      if (municipioId != null) 'municipio_id': municipioId,
      if (uf != null) 'uf': uf,
      if (municipio != null) 'municipio': municipio,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProdutoresCompanion copyWith(
      {Value<String>? id,
      Value<String>? nome,
      Value<String?>? nCadastro,
      Value<String>? cpfCnpj,
      Value<String?>? rgIe,
      Value<String?>? telefone,
      Value<String?>? email,
      Value<String?>? cep,
      Value<String?>? endereco,
      Value<String?>? bairro,
      Value<String?>? ufId,
      Value<String?>? municipioId,
      Value<String?>? uf,
      Value<String?>? municipio,
      Value<bool>? ativo,
      Value<int>? rowid}) {
    return ProdutoresCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      nCadastro: nCadastro ?? this.nCadastro,
      cpfCnpj: cpfCnpj ?? this.cpfCnpj,
      rgIe: rgIe ?? this.rgIe,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      cep: cep ?? this.cep,
      endereco: endereco ?? this.endereco,
      bairro: bairro ?? this.bairro,
      ufId: ufId ?? this.ufId,
      municipioId: municipioId ?? this.municipioId,
      uf: uf ?? this.uf,
      municipio: municipio ?? this.municipio,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (nCadastro.present) {
      map['n_cadastro'] = Variable<String>(nCadastro.value);
    }
    if (cpfCnpj.present) {
      map['cpf_cnpj'] = Variable<String>(cpfCnpj.value);
    }
    if (rgIe.present) {
      map['rg_ie'] = Variable<String>(rgIe.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (cep.present) {
      map['cep'] = Variable<String>(cep.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (ufId.present) {
      map['uf_id'] = Variable<String>(ufId.value);
    }
    if (municipioId.present) {
      map['municipio_id'] = Variable<String>(municipioId.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProdutoresCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('nCadastro: $nCadastro, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('rgIe: $rgIe, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('cep: $cep, ')
          ..write('endereco: $endereco, ')
          ..write('bairro: $bairro, ')
          ..write('ufId: $ufId, ')
          ..write('municipioId: $municipioId, ')
          ..write('uf: $uf, ')
          ..write('municipio: $municipio, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropriedadesTable extends Propriedades
    with TableInfo<$PropriedadesTable, PropriedadeEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropriedadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nCadastroMeta =
      const VerificationMeta('nCadastro');
  @override
  late final GeneratedColumn<String> nCadastro = GeneratedColumn<String>(
      'n_cadastro', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cpfCnpjMeta =
      const VerificationMeta('cpfCnpj');
  @override
  late final GeneratedColumn<String> cpfCnpj = GeneratedColumn<String>(
      'cpf_cnpj', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rgIeMeta = const VerificationMeta('rgIe');
  @override
  late final GeneratedColumn<String> rgIe = GeneratedColumn<String>(
      'rg_ie', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cepMeta = const VerificationMeta('cep');
  @override
  late final GeneratedColumn<String> cep = GeneratedColumn<String>(
      'cep', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _enderecoMeta =
      const VerificationMeta('endereco');
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
      'endereco', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
      'bairro', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _municipioIdMeta =
      const VerificationMeta('municipioId');
  @override
  late final GeneratedColumn<String> municipioId = GeneratedColumn<String>(
      'municipio_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES municipios (id)'));
  static const VerificationMeta _municipioMeta =
      const VerificationMeta('municipio');
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
      'municipio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ufIdMeta = const VerificationMeta('ufId');
  @override
  late final GeneratedColumn<String> ufId = GeneratedColumn<String>(
      'uf_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES estados (id)'));
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
      'uf', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _areaTotalMeta =
      const VerificationMeta('areaTotal');
  @override
  late final GeneratedColumn<double> areaTotal = GeneratedColumn<double>(
      'area_total', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _destinoProducaoMeta =
      const VerificationMeta('destinoProducao');
  @override
  late final GeneratedColumn<String> destinoProducao = GeneratedColumn<String>(
      'destino_producao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idProprietarioMeta =
      const VerificationMeta('idProprietario');
  @override
  late final GeneratedColumn<String> idProprietario = GeneratedColumn<String>(
      'id_proprietario', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES produtores (id)'));
  static const VerificationMeta _classificacaoMeta =
      const VerificationMeta('classificacao');
  @override
  late final GeneratedColumn<String> classificacao = GeneratedColumn<String>(
      'classificacao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _producaoFamiliarMeta =
      const VerificationMeta('producaoFamiliar');
  @override
  late final GeneratedColumn<String> producaoFamiliar = GeneratedColumn<String>(
      'producao_familiar', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nCadastro,
        cpfCnpj,
        rgIe,
        nome,
        cep,
        endereco,
        bairro,
        municipioId,
        municipio,
        ufId,
        uf,
        areaTotal,
        destinoProducao,
        idProprietario,
        classificacao,
        producaoFamiliar,
        latitude,
        longitude
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'propriedades';
  @override
  VerificationContext validateIntegrity(Insertable<PropriedadeEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('n_cadastro')) {
      context.handle(_nCadastroMeta,
          nCadastro.isAcceptableOrUnknown(data['n_cadastro']!, _nCadastroMeta));
    }
    if (data.containsKey('cpf_cnpj')) {
      context.handle(_cpfCnpjMeta,
          cpfCnpj.isAcceptableOrUnknown(data['cpf_cnpj']!, _cpfCnpjMeta));
    }
    if (data.containsKey('rg_ie')) {
      context.handle(
          _rgIeMeta, rgIe.isAcceptableOrUnknown(data['rg_ie']!, _rgIeMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('cep')) {
      context.handle(
          _cepMeta, cep.isAcceptableOrUnknown(data['cep']!, _cepMeta));
    }
    if (data.containsKey('endereco')) {
      context.handle(_enderecoMeta,
          endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta));
    }
    if (data.containsKey('bairro')) {
      context.handle(_bairroMeta,
          bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta));
    }
    if (data.containsKey('municipio_id')) {
      context.handle(
          _municipioIdMeta,
          municipioId.isAcceptableOrUnknown(
              data['municipio_id']!, _municipioIdMeta));
    }
    if (data.containsKey('municipio')) {
      context.handle(_municipioMeta,
          municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta));
    }
    if (data.containsKey('uf_id')) {
      context.handle(
          _ufIdMeta, ufId.isAcceptableOrUnknown(data['uf_id']!, _ufIdMeta));
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('area_total')) {
      context.handle(_areaTotalMeta,
          areaTotal.isAcceptableOrUnknown(data['area_total']!, _areaTotalMeta));
    }
    if (data.containsKey('destino_producao')) {
      context.handle(
          _destinoProducaoMeta,
          destinoProducao.isAcceptableOrUnknown(
              data['destino_producao']!, _destinoProducaoMeta));
    }
    if (data.containsKey('id_proprietario')) {
      context.handle(
          _idProprietarioMeta,
          idProprietario.isAcceptableOrUnknown(
              data['id_proprietario']!, _idProprietarioMeta));
    }
    if (data.containsKey('classificacao')) {
      context.handle(
          _classificacaoMeta,
          classificacao.isAcceptableOrUnknown(
              data['classificacao']!, _classificacaoMeta));
    }
    if (data.containsKey('producao_familiar')) {
      context.handle(
          _producaoFamiliarMeta,
          producaoFamiliar.isAcceptableOrUnknown(
              data['producao_familiar']!, _producaoFamiliarMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropriedadeEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropriedadeEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nCadastro: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}n_cadastro']),
      cpfCnpj: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cpf_cnpj']),
      rgIe: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rg_ie']),
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      cep: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cep']),
      endereco: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}endereco']),
      bairro: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bairro']),
      municipioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio_id']),
      municipio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}municipio']),
      ufId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf_id']),
      uf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}uf']),
      areaTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}area_total']),
      destinoProducao: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}destino_producao']),
      idProprietario: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_proprietario']),
      classificacao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}classificacao']),
      producaoFamiliar: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}producao_familiar']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
    );
  }

  @override
  $PropriedadesTable createAlias(String alias) {
    return $PropriedadesTable(attachedDatabase, alias);
  }
}

class PropriedadeEntity extends DataClass
    implements Insertable<PropriedadeEntity> {
  final String id;
  final String? nCadastro;
  final String? cpfCnpj;
  final String? rgIe;
  final String nome;
  final String? cep;
  final String? endereco;
  final String? bairro;
  final String? municipioId;
  final String? municipio;
  final String? ufId;
  final String? uf;
  final double? areaTotal;
  final String? destinoProducao;
  final String? idProprietario;
  final String? classificacao;
  final String? producaoFamiliar;
  final double latitude;
  final double longitude;
  const PropriedadeEntity(
      {required this.id,
      this.nCadastro,
      this.cpfCnpj,
      this.rgIe,
      required this.nome,
      this.cep,
      this.endereco,
      this.bairro,
      this.municipioId,
      this.municipio,
      this.ufId,
      this.uf,
      this.areaTotal,
      this.destinoProducao,
      this.idProprietario,
      this.classificacao,
      this.producaoFamiliar,
      required this.latitude,
      required this.longitude});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || nCadastro != null) {
      map['n_cadastro'] = Variable<String>(nCadastro);
    }
    if (!nullToAbsent || cpfCnpj != null) {
      map['cpf_cnpj'] = Variable<String>(cpfCnpj);
    }
    if (!nullToAbsent || rgIe != null) {
      map['rg_ie'] = Variable<String>(rgIe);
    }
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || cep != null) {
      map['cep'] = Variable<String>(cep);
    }
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    if (!nullToAbsent || bairro != null) {
      map['bairro'] = Variable<String>(bairro);
    }
    if (!nullToAbsent || municipioId != null) {
      map['municipio_id'] = Variable<String>(municipioId);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    if (!nullToAbsent || ufId != null) {
      map['uf_id'] = Variable<String>(ufId);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || areaTotal != null) {
      map['area_total'] = Variable<double>(areaTotal);
    }
    if (!nullToAbsent || destinoProducao != null) {
      map['destino_producao'] = Variable<String>(destinoProducao);
    }
    if (!nullToAbsent || idProprietario != null) {
      map['id_proprietario'] = Variable<String>(idProprietario);
    }
    if (!nullToAbsent || classificacao != null) {
      map['classificacao'] = Variable<String>(classificacao);
    }
    if (!nullToAbsent || producaoFamiliar != null) {
      map['producao_familiar'] = Variable<String>(producaoFamiliar);
    }
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    return map;
  }

  PropriedadesCompanion toCompanion(bool nullToAbsent) {
    return PropriedadesCompanion(
      id: Value(id),
      nCadastro: nCadastro == null && nullToAbsent
          ? const Value.absent()
          : Value(nCadastro),
      cpfCnpj: cpfCnpj == null && nullToAbsent
          ? const Value.absent()
          : Value(cpfCnpj),
      rgIe: rgIe == null && nullToAbsent ? const Value.absent() : Value(rgIe),
      nome: Value(nome),
      cep: cep == null && nullToAbsent ? const Value.absent() : Value(cep),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
      bairro:
          bairro == null && nullToAbsent ? const Value.absent() : Value(bairro),
      municipioId: municipioId == null && nullToAbsent
          ? const Value.absent()
          : Value(municipioId),
      municipio: municipio == null && nullToAbsent
          ? const Value.absent()
          : Value(municipio),
      ufId: ufId == null && nullToAbsent ? const Value.absent() : Value(ufId),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      areaTotal: areaTotal == null && nullToAbsent
          ? const Value.absent()
          : Value(areaTotal),
      destinoProducao: destinoProducao == null && nullToAbsent
          ? const Value.absent()
          : Value(destinoProducao),
      idProprietario: idProprietario == null && nullToAbsent
          ? const Value.absent()
          : Value(idProprietario),
      classificacao: classificacao == null && nullToAbsent
          ? const Value.absent()
          : Value(classificacao),
      producaoFamiliar: producaoFamiliar == null && nullToAbsent
          ? const Value.absent()
          : Value(producaoFamiliar),
      latitude: Value(latitude),
      longitude: Value(longitude),
    );
  }

  factory PropriedadeEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropriedadeEntity(
      id: serializer.fromJson<String>(json['id']),
      nCadastro: serializer.fromJson<String?>(json['nCadastro']),
      cpfCnpj: serializer.fromJson<String?>(json['cpfCnpj']),
      rgIe: serializer.fromJson<String?>(json['rgIe']),
      nome: serializer.fromJson<String>(json['nome']),
      cep: serializer.fromJson<String?>(json['cep']),
      endereco: serializer.fromJson<String?>(json['endereco']),
      bairro: serializer.fromJson<String?>(json['bairro']),
      municipioId: serializer.fromJson<String?>(json['municipioId']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      ufId: serializer.fromJson<String?>(json['ufId']),
      uf: serializer.fromJson<String?>(json['uf']),
      areaTotal: serializer.fromJson<double?>(json['areaTotal']),
      destinoProducao: serializer.fromJson<String?>(json['destinoProducao']),
      idProprietario: serializer.fromJson<String?>(json['idProprietario']),
      classificacao: serializer.fromJson<String?>(json['classificacao']),
      producaoFamiliar: serializer.fromJson<String?>(json['producaoFamiliar']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nCadastro': serializer.toJson<String?>(nCadastro),
      'cpfCnpj': serializer.toJson<String?>(cpfCnpj),
      'rgIe': serializer.toJson<String?>(rgIe),
      'nome': serializer.toJson<String>(nome),
      'cep': serializer.toJson<String?>(cep),
      'endereco': serializer.toJson<String?>(endereco),
      'bairro': serializer.toJson<String?>(bairro),
      'municipioId': serializer.toJson<String?>(municipioId),
      'municipio': serializer.toJson<String?>(municipio),
      'ufId': serializer.toJson<String?>(ufId),
      'uf': serializer.toJson<String?>(uf),
      'areaTotal': serializer.toJson<double?>(areaTotal),
      'destinoProducao': serializer.toJson<String?>(destinoProducao),
      'idProprietario': serializer.toJson<String?>(idProprietario),
      'classificacao': serializer.toJson<String?>(classificacao),
      'producaoFamiliar': serializer.toJson<String?>(producaoFamiliar),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
    };
  }

  PropriedadeEntity copyWith(
          {String? id,
          Value<String?> nCadastro = const Value.absent(),
          Value<String?> cpfCnpj = const Value.absent(),
          Value<String?> rgIe = const Value.absent(),
          String? nome,
          Value<String?> cep = const Value.absent(),
          Value<String?> endereco = const Value.absent(),
          Value<String?> bairro = const Value.absent(),
          Value<String?> municipioId = const Value.absent(),
          Value<String?> municipio = const Value.absent(),
          Value<String?> ufId = const Value.absent(),
          Value<String?> uf = const Value.absent(),
          Value<double?> areaTotal = const Value.absent(),
          Value<String?> destinoProducao = const Value.absent(),
          Value<String?> idProprietario = const Value.absent(),
          Value<String?> classificacao = const Value.absent(),
          Value<String?> producaoFamiliar = const Value.absent(),
          double? latitude,
          double? longitude}) =>
      PropriedadeEntity(
        id: id ?? this.id,
        nCadastro: nCadastro.present ? nCadastro.value : this.nCadastro,
        cpfCnpj: cpfCnpj.present ? cpfCnpj.value : this.cpfCnpj,
        rgIe: rgIe.present ? rgIe.value : this.rgIe,
        nome: nome ?? this.nome,
        cep: cep.present ? cep.value : this.cep,
        endereco: endereco.present ? endereco.value : this.endereco,
        bairro: bairro.present ? bairro.value : this.bairro,
        municipioId: municipioId.present ? municipioId.value : this.municipioId,
        municipio: municipio.present ? municipio.value : this.municipio,
        ufId: ufId.present ? ufId.value : this.ufId,
        uf: uf.present ? uf.value : this.uf,
        areaTotal: areaTotal.present ? areaTotal.value : this.areaTotal,
        destinoProducao: destinoProducao.present
            ? destinoProducao.value
            : this.destinoProducao,
        idProprietario:
            idProprietario.present ? idProprietario.value : this.idProprietario,
        classificacao:
            classificacao.present ? classificacao.value : this.classificacao,
        producaoFamiliar: producaoFamiliar.present
            ? producaoFamiliar.value
            : this.producaoFamiliar,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );
  PropriedadeEntity copyWithCompanion(PropriedadesCompanion data) {
    return PropriedadeEntity(
      id: data.id.present ? data.id.value : this.id,
      nCadastro: data.nCadastro.present ? data.nCadastro.value : this.nCadastro,
      cpfCnpj: data.cpfCnpj.present ? data.cpfCnpj.value : this.cpfCnpj,
      rgIe: data.rgIe.present ? data.rgIe.value : this.rgIe,
      nome: data.nome.present ? data.nome.value : this.nome,
      cep: data.cep.present ? data.cep.value : this.cep,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      municipioId:
          data.municipioId.present ? data.municipioId.value : this.municipioId,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      ufId: data.ufId.present ? data.ufId.value : this.ufId,
      uf: data.uf.present ? data.uf.value : this.uf,
      areaTotal: data.areaTotal.present ? data.areaTotal.value : this.areaTotal,
      destinoProducao: data.destinoProducao.present
          ? data.destinoProducao.value
          : this.destinoProducao,
      idProprietario: data.idProprietario.present
          ? data.idProprietario.value
          : this.idProprietario,
      classificacao: data.classificacao.present
          ? data.classificacao.value
          : this.classificacao,
      producaoFamiliar: data.producaoFamiliar.present
          ? data.producaoFamiliar.value
          : this.producaoFamiliar,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropriedadeEntity(')
          ..write('id: $id, ')
          ..write('nCadastro: $nCadastro, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('rgIe: $rgIe, ')
          ..write('nome: $nome, ')
          ..write('cep: $cep, ')
          ..write('endereco: $endereco, ')
          ..write('bairro: $bairro, ')
          ..write('municipioId: $municipioId, ')
          ..write('municipio: $municipio, ')
          ..write('ufId: $ufId, ')
          ..write('uf: $uf, ')
          ..write('areaTotal: $areaTotal, ')
          ..write('destinoProducao: $destinoProducao, ')
          ..write('idProprietario: $idProprietario, ')
          ..write('classificacao: $classificacao, ')
          ..write('producaoFamiliar: $producaoFamiliar, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      nCadastro,
      cpfCnpj,
      rgIe,
      nome,
      cep,
      endereco,
      bairro,
      municipioId,
      municipio,
      ufId,
      uf,
      areaTotal,
      destinoProducao,
      idProprietario,
      classificacao,
      producaoFamiliar,
      latitude,
      longitude);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropriedadeEntity &&
          other.id == this.id &&
          other.nCadastro == this.nCadastro &&
          other.cpfCnpj == this.cpfCnpj &&
          other.rgIe == this.rgIe &&
          other.nome == this.nome &&
          other.cep == this.cep &&
          other.endereco == this.endereco &&
          other.bairro == this.bairro &&
          other.municipioId == this.municipioId &&
          other.municipio == this.municipio &&
          other.ufId == this.ufId &&
          other.uf == this.uf &&
          other.areaTotal == this.areaTotal &&
          other.destinoProducao == this.destinoProducao &&
          other.idProprietario == this.idProprietario &&
          other.classificacao == this.classificacao &&
          other.producaoFamiliar == this.producaoFamiliar &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude);
}

class PropriedadesCompanion extends UpdateCompanion<PropriedadeEntity> {
  final Value<String> id;
  final Value<String?> nCadastro;
  final Value<String?> cpfCnpj;
  final Value<String?> rgIe;
  final Value<String> nome;
  final Value<String?> cep;
  final Value<String?> endereco;
  final Value<String?> bairro;
  final Value<String?> municipioId;
  final Value<String?> municipio;
  final Value<String?> ufId;
  final Value<String?> uf;
  final Value<double?> areaTotal;
  final Value<String?> destinoProducao;
  final Value<String?> idProprietario;
  final Value<String?> classificacao;
  final Value<String?> producaoFamiliar;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<int> rowid;
  const PropriedadesCompanion({
    this.id = const Value.absent(),
    this.nCadastro = const Value.absent(),
    this.cpfCnpj = const Value.absent(),
    this.rgIe = const Value.absent(),
    this.nome = const Value.absent(),
    this.cep = const Value.absent(),
    this.endereco = const Value.absent(),
    this.bairro = const Value.absent(),
    this.municipioId = const Value.absent(),
    this.municipio = const Value.absent(),
    this.ufId = const Value.absent(),
    this.uf = const Value.absent(),
    this.areaTotal = const Value.absent(),
    this.destinoProducao = const Value.absent(),
    this.idProprietario = const Value.absent(),
    this.classificacao = const Value.absent(),
    this.producaoFamiliar = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropriedadesCompanion.insert({
    required String id,
    this.nCadastro = const Value.absent(),
    this.cpfCnpj = const Value.absent(),
    this.rgIe = const Value.absent(),
    required String nome,
    this.cep = const Value.absent(),
    this.endereco = const Value.absent(),
    this.bairro = const Value.absent(),
    this.municipioId = const Value.absent(),
    this.municipio = const Value.absent(),
    this.ufId = const Value.absent(),
    this.uf = const Value.absent(),
    this.areaTotal = const Value.absent(),
    this.destinoProducao = const Value.absent(),
    this.idProprietario = const Value.absent(),
    this.classificacao = const Value.absent(),
    this.producaoFamiliar = const Value.absent(),
    required double latitude,
    required double longitude,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nome = Value(nome),
        latitude = Value(latitude),
        longitude = Value(longitude);
  static Insertable<PropriedadeEntity> custom({
    Expression<String>? id,
    Expression<String>? nCadastro,
    Expression<String>? cpfCnpj,
    Expression<String>? rgIe,
    Expression<String>? nome,
    Expression<String>? cep,
    Expression<String>? endereco,
    Expression<String>? bairro,
    Expression<String>? municipioId,
    Expression<String>? municipio,
    Expression<String>? ufId,
    Expression<String>? uf,
    Expression<double>? areaTotal,
    Expression<String>? destinoProducao,
    Expression<String>? idProprietario,
    Expression<String>? classificacao,
    Expression<String>? producaoFamiliar,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nCadastro != null) 'n_cadastro': nCadastro,
      if (cpfCnpj != null) 'cpf_cnpj': cpfCnpj,
      if (rgIe != null) 'rg_ie': rgIe,
      if (nome != null) 'nome': nome,
      if (cep != null) 'cep': cep,
      if (endereco != null) 'endereco': endereco,
      if (bairro != null) 'bairro': bairro,
      if (municipioId != null) 'municipio_id': municipioId,
      if (municipio != null) 'municipio': municipio,
      if (ufId != null) 'uf_id': ufId,
      if (uf != null) 'uf': uf,
      if (areaTotal != null) 'area_total': areaTotal,
      if (destinoProducao != null) 'destino_producao': destinoProducao,
      if (idProprietario != null) 'id_proprietario': idProprietario,
      if (classificacao != null) 'classificacao': classificacao,
      if (producaoFamiliar != null) 'producao_familiar': producaoFamiliar,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropriedadesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? nCadastro,
      Value<String?>? cpfCnpj,
      Value<String?>? rgIe,
      Value<String>? nome,
      Value<String?>? cep,
      Value<String?>? endereco,
      Value<String?>? bairro,
      Value<String?>? municipioId,
      Value<String?>? municipio,
      Value<String?>? ufId,
      Value<String?>? uf,
      Value<double?>? areaTotal,
      Value<String?>? destinoProducao,
      Value<String?>? idProprietario,
      Value<String?>? classificacao,
      Value<String?>? producaoFamiliar,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<int>? rowid}) {
    return PropriedadesCompanion(
      id: id ?? this.id,
      nCadastro: nCadastro ?? this.nCadastro,
      cpfCnpj: cpfCnpj ?? this.cpfCnpj,
      rgIe: rgIe ?? this.rgIe,
      nome: nome ?? this.nome,
      cep: cep ?? this.cep,
      endereco: endereco ?? this.endereco,
      bairro: bairro ?? this.bairro,
      municipioId: municipioId ?? this.municipioId,
      municipio: municipio ?? this.municipio,
      ufId: ufId ?? this.ufId,
      uf: uf ?? this.uf,
      areaTotal: areaTotal ?? this.areaTotal,
      destinoProducao: destinoProducao ?? this.destinoProducao,
      idProprietario: idProprietario ?? this.idProprietario,
      classificacao: classificacao ?? this.classificacao,
      producaoFamiliar: producaoFamiliar ?? this.producaoFamiliar,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nCadastro.present) {
      map['n_cadastro'] = Variable<String>(nCadastro.value);
    }
    if (cpfCnpj.present) {
      map['cpf_cnpj'] = Variable<String>(cpfCnpj.value);
    }
    if (rgIe.present) {
      map['rg_ie'] = Variable<String>(rgIe.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (cep.present) {
      map['cep'] = Variable<String>(cep.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (municipioId.present) {
      map['municipio_id'] = Variable<String>(municipioId.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (ufId.present) {
      map['uf_id'] = Variable<String>(ufId.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (areaTotal.present) {
      map['area_total'] = Variable<double>(areaTotal.value);
    }
    if (destinoProducao.present) {
      map['destino_producao'] = Variable<String>(destinoProducao.value);
    }
    if (idProprietario.present) {
      map['id_proprietario'] = Variable<String>(idProprietario.value);
    }
    if (classificacao.present) {
      map['classificacao'] = Variable<String>(classificacao.value);
    }
    if (producaoFamiliar.present) {
      map['producao_familiar'] = Variable<String>(producaoFamiliar.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropriedadesCompanion(')
          ..write('id: $id, ')
          ..write('nCadastro: $nCadastro, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('rgIe: $rgIe, ')
          ..write('nome: $nome, ')
          ..write('cep: $cep, ')
          ..write('endereco: $endereco, ')
          ..write('bairro: $bairro, ')
          ..write('municipioId: $municipioId, ')
          ..write('municipio: $municipio, ')
          ..write('ufId: $ufId, ')
          ..write('uf: $uf, ')
          ..write('areaTotal: $areaTotal, ')
          ..write('destinoProducao: $destinoProducao, ')
          ..write('idProprietario: $idProprietario, ')
          ..write('classificacao: $classificacao, ')
          ..write('producaoFamiliar: $producaoFamiliar, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspecoesTable extends Inspecoes
    with TableInfo<$InspecoesTable, InspecaoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspecoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _propriedadeIdMeta =
      const VerificationMeta('propriedadeId');
  @override
  late final GeneratedColumn<String> propriedadeId = GeneratedColumn<String>(
      'propriedade_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES propriedades (id)'));
  static const VerificationMeta _usuarioIdMeta =
      const VerificationMeta('usuarioId');
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
      'usuario_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _auxiliarIdMeta =
      const VerificationMeta('auxiliarId');
  @override
  late final GeneratedColumn<String> auxiliarId = GeneratedColumn<String>(
      'auxiliar_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dataInspecaoMeta =
      const VerificationMeta('dataInspecao');
  @override
  late final GeneratedColumn<DateTime> dataInspecao = GeneratedColumn<DateTime>(
      'data_inspecao', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _termoInspecaoMeta =
      const VerificationMeta('termoInspecao');
  @override
  late final GeneratedColumn<String> termoInspecao = GeneratedColumn<String>(
      'termo_inspecao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _termoManualMeta =
      const VerificationMeta('termoManual');
  @override
  late final GeneratedColumn<bool> termoManual = GeneratedColumn<bool>(
      'termo_manual', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("termo_manual" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _termoColetaMeta =
      const VerificationMeta('termoColeta');
  @override
  late final GeneratedColumn<String> termoColeta = GeneratedColumn<String>(
      'termo_coleta', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _termoColetaManualMeta =
      const VerificationMeta('termoColetaManual');
  @override
  late final GeneratedColumn<bool> termoColetaManual = GeneratedColumn<bool>(
      'termo_coleta_manual', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("termo_coleta_manual" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('rascunho'));
  static const VerificationMeta _statusHomologacaoMeta =
      const VerificationMeta('statusHomologacao');
  @override
  late final GeneratedColumn<String> statusHomologacao =
      GeneratedColumn<String>('status_homologacao', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('aberto'));
  static const VerificationMeta _idUsuarioMeta =
      const VerificationMeta('idUsuario');
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
      'id_usuario', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idOrgaoMeta =
      const VerificationMeta('idOrgao');
  @override
  late final GeneratedColumn<String> idOrgao = GeneratedColumn<String>(
      'id_orgao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        propriedadeId,
        usuarioId,
        auxiliarId,
        dataInspecao,
        termoInspecao,
        termoManual,
        termoColeta,
        termoColetaManual,
        status,
        statusHomologacao,
        idUsuario,
        idOrgao
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspecoes';
  @override
  VerificationContext validateIntegrity(Insertable<InspecaoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('propriedade_id')) {
      context.handle(
          _propriedadeIdMeta,
          propriedadeId.isAcceptableOrUnknown(
              data['propriedade_id']!, _propriedadeIdMeta));
    }
    if (data.containsKey('usuario_id')) {
      context.handle(_usuarioIdMeta,
          usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta));
    }
    if (data.containsKey('auxiliar_id')) {
      context.handle(
          _auxiliarIdMeta,
          auxiliarId.isAcceptableOrUnknown(
              data['auxiliar_id']!, _auxiliarIdMeta));
    }
    if (data.containsKey('data_inspecao')) {
      context.handle(
          _dataInspecaoMeta,
          dataInspecao.isAcceptableOrUnknown(
              data['data_inspecao']!, _dataInspecaoMeta));
    } else if (isInserting) {
      context.missing(_dataInspecaoMeta);
    }
    if (data.containsKey('termo_inspecao')) {
      context.handle(
          _termoInspecaoMeta,
          termoInspecao.isAcceptableOrUnknown(
              data['termo_inspecao']!, _termoInspecaoMeta));
    }
    if (data.containsKey('termo_manual')) {
      context.handle(
          _termoManualMeta,
          termoManual.isAcceptableOrUnknown(
              data['termo_manual']!, _termoManualMeta));
    }
    if (data.containsKey('termo_coleta')) {
      context.handle(
          _termoColetaMeta,
          termoColeta.isAcceptableOrUnknown(
              data['termo_coleta']!, _termoColetaMeta));
    }
    if (data.containsKey('termo_coleta_manual')) {
      context.handle(
          _termoColetaManualMeta,
          termoColetaManual.isAcceptableOrUnknown(
              data['termo_coleta_manual']!, _termoColetaManualMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('status_homologacao')) {
      context.handle(
          _statusHomologacaoMeta,
          statusHomologacao.isAcceptableOrUnknown(
              data['status_homologacao']!, _statusHomologacaoMeta));
    }
    if (data.containsKey('id_usuario')) {
      context.handle(_idUsuarioMeta,
          idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta));
    }
    if (data.containsKey('id_orgao')) {
      context.handle(_idOrgaoMeta,
          idOrgao.isAcceptableOrUnknown(data['id_orgao']!, _idOrgaoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspecaoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspecaoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      propriedadeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}propriedade_id']),
      usuarioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}usuario_id']),
      auxiliarId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}auxiliar_id']),
      dataInspecao: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}data_inspecao'])!,
      termoInspecao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}termo_inspecao']),
      termoManual: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}termo_manual'])!,
      termoColeta: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}termo_coleta']),
      termoColetaManual: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}termo_coleta_manual'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      statusHomologacao: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}status_homologacao'])!,
      idUsuario: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_usuario']),
      idOrgao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_orgao']),
    );
  }

  @override
  $InspecoesTable createAlias(String alias) {
    return $InspecoesTable(attachedDatabase, alias);
  }
}

class InspecaoEntity extends DataClass implements Insertable<InspecaoEntity> {
  final String id;
  final String? propriedadeId;
  final String? usuarioId;
  final String? auxiliarId;
  final DateTime dataInspecao;
  final String? termoInspecao;
  final bool termoManual;
  final String? termoColeta;
  final bool termoColetaManual;
  final String status;
  final String statusHomologacao;
  final String? idUsuario;
  final String? idOrgao;
  const InspecaoEntity(
      {required this.id,
      this.propriedadeId,
      this.usuarioId,
      this.auxiliarId,
      required this.dataInspecao,
      this.termoInspecao,
      required this.termoManual,
      this.termoColeta,
      required this.termoColetaManual,
      required this.status,
      required this.statusHomologacao,
      this.idUsuario,
      this.idOrgao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || propriedadeId != null) {
      map['propriedade_id'] = Variable<String>(propriedadeId);
    }
    if (!nullToAbsent || usuarioId != null) {
      map['usuario_id'] = Variable<String>(usuarioId);
    }
    if (!nullToAbsent || auxiliarId != null) {
      map['auxiliar_id'] = Variable<String>(auxiliarId);
    }
    map['data_inspecao'] = Variable<DateTime>(dataInspecao);
    if (!nullToAbsent || termoInspecao != null) {
      map['termo_inspecao'] = Variable<String>(termoInspecao);
    }
    map['termo_manual'] = Variable<bool>(termoManual);
    if (!nullToAbsent || termoColeta != null) {
      map['termo_coleta'] = Variable<String>(termoColeta);
    }
    map['termo_coleta_manual'] = Variable<bool>(termoColetaManual);
    map['status'] = Variable<String>(status);
    map['status_homologacao'] = Variable<String>(statusHomologacao);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || idOrgao != null) {
      map['id_orgao'] = Variable<String>(idOrgao);
    }
    return map;
  }

  InspecoesCompanion toCompanion(bool nullToAbsent) {
    return InspecoesCompanion(
      id: Value(id),
      propriedadeId: propriedadeId == null && nullToAbsent
          ? const Value.absent()
          : Value(propriedadeId),
      usuarioId: usuarioId == null && nullToAbsent
          ? const Value.absent()
          : Value(usuarioId),
      auxiliarId: auxiliarId == null && nullToAbsent
          ? const Value.absent()
          : Value(auxiliarId),
      dataInspecao: Value(dataInspecao),
      termoInspecao: termoInspecao == null && nullToAbsent
          ? const Value.absent()
          : Value(termoInspecao),
      termoManual: Value(termoManual),
      termoColeta: termoColeta == null && nullToAbsent
          ? const Value.absent()
          : Value(termoColeta),
      termoColetaManual: Value(termoColetaManual),
      status: Value(status),
      statusHomologacao: Value(statusHomologacao),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      idOrgao: idOrgao == null && nullToAbsent
          ? const Value.absent()
          : Value(idOrgao),
    );
  }

  factory InspecaoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspecaoEntity(
      id: serializer.fromJson<String>(json['id']),
      propriedadeId: serializer.fromJson<String?>(json['propriedadeId']),
      usuarioId: serializer.fromJson<String?>(json['usuarioId']),
      auxiliarId: serializer.fromJson<String?>(json['auxiliarId']),
      dataInspecao: serializer.fromJson<DateTime>(json['dataInspecao']),
      termoInspecao: serializer.fromJson<String?>(json['termoInspecao']),
      termoManual: serializer.fromJson<bool>(json['termoManual']),
      termoColeta: serializer.fromJson<String?>(json['termoColeta']),
      termoColetaManual: serializer.fromJson<bool>(json['termoColetaManual']),
      status: serializer.fromJson<String>(json['status']),
      statusHomologacao: serializer.fromJson<String>(json['statusHomologacao']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      idOrgao: serializer.fromJson<String?>(json['idOrgao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propriedadeId': serializer.toJson<String?>(propriedadeId),
      'usuarioId': serializer.toJson<String?>(usuarioId),
      'auxiliarId': serializer.toJson<String?>(auxiliarId),
      'dataInspecao': serializer.toJson<DateTime>(dataInspecao),
      'termoInspecao': serializer.toJson<String?>(termoInspecao),
      'termoManual': serializer.toJson<bool>(termoManual),
      'termoColeta': serializer.toJson<String?>(termoColeta),
      'termoColetaManual': serializer.toJson<bool>(termoColetaManual),
      'status': serializer.toJson<String>(status),
      'statusHomologacao': serializer.toJson<String>(statusHomologacao),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'idOrgao': serializer.toJson<String?>(idOrgao),
    };
  }

  InspecaoEntity copyWith(
          {String? id,
          Value<String?> propriedadeId = const Value.absent(),
          Value<String?> usuarioId = const Value.absent(),
          Value<String?> auxiliarId = const Value.absent(),
          DateTime? dataInspecao,
          Value<String?> termoInspecao = const Value.absent(),
          bool? termoManual,
          Value<String?> termoColeta = const Value.absent(),
          bool? termoColetaManual,
          String? status,
          String? statusHomologacao,
          Value<String?> idUsuario = const Value.absent(),
          Value<String?> idOrgao = const Value.absent()}) =>
      InspecaoEntity(
        id: id ?? this.id,
        propriedadeId:
            propriedadeId.present ? propriedadeId.value : this.propriedadeId,
        usuarioId: usuarioId.present ? usuarioId.value : this.usuarioId,
        auxiliarId: auxiliarId.present ? auxiliarId.value : this.auxiliarId,
        dataInspecao: dataInspecao ?? this.dataInspecao,
        termoInspecao:
            termoInspecao.present ? termoInspecao.value : this.termoInspecao,
        termoManual: termoManual ?? this.termoManual,
        termoColeta: termoColeta.present ? termoColeta.value : this.termoColeta,
        termoColetaManual: termoColetaManual ?? this.termoColetaManual,
        status: status ?? this.status,
        statusHomologacao: statusHomologacao ?? this.statusHomologacao,
        idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
        idOrgao: idOrgao.present ? idOrgao.value : this.idOrgao,
      );
  InspecaoEntity copyWithCompanion(InspecoesCompanion data) {
    return InspecaoEntity(
      id: data.id.present ? data.id.value : this.id,
      propriedadeId: data.propriedadeId.present
          ? data.propriedadeId.value
          : this.propriedadeId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      auxiliarId:
          data.auxiliarId.present ? data.auxiliarId.value : this.auxiliarId,
      dataInspecao: data.dataInspecao.present
          ? data.dataInspecao.value
          : this.dataInspecao,
      termoInspecao: data.termoInspecao.present
          ? data.termoInspecao.value
          : this.termoInspecao,
      termoManual:
          data.termoManual.present ? data.termoManual.value : this.termoManual,
      termoColeta:
          data.termoColeta.present ? data.termoColeta.value : this.termoColeta,
      termoColetaManual: data.termoColetaManual.present
          ? data.termoColetaManual.value
          : this.termoColetaManual,
      status: data.status.present ? data.status.value : this.status,
      statusHomologacao: data.statusHomologacao.present
          ? data.statusHomologacao.value
          : this.statusHomologacao,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idOrgao: data.idOrgao.present ? data.idOrgao.value : this.idOrgao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspecaoEntity(')
          ..write('id: $id, ')
          ..write('propriedadeId: $propriedadeId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('auxiliarId: $auxiliarId, ')
          ..write('dataInspecao: $dataInspecao, ')
          ..write('termoInspecao: $termoInspecao, ')
          ..write('termoManual: $termoManual, ')
          ..write('termoColeta: $termoColeta, ')
          ..write('termoColetaManual: $termoColetaManual, ')
          ..write('status: $status, ')
          ..write('statusHomologacao: $statusHomologacao, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idOrgao: $idOrgao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      propriedadeId,
      usuarioId,
      auxiliarId,
      dataInspecao,
      termoInspecao,
      termoManual,
      termoColeta,
      termoColetaManual,
      status,
      statusHomologacao,
      idUsuario,
      idOrgao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspecaoEntity &&
          other.id == this.id &&
          other.propriedadeId == this.propriedadeId &&
          other.usuarioId == this.usuarioId &&
          other.auxiliarId == this.auxiliarId &&
          other.dataInspecao == this.dataInspecao &&
          other.termoInspecao == this.termoInspecao &&
          other.termoManual == this.termoManual &&
          other.termoColeta == this.termoColeta &&
          other.termoColetaManual == this.termoColetaManual &&
          other.status == this.status &&
          other.statusHomologacao == this.statusHomologacao &&
          other.idUsuario == this.idUsuario &&
          other.idOrgao == this.idOrgao);
}

class InspecoesCompanion extends UpdateCompanion<InspecaoEntity> {
  final Value<String> id;
  final Value<String?> propriedadeId;
  final Value<String?> usuarioId;
  final Value<String?> auxiliarId;
  final Value<DateTime> dataInspecao;
  final Value<String?> termoInspecao;
  final Value<bool> termoManual;
  final Value<String?> termoColeta;
  final Value<bool> termoColetaManual;
  final Value<String> status;
  final Value<String> statusHomologacao;
  final Value<String?> idUsuario;
  final Value<String?> idOrgao;
  final Value<int> rowid;
  const InspecoesCompanion({
    this.id = const Value.absent(),
    this.propriedadeId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.auxiliarId = const Value.absent(),
    this.dataInspecao = const Value.absent(),
    this.termoInspecao = const Value.absent(),
    this.termoManual = const Value.absent(),
    this.termoColeta = const Value.absent(),
    this.termoColetaManual = const Value.absent(),
    this.status = const Value.absent(),
    this.statusHomologacao = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspecoesCompanion.insert({
    required String id,
    this.propriedadeId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.auxiliarId = const Value.absent(),
    required DateTime dataInspecao,
    this.termoInspecao = const Value.absent(),
    this.termoManual = const Value.absent(),
    this.termoColeta = const Value.absent(),
    this.termoColetaManual = const Value.absent(),
    this.status = const Value.absent(),
    this.statusHomologacao = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        dataInspecao = Value(dataInspecao);
  static Insertable<InspecaoEntity> custom({
    Expression<String>? id,
    Expression<String>? propriedadeId,
    Expression<String>? usuarioId,
    Expression<String>? auxiliarId,
    Expression<DateTime>? dataInspecao,
    Expression<String>? termoInspecao,
    Expression<bool>? termoManual,
    Expression<String>? termoColeta,
    Expression<bool>? termoColetaManual,
    Expression<String>? status,
    Expression<String>? statusHomologacao,
    Expression<String>? idUsuario,
    Expression<String>? idOrgao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propriedadeId != null) 'propriedade_id': propriedadeId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (auxiliarId != null) 'auxiliar_id': auxiliarId,
      if (dataInspecao != null) 'data_inspecao': dataInspecao,
      if (termoInspecao != null) 'termo_inspecao': termoInspecao,
      if (termoManual != null) 'termo_manual': termoManual,
      if (termoColeta != null) 'termo_coleta': termoColeta,
      if (termoColetaManual != null) 'termo_coleta_manual': termoColetaManual,
      if (status != null) 'status': status,
      if (statusHomologacao != null) 'status_homologacao': statusHomologacao,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idOrgao != null) 'id_orgao': idOrgao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspecoesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? propriedadeId,
      Value<String?>? usuarioId,
      Value<String?>? auxiliarId,
      Value<DateTime>? dataInspecao,
      Value<String?>? termoInspecao,
      Value<bool>? termoManual,
      Value<String?>? termoColeta,
      Value<bool>? termoColetaManual,
      Value<String>? status,
      Value<String>? statusHomologacao,
      Value<String?>? idUsuario,
      Value<String?>? idOrgao,
      Value<int>? rowid}) {
    return InspecoesCompanion(
      id: id ?? this.id,
      propriedadeId: propriedadeId ?? this.propriedadeId,
      usuarioId: usuarioId ?? this.usuarioId,
      auxiliarId: auxiliarId ?? this.auxiliarId,
      dataInspecao: dataInspecao ?? this.dataInspecao,
      termoInspecao: termoInspecao ?? this.termoInspecao,
      termoManual: termoManual ?? this.termoManual,
      termoColeta: termoColeta ?? this.termoColeta,
      termoColetaManual: termoColetaManual ?? this.termoColetaManual,
      status: status ?? this.status,
      statusHomologacao: statusHomologacao ?? this.statusHomologacao,
      idUsuario: idUsuario ?? this.idUsuario,
      idOrgao: idOrgao ?? this.idOrgao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propriedadeId.present) {
      map['propriedade_id'] = Variable<String>(propriedadeId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (auxiliarId.present) {
      map['auxiliar_id'] = Variable<String>(auxiliarId.value);
    }
    if (dataInspecao.present) {
      map['data_inspecao'] = Variable<DateTime>(dataInspecao.value);
    }
    if (termoInspecao.present) {
      map['termo_inspecao'] = Variable<String>(termoInspecao.value);
    }
    if (termoManual.present) {
      map['termo_manual'] = Variable<bool>(termoManual.value);
    }
    if (termoColeta.present) {
      map['termo_coleta'] = Variable<String>(termoColeta.value);
    }
    if (termoColetaManual.present) {
      map['termo_coleta_manual'] = Variable<bool>(termoColetaManual.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (statusHomologacao.present) {
      map['status_homologacao'] = Variable<String>(statusHomologacao.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idOrgao.present) {
      map['id_orgao'] = Variable<String>(idOrgao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspecoesCompanion(')
          ..write('id: $id, ')
          ..write('propriedadeId: $propriedadeId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('auxiliarId: $auxiliarId, ')
          ..write('dataInspecao: $dataInspecao, ')
          ..write('termoInspecao: $termoInspecao, ')
          ..write('termoManual: $termoManual, ')
          ..write('termoColeta: $termoColeta, ')
          ..write('termoColetaManual: $termoColetaManual, ')
          ..write('status: $status, ')
          ..write('statusHomologacao: $statusHomologacao, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idOrgao: $idOrgao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AreasInspecionadasTable extends AreasInspecionadas
    with TableInfo<$AreasInspecionadasTable, AreaInspecionadaEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AreasInspecionadasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _inspecaoIdMeta =
      const VerificationMeta('inspecaoId');
  @override
  late final GeneratedColumn<String> inspecaoId = GeneratedColumn<String>(
      'inspecao_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES inspecoes (id)'));
  static const VerificationMeta _nomeLocalMeta =
      const VerificationMeta('nomeLocal');
  @override
  late final GeneratedColumn<String> nomeLocal = GeneratedColumn<String>(
      'nome_local', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tipoAreaMeta =
      const VerificationMeta('tipoArea');
  @override
  late final GeneratedColumn<String> tipoArea = GeneratedColumn<String>(
      'tipo_area', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _obsMeta = const VerificationMeta('obs');
  @override
  late final GeneratedColumn<String> obs = GeneratedColumn<String>(
      'obs', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, inspecaoId, nomeLocal, tipoArea, latitude, longitude, obs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'areas_inspecionadas';
  @override
  VerificationContext validateIntegrity(
      Insertable<AreaInspecionadaEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspecao_id')) {
      context.handle(
          _inspecaoIdMeta,
          inspecaoId.isAcceptableOrUnknown(
              data['inspecao_id']!, _inspecaoIdMeta));
    } else if (isInserting) {
      context.missing(_inspecaoIdMeta);
    }
    if (data.containsKey('nome_local')) {
      context.handle(_nomeLocalMeta,
          nomeLocal.isAcceptableOrUnknown(data['nome_local']!, _nomeLocalMeta));
    }
    if (data.containsKey('tipo_area')) {
      context.handle(_tipoAreaMeta,
          tipoArea.isAcceptableOrUnknown(data['tipo_area']!, _tipoAreaMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('obs')) {
      context.handle(
          _obsMeta, obs.isAcceptableOrUnknown(data['obs']!, _obsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AreaInspecionadaEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AreaInspecionadaEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      inspecaoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}inspecao_id'])!,
      nomeLocal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_local']),
      tipoArea: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo_area']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      obs: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}obs']),
    );
  }

  @override
  $AreasInspecionadasTable createAlias(String alias) {
    return $AreasInspecionadasTable(attachedDatabase, alias);
  }
}

class AreaInspecionadaEntity extends DataClass
    implements Insertable<AreaInspecionadaEntity> {
  final String id;
  final String inspecaoId;
  final String? nomeLocal;
  final String? tipoArea;
  final double? latitude;
  final double? longitude;
  final String? obs;
  const AreaInspecionadaEntity(
      {required this.id,
      required this.inspecaoId,
      this.nomeLocal,
      this.tipoArea,
      this.latitude,
      this.longitude,
      this.obs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspecao_id'] = Variable<String>(inspecaoId);
    if (!nullToAbsent || nomeLocal != null) {
      map['nome_local'] = Variable<String>(nomeLocal);
    }
    if (!nullToAbsent || tipoArea != null) {
      map['tipo_area'] = Variable<String>(tipoArea);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || obs != null) {
      map['obs'] = Variable<String>(obs);
    }
    return map;
  }

  AreasInspecionadasCompanion toCompanion(bool nullToAbsent) {
    return AreasInspecionadasCompanion(
      id: Value(id),
      inspecaoId: Value(inspecaoId),
      nomeLocal: nomeLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeLocal),
      tipoArea: tipoArea == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoArea),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      obs: obs == null && nullToAbsent ? const Value.absent() : Value(obs),
    );
  }

  factory AreaInspecionadaEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AreaInspecionadaEntity(
      id: serializer.fromJson<String>(json['id']),
      inspecaoId: serializer.fromJson<String>(json['inspecaoId']),
      nomeLocal: serializer.fromJson<String?>(json['nomeLocal']),
      tipoArea: serializer.fromJson<String?>(json['tipoArea']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      obs: serializer.fromJson<String?>(json['obs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspecaoId': serializer.toJson<String>(inspecaoId),
      'nomeLocal': serializer.toJson<String?>(nomeLocal),
      'tipoArea': serializer.toJson<String?>(tipoArea),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'obs': serializer.toJson<String?>(obs),
    };
  }

  AreaInspecionadaEntity copyWith(
          {String? id,
          String? inspecaoId,
          Value<String?> nomeLocal = const Value.absent(),
          Value<String?> tipoArea = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<String?> obs = const Value.absent()}) =>
      AreaInspecionadaEntity(
        id: id ?? this.id,
        inspecaoId: inspecaoId ?? this.inspecaoId,
        nomeLocal: nomeLocal.present ? nomeLocal.value : this.nomeLocal,
        tipoArea: tipoArea.present ? tipoArea.value : this.tipoArea,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        obs: obs.present ? obs.value : this.obs,
      );
  AreaInspecionadaEntity copyWithCompanion(AreasInspecionadasCompanion data) {
    return AreaInspecionadaEntity(
      id: data.id.present ? data.id.value : this.id,
      inspecaoId:
          data.inspecaoId.present ? data.inspecaoId.value : this.inspecaoId,
      nomeLocal: data.nomeLocal.present ? data.nomeLocal.value : this.nomeLocal,
      tipoArea: data.tipoArea.present ? data.tipoArea.value : this.tipoArea,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      obs: data.obs.present ? data.obs.value : this.obs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AreaInspecionadaEntity(')
          ..write('id: $id, ')
          ..write('inspecaoId: $inspecaoId, ')
          ..write('nomeLocal: $nomeLocal, ')
          ..write('tipoArea: $tipoArea, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('obs: $obs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, inspecaoId, nomeLocal, tipoArea, latitude, longitude, obs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AreaInspecionadaEntity &&
          other.id == this.id &&
          other.inspecaoId == this.inspecaoId &&
          other.nomeLocal == this.nomeLocal &&
          other.tipoArea == this.tipoArea &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.obs == this.obs);
}

class AreasInspecionadasCompanion
    extends UpdateCompanion<AreaInspecionadaEntity> {
  final Value<String> id;
  final Value<String> inspecaoId;
  final Value<String?> nomeLocal;
  final Value<String?> tipoArea;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> obs;
  final Value<int> rowid;
  const AreasInspecionadasCompanion({
    this.id = const Value.absent(),
    this.inspecaoId = const Value.absent(),
    this.nomeLocal = const Value.absent(),
    this.tipoArea = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.obs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AreasInspecionadasCompanion.insert({
    required String id,
    required String inspecaoId,
    this.nomeLocal = const Value.absent(),
    this.tipoArea = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.obs = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        inspecaoId = Value(inspecaoId);
  static Insertable<AreaInspecionadaEntity> custom({
    Expression<String>? id,
    Expression<String>? inspecaoId,
    Expression<String>? nomeLocal,
    Expression<String>? tipoArea,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? obs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspecaoId != null) 'inspecao_id': inspecaoId,
      if (nomeLocal != null) 'nome_local': nomeLocal,
      if (tipoArea != null) 'tipo_area': tipoArea,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (obs != null) 'obs': obs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AreasInspecionadasCompanion copyWith(
      {Value<String>? id,
      Value<String>? inspecaoId,
      Value<String?>? nomeLocal,
      Value<String?>? tipoArea,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<String?>? obs,
      Value<int>? rowid}) {
    return AreasInspecionadasCompanion(
      id: id ?? this.id,
      inspecaoId: inspecaoId ?? this.inspecaoId,
      nomeLocal: nomeLocal ?? this.nomeLocal,
      tipoArea: tipoArea ?? this.tipoArea,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      obs: obs ?? this.obs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspecaoId.present) {
      map['inspecao_id'] = Variable<String>(inspecaoId.value);
    }
    if (nomeLocal.present) {
      map['nome_local'] = Variable<String>(nomeLocal.value);
    }
    if (tipoArea.present) {
      map['tipo_area'] = Variable<String>(tipoArea.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (obs.present) {
      map['obs'] = Variable<String>(obs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AreasInspecionadasCompanion(')
          ..write('id: $id, ')
          ..write('inspecaoId: $inspecaoId, ')
          ..write('nomeLocal: $nomeLocal, ')
          ..write('tipoArea: $tipoArea, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('obs: $obs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AreasProgramasTable extends AreasProgramas
    with TableInfo<$AreasProgramasTable, AreaProgramaEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AreasProgramasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<String> areaId = GeneratedColumn<String>(
      'area_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES areas_inspecionadas (id)'));
  static const VerificationMeta _programaIdMeta =
      const VerificationMeta('programaId');
  @override
  late final GeneratedColumn<String> programaId = GeneratedColumn<String>(
      'programa_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES programas (id)'));
  static const VerificationMeta _especieMeta =
      const VerificationMeta('especie');
  @override
  late final GeneratedColumn<String> especie = GeneratedColumn<String>(
      'especie', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _variedadeMeta =
      const VerificationMeta('variedade');
  @override
  late final GeneratedColumn<String> variedade = GeneratedColumn<String>(
      'variedade', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _materialMultiplicacaoMeta =
      const VerificationMeta('materialMultiplicacao');
  @override
  late final GeneratedColumn<String> materialMultiplicacao =
      GeneratedColumn<String>('material_multiplicacao', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _origemMeta = const VerificationMeta('origem');
  @override
  late final GeneratedColumn<String> origem = GeneratedColumn<String>(
      'origem', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idadePlantioMeta =
      const VerificationMeta('idadePlantio');
  @override
  late final GeneratedColumn<String> idadePlantio = GeneratedColumn<String>(
      'idade_plantio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _areaPlantadaMeta =
      const VerificationMeta('areaPlantada');
  @override
  late final GeneratedColumn<String> areaPlantada = GeneratedColumn<String>(
      'area_plantada', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _numeroPlantasMeta =
      const VerificationMeta('numeroPlantas');
  @override
  late final GeneratedColumn<String> numeroPlantas = GeneratedColumn<String>(
      'numero_plantas', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _numeroInspecionadasMeta =
      const VerificationMeta('numeroInspecionadas');
  @override
  late final GeneratedColumn<String> numeroInspecionadas =
      GeneratedColumn<String>('numero_inspecionadas', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _numeroSuspeitasMeta =
      const VerificationMeta('numeroSuspeitas');
  @override
  late final GeneratedColumn<String> numeroSuspeitas = GeneratedColumn<String>(
      'numero_suspeitas', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _resultadoMeta =
      const VerificationMeta('resultado');
  @override
  late final GeneratedColumn<String> resultado = GeneratedColumn<String>(
      'resultado', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _obsMeta = const VerificationMeta('obs');
  @override
  late final GeneratedColumn<String> obs = GeneratedColumn<String>(
      'obs', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        areaId,
        programaId,
        especie,
        variedade,
        materialMultiplicacao,
        origem,
        idadePlantio,
        areaPlantada,
        numeroPlantas,
        numeroInspecionadas,
        numeroSuspeitas,
        resultado,
        latitude,
        longitude,
        obs
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'areas_programas';
  @override
  VerificationContext validateIntegrity(Insertable<AreaProgramaEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('area_id')) {
      context.handle(_areaIdMeta,
          areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta));
    } else if (isInserting) {
      context.missing(_areaIdMeta);
    }
    if (data.containsKey('programa_id')) {
      context.handle(
          _programaIdMeta,
          programaId.isAcceptableOrUnknown(
              data['programa_id']!, _programaIdMeta));
    } else if (isInserting) {
      context.missing(_programaIdMeta);
    }
    if (data.containsKey('especie')) {
      context.handle(_especieMeta,
          especie.isAcceptableOrUnknown(data['especie']!, _especieMeta));
    }
    if (data.containsKey('variedade')) {
      context.handle(_variedadeMeta,
          variedade.isAcceptableOrUnknown(data['variedade']!, _variedadeMeta));
    }
    if (data.containsKey('material_multiplicacao')) {
      context.handle(
          _materialMultiplicacaoMeta,
          materialMultiplicacao.isAcceptableOrUnknown(
              data['material_multiplicacao']!, _materialMultiplicacaoMeta));
    }
    if (data.containsKey('origem')) {
      context.handle(_origemMeta,
          origem.isAcceptableOrUnknown(data['origem']!, _origemMeta));
    }
    if (data.containsKey('idade_plantio')) {
      context.handle(
          _idadePlantioMeta,
          idadePlantio.isAcceptableOrUnknown(
              data['idade_plantio']!, _idadePlantioMeta));
    }
    if (data.containsKey('area_plantada')) {
      context.handle(
          _areaPlantadaMeta,
          areaPlantada.isAcceptableOrUnknown(
              data['area_plantada']!, _areaPlantadaMeta));
    }
    if (data.containsKey('numero_plantas')) {
      context.handle(
          _numeroPlantasMeta,
          numeroPlantas.isAcceptableOrUnknown(
              data['numero_plantas']!, _numeroPlantasMeta));
    }
    if (data.containsKey('numero_inspecionadas')) {
      context.handle(
          _numeroInspecionadasMeta,
          numeroInspecionadas.isAcceptableOrUnknown(
              data['numero_inspecionadas']!, _numeroInspecionadasMeta));
    }
    if (data.containsKey('numero_suspeitas')) {
      context.handle(
          _numeroSuspeitasMeta,
          numeroSuspeitas.isAcceptableOrUnknown(
              data['numero_suspeitas']!, _numeroSuspeitasMeta));
    }
    if (data.containsKey('resultado')) {
      context.handle(_resultadoMeta,
          resultado.isAcceptableOrUnknown(data['resultado']!, _resultadoMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('obs')) {
      context.handle(
          _obsMeta, obs.isAcceptableOrUnknown(data['obs']!, _obsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AreaProgramaEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AreaProgramaEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      areaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}area_id'])!,
      programaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}programa_id'])!,
      especie: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}especie']),
      variedade: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}variedade']),
      materialMultiplicacao: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}material_multiplicacao']),
      origem: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}origem']),
      idadePlantio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}idade_plantio']),
      areaPlantada: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}area_plantada']),
      numeroPlantas: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}numero_plantas']),
      numeroInspecionadas: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}numero_inspecionadas']),
      numeroSuspeitas: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}numero_suspeitas']),
      resultado: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}resultado']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      obs: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}obs']),
    );
  }

  @override
  $AreasProgramasTable createAlias(String alias) {
    return $AreasProgramasTable(attachedDatabase, alias);
  }
}

class AreaProgramaEntity extends DataClass
    implements Insertable<AreaProgramaEntity> {
  final String id;
  final String areaId;
  final String programaId;
  final String? especie;
  final String? variedade;
  final String? materialMultiplicacao;
  final String? origem;
  final String? idadePlantio;
  final String? areaPlantada;
  final String? numeroPlantas;
  final String? numeroInspecionadas;
  final String? numeroSuspeitas;
  final String? resultado;
  final double? latitude;
  final double? longitude;
  final String? obs;
  const AreaProgramaEntity(
      {required this.id,
      required this.areaId,
      required this.programaId,
      this.especie,
      this.variedade,
      this.materialMultiplicacao,
      this.origem,
      this.idadePlantio,
      this.areaPlantada,
      this.numeroPlantas,
      this.numeroInspecionadas,
      this.numeroSuspeitas,
      this.resultado,
      this.latitude,
      this.longitude,
      this.obs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['area_id'] = Variable<String>(areaId);
    map['programa_id'] = Variable<String>(programaId);
    if (!nullToAbsent || especie != null) {
      map['especie'] = Variable<String>(especie);
    }
    if (!nullToAbsent || variedade != null) {
      map['variedade'] = Variable<String>(variedade);
    }
    if (!nullToAbsent || materialMultiplicacao != null) {
      map['material_multiplicacao'] = Variable<String>(materialMultiplicacao);
    }
    if (!nullToAbsent || origem != null) {
      map['origem'] = Variable<String>(origem);
    }
    if (!nullToAbsent || idadePlantio != null) {
      map['idade_plantio'] = Variable<String>(idadePlantio);
    }
    if (!nullToAbsent || areaPlantada != null) {
      map['area_plantada'] = Variable<String>(areaPlantada);
    }
    if (!nullToAbsent || numeroPlantas != null) {
      map['numero_plantas'] = Variable<String>(numeroPlantas);
    }
    if (!nullToAbsent || numeroInspecionadas != null) {
      map['numero_inspecionadas'] = Variable<String>(numeroInspecionadas);
    }
    if (!nullToAbsent || numeroSuspeitas != null) {
      map['numero_suspeitas'] = Variable<String>(numeroSuspeitas);
    }
    if (!nullToAbsent || resultado != null) {
      map['resultado'] = Variable<String>(resultado);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || obs != null) {
      map['obs'] = Variable<String>(obs);
    }
    return map;
  }

  AreasProgramasCompanion toCompanion(bool nullToAbsent) {
    return AreasProgramasCompanion(
      id: Value(id),
      areaId: Value(areaId),
      programaId: Value(programaId),
      especie: especie == null && nullToAbsent
          ? const Value.absent()
          : Value(especie),
      variedade: variedade == null && nullToAbsent
          ? const Value.absent()
          : Value(variedade),
      materialMultiplicacao: materialMultiplicacao == null && nullToAbsent
          ? const Value.absent()
          : Value(materialMultiplicacao),
      origem:
          origem == null && nullToAbsent ? const Value.absent() : Value(origem),
      idadePlantio: idadePlantio == null && nullToAbsent
          ? const Value.absent()
          : Value(idadePlantio),
      areaPlantada: areaPlantada == null && nullToAbsent
          ? const Value.absent()
          : Value(areaPlantada),
      numeroPlantas: numeroPlantas == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroPlantas),
      numeroInspecionadas: numeroInspecionadas == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroInspecionadas),
      numeroSuspeitas: numeroSuspeitas == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroSuspeitas),
      resultado: resultado == null && nullToAbsent
          ? const Value.absent()
          : Value(resultado),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      obs: obs == null && nullToAbsent ? const Value.absent() : Value(obs),
    );
  }

  factory AreaProgramaEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AreaProgramaEntity(
      id: serializer.fromJson<String>(json['id']),
      areaId: serializer.fromJson<String>(json['areaId']),
      programaId: serializer.fromJson<String>(json['programaId']),
      especie: serializer.fromJson<String?>(json['especie']),
      variedade: serializer.fromJson<String?>(json['variedade']),
      materialMultiplicacao:
          serializer.fromJson<String?>(json['materialMultiplicacao']),
      origem: serializer.fromJson<String?>(json['origem']),
      idadePlantio: serializer.fromJson<String?>(json['idadePlantio']),
      areaPlantada: serializer.fromJson<String?>(json['areaPlantada']),
      numeroPlantas: serializer.fromJson<String?>(json['numeroPlantas']),
      numeroInspecionadas:
          serializer.fromJson<String?>(json['numeroInspecionadas']),
      numeroSuspeitas: serializer.fromJson<String?>(json['numeroSuspeitas']),
      resultado: serializer.fromJson<String?>(json['resultado']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      obs: serializer.fromJson<String?>(json['obs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'areaId': serializer.toJson<String>(areaId),
      'programaId': serializer.toJson<String>(programaId),
      'especie': serializer.toJson<String?>(especie),
      'variedade': serializer.toJson<String?>(variedade),
      'materialMultiplicacao':
          serializer.toJson<String?>(materialMultiplicacao),
      'origem': serializer.toJson<String?>(origem),
      'idadePlantio': serializer.toJson<String?>(idadePlantio),
      'areaPlantada': serializer.toJson<String?>(areaPlantada),
      'numeroPlantas': serializer.toJson<String?>(numeroPlantas),
      'numeroInspecionadas': serializer.toJson<String?>(numeroInspecionadas),
      'numeroSuspeitas': serializer.toJson<String?>(numeroSuspeitas),
      'resultado': serializer.toJson<String?>(resultado),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'obs': serializer.toJson<String?>(obs),
    };
  }

  AreaProgramaEntity copyWith(
          {String? id,
          String? areaId,
          String? programaId,
          Value<String?> especie = const Value.absent(),
          Value<String?> variedade = const Value.absent(),
          Value<String?> materialMultiplicacao = const Value.absent(),
          Value<String?> origem = const Value.absent(),
          Value<String?> idadePlantio = const Value.absent(),
          Value<String?> areaPlantada = const Value.absent(),
          Value<String?> numeroPlantas = const Value.absent(),
          Value<String?> numeroInspecionadas = const Value.absent(),
          Value<String?> numeroSuspeitas = const Value.absent(),
          Value<String?> resultado = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<String?> obs = const Value.absent()}) =>
      AreaProgramaEntity(
        id: id ?? this.id,
        areaId: areaId ?? this.areaId,
        programaId: programaId ?? this.programaId,
        especie: especie.present ? especie.value : this.especie,
        variedade: variedade.present ? variedade.value : this.variedade,
        materialMultiplicacao: materialMultiplicacao.present
            ? materialMultiplicacao.value
            : this.materialMultiplicacao,
        origem: origem.present ? origem.value : this.origem,
        idadePlantio:
            idadePlantio.present ? idadePlantio.value : this.idadePlantio,
        areaPlantada:
            areaPlantada.present ? areaPlantada.value : this.areaPlantada,
        numeroPlantas:
            numeroPlantas.present ? numeroPlantas.value : this.numeroPlantas,
        numeroInspecionadas: numeroInspecionadas.present
            ? numeroInspecionadas.value
            : this.numeroInspecionadas,
        numeroSuspeitas: numeroSuspeitas.present
            ? numeroSuspeitas.value
            : this.numeroSuspeitas,
        resultado: resultado.present ? resultado.value : this.resultado,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        obs: obs.present ? obs.value : this.obs,
      );
  AreaProgramaEntity copyWithCompanion(AreasProgramasCompanion data) {
    return AreaProgramaEntity(
      id: data.id.present ? data.id.value : this.id,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      programaId:
          data.programaId.present ? data.programaId.value : this.programaId,
      especie: data.especie.present ? data.especie.value : this.especie,
      variedade: data.variedade.present ? data.variedade.value : this.variedade,
      materialMultiplicacao: data.materialMultiplicacao.present
          ? data.materialMultiplicacao.value
          : this.materialMultiplicacao,
      origem: data.origem.present ? data.origem.value : this.origem,
      idadePlantio: data.idadePlantio.present
          ? data.idadePlantio.value
          : this.idadePlantio,
      areaPlantada: data.areaPlantada.present
          ? data.areaPlantada.value
          : this.areaPlantada,
      numeroPlantas: data.numeroPlantas.present
          ? data.numeroPlantas.value
          : this.numeroPlantas,
      numeroInspecionadas: data.numeroInspecionadas.present
          ? data.numeroInspecionadas.value
          : this.numeroInspecionadas,
      numeroSuspeitas: data.numeroSuspeitas.present
          ? data.numeroSuspeitas.value
          : this.numeroSuspeitas,
      resultado: data.resultado.present ? data.resultado.value : this.resultado,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      obs: data.obs.present ? data.obs.value : this.obs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AreaProgramaEntity(')
          ..write('id: $id, ')
          ..write('areaId: $areaId, ')
          ..write('programaId: $programaId, ')
          ..write('especie: $especie, ')
          ..write('variedade: $variedade, ')
          ..write('materialMultiplicacao: $materialMultiplicacao, ')
          ..write('origem: $origem, ')
          ..write('idadePlantio: $idadePlantio, ')
          ..write('areaPlantada: $areaPlantada, ')
          ..write('numeroPlantas: $numeroPlantas, ')
          ..write('numeroInspecionadas: $numeroInspecionadas, ')
          ..write('numeroSuspeitas: $numeroSuspeitas, ')
          ..write('resultado: $resultado, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('obs: $obs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      areaId,
      programaId,
      especie,
      variedade,
      materialMultiplicacao,
      origem,
      idadePlantio,
      areaPlantada,
      numeroPlantas,
      numeroInspecionadas,
      numeroSuspeitas,
      resultado,
      latitude,
      longitude,
      obs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AreaProgramaEntity &&
          other.id == this.id &&
          other.areaId == this.areaId &&
          other.programaId == this.programaId &&
          other.especie == this.especie &&
          other.variedade == this.variedade &&
          other.materialMultiplicacao == this.materialMultiplicacao &&
          other.origem == this.origem &&
          other.idadePlantio == this.idadePlantio &&
          other.areaPlantada == this.areaPlantada &&
          other.numeroPlantas == this.numeroPlantas &&
          other.numeroInspecionadas == this.numeroInspecionadas &&
          other.numeroSuspeitas == this.numeroSuspeitas &&
          other.resultado == this.resultado &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.obs == this.obs);
}

class AreasProgramasCompanion extends UpdateCompanion<AreaProgramaEntity> {
  final Value<String> id;
  final Value<String> areaId;
  final Value<String> programaId;
  final Value<String?> especie;
  final Value<String?> variedade;
  final Value<String?> materialMultiplicacao;
  final Value<String?> origem;
  final Value<String?> idadePlantio;
  final Value<String?> areaPlantada;
  final Value<String?> numeroPlantas;
  final Value<String?> numeroInspecionadas;
  final Value<String?> numeroSuspeitas;
  final Value<String?> resultado;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> obs;
  final Value<int> rowid;
  const AreasProgramasCompanion({
    this.id = const Value.absent(),
    this.areaId = const Value.absent(),
    this.programaId = const Value.absent(),
    this.especie = const Value.absent(),
    this.variedade = const Value.absent(),
    this.materialMultiplicacao = const Value.absent(),
    this.origem = const Value.absent(),
    this.idadePlantio = const Value.absent(),
    this.areaPlantada = const Value.absent(),
    this.numeroPlantas = const Value.absent(),
    this.numeroInspecionadas = const Value.absent(),
    this.numeroSuspeitas = const Value.absent(),
    this.resultado = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.obs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AreasProgramasCompanion.insert({
    required String id,
    required String areaId,
    required String programaId,
    this.especie = const Value.absent(),
    this.variedade = const Value.absent(),
    this.materialMultiplicacao = const Value.absent(),
    this.origem = const Value.absent(),
    this.idadePlantio = const Value.absent(),
    this.areaPlantada = const Value.absent(),
    this.numeroPlantas = const Value.absent(),
    this.numeroInspecionadas = const Value.absent(),
    this.numeroSuspeitas = const Value.absent(),
    this.resultado = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.obs = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        areaId = Value(areaId),
        programaId = Value(programaId);
  static Insertable<AreaProgramaEntity> custom({
    Expression<String>? id,
    Expression<String>? areaId,
    Expression<String>? programaId,
    Expression<String>? especie,
    Expression<String>? variedade,
    Expression<String>? materialMultiplicacao,
    Expression<String>? origem,
    Expression<String>? idadePlantio,
    Expression<String>? areaPlantada,
    Expression<String>? numeroPlantas,
    Expression<String>? numeroInspecionadas,
    Expression<String>? numeroSuspeitas,
    Expression<String>? resultado,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? obs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (areaId != null) 'area_id': areaId,
      if (programaId != null) 'programa_id': programaId,
      if (especie != null) 'especie': especie,
      if (variedade != null) 'variedade': variedade,
      if (materialMultiplicacao != null)
        'material_multiplicacao': materialMultiplicacao,
      if (origem != null) 'origem': origem,
      if (idadePlantio != null) 'idade_plantio': idadePlantio,
      if (areaPlantada != null) 'area_plantada': areaPlantada,
      if (numeroPlantas != null) 'numero_plantas': numeroPlantas,
      if (numeroInspecionadas != null)
        'numero_inspecionadas': numeroInspecionadas,
      if (numeroSuspeitas != null) 'numero_suspeitas': numeroSuspeitas,
      if (resultado != null) 'resultado': resultado,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (obs != null) 'obs': obs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AreasProgramasCompanion copyWith(
      {Value<String>? id,
      Value<String>? areaId,
      Value<String>? programaId,
      Value<String?>? especie,
      Value<String?>? variedade,
      Value<String?>? materialMultiplicacao,
      Value<String?>? origem,
      Value<String?>? idadePlantio,
      Value<String?>? areaPlantada,
      Value<String?>? numeroPlantas,
      Value<String?>? numeroInspecionadas,
      Value<String?>? numeroSuspeitas,
      Value<String?>? resultado,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<String?>? obs,
      Value<int>? rowid}) {
    return AreasProgramasCompanion(
      id: id ?? this.id,
      areaId: areaId ?? this.areaId,
      programaId: programaId ?? this.programaId,
      especie: especie ?? this.especie,
      variedade: variedade ?? this.variedade,
      materialMultiplicacao:
          materialMultiplicacao ?? this.materialMultiplicacao,
      origem: origem ?? this.origem,
      idadePlantio: idadePlantio ?? this.idadePlantio,
      areaPlantada: areaPlantada ?? this.areaPlantada,
      numeroPlantas: numeroPlantas ?? this.numeroPlantas,
      numeroInspecionadas: numeroInspecionadas ?? this.numeroInspecionadas,
      numeroSuspeitas: numeroSuspeitas ?? this.numeroSuspeitas,
      resultado: resultado ?? this.resultado,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      obs: obs ?? this.obs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<String>(areaId.value);
    }
    if (programaId.present) {
      map['programa_id'] = Variable<String>(programaId.value);
    }
    if (especie.present) {
      map['especie'] = Variable<String>(especie.value);
    }
    if (variedade.present) {
      map['variedade'] = Variable<String>(variedade.value);
    }
    if (materialMultiplicacao.present) {
      map['material_multiplicacao'] =
          Variable<String>(materialMultiplicacao.value);
    }
    if (origem.present) {
      map['origem'] = Variable<String>(origem.value);
    }
    if (idadePlantio.present) {
      map['idade_plantio'] = Variable<String>(idadePlantio.value);
    }
    if (areaPlantada.present) {
      map['area_plantada'] = Variable<String>(areaPlantada.value);
    }
    if (numeroPlantas.present) {
      map['numero_plantas'] = Variable<String>(numeroPlantas.value);
    }
    if (numeroInspecionadas.present) {
      map['numero_inspecionadas'] = Variable<String>(numeroInspecionadas.value);
    }
    if (numeroSuspeitas.present) {
      map['numero_suspeitas'] = Variable<String>(numeroSuspeitas.value);
    }
    if (resultado.present) {
      map['resultado'] = Variable<String>(resultado.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (obs.present) {
      map['obs'] = Variable<String>(obs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AreasProgramasCompanion(')
          ..write('id: $id, ')
          ..write('areaId: $areaId, ')
          ..write('programaId: $programaId, ')
          ..write('especie: $especie, ')
          ..write('variedade: $variedade, ')
          ..write('materialMultiplicacao: $materialMultiplicacao, ')
          ..write('origem: $origem, ')
          ..write('idadePlantio: $idadePlantio, ')
          ..write('areaPlantada: $areaPlantada, ')
          ..write('numeroPlantas: $numeroPlantas, ')
          ..write('numeroInspecionadas: $numeroInspecionadas, ')
          ..write('numeroSuspeitas: $numeroSuspeitas, ')
          ..write('resultado: $resultado, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('obs: $obs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AmostrasColetadasTable extends AmostrasColetadas
    with TableInfo<$AmostrasColetadasTable, AmostraColetadaEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AmostrasColetadasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _areaProgramaIdMeta =
      const VerificationMeta('areaProgramaId');
  @override
  late final GeneratedColumn<String> areaProgramaId = GeneratedColumn<String>(
      'area_programa_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES areas_programas (id)'));
  static const VerificationMeta _envelopeMeta =
      const VerificationMeta('envelope');
  @override
  late final GeneratedColumn<String> envelope = GeneratedColumn<String>(
      'envelope', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _raizMeta = const VerificationMeta('raiz');
  @override
  late final GeneratedColumn<bool> raiz = GeneratedColumn<bool>(
      'raiz', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("raiz" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _cauleMeta = const VerificationMeta('caule');
  @override
  late final GeneratedColumn<bool> caule = GeneratedColumn<bool>(
      'caule', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("caule" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _pecioloMeta =
      const VerificationMeta('peciolo');
  @override
  late final GeneratedColumn<bool> peciolo = GeneratedColumn<bool>(
      'peciolo', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("peciolo" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _folhaMeta = const VerificationMeta('folha');
  @override
  late final GeneratedColumn<bool> folha = GeneratedColumn<bool>(
      'folha', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("folha" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _frutoMeta = const VerificationMeta('fruto');
  @override
  late final GeneratedColumn<bool> fruto = GeneratedColumn<bool>(
      'fruto', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("fruto" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _florMeta = const VerificationMeta('flor');
  @override
  late final GeneratedColumn<bool> flor = GeneratedColumn<bool>(
      'flor', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("flor" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sementeMeta =
      const VerificationMeta('semente');
  @override
  late final GeneratedColumn<bool> semente = GeneratedColumn<bool>(
      'semente', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("semente" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _parteColetadaMeta =
      const VerificationMeta('parteColetada');
  @override
  late final GeneratedColumn<String> parteColetada = GeneratedColumn<String>(
      'parte_coletada', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _dataEnvioLaboratorioMeta =
      const VerificationMeta('dataEnvioLaboratorio');
  @override
  late final GeneratedColumn<String> dataEnvioLaboratorio =
      GeneratedColumn<String>('data_envio_laboratorio', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _laboratorioIdMeta =
      const VerificationMeta('laboratorioId');
  @override
  late final GeneratedColumn<String> laboratorioId = GeneratedColumn<String>(
      'laboratorio_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES laboratorios (id)'));
  static const VerificationMeta _processoSeiMeta =
      const VerificationMeta('processoSei');
  @override
  late final GeneratedColumn<String> processoSei = GeneratedColumn<String>(
      'processo_sei', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dataResultadoMeta =
      const VerificationMeta('dataResultado');
  @override
  late final GeneratedColumn<String> dataResultado = GeneratedColumn<String>(
      'data_resultado', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _resultadoLaboratorioMeta =
      const VerificationMeta('resultadoLaboratorio');
  @override
  late final GeneratedColumn<String> resultadoLaboratorio =
      GeneratedColumn<String>('resultado_laboratorio', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _laudoArquivoMeta =
      const VerificationMeta('laudoArquivo');
  @override
  late final GeneratedColumn<String> laudoArquivo = GeneratedColumn<String>(
      'laudo_arquivo', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        areaProgramaId,
        envelope,
        raiz,
        caule,
        peciolo,
        folha,
        fruto,
        flor,
        semente,
        parteColetada,
        latitude,
        longitude,
        dataEnvioLaboratorio,
        laboratorioId,
        processoSei,
        dataResultado,
        resultadoLaboratorio,
        laudoArquivo
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'amostras_coletadas';
  @override
  VerificationContext validateIntegrity(
      Insertable<AmostraColetadaEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('area_programa_id')) {
      context.handle(
          _areaProgramaIdMeta,
          areaProgramaId.isAcceptableOrUnknown(
              data['area_programa_id']!, _areaProgramaIdMeta));
    } else if (isInserting) {
      context.missing(_areaProgramaIdMeta);
    }
    if (data.containsKey('envelope')) {
      context.handle(_envelopeMeta,
          envelope.isAcceptableOrUnknown(data['envelope']!, _envelopeMeta));
    }
    if (data.containsKey('raiz')) {
      context.handle(
          _raizMeta, raiz.isAcceptableOrUnknown(data['raiz']!, _raizMeta));
    }
    if (data.containsKey('caule')) {
      context.handle(
          _cauleMeta, caule.isAcceptableOrUnknown(data['caule']!, _cauleMeta));
    }
    if (data.containsKey('peciolo')) {
      context.handle(_pecioloMeta,
          peciolo.isAcceptableOrUnknown(data['peciolo']!, _pecioloMeta));
    }
    if (data.containsKey('folha')) {
      context.handle(
          _folhaMeta, folha.isAcceptableOrUnknown(data['folha']!, _folhaMeta));
    }
    if (data.containsKey('fruto')) {
      context.handle(
          _frutoMeta, fruto.isAcceptableOrUnknown(data['fruto']!, _frutoMeta));
    }
    if (data.containsKey('flor')) {
      context.handle(
          _florMeta, flor.isAcceptableOrUnknown(data['flor']!, _florMeta));
    }
    if (data.containsKey('semente')) {
      context.handle(_sementeMeta,
          semente.isAcceptableOrUnknown(data['semente']!, _sementeMeta));
    }
    if (data.containsKey('parte_coletada')) {
      context.handle(
          _parteColetadaMeta,
          parteColetada.isAcceptableOrUnknown(
              data['parte_coletada']!, _parteColetadaMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('data_envio_laboratorio')) {
      context.handle(
          _dataEnvioLaboratorioMeta,
          dataEnvioLaboratorio.isAcceptableOrUnknown(
              data['data_envio_laboratorio']!, _dataEnvioLaboratorioMeta));
    }
    if (data.containsKey('laboratorio_id')) {
      context.handle(
          _laboratorioIdMeta,
          laboratorioId.isAcceptableOrUnknown(
              data['laboratorio_id']!, _laboratorioIdMeta));
    }
    if (data.containsKey('processo_sei')) {
      context.handle(
          _processoSeiMeta,
          processoSei.isAcceptableOrUnknown(
              data['processo_sei']!, _processoSeiMeta));
    }
    if (data.containsKey('data_resultado')) {
      context.handle(
          _dataResultadoMeta,
          dataResultado.isAcceptableOrUnknown(
              data['data_resultado']!, _dataResultadoMeta));
    }
    if (data.containsKey('resultado_laboratorio')) {
      context.handle(
          _resultadoLaboratorioMeta,
          resultadoLaboratorio.isAcceptableOrUnknown(
              data['resultado_laboratorio']!, _resultadoLaboratorioMeta));
    }
    if (data.containsKey('laudo_arquivo')) {
      context.handle(
          _laudoArquivoMeta,
          laudoArquivo.isAcceptableOrUnknown(
              data['laudo_arquivo']!, _laudoArquivoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AmostraColetadaEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AmostraColetadaEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      areaProgramaId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}area_programa_id'])!,
      envelope: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}envelope']),
      raiz: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}raiz'])!,
      caule: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}caule'])!,
      peciolo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}peciolo'])!,
      folha: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}folha'])!,
      fruto: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}fruto'])!,
      flor: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}flor'])!,
      semente: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}semente'])!,
      parteColetada: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parte_coletada']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      dataEnvioLaboratorio: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}data_envio_laboratorio']),
      laboratorioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}laboratorio_id']),
      processoSei: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}processo_sei']),
      dataResultado: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_resultado']),
      resultadoLaboratorio: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}resultado_laboratorio']),
      laudoArquivo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}laudo_arquivo']),
    );
  }

  @override
  $AmostrasColetadasTable createAlias(String alias) {
    return $AmostrasColetadasTable(attachedDatabase, alias);
  }
}

class AmostraColetadaEntity extends DataClass
    implements Insertable<AmostraColetadaEntity> {
  final String id;
  final String areaProgramaId;
  final String? envelope;
  final bool raiz;
  final bool caule;
  final bool peciolo;
  final bool folha;
  final bool fruto;
  final bool flor;
  final bool semente;
  final String? parteColetada;
  final double? latitude;
  final double? longitude;
  final String? dataEnvioLaboratorio;
  final String? laboratorioId;
  final String? processoSei;
  final String? dataResultado;
  final String? resultadoLaboratorio;
  final String? laudoArquivo;
  const AmostraColetadaEntity(
      {required this.id,
      required this.areaProgramaId,
      this.envelope,
      required this.raiz,
      required this.caule,
      required this.peciolo,
      required this.folha,
      required this.fruto,
      required this.flor,
      required this.semente,
      this.parteColetada,
      this.latitude,
      this.longitude,
      this.dataEnvioLaboratorio,
      this.laboratorioId,
      this.processoSei,
      this.dataResultado,
      this.resultadoLaboratorio,
      this.laudoArquivo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['area_programa_id'] = Variable<String>(areaProgramaId);
    if (!nullToAbsent || envelope != null) {
      map['envelope'] = Variable<String>(envelope);
    }
    map['raiz'] = Variable<bool>(raiz);
    map['caule'] = Variable<bool>(caule);
    map['peciolo'] = Variable<bool>(peciolo);
    map['folha'] = Variable<bool>(folha);
    map['fruto'] = Variable<bool>(fruto);
    map['flor'] = Variable<bool>(flor);
    map['semente'] = Variable<bool>(semente);
    if (!nullToAbsent || parteColetada != null) {
      map['parte_coletada'] = Variable<String>(parteColetada);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || dataEnvioLaboratorio != null) {
      map['data_envio_laboratorio'] = Variable<String>(dataEnvioLaboratorio);
    }
    if (!nullToAbsent || laboratorioId != null) {
      map['laboratorio_id'] = Variable<String>(laboratorioId);
    }
    if (!nullToAbsent || processoSei != null) {
      map['processo_sei'] = Variable<String>(processoSei);
    }
    if (!nullToAbsent || dataResultado != null) {
      map['data_resultado'] = Variable<String>(dataResultado);
    }
    if (!nullToAbsent || resultadoLaboratorio != null) {
      map['resultado_laboratorio'] = Variable<String>(resultadoLaboratorio);
    }
    if (!nullToAbsent || laudoArquivo != null) {
      map['laudo_arquivo'] = Variable<String>(laudoArquivo);
    }
    return map;
  }

  AmostrasColetadasCompanion toCompanion(bool nullToAbsent) {
    return AmostrasColetadasCompanion(
      id: Value(id),
      areaProgramaId: Value(areaProgramaId),
      envelope: envelope == null && nullToAbsent
          ? const Value.absent()
          : Value(envelope),
      raiz: Value(raiz),
      caule: Value(caule),
      peciolo: Value(peciolo),
      folha: Value(folha),
      fruto: Value(fruto),
      flor: Value(flor),
      semente: Value(semente),
      parteColetada: parteColetada == null && nullToAbsent
          ? const Value.absent()
          : Value(parteColetada),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      dataEnvioLaboratorio: dataEnvioLaboratorio == null && nullToAbsent
          ? const Value.absent()
          : Value(dataEnvioLaboratorio),
      laboratorioId: laboratorioId == null && nullToAbsent
          ? const Value.absent()
          : Value(laboratorioId),
      processoSei: processoSei == null && nullToAbsent
          ? const Value.absent()
          : Value(processoSei),
      dataResultado: dataResultado == null && nullToAbsent
          ? const Value.absent()
          : Value(dataResultado),
      resultadoLaboratorio: resultadoLaboratorio == null && nullToAbsent
          ? const Value.absent()
          : Value(resultadoLaboratorio),
      laudoArquivo: laudoArquivo == null && nullToAbsent
          ? const Value.absent()
          : Value(laudoArquivo),
    );
  }

  factory AmostraColetadaEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AmostraColetadaEntity(
      id: serializer.fromJson<String>(json['id']),
      areaProgramaId: serializer.fromJson<String>(json['areaProgramaId']),
      envelope: serializer.fromJson<String?>(json['envelope']),
      raiz: serializer.fromJson<bool>(json['raiz']),
      caule: serializer.fromJson<bool>(json['caule']),
      peciolo: serializer.fromJson<bool>(json['peciolo']),
      folha: serializer.fromJson<bool>(json['folha']),
      fruto: serializer.fromJson<bool>(json['fruto']),
      flor: serializer.fromJson<bool>(json['flor']),
      semente: serializer.fromJson<bool>(json['semente']),
      parteColetada: serializer.fromJson<String?>(json['parteColetada']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      dataEnvioLaboratorio:
          serializer.fromJson<String?>(json['dataEnvioLaboratorio']),
      laboratorioId: serializer.fromJson<String?>(json['laboratorioId']),
      processoSei: serializer.fromJson<String?>(json['processoSei']),
      dataResultado: serializer.fromJson<String?>(json['dataResultado']),
      resultadoLaboratorio:
          serializer.fromJson<String?>(json['resultadoLaboratorio']),
      laudoArquivo: serializer.fromJson<String?>(json['laudoArquivo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'areaProgramaId': serializer.toJson<String>(areaProgramaId),
      'envelope': serializer.toJson<String?>(envelope),
      'raiz': serializer.toJson<bool>(raiz),
      'caule': serializer.toJson<bool>(caule),
      'peciolo': serializer.toJson<bool>(peciolo),
      'folha': serializer.toJson<bool>(folha),
      'fruto': serializer.toJson<bool>(fruto),
      'flor': serializer.toJson<bool>(flor),
      'semente': serializer.toJson<bool>(semente),
      'parteColetada': serializer.toJson<String?>(parteColetada),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'dataEnvioLaboratorio': serializer.toJson<String?>(dataEnvioLaboratorio),
      'laboratorioId': serializer.toJson<String?>(laboratorioId),
      'processoSei': serializer.toJson<String?>(processoSei),
      'dataResultado': serializer.toJson<String?>(dataResultado),
      'resultadoLaboratorio': serializer.toJson<String?>(resultadoLaboratorio),
      'laudoArquivo': serializer.toJson<String?>(laudoArquivo),
    };
  }

  AmostraColetadaEntity copyWith(
          {String? id,
          String? areaProgramaId,
          Value<String?> envelope = const Value.absent(),
          bool? raiz,
          bool? caule,
          bool? peciolo,
          bool? folha,
          bool? fruto,
          bool? flor,
          bool? semente,
          Value<String?> parteColetada = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<String?> dataEnvioLaboratorio = const Value.absent(),
          Value<String?> laboratorioId = const Value.absent(),
          Value<String?> processoSei = const Value.absent(),
          Value<String?> dataResultado = const Value.absent(),
          Value<String?> resultadoLaboratorio = const Value.absent(),
          Value<String?> laudoArquivo = const Value.absent()}) =>
      AmostraColetadaEntity(
        id: id ?? this.id,
        areaProgramaId: areaProgramaId ?? this.areaProgramaId,
        envelope: envelope.present ? envelope.value : this.envelope,
        raiz: raiz ?? this.raiz,
        caule: caule ?? this.caule,
        peciolo: peciolo ?? this.peciolo,
        folha: folha ?? this.folha,
        fruto: fruto ?? this.fruto,
        flor: flor ?? this.flor,
        semente: semente ?? this.semente,
        parteColetada:
            parteColetada.present ? parteColetada.value : this.parteColetada,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        dataEnvioLaboratorio: dataEnvioLaboratorio.present
            ? dataEnvioLaboratorio.value
            : this.dataEnvioLaboratorio,
        laboratorioId:
            laboratorioId.present ? laboratorioId.value : this.laboratorioId,
        processoSei: processoSei.present ? processoSei.value : this.processoSei,
        dataResultado:
            dataResultado.present ? dataResultado.value : this.dataResultado,
        resultadoLaboratorio: resultadoLaboratorio.present
            ? resultadoLaboratorio.value
            : this.resultadoLaboratorio,
        laudoArquivo:
            laudoArquivo.present ? laudoArquivo.value : this.laudoArquivo,
      );
  AmostraColetadaEntity copyWithCompanion(AmostrasColetadasCompanion data) {
    return AmostraColetadaEntity(
      id: data.id.present ? data.id.value : this.id,
      areaProgramaId: data.areaProgramaId.present
          ? data.areaProgramaId.value
          : this.areaProgramaId,
      envelope: data.envelope.present ? data.envelope.value : this.envelope,
      raiz: data.raiz.present ? data.raiz.value : this.raiz,
      caule: data.caule.present ? data.caule.value : this.caule,
      peciolo: data.peciolo.present ? data.peciolo.value : this.peciolo,
      folha: data.folha.present ? data.folha.value : this.folha,
      fruto: data.fruto.present ? data.fruto.value : this.fruto,
      flor: data.flor.present ? data.flor.value : this.flor,
      semente: data.semente.present ? data.semente.value : this.semente,
      parteColetada: data.parteColetada.present
          ? data.parteColetada.value
          : this.parteColetada,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      dataEnvioLaboratorio: data.dataEnvioLaboratorio.present
          ? data.dataEnvioLaboratorio.value
          : this.dataEnvioLaboratorio,
      laboratorioId: data.laboratorioId.present
          ? data.laboratorioId.value
          : this.laboratorioId,
      processoSei:
          data.processoSei.present ? data.processoSei.value : this.processoSei,
      dataResultado: data.dataResultado.present
          ? data.dataResultado.value
          : this.dataResultado,
      resultadoLaboratorio: data.resultadoLaboratorio.present
          ? data.resultadoLaboratorio.value
          : this.resultadoLaboratorio,
      laudoArquivo: data.laudoArquivo.present
          ? data.laudoArquivo.value
          : this.laudoArquivo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AmostraColetadaEntity(')
          ..write('id: $id, ')
          ..write('areaProgramaId: $areaProgramaId, ')
          ..write('envelope: $envelope, ')
          ..write('raiz: $raiz, ')
          ..write('caule: $caule, ')
          ..write('peciolo: $peciolo, ')
          ..write('folha: $folha, ')
          ..write('fruto: $fruto, ')
          ..write('flor: $flor, ')
          ..write('semente: $semente, ')
          ..write('parteColetada: $parteColetada, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('dataEnvioLaboratorio: $dataEnvioLaboratorio, ')
          ..write('laboratorioId: $laboratorioId, ')
          ..write('processoSei: $processoSei, ')
          ..write('dataResultado: $dataResultado, ')
          ..write('resultadoLaboratorio: $resultadoLaboratorio, ')
          ..write('laudoArquivo: $laudoArquivo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      areaProgramaId,
      envelope,
      raiz,
      caule,
      peciolo,
      folha,
      fruto,
      flor,
      semente,
      parteColetada,
      latitude,
      longitude,
      dataEnvioLaboratorio,
      laboratorioId,
      processoSei,
      dataResultado,
      resultadoLaboratorio,
      laudoArquivo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AmostraColetadaEntity &&
          other.id == this.id &&
          other.areaProgramaId == this.areaProgramaId &&
          other.envelope == this.envelope &&
          other.raiz == this.raiz &&
          other.caule == this.caule &&
          other.peciolo == this.peciolo &&
          other.folha == this.folha &&
          other.fruto == this.fruto &&
          other.flor == this.flor &&
          other.semente == this.semente &&
          other.parteColetada == this.parteColetada &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.dataEnvioLaboratorio == this.dataEnvioLaboratorio &&
          other.laboratorioId == this.laboratorioId &&
          other.processoSei == this.processoSei &&
          other.dataResultado == this.dataResultado &&
          other.resultadoLaboratorio == this.resultadoLaboratorio &&
          other.laudoArquivo == this.laudoArquivo);
}

class AmostrasColetadasCompanion
    extends UpdateCompanion<AmostraColetadaEntity> {
  final Value<String> id;
  final Value<String> areaProgramaId;
  final Value<String?> envelope;
  final Value<bool> raiz;
  final Value<bool> caule;
  final Value<bool> peciolo;
  final Value<bool> folha;
  final Value<bool> fruto;
  final Value<bool> flor;
  final Value<bool> semente;
  final Value<String?> parteColetada;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> dataEnvioLaboratorio;
  final Value<String?> laboratorioId;
  final Value<String?> processoSei;
  final Value<String?> dataResultado;
  final Value<String?> resultadoLaboratorio;
  final Value<String?> laudoArquivo;
  final Value<int> rowid;
  const AmostrasColetadasCompanion({
    this.id = const Value.absent(),
    this.areaProgramaId = const Value.absent(),
    this.envelope = const Value.absent(),
    this.raiz = const Value.absent(),
    this.caule = const Value.absent(),
    this.peciolo = const Value.absent(),
    this.folha = const Value.absent(),
    this.fruto = const Value.absent(),
    this.flor = const Value.absent(),
    this.semente = const Value.absent(),
    this.parteColetada = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.dataEnvioLaboratorio = const Value.absent(),
    this.laboratorioId = const Value.absent(),
    this.processoSei = const Value.absent(),
    this.dataResultado = const Value.absent(),
    this.resultadoLaboratorio = const Value.absent(),
    this.laudoArquivo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AmostrasColetadasCompanion.insert({
    required String id,
    required String areaProgramaId,
    this.envelope = const Value.absent(),
    this.raiz = const Value.absent(),
    this.caule = const Value.absent(),
    this.peciolo = const Value.absent(),
    this.folha = const Value.absent(),
    this.fruto = const Value.absent(),
    this.flor = const Value.absent(),
    this.semente = const Value.absent(),
    this.parteColetada = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.dataEnvioLaboratorio = const Value.absent(),
    this.laboratorioId = const Value.absent(),
    this.processoSei = const Value.absent(),
    this.dataResultado = const Value.absent(),
    this.resultadoLaboratorio = const Value.absent(),
    this.laudoArquivo = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        areaProgramaId = Value(areaProgramaId);
  static Insertable<AmostraColetadaEntity> custom({
    Expression<String>? id,
    Expression<String>? areaProgramaId,
    Expression<String>? envelope,
    Expression<bool>? raiz,
    Expression<bool>? caule,
    Expression<bool>? peciolo,
    Expression<bool>? folha,
    Expression<bool>? fruto,
    Expression<bool>? flor,
    Expression<bool>? semente,
    Expression<String>? parteColetada,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? dataEnvioLaboratorio,
    Expression<String>? laboratorioId,
    Expression<String>? processoSei,
    Expression<String>? dataResultado,
    Expression<String>? resultadoLaboratorio,
    Expression<String>? laudoArquivo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (areaProgramaId != null) 'area_programa_id': areaProgramaId,
      if (envelope != null) 'envelope': envelope,
      if (raiz != null) 'raiz': raiz,
      if (caule != null) 'caule': caule,
      if (peciolo != null) 'peciolo': peciolo,
      if (folha != null) 'folha': folha,
      if (fruto != null) 'fruto': fruto,
      if (flor != null) 'flor': flor,
      if (semente != null) 'semente': semente,
      if (parteColetada != null) 'parte_coletada': parteColetada,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (dataEnvioLaboratorio != null)
        'data_envio_laboratorio': dataEnvioLaboratorio,
      if (laboratorioId != null) 'laboratorio_id': laboratorioId,
      if (processoSei != null) 'processo_sei': processoSei,
      if (dataResultado != null) 'data_resultado': dataResultado,
      if (resultadoLaboratorio != null)
        'resultado_laboratorio': resultadoLaboratorio,
      if (laudoArquivo != null) 'laudo_arquivo': laudoArquivo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AmostrasColetadasCompanion copyWith(
      {Value<String>? id,
      Value<String>? areaProgramaId,
      Value<String?>? envelope,
      Value<bool>? raiz,
      Value<bool>? caule,
      Value<bool>? peciolo,
      Value<bool>? folha,
      Value<bool>? fruto,
      Value<bool>? flor,
      Value<bool>? semente,
      Value<String?>? parteColetada,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<String?>? dataEnvioLaboratorio,
      Value<String?>? laboratorioId,
      Value<String?>? processoSei,
      Value<String?>? dataResultado,
      Value<String?>? resultadoLaboratorio,
      Value<String?>? laudoArquivo,
      Value<int>? rowid}) {
    return AmostrasColetadasCompanion(
      id: id ?? this.id,
      areaProgramaId: areaProgramaId ?? this.areaProgramaId,
      envelope: envelope ?? this.envelope,
      raiz: raiz ?? this.raiz,
      caule: caule ?? this.caule,
      peciolo: peciolo ?? this.peciolo,
      folha: folha ?? this.folha,
      fruto: fruto ?? this.fruto,
      flor: flor ?? this.flor,
      semente: semente ?? this.semente,
      parteColetada: parteColetada ?? this.parteColetada,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      dataEnvioLaboratorio: dataEnvioLaboratorio ?? this.dataEnvioLaboratorio,
      laboratorioId: laboratorioId ?? this.laboratorioId,
      processoSei: processoSei ?? this.processoSei,
      dataResultado: dataResultado ?? this.dataResultado,
      resultadoLaboratorio: resultadoLaboratorio ?? this.resultadoLaboratorio,
      laudoArquivo: laudoArquivo ?? this.laudoArquivo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (areaProgramaId.present) {
      map['area_programa_id'] = Variable<String>(areaProgramaId.value);
    }
    if (envelope.present) {
      map['envelope'] = Variable<String>(envelope.value);
    }
    if (raiz.present) {
      map['raiz'] = Variable<bool>(raiz.value);
    }
    if (caule.present) {
      map['caule'] = Variable<bool>(caule.value);
    }
    if (peciolo.present) {
      map['peciolo'] = Variable<bool>(peciolo.value);
    }
    if (folha.present) {
      map['folha'] = Variable<bool>(folha.value);
    }
    if (fruto.present) {
      map['fruto'] = Variable<bool>(fruto.value);
    }
    if (flor.present) {
      map['flor'] = Variable<bool>(flor.value);
    }
    if (semente.present) {
      map['semente'] = Variable<bool>(semente.value);
    }
    if (parteColetada.present) {
      map['parte_coletada'] = Variable<String>(parteColetada.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (dataEnvioLaboratorio.present) {
      map['data_envio_laboratorio'] =
          Variable<String>(dataEnvioLaboratorio.value);
    }
    if (laboratorioId.present) {
      map['laboratorio_id'] = Variable<String>(laboratorioId.value);
    }
    if (processoSei.present) {
      map['processo_sei'] = Variable<String>(processoSei.value);
    }
    if (dataResultado.present) {
      map['data_resultado'] = Variable<String>(dataResultado.value);
    }
    if (resultadoLaboratorio.present) {
      map['resultado_laboratorio'] =
          Variable<String>(resultadoLaboratorio.value);
    }
    if (laudoArquivo.present) {
      map['laudo_arquivo'] = Variable<String>(laudoArquivo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AmostrasColetadasCompanion(')
          ..write('id: $id, ')
          ..write('areaProgramaId: $areaProgramaId, ')
          ..write('envelope: $envelope, ')
          ..write('raiz: $raiz, ')
          ..write('caule: $caule, ')
          ..write('peciolo: $peciolo, ')
          ..write('folha: $folha, ')
          ..write('fruto: $fruto, ')
          ..write('flor: $flor, ')
          ..write('semente: $semente, ')
          ..write('parteColetada: $parteColetada, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('dataEnvioLaboratorio: $dataEnvioLaboratorio, ')
          ..write('laboratorioId: $laboratorioId, ')
          ..write('processoSei: $processoSei, ')
          ..write('dataResultado: $dataResultado, ')
          ..write('resultadoLaboratorio: $resultadoLaboratorio, ')
          ..write('laudoArquivo: $laudoArquivo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ParametrosAppTable extends ParametrosApp
    with TableInfo<$ParametrosAppTable, ParametroAppEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParametrosAppTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _chaveMeta = const VerificationMeta('chave');
  @override
  late final GeneratedColumn<String> chave = GeneratedColumn<String>(
      'chave', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
      'valor', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, chave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parametros_app';
  @override
  VerificationContext validateIntegrity(Insertable<ParametroAppEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chave')) {
      context.handle(
          _chaveMeta, chave.isAcceptableOrUnknown(data['chave']!, _chaveMeta));
    } else if (isInserting) {
      context.missing(_chaveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
          _valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParametroAppEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParametroAppEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      chave: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chave'])!,
      valor: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}valor']),
    );
  }

  @override
  $ParametrosAppTable createAlias(String alias) {
    return $ParametrosAppTable(attachedDatabase, alias);
  }
}

class ParametroAppEntity extends DataClass
    implements Insertable<ParametroAppEntity> {
  final int id;
  final String chave;
  final String? valor;
  const ParametroAppEntity({required this.id, required this.chave, this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chave'] = Variable<String>(chave);
    if (!nullToAbsent || valor != null) {
      map['valor'] = Variable<String>(valor);
    }
    return map;
  }

  ParametrosAppCompanion toCompanion(bool nullToAbsent) {
    return ParametrosAppCompanion(
      id: Value(id),
      chave: Value(chave),
      valor:
          valor == null && nullToAbsent ? const Value.absent() : Value(valor),
    );
  }

  factory ParametroAppEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParametroAppEntity(
      id: serializer.fromJson<int>(json['id']),
      chave: serializer.fromJson<String>(json['chave']),
      valor: serializer.fromJson<String?>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chave': serializer.toJson<String>(chave),
      'valor': serializer.toJson<String?>(valor),
    };
  }

  ParametroAppEntity copyWith(
          {int? id,
          String? chave,
          Value<String?> valor = const Value.absent()}) =>
      ParametroAppEntity(
        id: id ?? this.id,
        chave: chave ?? this.chave,
        valor: valor.present ? valor.value : this.valor,
      );
  ParametroAppEntity copyWithCompanion(ParametrosAppCompanion data) {
    return ParametroAppEntity(
      id: data.id.present ? data.id.value : this.id,
      chave: data.chave.present ? data.chave.value : this.chave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParametroAppEntity(')
          ..write('id: $id, ')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, chave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParametroAppEntity &&
          other.id == this.id &&
          other.chave == this.chave &&
          other.valor == this.valor);
}

class ParametrosAppCompanion extends UpdateCompanion<ParametroAppEntity> {
  final Value<int> id;
  final Value<String> chave;
  final Value<String?> valor;
  const ParametrosAppCompanion({
    this.id = const Value.absent(),
    this.chave = const Value.absent(),
    this.valor = const Value.absent(),
  });
  ParametrosAppCompanion.insert({
    this.id = const Value.absent(),
    required String chave,
    this.valor = const Value.absent(),
  }) : chave = Value(chave);
  static Insertable<ParametroAppEntity> custom({
    Expression<int>? id,
    Expression<String>? chave,
    Expression<String>? valor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chave != null) 'chave': chave,
      if (valor != null) 'valor': valor,
    });
  }

  ParametrosAppCompanion copyWith(
      {Value<int>? id, Value<String>? chave, Value<String?>? valor}) {
    return ParametrosAppCompanion(
      id: id ?? this.id,
      chave: chave ?? this.chave,
      valor: valor ?? this.valor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chave.present) {
      map['chave'] = Variable<String>(chave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParametrosAppCompanion(')
          ..write('id: $id, ')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }
}

class $UsuariosTable extends Usuarios
    with TableInfo<$UsuariosTable, UsuarioEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _loginMeta = const VerificationMeta('login');
  @override
  late final GeneratedColumn<String> login = GeneratedColumn<String>(
      'login', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _matriculaMeta =
      const VerificationMeta('matricula');
  @override
  late final GeneratedColumn<String> matricula = GeneratedColumn<String>(
      'matricula', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _carteirafiscalMeta =
      const VerificationMeta('carteirafiscal');
  @override
  late final GeneratedColumn<String> carteirafiscal = GeneratedColumn<String>(
      'carteirafiscal', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
      'ativo', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, login, nome, email, matricula, carteirafiscal, role, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(Insertable<UsuarioEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('login')) {
      context.handle(
          _loginMeta, login.isAcceptableOrUnknown(data['login']!, _loginMeta));
    } else if (isInserting) {
      context.missing(_loginMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('matricula')) {
      context.handle(_matriculaMeta,
          matricula.isAcceptableOrUnknown(data['matricula']!, _matriculaMeta));
    }
    if (data.containsKey('carteirafiscal')) {
      context.handle(
          _carteirafiscalMeta,
          carteirafiscal.isAcceptableOrUnknown(
              data['carteirafiscal']!, _carteirafiscalMeta));
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    }
    if (data.containsKey('ativo')) {
      context.handle(
          _ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsuarioEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsuarioEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      login: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}login'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      matricula: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}matricula']),
      carteirafiscal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}carteirafiscal']),
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role']),
      ativo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}ativo'])!,
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }
}

class UsuarioEntity extends DataClass implements Insertable<UsuarioEntity> {
  final String id;
  final String login;
  final String nome;
  final String? email;
  final String? matricula;
  final String? carteirafiscal;
  final String? role;
  final bool ativo;
  const UsuarioEntity(
      {required this.id,
      required this.login,
      required this.nome,
      this.email,
      this.matricula,
      this.carteirafiscal,
      this.role,
      required this.ativo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['login'] = Variable<String>(login);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || matricula != null) {
      map['matricula'] = Variable<String>(matricula);
    }
    if (!nullToAbsent || carteirafiscal != null) {
      map['carteirafiscal'] = Variable<String>(carteirafiscal);
    }
    if (!nullToAbsent || role != null) {
      map['role'] = Variable<String>(role);
    }
    map['ativo'] = Variable<bool>(ativo);
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      id: Value(id),
      login: Value(login),
      nome: Value(nome),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      matricula: matricula == null && nullToAbsent
          ? const Value.absent()
          : Value(matricula),
      carteirafiscal: carteirafiscal == null && nullToAbsent
          ? const Value.absent()
          : Value(carteirafiscal),
      role: role == null && nullToAbsent ? const Value.absent() : Value(role),
      ativo: Value(ativo),
    );
  }

  factory UsuarioEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsuarioEntity(
      id: serializer.fromJson<String>(json['id']),
      login: serializer.fromJson<String>(json['login']),
      nome: serializer.fromJson<String>(json['nome']),
      email: serializer.fromJson<String?>(json['email']),
      matricula: serializer.fromJson<String?>(json['matricula']),
      carteirafiscal: serializer.fromJson<String?>(json['carteirafiscal']),
      role: serializer.fromJson<String?>(json['role']),
      ativo: serializer.fromJson<bool>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'login': serializer.toJson<String>(login),
      'nome': serializer.toJson<String>(nome),
      'email': serializer.toJson<String?>(email),
      'matricula': serializer.toJson<String?>(matricula),
      'carteirafiscal': serializer.toJson<String?>(carteirafiscal),
      'role': serializer.toJson<String?>(role),
      'ativo': serializer.toJson<bool>(ativo),
    };
  }

  UsuarioEntity copyWith(
          {String? id,
          String? login,
          String? nome,
          Value<String?> email = const Value.absent(),
          Value<String?> matricula = const Value.absent(),
          Value<String?> carteirafiscal = const Value.absent(),
          Value<String?> role = const Value.absent(),
          bool? ativo}) =>
      UsuarioEntity(
        id: id ?? this.id,
        login: login ?? this.login,
        nome: nome ?? this.nome,
        email: email.present ? email.value : this.email,
        matricula: matricula.present ? matricula.value : this.matricula,
        carteirafiscal:
            carteirafiscal.present ? carteirafiscal.value : this.carteirafiscal,
        role: role.present ? role.value : this.role,
        ativo: ativo ?? this.ativo,
      );
  UsuarioEntity copyWithCompanion(UsuariosCompanion data) {
    return UsuarioEntity(
      id: data.id.present ? data.id.value : this.id,
      login: data.login.present ? data.login.value : this.login,
      nome: data.nome.present ? data.nome.value : this.nome,
      email: data.email.present ? data.email.value : this.email,
      matricula: data.matricula.present ? data.matricula.value : this.matricula,
      carteirafiscal: data.carteirafiscal.present
          ? data.carteirafiscal.value
          : this.carteirafiscal,
      role: data.role.present ? data.role.value : this.role,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsuarioEntity(')
          ..write('id: $id, ')
          ..write('login: $login, ')
          ..write('nome: $nome, ')
          ..write('email: $email, ')
          ..write('matricula: $matricula, ')
          ..write('carteirafiscal: $carteirafiscal, ')
          ..write('role: $role, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, login, nome, email, matricula, carteirafiscal, role, ativo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsuarioEntity &&
          other.id == this.id &&
          other.login == this.login &&
          other.nome == this.nome &&
          other.email == this.email &&
          other.matricula == this.matricula &&
          other.carteirafiscal == this.carteirafiscal &&
          other.role == this.role &&
          other.ativo == this.ativo);
}

class UsuariosCompanion extends UpdateCompanion<UsuarioEntity> {
  final Value<String> id;
  final Value<String> login;
  final Value<String> nome;
  final Value<String?> email;
  final Value<String?> matricula;
  final Value<String?> carteirafiscal;
  final Value<String?> role;
  final Value<bool> ativo;
  final Value<int> rowid;
  const UsuariosCompanion({
    this.id = const Value.absent(),
    this.login = const Value.absent(),
    this.nome = const Value.absent(),
    this.email = const Value.absent(),
    this.matricula = const Value.absent(),
    this.carteirafiscal = const Value.absent(),
    this.role = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsuariosCompanion.insert({
    required String id,
    required String login,
    required String nome,
    this.email = const Value.absent(),
    this.matricula = const Value.absent(),
    this.carteirafiscal = const Value.absent(),
    this.role = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        login = Value(login),
        nome = Value(nome);
  static Insertable<UsuarioEntity> custom({
    Expression<String>? id,
    Expression<String>? login,
    Expression<String>? nome,
    Expression<String>? email,
    Expression<String>? matricula,
    Expression<String>? carteirafiscal,
    Expression<String>? role,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (login != null) 'login': login,
      if (nome != null) 'nome': nome,
      if (email != null) 'email': email,
      if (matricula != null) 'matricula': matricula,
      if (carteirafiscal != null) 'carteirafiscal': carteirafiscal,
      if (role != null) 'role': role,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsuariosCompanion copyWith(
      {Value<String>? id,
      Value<String>? login,
      Value<String>? nome,
      Value<String?>? email,
      Value<String?>? matricula,
      Value<String?>? carteirafiscal,
      Value<String?>? role,
      Value<bool>? ativo,
      Value<int>? rowid}) {
    return UsuariosCompanion(
      id: id ?? this.id,
      login: login ?? this.login,
      nome: nome ?? this.nome,
      email: email ?? this.email,
      matricula: matricula ?? this.matricula,
      carteirafiscal: carteirafiscal ?? this.carteirafiscal,
      role: role ?? this.role,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (login.present) {
      map['login'] = Variable<String>(login.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (matricula.present) {
      map['matricula'] = Variable<String>(matricula.value);
    }
    if (carteirafiscal.present) {
      map['carteirafiscal'] = Variable<String>(carteirafiscal.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('id: $id, ')
          ..write('login: $login, ')
          ..write('nome: $nome, ')
          ..write('email: $email, ')
          ..write('matricula: $matricula, ')
          ..write('carteirafiscal: $carteirafiscal, ')
          ..write('role: $role, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspecaoFotosTable extends InspecaoFotos
    with TableInfo<$InspecaoFotosTable, InspecaoFotoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspecaoFotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _areaProgramaIdMeta =
      const VerificationMeta('areaProgramaId');
  @override
  late final GeneratedColumn<String> areaProgramaId = GeneratedColumn<String>(
      'area_programa_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES areas_programas (id)'));
  static const VerificationMeta _arquivoPathMeta =
      const VerificationMeta('arquivoPath');
  @override
  late final GeneratedColumn<String> arquivoPath = GeneratedColumn<String>(
      'arquivo_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _dataCapturaMeta =
      const VerificationMeta('dataCaptura');
  @override
  late final GeneratedColumn<DateTime> dataCaptura = GeneratedColumn<DateTime>(
      'data_captura', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusHomologacaoMeta =
      const VerificationMeta('statusHomologacao');
  @override
  late final GeneratedColumn<String> statusHomologacao =
      GeneratedColumn<String>('status_homologacao', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('aberto'));
  static const VerificationMeta _idUsuarioMeta =
      const VerificationMeta('idUsuario');
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
      'id_usuario', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _idOrgaoMeta =
      const VerificationMeta('idOrgao');
  @override
  late final GeneratedColumn<String> idOrgao = GeneratedColumn<String>(
      'id_orgao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        areaProgramaId,
        arquivoPath,
        latitude,
        longitude,
        dataCaptura,
        descricao,
        statusHomologacao,
        idUsuario,
        idOrgao
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspecao_fotos';
  @override
  VerificationContext validateIntegrity(Insertable<InspecaoFotoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('area_programa_id')) {
      context.handle(
          _areaProgramaIdMeta,
          areaProgramaId.isAcceptableOrUnknown(
              data['area_programa_id']!, _areaProgramaIdMeta));
    } else if (isInserting) {
      context.missing(_areaProgramaIdMeta);
    }
    if (data.containsKey('arquivo_path')) {
      context.handle(
          _arquivoPathMeta,
          arquivoPath.isAcceptableOrUnknown(
              data['arquivo_path']!, _arquivoPathMeta));
    } else if (isInserting) {
      context.missing(_arquivoPathMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('data_captura')) {
      context.handle(
          _dataCapturaMeta,
          dataCaptura.isAcceptableOrUnknown(
              data['data_captura']!, _dataCapturaMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('status_homologacao')) {
      context.handle(
          _statusHomologacaoMeta,
          statusHomologacao.isAcceptableOrUnknown(
              data['status_homologacao']!, _statusHomologacaoMeta));
    }
    if (data.containsKey('id_usuario')) {
      context.handle(_idUsuarioMeta,
          idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta));
    }
    if (data.containsKey('id_orgao')) {
      context.handle(_idOrgaoMeta,
          idOrgao.isAcceptableOrUnknown(data['id_orgao']!, _idOrgaoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspecaoFotoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspecaoFotoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      areaProgramaId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}area_programa_id'])!,
      arquivoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}arquivo_path'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      dataCaptura: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}data_captura']),
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao']),
      statusHomologacao: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}status_homologacao'])!,
      idUsuario: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_usuario']),
      idOrgao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_orgao']),
    );
  }

  @override
  $InspecaoFotosTable createAlias(String alias) {
    return $InspecaoFotosTable(attachedDatabase, alias);
  }
}

class InspecaoFotoEntity extends DataClass
    implements Insertable<InspecaoFotoEntity> {
  final String id;
  final String areaProgramaId;
  final String arquivoPath;
  final double? latitude;
  final double? longitude;
  final DateTime? dataCaptura;
  final String? descricao;
  final String statusHomologacao;
  final String? idUsuario;
  final String? idOrgao;
  const InspecaoFotoEntity(
      {required this.id,
      required this.areaProgramaId,
      required this.arquivoPath,
      this.latitude,
      this.longitude,
      this.dataCaptura,
      this.descricao,
      required this.statusHomologacao,
      this.idUsuario,
      this.idOrgao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['area_programa_id'] = Variable<String>(areaProgramaId);
    map['arquivo_path'] = Variable<String>(arquivoPath);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || dataCaptura != null) {
      map['data_captura'] = Variable<DateTime>(dataCaptura);
    }
    if (!nullToAbsent || descricao != null) {
      map['descricao'] = Variable<String>(descricao);
    }
    map['status_homologacao'] = Variable<String>(statusHomologacao);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || idOrgao != null) {
      map['id_orgao'] = Variable<String>(idOrgao);
    }
    return map;
  }

  InspecaoFotosCompanion toCompanion(bool nullToAbsent) {
    return InspecaoFotosCompanion(
      id: Value(id),
      areaProgramaId: Value(areaProgramaId),
      arquivoPath: Value(arquivoPath),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      dataCaptura: dataCaptura == null && nullToAbsent
          ? const Value.absent()
          : Value(dataCaptura),
      descricao: descricao == null && nullToAbsent
          ? const Value.absent()
          : Value(descricao),
      statusHomologacao: Value(statusHomologacao),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      idOrgao: idOrgao == null && nullToAbsent
          ? const Value.absent()
          : Value(idOrgao),
    );
  }

  factory InspecaoFotoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspecaoFotoEntity(
      id: serializer.fromJson<String>(json['id']),
      areaProgramaId: serializer.fromJson<String>(json['areaProgramaId']),
      arquivoPath: serializer.fromJson<String>(json['arquivoPath']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      dataCaptura: serializer.fromJson<DateTime?>(json['dataCaptura']),
      descricao: serializer.fromJson<String?>(json['descricao']),
      statusHomologacao: serializer.fromJson<String>(json['statusHomologacao']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      idOrgao: serializer.fromJson<String?>(json['idOrgao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'areaProgramaId': serializer.toJson<String>(areaProgramaId),
      'arquivoPath': serializer.toJson<String>(arquivoPath),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'dataCaptura': serializer.toJson<DateTime?>(dataCaptura),
      'descricao': serializer.toJson<String?>(descricao),
      'statusHomologacao': serializer.toJson<String>(statusHomologacao),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'idOrgao': serializer.toJson<String?>(idOrgao),
    };
  }

  InspecaoFotoEntity copyWith(
          {String? id,
          String? areaProgramaId,
          String? arquivoPath,
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<DateTime?> dataCaptura = const Value.absent(),
          Value<String?> descricao = const Value.absent(),
          String? statusHomologacao,
          Value<String?> idUsuario = const Value.absent(),
          Value<String?> idOrgao = const Value.absent()}) =>
      InspecaoFotoEntity(
        id: id ?? this.id,
        areaProgramaId: areaProgramaId ?? this.areaProgramaId,
        arquivoPath: arquivoPath ?? this.arquivoPath,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        dataCaptura: dataCaptura.present ? dataCaptura.value : this.dataCaptura,
        descricao: descricao.present ? descricao.value : this.descricao,
        statusHomologacao: statusHomologacao ?? this.statusHomologacao,
        idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
        idOrgao: idOrgao.present ? idOrgao.value : this.idOrgao,
      );
  InspecaoFotoEntity copyWithCompanion(InspecaoFotosCompanion data) {
    return InspecaoFotoEntity(
      id: data.id.present ? data.id.value : this.id,
      areaProgramaId: data.areaProgramaId.present
          ? data.areaProgramaId.value
          : this.areaProgramaId,
      arquivoPath:
          data.arquivoPath.present ? data.arquivoPath.value : this.arquivoPath,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      dataCaptura:
          data.dataCaptura.present ? data.dataCaptura.value : this.dataCaptura,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      statusHomologacao: data.statusHomologacao.present
          ? data.statusHomologacao.value
          : this.statusHomologacao,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idOrgao: data.idOrgao.present ? data.idOrgao.value : this.idOrgao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspecaoFotoEntity(')
          ..write('id: $id, ')
          ..write('areaProgramaId: $areaProgramaId, ')
          ..write('arquivoPath: $arquivoPath, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('dataCaptura: $dataCaptura, ')
          ..write('descricao: $descricao, ')
          ..write('statusHomologacao: $statusHomologacao, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idOrgao: $idOrgao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, areaProgramaId, arquivoPath, latitude,
      longitude, dataCaptura, descricao, statusHomologacao, idUsuario, idOrgao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspecaoFotoEntity &&
          other.id == this.id &&
          other.areaProgramaId == this.areaProgramaId &&
          other.arquivoPath == this.arquivoPath &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.dataCaptura == this.dataCaptura &&
          other.descricao == this.descricao &&
          other.statusHomologacao == this.statusHomologacao &&
          other.idUsuario == this.idUsuario &&
          other.idOrgao == this.idOrgao);
}

class InspecaoFotosCompanion extends UpdateCompanion<InspecaoFotoEntity> {
  final Value<String> id;
  final Value<String> areaProgramaId;
  final Value<String> arquivoPath;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<DateTime?> dataCaptura;
  final Value<String?> descricao;
  final Value<String> statusHomologacao;
  final Value<String?> idUsuario;
  final Value<String?> idOrgao;
  final Value<int> rowid;
  const InspecaoFotosCompanion({
    this.id = const Value.absent(),
    this.areaProgramaId = const Value.absent(),
    this.arquivoPath = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.dataCaptura = const Value.absent(),
    this.descricao = const Value.absent(),
    this.statusHomologacao = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspecaoFotosCompanion.insert({
    required String id,
    required String areaProgramaId,
    required String arquivoPath,
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.dataCaptura = const Value.absent(),
    this.descricao = const Value.absent(),
    this.statusHomologacao = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idOrgao = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        areaProgramaId = Value(areaProgramaId),
        arquivoPath = Value(arquivoPath);
  static Insertable<InspecaoFotoEntity> custom({
    Expression<String>? id,
    Expression<String>? areaProgramaId,
    Expression<String>? arquivoPath,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<DateTime>? dataCaptura,
    Expression<String>? descricao,
    Expression<String>? statusHomologacao,
    Expression<String>? idUsuario,
    Expression<String>? idOrgao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (areaProgramaId != null) 'area_programa_id': areaProgramaId,
      if (arquivoPath != null) 'arquivo_path': arquivoPath,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (dataCaptura != null) 'data_captura': dataCaptura,
      if (descricao != null) 'descricao': descricao,
      if (statusHomologacao != null) 'status_homologacao': statusHomologacao,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idOrgao != null) 'id_orgao': idOrgao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspecaoFotosCompanion copyWith(
      {Value<String>? id,
      Value<String>? areaProgramaId,
      Value<String>? arquivoPath,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<DateTime?>? dataCaptura,
      Value<String?>? descricao,
      Value<String>? statusHomologacao,
      Value<String?>? idUsuario,
      Value<String?>? idOrgao,
      Value<int>? rowid}) {
    return InspecaoFotosCompanion(
      id: id ?? this.id,
      areaProgramaId: areaProgramaId ?? this.areaProgramaId,
      arquivoPath: arquivoPath ?? this.arquivoPath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      dataCaptura: dataCaptura ?? this.dataCaptura,
      descricao: descricao ?? this.descricao,
      statusHomologacao: statusHomologacao ?? this.statusHomologacao,
      idUsuario: idUsuario ?? this.idUsuario,
      idOrgao: idOrgao ?? this.idOrgao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (areaProgramaId.present) {
      map['area_programa_id'] = Variable<String>(areaProgramaId.value);
    }
    if (arquivoPath.present) {
      map['arquivo_path'] = Variable<String>(arquivoPath.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (dataCaptura.present) {
      map['data_captura'] = Variable<DateTime>(dataCaptura.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (statusHomologacao.present) {
      map['status_homologacao'] = Variable<String>(statusHomologacao.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idOrgao.present) {
      map['id_orgao'] = Variable<String>(idOrgao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspecaoFotosCompanion(')
          ..write('id: $id, ')
          ..write('areaProgramaId: $areaProgramaId, ')
          ..write('arquivoPath: $arquivoPath, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('dataCaptura: $dataCaptura, ')
          ..write('descricao: $descricao, ')
          ..write('statusHomologacao: $statusHomologacao, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idOrgao: $idOrgao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLogEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventoMeta = const VerificationMeta('evento');
  @override
  late final GeneratedColumn<String> evento = GeneratedColumn<String>(
      'evento', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recursoMeta =
      const VerificationMeta('recurso');
  @override
  late final GeneratedColumn<String> recurso = GeneratedColumn<String>(
      'recurso', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recursoIdMeta =
      const VerificationMeta('recursoId');
  @override
  late final GeneratedColumn<String> recursoId = GeneratedColumn<String>(
      'recurso_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _usuarioIdMeta =
      const VerificationMeta('usuarioId');
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
      'usuario_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dataAcessoMeta =
      const VerificationMeta('dataAcesso');
  @override
  late final GeneratedColumn<DateTime> dataAcesso = GeneratedColumn<DateTime>(
      'data_acesso', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, evento, recurso, recursoId, usuarioId, dataAcesso];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLogEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('evento')) {
      context.handle(_eventoMeta,
          evento.isAcceptableOrUnknown(data['evento']!, _eventoMeta));
    } else if (isInserting) {
      context.missing(_eventoMeta);
    }
    if (data.containsKey('recurso')) {
      context.handle(_recursoMeta,
          recurso.isAcceptableOrUnknown(data['recurso']!, _recursoMeta));
    } else if (isInserting) {
      context.missing(_recursoMeta);
    }
    if (data.containsKey('recurso_id')) {
      context.handle(_recursoIdMeta,
          recursoId.isAcceptableOrUnknown(data['recurso_id']!, _recursoIdMeta));
    }
    if (data.containsKey('usuario_id')) {
      context.handle(_usuarioIdMeta,
          usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta));
    }
    if (data.containsKey('data_acesso')) {
      context.handle(
          _dataAcessoMeta,
          dataAcesso.isAcceptableOrUnknown(
              data['data_acesso']!, _dataAcessoMeta));
    } else if (isInserting) {
      context.missing(_dataAcessoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLogEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      evento: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}evento'])!,
      recurso: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recurso'])!,
      recursoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recurso_id']),
      usuarioId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}usuario_id']),
      dataAcesso: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}data_acesso'])!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLogEntity extends DataClass implements Insertable<AuditLogEntity> {
  final String id;
  final String evento;
  final String recurso;
  final String? recursoId;
  final String? usuarioId;
  final DateTime dataAcesso;
  const AuditLogEntity(
      {required this.id,
      required this.evento,
      required this.recurso,
      this.recursoId,
      this.usuarioId,
      required this.dataAcesso});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['evento'] = Variable<String>(evento);
    map['recurso'] = Variable<String>(recurso);
    if (!nullToAbsent || recursoId != null) {
      map['recurso_id'] = Variable<String>(recursoId);
    }
    if (!nullToAbsent || usuarioId != null) {
      map['usuario_id'] = Variable<String>(usuarioId);
    }
    map['data_acesso'] = Variable<DateTime>(dataAcesso);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      evento: Value(evento),
      recurso: Value(recurso),
      recursoId: recursoId == null && nullToAbsent
          ? const Value.absent()
          : Value(recursoId),
      usuarioId: usuarioId == null && nullToAbsent
          ? const Value.absent()
          : Value(usuarioId),
      dataAcesso: Value(dataAcesso),
    );
  }

  factory AuditLogEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogEntity(
      id: serializer.fromJson<String>(json['id']),
      evento: serializer.fromJson<String>(json['evento']),
      recurso: serializer.fromJson<String>(json['recurso']),
      recursoId: serializer.fromJson<String?>(json['recursoId']),
      usuarioId: serializer.fromJson<String?>(json['usuarioId']),
      dataAcesso: serializer.fromJson<DateTime>(json['dataAcesso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'evento': serializer.toJson<String>(evento),
      'recurso': serializer.toJson<String>(recurso),
      'recursoId': serializer.toJson<String?>(recursoId),
      'usuarioId': serializer.toJson<String?>(usuarioId),
      'dataAcesso': serializer.toJson<DateTime>(dataAcesso),
    };
  }

  AuditLogEntity copyWith(
          {String? id,
          String? evento,
          String? recurso,
          Value<String?> recursoId = const Value.absent(),
          Value<String?> usuarioId = const Value.absent(),
          DateTime? dataAcesso}) =>
      AuditLogEntity(
        id: id ?? this.id,
        evento: evento ?? this.evento,
        recurso: recurso ?? this.recurso,
        recursoId: recursoId.present ? recursoId.value : this.recursoId,
        usuarioId: usuarioId.present ? usuarioId.value : this.usuarioId,
        dataAcesso: dataAcesso ?? this.dataAcesso,
      );
  AuditLogEntity copyWithCompanion(AuditLogsCompanion data) {
    return AuditLogEntity(
      id: data.id.present ? data.id.value : this.id,
      evento: data.evento.present ? data.evento.value : this.evento,
      recurso: data.recurso.present ? data.recurso.value : this.recurso,
      recursoId: data.recursoId.present ? data.recursoId.value : this.recursoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      dataAcesso:
          data.dataAcesso.present ? data.dataAcesso.value : this.dataAcesso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogEntity(')
          ..write('id: $id, ')
          ..write('evento: $evento, ')
          ..write('recurso: $recurso, ')
          ..write('recursoId: $recursoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('dataAcesso: $dataAcesso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, evento, recurso, recursoId, usuarioId, dataAcesso);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogEntity &&
          other.id == this.id &&
          other.evento == this.evento &&
          other.recurso == this.recurso &&
          other.recursoId == this.recursoId &&
          other.usuarioId == this.usuarioId &&
          other.dataAcesso == this.dataAcesso);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLogEntity> {
  final Value<String> id;
  final Value<String> evento;
  final Value<String> recurso;
  final Value<String?> recursoId;
  final Value<String?> usuarioId;
  final Value<DateTime> dataAcesso;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.evento = const Value.absent(),
    this.recurso = const Value.absent(),
    this.recursoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.dataAcesso = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String evento,
    required String recurso,
    this.recursoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    required DateTime dataAcesso,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        evento = Value(evento),
        recurso = Value(recurso),
        dataAcesso = Value(dataAcesso);
  static Insertable<AuditLogEntity> custom({
    Expression<String>? id,
    Expression<String>? evento,
    Expression<String>? recurso,
    Expression<String>? recursoId,
    Expression<String>? usuarioId,
    Expression<DateTime>? dataAcesso,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (evento != null) 'evento': evento,
      if (recurso != null) 'recurso': recurso,
      if (recursoId != null) 'recurso_id': recursoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (dataAcesso != null) 'data_acesso': dataAcesso,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<String>? id,
      Value<String>? evento,
      Value<String>? recurso,
      Value<String?>? recursoId,
      Value<String?>? usuarioId,
      Value<DateTime>? dataAcesso,
      Value<int>? rowid}) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      evento: evento ?? this.evento,
      recurso: recurso ?? this.recurso,
      recursoId: recursoId ?? this.recursoId,
      usuarioId: usuarioId ?? this.usuarioId,
      dataAcesso: dataAcesso ?? this.dataAcesso,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (evento.present) {
      map['evento'] = Variable<String>(evento.value);
    }
    if (recurso.present) {
      map['recurso'] = Variable<String>(recurso.value);
    }
    if (recursoId.present) {
      map['recurso_id'] = Variable<String>(recursoId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (dataAcesso.present) {
      map['data_acesso'] = Variable<DateTime>(dataAcesso.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('evento: $evento, ')
          ..write('recurso: $recurso, ')
          ..write('recursoId: $recursoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('dataAcesso: $dataAcesso, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ControleSequencialTable extends ControleSequencial
    with TableInfo<$ControleSequencialTable, ControleSequencialEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ControleSequencialTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _loginMeta = const VerificationMeta('login');
  @override
  late final GeneratedColumn<String> login = GeneratedColumn<String>(
      'login', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _anoMeta = const VerificationMeta('ano');
  @override
  late final GeneratedColumn<String> ano = GeneratedColumn<String>(
      'ano', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _seqTiMeta = const VerificationMeta('seqTi');
  @override
  late final GeneratedColumn<int> seqTi = GeneratedColumn<int>(
      'seq_ti', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _seqTcMeta = const VerificationMeta('seqTc');
  @override
  late final GeneratedColumn<int> seqTc = GeneratedColumn<int>(
      'seq_tc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [login, ano, seqTi, seqTc];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'controle_sequencial';
  @override
  VerificationContext validateIntegrity(
      Insertable<ControleSequencialEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('login')) {
      context.handle(
          _loginMeta, login.isAcceptableOrUnknown(data['login']!, _loginMeta));
    } else if (isInserting) {
      context.missing(_loginMeta);
    }
    if (data.containsKey('ano')) {
      context.handle(
          _anoMeta, ano.isAcceptableOrUnknown(data['ano']!, _anoMeta));
    } else if (isInserting) {
      context.missing(_anoMeta);
    }
    if (data.containsKey('seq_ti')) {
      context.handle(
          _seqTiMeta, seqTi.isAcceptableOrUnknown(data['seq_ti']!, _seqTiMeta));
    }
    if (data.containsKey('seq_tc')) {
      context.handle(
          _seqTcMeta, seqTc.isAcceptableOrUnknown(data['seq_tc']!, _seqTcMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {login, ano};
  @override
  ControleSequencialEntity map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ControleSequencialEntity(
      login: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}login'])!,
      ano: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ano'])!,
      seqTi: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seq_ti'])!,
      seqTc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seq_tc'])!,
    );
  }

  @override
  $ControleSequencialTable createAlias(String alias) {
    return $ControleSequencialTable(attachedDatabase, alias);
  }
}

class ControleSequencialEntity extends DataClass
    implements Insertable<ControleSequencialEntity> {
  final String login;
  final String ano;
  final int seqTi;
  final int seqTc;
  const ControleSequencialEntity(
      {required this.login,
      required this.ano,
      required this.seqTi,
      required this.seqTc});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['login'] = Variable<String>(login);
    map['ano'] = Variable<String>(ano);
    map['seq_ti'] = Variable<int>(seqTi);
    map['seq_tc'] = Variable<int>(seqTc);
    return map;
  }

  ControleSequencialCompanion toCompanion(bool nullToAbsent) {
    return ControleSequencialCompanion(
      login: Value(login),
      ano: Value(ano),
      seqTi: Value(seqTi),
      seqTc: Value(seqTc),
    );
  }

  factory ControleSequencialEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ControleSequencialEntity(
      login: serializer.fromJson<String>(json['login']),
      ano: serializer.fromJson<String>(json['ano']),
      seqTi: serializer.fromJson<int>(json['seqTi']),
      seqTc: serializer.fromJson<int>(json['seqTc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'login': serializer.toJson<String>(login),
      'ano': serializer.toJson<String>(ano),
      'seqTi': serializer.toJson<int>(seqTi),
      'seqTc': serializer.toJson<int>(seqTc),
    };
  }

  ControleSequencialEntity copyWith(
          {String? login, String? ano, int? seqTi, int? seqTc}) =>
      ControleSequencialEntity(
        login: login ?? this.login,
        ano: ano ?? this.ano,
        seqTi: seqTi ?? this.seqTi,
        seqTc: seqTc ?? this.seqTc,
      );
  ControleSequencialEntity copyWithCompanion(ControleSequencialCompanion data) {
    return ControleSequencialEntity(
      login: data.login.present ? data.login.value : this.login,
      ano: data.ano.present ? data.ano.value : this.ano,
      seqTi: data.seqTi.present ? data.seqTi.value : this.seqTi,
      seqTc: data.seqTc.present ? data.seqTc.value : this.seqTc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ControleSequencialEntity(')
          ..write('login: $login, ')
          ..write('ano: $ano, ')
          ..write('seqTi: $seqTi, ')
          ..write('seqTc: $seqTc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(login, ano, seqTi, seqTc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControleSequencialEntity &&
          other.login == this.login &&
          other.ano == this.ano &&
          other.seqTi == this.seqTi &&
          other.seqTc == this.seqTc);
}

class ControleSequencialCompanion
    extends UpdateCompanion<ControleSequencialEntity> {
  final Value<String> login;
  final Value<String> ano;
  final Value<int> seqTi;
  final Value<int> seqTc;
  final Value<int> rowid;
  const ControleSequencialCompanion({
    this.login = const Value.absent(),
    this.ano = const Value.absent(),
    this.seqTi = const Value.absent(),
    this.seqTc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ControleSequencialCompanion.insert({
    required String login,
    required String ano,
    this.seqTi = const Value.absent(),
    this.seqTc = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : login = Value(login),
        ano = Value(ano);
  static Insertable<ControleSequencialEntity> custom({
    Expression<String>? login,
    Expression<String>? ano,
    Expression<int>? seqTi,
    Expression<int>? seqTc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (login != null) 'login': login,
      if (ano != null) 'ano': ano,
      if (seqTi != null) 'seq_ti': seqTi,
      if (seqTc != null) 'seq_tc': seqTc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ControleSequencialCompanion copyWith(
      {Value<String>? login,
      Value<String>? ano,
      Value<int>? seqTi,
      Value<int>? seqTc,
      Value<int>? rowid}) {
    return ControleSequencialCompanion(
      login: login ?? this.login,
      ano: ano ?? this.ano,
      seqTi: seqTi ?? this.seqTi,
      seqTc: seqTc ?? this.seqTc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (login.present) {
      map['login'] = Variable<String>(login.value);
    }
    if (ano.present) {
      map['ano'] = Variable<String>(ano.value);
    }
    if (seqTi.present) {
      map['seq_ti'] = Variable<int>(seqTi.value);
    }
    if (seqTc.present) {
      map['seq_tc'] = Variable<int>(seqTc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ControleSequencialCompanion(')
          ..write('login: $login, ')
          ..write('ano: $ano, ')
          ..write('seqTi: $seqTi, ')
          ..write('seqTc: $seqTc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProgramasTable programas = $ProgramasTable(this);
  late final $HospedeirosTable hospedeiros = $HospedeirosTable(this);
  late final $NormasTable normas = $NormasTable(this);
  late final $OrgaosTiposTable orgaosTipos = $OrgaosTiposTable(this);
  late final $OrgaosTable orgaos = $OrgaosTable(this);
  late final $UnidadesTable unidades = $UnidadesTable(this);
  late final $CargosTable cargos = $CargosTable(this);
  late final $FormacoesTable formacoes = $FormacoesTable(this);
  late final $LaboratoriosTable laboratorios = $LaboratoriosTable(this);
  late final $EstadosTable estados = $EstadosTable(this);
  late final $MunicipiosTable municipios = $MunicipiosTable(this);
  late final $ProdutoresTable produtores = $ProdutoresTable(this);
  late final $PropriedadesTable propriedades = $PropriedadesTable(this);
  late final $InspecoesTable inspecoes = $InspecoesTable(this);
  late final $AreasInspecionadasTable areasInspecionadas =
      $AreasInspecionadasTable(this);
  late final $AreasProgramasTable areasProgramas = $AreasProgramasTable(this);
  late final $AmostrasColetadasTable amostrasColetadas =
      $AmostrasColetadasTable(this);
  late final $ParametrosAppTable parametrosApp = $ParametrosAppTable(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $InspecaoFotosTable inspecaoFotos = $InspecaoFotosTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $ControleSequencialTable controleSequencial =
      $ControleSequencialTable(this);
  late final Index idxMunicipiosUf = Index('idx_municipios_uf',
      'CREATE INDEX idx_municipios_uf ON municipios (uf_id)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        programas,
        hospedeiros,
        normas,
        orgaosTipos,
        orgaos,
        unidades,
        cargos,
        formacoes,
        laboratorios,
        estados,
        municipios,
        produtores,
        propriedades,
        inspecoes,
        areasInspecionadas,
        areasProgramas,
        amostrasColetadas,
        parametrosApp,
        usuarios,
        inspecaoFotos,
        auditLogs,
        controleSequencial,
        idxMunicipiosUf
      ];
}

typedef $$ProgramasTableCreateCompanionBuilder = ProgramasCompanion Function({
  required String id,
  Value<String?> codigo,
  required String nome,
  Value<String?> nomesComuns,
  Value<String?> nomeCientifico,
  Value<DateTime?> lastSync,
  Value<int> rowid,
});
typedef $$ProgramasTableUpdateCompanionBuilder = ProgramasCompanion Function({
  Value<String> id,
  Value<String?> codigo,
  Value<String> nome,
  Value<String?> nomesComuns,
  Value<String?> nomeCientifico,
  Value<DateTime?> lastSync,
  Value<int> rowid,
});

final class $$ProgramasTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramasTable, ProgramaEntity> {
  $$ProgramasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$HospedeirosTable, List<HospedeiroEntity>>
      _hospedeirosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.hospedeiros,
          aliasName:
              $_aliasNameGenerator(db.programas.id, db.hospedeiros.idPrograma));

  $$HospedeirosTableProcessedTableManager get hospedeirosRefs {
    final manager = $$HospedeirosTableTableManager($_db, $_db.hospedeiros)
        .filter((f) => f.idPrograma.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_hospedeirosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NormasTable, List<NormaEntity>> _normasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.normas,
          aliasName:
              $_aliasNameGenerator(db.programas.id, db.normas.idPrograma));

  $$NormasTableProcessedTableManager get normasRefs {
    final manager = $$NormasTableTableManager($_db, $_db.normas)
        .filter((f) => f.idPrograma.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_normasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AreasProgramasTable, List<AreaProgramaEntity>>
      _areasProgramasRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.areasProgramas,
              aliasName: $_aliasNameGenerator(
                  db.programas.id, db.areasProgramas.programaId));

  $$AreasProgramasTableProcessedTableManager get areasProgramasRefs {
    final manager = $$AreasProgramasTableTableManager($_db, $_db.areasProgramas)
        .filter((f) => f.programaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_areasProgramasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ProgramasTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramasTable> {
  $$ProgramasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get codigo => $composableBuilder(
      column: $table.codigo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomesComuns => $composableBuilder(
      column: $table.nomesComuns, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSync => $composableBuilder(
      column: $table.lastSync, builder: (column) => ColumnFilters(column));

  Expression<bool> hospedeirosRefs(
      Expression<bool> Function($$HospedeirosTableFilterComposer f) f) {
    final $$HospedeirosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.hospedeiros,
        getReferencedColumn: (t) => t.idPrograma,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HospedeirosTableFilterComposer(
              $db: $db,
              $table: $db.hospedeiros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> normasRefs(
      Expression<bool> Function($$NormasTableFilterComposer f) f) {
    final $$NormasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.normas,
        getReferencedColumn: (t) => t.idPrograma,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NormasTableFilterComposer(
              $db: $db,
              $table: $db.normas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> areasProgramasRefs(
      Expression<bool> Function($$AreasProgramasTableFilterComposer f) f) {
    final $$AreasProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.programaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableFilterComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProgramasTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramasTable> {
  $$ProgramasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get codigo => $composableBuilder(
      column: $table.codigo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomesComuns => $composableBuilder(
      column: $table.nomesComuns, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSync => $composableBuilder(
      column: $table.lastSync, builder: (column) => ColumnOrderings(column));
}

class $$ProgramasTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramasTable> {
  $$ProgramasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get nomesComuns => $composableBuilder(
      column: $table.nomesComuns, builder: (column) => column);

  GeneratedColumn<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSync =>
      $composableBuilder(column: $table.lastSync, builder: (column) => column);

  Expression<T> hospedeirosRefs<T extends Object>(
      Expression<T> Function($$HospedeirosTableAnnotationComposer a) f) {
    final $$HospedeirosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.hospedeiros,
        getReferencedColumn: (t) => t.idPrograma,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HospedeirosTableAnnotationComposer(
              $db: $db,
              $table: $db.hospedeiros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> normasRefs<T extends Object>(
      Expression<T> Function($$NormasTableAnnotationComposer a) f) {
    final $$NormasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.normas,
        getReferencedColumn: (t) => t.idPrograma,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NormasTableAnnotationComposer(
              $db: $db,
              $table: $db.normas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> areasProgramasRefs<T extends Object>(
      Expression<T> Function($$AreasProgramasTableAnnotationComposer a) f) {
    final $$AreasProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.programaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProgramasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProgramasTable,
    ProgramaEntity,
    $$ProgramasTableFilterComposer,
    $$ProgramasTableOrderingComposer,
    $$ProgramasTableAnnotationComposer,
    $$ProgramasTableCreateCompanionBuilder,
    $$ProgramasTableUpdateCompanionBuilder,
    (ProgramaEntity, $$ProgramasTableReferences),
    ProgramaEntity,
    PrefetchHooks Function(
        {bool hospedeirosRefs, bool normasRefs, bool areasProgramasRefs})> {
  $$ProgramasTableTableManager(_$AppDatabase db, $ProgramasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> codigo = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String?> nomesComuns = const Value.absent(),
            Value<String?> nomeCientifico = const Value.absent(),
            Value<DateTime?> lastSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgramasCompanion(
            id: id,
            codigo: codigo,
            nome: nome,
            nomesComuns: nomesComuns,
            nomeCientifico: nomeCientifico,
            lastSync: lastSync,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> codigo = const Value.absent(),
            required String nome,
            Value<String?> nomesComuns = const Value.absent(),
            Value<String?> nomeCientifico = const Value.absent(),
            Value<DateTime?> lastSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgramasCompanion.insert(
            id: id,
            codigo: codigo,
            nome: nome,
            nomesComuns: nomesComuns,
            nomeCientifico: nomeCientifico,
            lastSync: lastSync,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProgramasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {hospedeirosRefs = false,
              normasRefs = false,
              areasProgramasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (hospedeirosRefs) db.hospedeiros,
                if (normasRefs) db.normas,
                if (areasProgramasRefs) db.areasProgramas
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (hospedeirosRefs)
                    await $_getPrefetchedData<ProgramaEntity, $ProgramasTable,
                            HospedeiroEntity>(
                        currentTable: table,
                        referencedTable: $$ProgramasTableReferences
                            ._hospedeirosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProgramasTableReferences(db, table, p0)
                                .hospedeirosRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.idPrograma == item.id),
                        typedResults: items),
                  if (normasRefs)
                    await $_getPrefetchedData<ProgramaEntity, $ProgramasTable,
                            NormaEntity>(
                        currentTable: table,
                        referencedTable:
                            $$ProgramasTableReferences._normasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProgramasTableReferences(db, table, p0)
                                .normasRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.idPrograma == item.id),
                        typedResults: items),
                  if (areasProgramasRefs)
                    await $_getPrefetchedData<ProgramaEntity, $ProgramasTable,
                            AreaProgramaEntity>(
                        currentTable: table,
                        referencedTable: $$ProgramasTableReferences
                            ._areasProgramasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProgramasTableReferences(db, table, p0)
                                .areasProgramasRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.programaId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ProgramasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProgramasTable,
    ProgramaEntity,
    $$ProgramasTableFilterComposer,
    $$ProgramasTableOrderingComposer,
    $$ProgramasTableAnnotationComposer,
    $$ProgramasTableCreateCompanionBuilder,
    $$ProgramasTableUpdateCompanionBuilder,
    (ProgramaEntity, $$ProgramasTableReferences),
    ProgramaEntity,
    PrefetchHooks Function(
        {bool hospedeirosRefs, bool normasRefs, bool areasProgramasRefs})>;
typedef $$HospedeirosTableCreateCompanionBuilder = HospedeirosCompanion
    Function({
  required String id,
  required String idPrograma,
  required String nomeComum,
  Value<String?> nomeCientifico,
  Value<int> rowid,
});
typedef $$HospedeirosTableUpdateCompanionBuilder = HospedeirosCompanion
    Function({
  Value<String> id,
  Value<String> idPrograma,
  Value<String> nomeComum,
  Value<String?> nomeCientifico,
  Value<int> rowid,
});

final class $$HospedeirosTableReferences
    extends BaseReferences<_$AppDatabase, $HospedeirosTable, HospedeiroEntity> {
  $$HospedeirosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramasTable _idProgramaTable(_$AppDatabase db) =>
      db.programas.createAlias(
          $_aliasNameGenerator(db.hospedeiros.idPrograma, db.programas.id));

  $$ProgramasTableProcessedTableManager get idPrograma {
    final $_column = $_itemColumn<String>('id_programa')!;

    final manager = $$ProgramasTableTableManager($_db, $_db.programas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idProgramaTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$HospedeirosTableFilterComposer
    extends Composer<_$AppDatabase, $HospedeirosTable> {
  $$HospedeirosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeComum => $composableBuilder(
      column: $table.nomeComum, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico,
      builder: (column) => ColumnFilters(column));

  $$ProgramasTableFilterComposer get idPrograma {
    final $$ProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableFilterComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HospedeirosTableOrderingComposer
    extends Composer<_$AppDatabase, $HospedeirosTable> {
  $$HospedeirosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeComum => $composableBuilder(
      column: $table.nomeComum, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico,
      builder: (column) => ColumnOrderings(column));

  $$ProgramasTableOrderingComposer get idPrograma {
    final $$ProgramasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableOrderingComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HospedeirosTableAnnotationComposer
    extends Composer<_$AppDatabase, $HospedeirosTable> {
  $$HospedeirosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomeComum =>
      $composableBuilder(column: $table.nomeComum, builder: (column) => column);

  GeneratedColumn<String> get nomeCientifico => $composableBuilder(
      column: $table.nomeCientifico, builder: (column) => column);

  $$ProgramasTableAnnotationComposer get idPrograma {
    final $$ProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HospedeirosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HospedeirosTable,
    HospedeiroEntity,
    $$HospedeirosTableFilterComposer,
    $$HospedeirosTableOrderingComposer,
    $$HospedeirosTableAnnotationComposer,
    $$HospedeirosTableCreateCompanionBuilder,
    $$HospedeirosTableUpdateCompanionBuilder,
    (HospedeiroEntity, $$HospedeirosTableReferences),
    HospedeiroEntity,
    PrefetchHooks Function({bool idPrograma})> {
  $$HospedeirosTableTableManager(_$AppDatabase db, $HospedeirosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HospedeirosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HospedeirosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HospedeirosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> idPrograma = const Value.absent(),
            Value<String> nomeComum = const Value.absent(),
            Value<String?> nomeCientifico = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HospedeirosCompanion(
            id: id,
            idPrograma: idPrograma,
            nomeComum: nomeComum,
            nomeCientifico: nomeCientifico,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String idPrograma,
            required String nomeComum,
            Value<String?> nomeCientifico = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HospedeirosCompanion.insert(
            id: id,
            idPrograma: idPrograma,
            nomeComum: nomeComum,
            nomeCientifico: nomeCientifico,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$HospedeirosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({idPrograma = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (idPrograma) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idPrograma,
                    referencedTable:
                        $$HospedeirosTableReferences._idProgramaTable(db),
                    referencedColumn:
                        $$HospedeirosTableReferences._idProgramaTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$HospedeirosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HospedeirosTable,
    HospedeiroEntity,
    $$HospedeirosTableFilterComposer,
    $$HospedeirosTableOrderingComposer,
    $$HospedeirosTableAnnotationComposer,
    $$HospedeirosTableCreateCompanionBuilder,
    $$HospedeirosTableUpdateCompanionBuilder,
    (HospedeiroEntity, $$HospedeirosTableReferences),
    HospedeiroEntity,
    PrefetchHooks Function({bool idPrograma})>;
typedef $$NormasTableCreateCompanionBuilder = NormasCompanion Function({
  required String id,
  required String idPrograma,
  required String numero,
  required int ano,
  required String descricao,
  Value<String?> urlDocumento,
  Value<String?> textoIntegral,
  Value<DateTime?> atualizadoEm,
  Value<bool> needsUpdate,
  Value<int> rowid,
});
typedef $$NormasTableUpdateCompanionBuilder = NormasCompanion Function({
  Value<String> id,
  Value<String> idPrograma,
  Value<String> numero,
  Value<int> ano,
  Value<String> descricao,
  Value<String?> urlDocumento,
  Value<String?> textoIntegral,
  Value<DateTime?> atualizadoEm,
  Value<bool> needsUpdate,
  Value<int> rowid,
});

final class $$NormasTableReferences
    extends BaseReferences<_$AppDatabase, $NormasTable, NormaEntity> {
  $$NormasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramasTable _idProgramaTable(_$AppDatabase db) => db.programas
      .createAlias($_aliasNameGenerator(db.normas.idPrograma, db.programas.id));

  $$ProgramasTableProcessedTableManager get idPrograma {
    final $_column = $_itemColumn<String>('id_programa')!;

    final manager = $$ProgramasTableTableManager($_db, $_db.programas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idProgramaTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NormasTableFilterComposer
    extends Composer<_$AppDatabase, $NormasTable> {
  $$NormasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numero => $composableBuilder(
      column: $table.numero, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ano => $composableBuilder(
      column: $table.ano, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get urlDocumento => $composableBuilder(
      column: $table.urlDocumento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get textoIntegral => $composableBuilder(
      column: $table.textoIntegral, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
      column: $table.atualizadoEm, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get needsUpdate => $composableBuilder(
      column: $table.needsUpdate, builder: (column) => ColumnFilters(column));

  $$ProgramasTableFilterComposer get idPrograma {
    final $$ProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableFilterComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NormasTableOrderingComposer
    extends Composer<_$AppDatabase, $NormasTable> {
  $$NormasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numero => $composableBuilder(
      column: $table.numero, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ano => $composableBuilder(
      column: $table.ano, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get urlDocumento => $composableBuilder(
      column: $table.urlDocumento,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get textoIntegral => $composableBuilder(
      column: $table.textoIntegral,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
      column: $table.atualizadoEm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get needsUpdate => $composableBuilder(
      column: $table.needsUpdate, builder: (column) => ColumnOrderings(column));

  $$ProgramasTableOrderingComposer get idPrograma {
    final $$ProgramasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableOrderingComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NormasTableAnnotationComposer
    extends Composer<_$AppDatabase, $NormasTable> {
  $$NormasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<int> get ano =>
      $composableBuilder(column: $table.ano, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get urlDocumento => $composableBuilder(
      column: $table.urlDocumento, builder: (column) => column);

  GeneratedColumn<String> get textoIntegral => $composableBuilder(
      column: $table.textoIntegral, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
      column: $table.atualizadoEm, builder: (column) => column);

  GeneratedColumn<bool> get needsUpdate => $composableBuilder(
      column: $table.needsUpdate, builder: (column) => column);

  $$ProgramasTableAnnotationComposer get idPrograma {
    final $$ProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idPrograma,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NormasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NormasTable,
    NormaEntity,
    $$NormasTableFilterComposer,
    $$NormasTableOrderingComposer,
    $$NormasTableAnnotationComposer,
    $$NormasTableCreateCompanionBuilder,
    $$NormasTableUpdateCompanionBuilder,
    (NormaEntity, $$NormasTableReferences),
    NormaEntity,
    PrefetchHooks Function({bool idPrograma})> {
  $$NormasTableTableManager(_$AppDatabase db, $NormasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NormasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NormasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NormasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> idPrograma = const Value.absent(),
            Value<String> numero = const Value.absent(),
            Value<int> ano = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<String?> urlDocumento = const Value.absent(),
            Value<String?> textoIntegral = const Value.absent(),
            Value<DateTime?> atualizadoEm = const Value.absent(),
            Value<bool> needsUpdate = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NormasCompanion(
            id: id,
            idPrograma: idPrograma,
            numero: numero,
            ano: ano,
            descricao: descricao,
            urlDocumento: urlDocumento,
            textoIntegral: textoIntegral,
            atualizadoEm: atualizadoEm,
            needsUpdate: needsUpdate,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String idPrograma,
            required String numero,
            required int ano,
            required String descricao,
            Value<String?> urlDocumento = const Value.absent(),
            Value<String?> textoIntegral = const Value.absent(),
            Value<DateTime?> atualizadoEm = const Value.absent(),
            Value<bool> needsUpdate = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NormasCompanion.insert(
            id: id,
            idPrograma: idPrograma,
            numero: numero,
            ano: ano,
            descricao: descricao,
            urlDocumento: urlDocumento,
            textoIntegral: textoIntegral,
            atualizadoEm: atualizadoEm,
            needsUpdate: needsUpdate,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$NormasTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({idPrograma = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (idPrograma) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idPrograma,
                    referencedTable:
                        $$NormasTableReferences._idProgramaTable(db),
                    referencedColumn:
                        $$NormasTableReferences._idProgramaTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NormasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NormasTable,
    NormaEntity,
    $$NormasTableFilterComposer,
    $$NormasTableOrderingComposer,
    $$NormasTableAnnotationComposer,
    $$NormasTableCreateCompanionBuilder,
    $$NormasTableUpdateCompanionBuilder,
    (NormaEntity, $$NormasTableReferences),
    NormaEntity,
    PrefetchHooks Function({bool idPrograma})>;
typedef $$OrgaosTiposTableCreateCompanionBuilder = OrgaosTiposCompanion
    Function({
  required String id,
  Value<String?> nome,
  Value<int> rowid,
});
typedef $$OrgaosTiposTableUpdateCompanionBuilder = OrgaosTiposCompanion
    Function({
  Value<String> id,
  Value<String?> nome,
  Value<int> rowid,
});

final class $$OrgaosTiposTableReferences
    extends BaseReferences<_$AppDatabase, $OrgaosTiposTable, OrgaoTipoEntity> {
  $$OrgaosTiposTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrgaosTable, List<OrgaoEntity>> _orgaosRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orgaos,
          aliasName:
              $_aliasNameGenerator(db.orgaosTipos.id, db.orgaos.tipoOrgaoId));

  $$OrgaosTableProcessedTableManager get orgaosRefs {
    final manager = $$OrgaosTableTableManager($_db, $_db.orgaos)
        .filter((f) => f.tipoOrgaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orgaosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrgaosTiposTableFilterComposer
    extends Composer<_$AppDatabase, $OrgaosTiposTable> {
  $$OrgaosTiposTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  Expression<bool> orgaosRefs(
      Expression<bool> Function($$OrgaosTableFilterComposer f) f) {
    final $$OrgaosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orgaos,
        getReferencedColumn: (t) => t.tipoOrgaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTableFilterComposer(
              $db: $db,
              $table: $db.orgaos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrgaosTiposTableOrderingComposer
    extends Composer<_$AppDatabase, $OrgaosTiposTable> {
  $$OrgaosTiposTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));
}

class $$OrgaosTiposTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrgaosTiposTable> {
  $$OrgaosTiposTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  Expression<T> orgaosRefs<T extends Object>(
      Expression<T> Function($$OrgaosTableAnnotationComposer a) f) {
    final $$OrgaosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orgaos,
        getReferencedColumn: (t) => t.tipoOrgaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTableAnnotationComposer(
              $db: $db,
              $table: $db.orgaos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrgaosTiposTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OrgaosTiposTable,
    OrgaoTipoEntity,
    $$OrgaosTiposTableFilterComposer,
    $$OrgaosTiposTableOrderingComposer,
    $$OrgaosTiposTableAnnotationComposer,
    $$OrgaosTiposTableCreateCompanionBuilder,
    $$OrgaosTiposTableUpdateCompanionBuilder,
    (OrgaoTipoEntity, $$OrgaosTiposTableReferences),
    OrgaoTipoEntity,
    PrefetchHooks Function({bool orgaosRefs})> {
  $$OrgaosTiposTableTableManager(_$AppDatabase db, $OrgaosTiposTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrgaosTiposTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrgaosTiposTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrgaosTiposTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrgaosTiposCompanion(
            id: id,
            nome: nome,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrgaosTiposCompanion.insert(
            id: id,
            nome: nome,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$OrgaosTiposTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({orgaosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (orgaosRefs) db.orgaos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (orgaosRefs)
                    await $_getPrefetchedData<OrgaoTipoEntity,
                            $OrgaosTiposTable, OrgaoEntity>(
                        currentTable: table,
                        referencedTable:
                            $$OrgaosTiposTableReferences._orgaosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrgaosTiposTableReferences(db, table, p0)
                                .orgaosRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.tipoOrgaoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$OrgaosTiposTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OrgaosTiposTable,
    OrgaoTipoEntity,
    $$OrgaosTiposTableFilterComposer,
    $$OrgaosTiposTableOrderingComposer,
    $$OrgaosTiposTableAnnotationComposer,
    $$OrgaosTiposTableCreateCompanionBuilder,
    $$OrgaosTiposTableUpdateCompanionBuilder,
    (OrgaoTipoEntity, $$OrgaosTiposTableReferences),
    OrgaoTipoEntity,
    PrefetchHooks Function({bool orgaosRefs})>;
typedef $$OrgaosTableCreateCompanionBuilder = OrgaosCompanion Function({
  required String id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> cnpj,
  Value<String?> uf,
  Value<String?> tipoOrgaoId,
  Value<bool?> ativo,
  Value<int> rowid,
});
typedef $$OrgaosTableUpdateCompanionBuilder = OrgaosCompanion Function({
  Value<String> id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> cnpj,
  Value<String?> uf,
  Value<String?> tipoOrgaoId,
  Value<bool?> ativo,
  Value<int> rowid,
});

final class $$OrgaosTableReferences
    extends BaseReferences<_$AppDatabase, $OrgaosTable, OrgaoEntity> {
  $$OrgaosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrgaosTiposTable _tipoOrgaoIdTable(_$AppDatabase db) =>
      db.orgaosTipos.createAlias(
          $_aliasNameGenerator(db.orgaos.tipoOrgaoId, db.orgaosTipos.id));

  $$OrgaosTiposTableProcessedTableManager? get tipoOrgaoId {
    final $_column = $_itemColumn<String>('tipo_orgao_id');
    if ($_column == null) return null;
    final manager = $$OrgaosTiposTableTableManager($_db, $_db.orgaosTipos)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tipoOrgaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$UnidadesTable, List<UnidadeEntity>>
      _unidadesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.unidades,
          aliasName: $_aliasNameGenerator(db.orgaos.id, db.unidades.idOrgao));

  $$UnidadesTableProcessedTableManager get unidadesRefs {
    final manager = $$UnidadesTableTableManager($_db, $_db.unidades)
        .filter((f) => f.idOrgao.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_unidadesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrgaosTableFilterComposer
    extends Composer<_$AppDatabase, $OrgaosTable> {
  $$OrgaosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cnpj => $composableBuilder(
      column: $table.cnpj, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));

  $$OrgaosTiposTableFilterComposer get tipoOrgaoId {
    final $$OrgaosTiposTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tipoOrgaoId,
        referencedTable: $db.orgaosTipos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTiposTableFilterComposer(
              $db: $db,
              $table: $db.orgaosTipos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> unidadesRefs(
      Expression<bool> Function($$UnidadesTableFilterComposer f) f) {
    final $$UnidadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.unidades,
        getReferencedColumn: (t) => t.idOrgao,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnidadesTableFilterComposer(
              $db: $db,
              $table: $db.unidades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrgaosTableOrderingComposer
    extends Composer<_$AppDatabase, $OrgaosTable> {
  $$OrgaosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cnpj => $composableBuilder(
      column: $table.cnpj, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));

  $$OrgaosTiposTableOrderingComposer get tipoOrgaoId {
    final $$OrgaosTiposTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tipoOrgaoId,
        referencedTable: $db.orgaosTipos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTiposTableOrderingComposer(
              $db: $db,
              $table: $db.orgaosTipos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrgaosTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrgaosTable> {
  $$OrgaosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get cnpj =>
      $composableBuilder(column: $table.cnpj, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  $$OrgaosTiposTableAnnotationComposer get tipoOrgaoId {
    final $$OrgaosTiposTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tipoOrgaoId,
        referencedTable: $db.orgaosTipos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTiposTableAnnotationComposer(
              $db: $db,
              $table: $db.orgaosTipos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> unidadesRefs<T extends Object>(
      Expression<T> Function($$UnidadesTableAnnotationComposer a) f) {
    final $$UnidadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.unidades,
        getReferencedColumn: (t) => t.idOrgao,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnidadesTableAnnotationComposer(
              $db: $db,
              $table: $db.unidades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrgaosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OrgaosTable,
    OrgaoEntity,
    $$OrgaosTableFilterComposer,
    $$OrgaosTableOrderingComposer,
    $$OrgaosTableAnnotationComposer,
    $$OrgaosTableCreateCompanionBuilder,
    $$OrgaosTableUpdateCompanionBuilder,
    (OrgaoEntity, $$OrgaosTableReferences),
    OrgaoEntity,
    PrefetchHooks Function({bool tipoOrgaoId, bool unidadesRefs})> {
  $$OrgaosTableTableManager(_$AppDatabase db, $OrgaosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrgaosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrgaosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrgaosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> cnpj = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> tipoOrgaoId = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrgaosCompanion(
            id: id,
            nome: nome,
            sigla: sigla,
            cnpj: cnpj,
            uf: uf,
            tipoOrgaoId: tipoOrgaoId,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> cnpj = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> tipoOrgaoId = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrgaosCompanion.insert(
            id: id,
            nome: nome,
            sigla: sigla,
            cnpj: cnpj,
            uf: uf,
            tipoOrgaoId: tipoOrgaoId,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$OrgaosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({tipoOrgaoId = false, unidadesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (unidadesRefs) db.unidades],
              addJoins: <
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
                      dynamic>>(state) {
                if (tipoOrgaoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tipoOrgaoId,
                    referencedTable:
                        $$OrgaosTableReferences._tipoOrgaoIdTable(db),
                    referencedColumn:
                        $$OrgaosTableReferences._tipoOrgaoIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (unidadesRefs)
                    await $_getPrefetchedData<OrgaoEntity, $OrgaosTable,
                            UnidadeEntity>(
                        currentTable: table,
                        referencedTable:
                            $$OrgaosTableReferences._unidadesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrgaosTableReferences(db, table, p0).unidadesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.idOrgao == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$OrgaosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OrgaosTable,
    OrgaoEntity,
    $$OrgaosTableFilterComposer,
    $$OrgaosTableOrderingComposer,
    $$OrgaosTableAnnotationComposer,
    $$OrgaosTableCreateCompanionBuilder,
    $$OrgaosTableUpdateCompanionBuilder,
    (OrgaoEntity, $$OrgaosTableReferences),
    OrgaoEntity,
    PrefetchHooks Function({bool tipoOrgaoId, bool unidadesRefs})>;
typedef $$UnidadesTableCreateCompanionBuilder = UnidadesCompanion Function({
  required String id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> idOrgao,
  Value<String?> municipio,
  Value<String?> uf,
  Value<bool?> ativo,
  Value<int> rowid,
});
typedef $$UnidadesTableUpdateCompanionBuilder = UnidadesCompanion Function({
  Value<String> id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> idOrgao,
  Value<String?> municipio,
  Value<String?> uf,
  Value<bool?> ativo,
  Value<int> rowid,
});

final class $$UnidadesTableReferences
    extends BaseReferences<_$AppDatabase, $UnidadesTable, UnidadeEntity> {
  $$UnidadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrgaosTable _idOrgaoTable(_$AppDatabase db) => db.orgaos
      .createAlias($_aliasNameGenerator(db.unidades.idOrgao, db.orgaos.id));

  $$OrgaosTableProcessedTableManager? get idOrgao {
    final $_column = $_itemColumn<String>('id_orgao');
    if ($_column == null) return null;
    final manager = $$OrgaosTableTableManager($_db, $_db.orgaos)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idOrgaoTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$UnidadesTableFilterComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));

  $$OrgaosTableFilterComposer get idOrgao {
    final $$OrgaosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idOrgao,
        referencedTable: $db.orgaos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTableFilterComposer(
              $db: $db,
              $table: $db.orgaos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UnidadesTableOrderingComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));

  $$OrgaosTableOrderingComposer get idOrgao {
    final $$OrgaosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idOrgao,
        referencedTable: $db.orgaos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTableOrderingComposer(
              $db: $db,
              $table: $db.orgaos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UnidadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  $$OrgaosTableAnnotationComposer get idOrgao {
    final $$OrgaosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idOrgao,
        referencedTable: $db.orgaos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrgaosTableAnnotationComposer(
              $db: $db,
              $table: $db.orgaos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UnidadesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UnidadesTable,
    UnidadeEntity,
    $$UnidadesTableFilterComposer,
    $$UnidadesTableOrderingComposer,
    $$UnidadesTableAnnotationComposer,
    $$UnidadesTableCreateCompanionBuilder,
    $$UnidadesTableUpdateCompanionBuilder,
    (UnidadeEntity, $$UnidadesTableReferences),
    UnidadeEntity,
    PrefetchHooks Function({bool idOrgao})> {
  $$UnidadesTableTableManager(_$AppDatabase db, $UnidadesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnidadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnidadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnidadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UnidadesCompanion(
            id: id,
            nome: nome,
            sigla: sigla,
            idOrgao: idOrgao,
            municipio: municipio,
            uf: uf,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UnidadesCompanion.insert(
            id: id,
            nome: nome,
            sigla: sigla,
            idOrgao: idOrgao,
            municipio: municipio,
            uf: uf,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$UnidadesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({idOrgao = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (idOrgao) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idOrgao,
                    referencedTable:
                        $$UnidadesTableReferences._idOrgaoTable(db),
                    referencedColumn:
                        $$UnidadesTableReferences._idOrgaoTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$UnidadesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UnidadesTable,
    UnidadeEntity,
    $$UnidadesTableFilterComposer,
    $$UnidadesTableOrderingComposer,
    $$UnidadesTableAnnotationComposer,
    $$UnidadesTableCreateCompanionBuilder,
    $$UnidadesTableUpdateCompanionBuilder,
    (UnidadeEntity, $$UnidadesTableReferences),
    UnidadeEntity,
    PrefetchHooks Function({bool idOrgao})>;
typedef $$CargosTableCreateCompanionBuilder = CargosCompanion Function({
  required String id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> descricao,
  Value<bool?> ativo,
  Value<int> rowid,
});
typedef $$CargosTableUpdateCompanionBuilder = CargosCompanion Function({
  Value<String> id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> descricao,
  Value<bool?> ativo,
  Value<int> rowid,
});

class $$CargosTableFilterComposer
    extends Composer<_$AppDatabase, $CargosTable> {
  $$CargosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));
}

class $$CargosTableOrderingComposer
    extends Composer<_$AppDatabase, $CargosTable> {
  $$CargosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));
}

class $$CargosTableAnnotationComposer
    extends Composer<_$AppDatabase, $CargosTable> {
  $$CargosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);
}

class $$CargosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CargosTable,
    CargoEntity,
    $$CargosTableFilterComposer,
    $$CargosTableOrderingComposer,
    $$CargosTableAnnotationComposer,
    $$CargosTableCreateCompanionBuilder,
    $$CargosTableUpdateCompanionBuilder,
    (CargoEntity, BaseReferences<_$AppDatabase, $CargosTable, CargoEntity>),
    CargoEntity,
    PrefetchHooks Function()> {
  $$CargosTableTableManager(_$AppDatabase db, $CargosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CargosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CargosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CargosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CargosCompanion(
            id: id,
            nome: nome,
            sigla: sigla,
            descricao: descricao,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CargosCompanion.insert(
            id: id,
            nome: nome,
            sigla: sigla,
            descricao: descricao,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CargosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CargosTable,
    CargoEntity,
    $$CargosTableFilterComposer,
    $$CargosTableOrderingComposer,
    $$CargosTableAnnotationComposer,
    $$CargosTableCreateCompanionBuilder,
    $$CargosTableUpdateCompanionBuilder,
    (CargoEntity, BaseReferences<_$AppDatabase, $CargosTable, CargoEntity>),
    CargoEntity,
    PrefetchHooks Function()>;
typedef $$FormacoesTableCreateCompanionBuilder = FormacoesCompanion Function({
  required String id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> nivel,
  Value<bool?> ativo,
  Value<int> rowid,
});
typedef $$FormacoesTableUpdateCompanionBuilder = FormacoesCompanion Function({
  Value<String> id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> nivel,
  Value<bool?> ativo,
  Value<int> rowid,
});

class $$FormacoesTableFilterComposer
    extends Composer<_$AppDatabase, $FormacoesTable> {
  $$FormacoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nivel => $composableBuilder(
      column: $table.nivel, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));
}

class $$FormacoesTableOrderingComposer
    extends Composer<_$AppDatabase, $FormacoesTable> {
  $$FormacoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nivel => $composableBuilder(
      column: $table.nivel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));
}

class $$FormacoesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FormacoesTable> {
  $$FormacoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get nivel =>
      $composableBuilder(column: $table.nivel, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);
}

class $$FormacoesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FormacoesTable,
    FormacaoEntity,
    $$FormacoesTableFilterComposer,
    $$FormacoesTableOrderingComposer,
    $$FormacoesTableAnnotationComposer,
    $$FormacoesTableCreateCompanionBuilder,
    $$FormacoesTableUpdateCompanionBuilder,
    (
      FormacaoEntity,
      BaseReferences<_$AppDatabase, $FormacoesTable, FormacaoEntity>
    ),
    FormacaoEntity,
    PrefetchHooks Function()> {
  $$FormacoesTableTableManager(_$AppDatabase db, $FormacoesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FormacoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FormacoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FormacoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> nivel = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FormacoesCompanion(
            id: id,
            nome: nome,
            sigla: sigla,
            nivel: nivel,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> nivel = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FormacoesCompanion.insert(
            id: id,
            nome: nome,
            sigla: sigla,
            nivel: nivel,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FormacoesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FormacoesTable,
    FormacaoEntity,
    $$FormacoesTableFilterComposer,
    $$FormacoesTableOrderingComposer,
    $$FormacoesTableAnnotationComposer,
    $$FormacoesTableCreateCompanionBuilder,
    $$FormacoesTableUpdateCompanionBuilder,
    (
      FormacaoEntity,
      BaseReferences<_$AppDatabase, $FormacoesTable, FormacaoEntity>
    ),
    FormacaoEntity,
    PrefetchHooks Function()>;
typedef $$LaboratoriosTableCreateCompanionBuilder = LaboratoriosCompanion
    Function({
  required String id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> cnpj,
  Value<String?> municipio,
  Value<String?> uf,
  Value<String?> tipo,
  Value<bool?> ativo,
  Value<int> rowid,
});
typedef $$LaboratoriosTableUpdateCompanionBuilder = LaboratoriosCompanion
    Function({
  Value<String> id,
  Value<String?> nome,
  Value<String?> sigla,
  Value<String?> cnpj,
  Value<String?> municipio,
  Value<String?> uf,
  Value<String?> tipo,
  Value<bool?> ativo,
  Value<int> rowid,
});

final class $$LaboratoriosTableReferences extends BaseReferences<_$AppDatabase,
    $LaboratoriosTable, LaboratorioEntity> {
  $$LaboratoriosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AmostrasColetadasTable,
      List<AmostraColetadaEntity>> _amostrasColetadasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.amostrasColetadas,
          aliasName: $_aliasNameGenerator(
              db.laboratorios.id, db.amostrasColetadas.laboratorioId));

  $$AmostrasColetadasTableProcessedTableManager get amostrasColetadasRefs {
    final manager = $$AmostrasColetadasTableTableManager(
            $_db, $_db.amostrasColetadas)
        .filter(
            (f) => f.laboratorioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_amostrasColetadasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LaboratoriosTableFilterComposer
    extends Composer<_$AppDatabase, $LaboratoriosTable> {
  $$LaboratoriosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cnpj => $composableBuilder(
      column: $table.cnpj, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));

  Expression<bool> amostrasColetadasRefs(
      Expression<bool> Function($$AmostrasColetadasTableFilterComposer f) f) {
    final $$AmostrasColetadasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.amostrasColetadas,
        getReferencedColumn: (t) => t.laboratorioId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AmostrasColetadasTableFilterComposer(
              $db: $db,
              $table: $db.amostrasColetadas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LaboratoriosTableOrderingComposer
    extends Composer<_$AppDatabase, $LaboratoriosTable> {
  $$LaboratoriosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cnpj => $composableBuilder(
      column: $table.cnpj, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));
}

class $$LaboratoriosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LaboratoriosTable> {
  $$LaboratoriosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get cnpj =>
      $composableBuilder(column: $table.cnpj, builder: (column) => column);

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  Expression<T> amostrasColetadasRefs<T extends Object>(
      Expression<T> Function($$AmostrasColetadasTableAnnotationComposer a) f) {
    final $$AmostrasColetadasTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.amostrasColetadas,
            getReferencedColumn: (t) => t.laboratorioId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AmostrasColetadasTableAnnotationComposer(
                  $db: $db,
                  $table: $db.amostrasColetadas,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$LaboratoriosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LaboratoriosTable,
    LaboratorioEntity,
    $$LaboratoriosTableFilterComposer,
    $$LaboratoriosTableOrderingComposer,
    $$LaboratoriosTableAnnotationComposer,
    $$LaboratoriosTableCreateCompanionBuilder,
    $$LaboratoriosTableUpdateCompanionBuilder,
    (LaboratorioEntity, $$LaboratoriosTableReferences),
    LaboratorioEntity,
    PrefetchHooks Function({bool amostrasColetadasRefs})> {
  $$LaboratoriosTableTableManager(_$AppDatabase db, $LaboratoriosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LaboratoriosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LaboratoriosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LaboratoriosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> cnpj = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> tipo = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LaboratoriosCompanion(
            id: id,
            nome: nome,
            sigla: sigla,
            cnpj: cnpj,
            municipio: municipio,
            uf: uf,
            tipo: tipo,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nome = const Value.absent(),
            Value<String?> sigla = const Value.absent(),
            Value<String?> cnpj = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> tipo = const Value.absent(),
            Value<bool?> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LaboratoriosCompanion.insert(
            id: id,
            nome: nome,
            sigla: sigla,
            cnpj: cnpj,
            municipio: municipio,
            uf: uf,
            tipo: tipo,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LaboratoriosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({amostrasColetadasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (amostrasColetadasRefs) db.amostrasColetadas
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (amostrasColetadasRefs)
                    await $_getPrefetchedData<LaboratorioEntity,
                            $LaboratoriosTable, AmostraColetadaEntity>(
                        currentTable: table,
                        referencedTable: $$LaboratoriosTableReferences
                            ._amostrasColetadasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LaboratoriosTableReferences(db, table, p0)
                                .amostrasColetadasRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.laboratorioId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LaboratoriosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LaboratoriosTable,
    LaboratorioEntity,
    $$LaboratoriosTableFilterComposer,
    $$LaboratoriosTableOrderingComposer,
    $$LaboratoriosTableAnnotationComposer,
    $$LaboratoriosTableCreateCompanionBuilder,
    $$LaboratoriosTableUpdateCompanionBuilder,
    (LaboratorioEntity, $$LaboratoriosTableReferences),
    LaboratorioEntity,
    PrefetchHooks Function({bool amostrasColetadasRefs})>;
typedef $$EstadosTableCreateCompanionBuilder = EstadosCompanion Function({
  required String id,
  required String sigla,
  required String nome,
  Value<int> rowid,
});
typedef $$EstadosTableUpdateCompanionBuilder = EstadosCompanion Function({
  Value<String> id,
  Value<String> sigla,
  Value<String> nome,
  Value<int> rowid,
});

final class $$EstadosTableReferences
    extends BaseReferences<_$AppDatabase, $EstadosTable, EstadoEntity> {
  $$EstadosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MunicipiosTable, List<MunicipioEntity>>
      _municipiosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.municipios,
          aliasName: $_aliasNameGenerator(db.estados.id, db.municipios.ufId));

  $$MunicipiosTableProcessedTableManager get municipiosRefs {
    final manager = $$MunicipiosTableTableManager($_db, $_db.municipios)
        .filter((f) => f.ufId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_municipiosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ProdutoresTable, List<ProdutorEntity>>
      _produtoresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.produtores,
          aliasName: $_aliasNameGenerator(db.estados.id, db.produtores.ufId));

  $$ProdutoresTableProcessedTableManager get produtoresRefs {
    final manager = $$ProdutoresTableTableManager($_db, $_db.produtores)
        .filter((f) => f.ufId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_produtoresRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PropriedadesTable, List<PropriedadeEntity>>
      _propriedadesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.propriedades,
          aliasName: $_aliasNameGenerator(db.estados.id, db.propriedades.ufId));

  $$PropriedadesTableProcessedTableManager get propriedadesRefs {
    final manager = $$PropriedadesTableTableManager($_db, $_db.propriedades)
        .filter((f) => f.ufId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propriedadesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EstadosTableFilterComposer
    extends Composer<_$AppDatabase, $EstadosTable> {
  $$EstadosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  Expression<bool> municipiosRefs(
      Expression<bool> Function($$MunicipiosTableFilterComposer f) f) {
    final $$MunicipiosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableFilterComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> produtoresRefs(
      Expression<bool> Function($$ProdutoresTableFilterComposer f) f) {
    final $$ProdutoresTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableFilterComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> propriedadesRefs(
      Expression<bool> Function($$PropriedadesTableFilterComposer f) f) {
    final $$PropriedadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableFilterComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EstadosTableOrderingComposer
    extends Composer<_$AppDatabase, $EstadosTable> {
  $$EstadosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));
}

class $$EstadosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EstadosTable> {
  $$EstadosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  Expression<T> municipiosRefs<T extends Object>(
      Expression<T> Function($$MunicipiosTableAnnotationComposer a) f) {
    final $$MunicipiosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableAnnotationComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> produtoresRefs<T extends Object>(
      Expression<T> Function($$ProdutoresTableAnnotationComposer a) f) {
    final $$ProdutoresTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableAnnotationComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> propriedadesRefs<T extends Object>(
      Expression<T> Function($$PropriedadesTableAnnotationComposer a) f) {
    final $$PropriedadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.ufId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableAnnotationComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EstadosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EstadosTable,
    EstadoEntity,
    $$EstadosTableFilterComposer,
    $$EstadosTableOrderingComposer,
    $$EstadosTableAnnotationComposer,
    $$EstadosTableCreateCompanionBuilder,
    $$EstadosTableUpdateCompanionBuilder,
    (EstadoEntity, $$EstadosTableReferences),
    EstadoEntity,
    PrefetchHooks Function(
        {bool municipiosRefs, bool produtoresRefs, bool propriedadesRefs})> {
  $$EstadosTableTableManager(_$AppDatabase db, $EstadosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EstadosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EstadosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EstadosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> sigla = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EstadosCompanion(
            id: id,
            sigla: sigla,
            nome: nome,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String sigla,
            required String nome,
            Value<int> rowid = const Value.absent(),
          }) =>
              EstadosCompanion.insert(
            id: id,
            sigla: sigla,
            nome: nome,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$EstadosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {municipiosRefs = false,
              produtoresRefs = false,
              propriedadesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (municipiosRefs) db.municipios,
                if (produtoresRefs) db.produtores,
                if (propriedadesRefs) db.propriedades
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (municipiosRefs)
                    await $_getPrefetchedData<EstadoEntity, $EstadosTable,
                            MunicipioEntity>(
                        currentTable: table,
                        referencedTable:
                            $$EstadosTableReferences._municipiosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EstadosTableReferences(db, table, p0)
                                .municipiosRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.ufId == item.id),
                        typedResults: items),
                  if (produtoresRefs)
                    await $_getPrefetchedData<EstadoEntity, $EstadosTable,
                            ProdutorEntity>(
                        currentTable: table,
                        referencedTable:
                            $$EstadosTableReferences._produtoresRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EstadosTableReferences(db, table, p0)
                                .produtoresRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.ufId == item.id),
                        typedResults: items),
                  if (propriedadesRefs)
                    await $_getPrefetchedData<EstadoEntity, $EstadosTable,
                            PropriedadeEntity>(
                        currentTable: table,
                        referencedTable:
                            $$EstadosTableReferences._propriedadesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EstadosTableReferences(db, table, p0)
                                .propriedadesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) =>
                                referencedItems.where((e) => e.ufId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EstadosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EstadosTable,
    EstadoEntity,
    $$EstadosTableFilterComposer,
    $$EstadosTableOrderingComposer,
    $$EstadosTableAnnotationComposer,
    $$EstadosTableCreateCompanionBuilder,
    $$EstadosTableUpdateCompanionBuilder,
    (EstadoEntity, $$EstadosTableReferences),
    EstadoEntity,
    PrefetchHooks Function(
        {bool municipiosRefs, bool produtoresRefs, bool propriedadesRefs})>;
typedef $$MunicipiosTableCreateCompanionBuilder = MunicipiosCompanion Function({
  required String id,
  required String nome,
  required String ufId,
  Value<int> rowid,
});
typedef $$MunicipiosTableUpdateCompanionBuilder = MunicipiosCompanion Function({
  Value<String> id,
  Value<String> nome,
  Value<String> ufId,
  Value<int> rowid,
});

final class $$MunicipiosTableReferences
    extends BaseReferences<_$AppDatabase, $MunicipiosTable, MunicipioEntity> {
  $$MunicipiosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EstadosTable _ufIdTable(_$AppDatabase db) => db.estados
      .createAlias($_aliasNameGenerator(db.municipios.ufId, db.estados.id));

  $$EstadosTableProcessedTableManager get ufId {
    final $_column = $_itemColumn<String>('uf_id')!;

    final manager = $$EstadosTableTableManager($_db, $_db.estados)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ufIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ProdutoresTable, List<ProdutorEntity>>
      _produtoresRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.produtores,
              aliasName: $_aliasNameGenerator(
                  db.municipios.id, db.produtores.municipioId));

  $$ProdutoresTableProcessedTableManager get produtoresRefs {
    final manager = $$ProdutoresTableTableManager($_db, $_db.produtores)
        .filter((f) => f.municipioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_produtoresRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PropriedadesTable, List<PropriedadeEntity>>
      _propriedadesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.propriedades,
              aliasName: $_aliasNameGenerator(
                  db.municipios.id, db.propriedades.municipioId));

  $$PropriedadesTableProcessedTableManager get propriedadesRefs {
    final manager = $$PropriedadesTableTableManager($_db, $_db.propriedades)
        .filter((f) => f.municipioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propriedadesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MunicipiosTableFilterComposer
    extends Composer<_$AppDatabase, $MunicipiosTable> {
  $$MunicipiosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  $$EstadosTableFilterComposer get ufId {
    final $$EstadosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableFilterComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> produtoresRefs(
      Expression<bool> Function($$ProdutoresTableFilterComposer f) f) {
    final $$ProdutoresTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.municipioId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableFilterComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> propriedadesRefs(
      Expression<bool> Function($$PropriedadesTableFilterComposer f) f) {
    final $$PropriedadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.municipioId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableFilterComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MunicipiosTableOrderingComposer
    extends Composer<_$AppDatabase, $MunicipiosTable> {
  $$MunicipiosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  $$EstadosTableOrderingComposer get ufId {
    final $$EstadosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableOrderingComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MunicipiosTableAnnotationComposer
    extends Composer<_$AppDatabase, $MunicipiosTable> {
  $$MunicipiosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  $$EstadosTableAnnotationComposer get ufId {
    final $$EstadosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableAnnotationComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> produtoresRefs<T extends Object>(
      Expression<T> Function($$ProdutoresTableAnnotationComposer a) f) {
    final $$ProdutoresTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.municipioId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableAnnotationComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> propriedadesRefs<T extends Object>(
      Expression<T> Function($$PropriedadesTableAnnotationComposer a) f) {
    final $$PropriedadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.municipioId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableAnnotationComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MunicipiosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MunicipiosTable,
    MunicipioEntity,
    $$MunicipiosTableFilterComposer,
    $$MunicipiosTableOrderingComposer,
    $$MunicipiosTableAnnotationComposer,
    $$MunicipiosTableCreateCompanionBuilder,
    $$MunicipiosTableUpdateCompanionBuilder,
    (MunicipioEntity, $$MunicipiosTableReferences),
    MunicipioEntity,
    PrefetchHooks Function(
        {bool ufId, bool produtoresRefs, bool propriedadesRefs})> {
  $$MunicipiosTableTableManager(_$AppDatabase db, $MunicipiosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MunicipiosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MunicipiosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MunicipiosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String> ufId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MunicipiosCompanion(
            id: id,
            nome: nome,
            ufId: ufId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String nome,
            required String ufId,
            Value<int> rowid = const Value.absent(),
          }) =>
              MunicipiosCompanion.insert(
            id: id,
            nome: nome,
            ufId: ufId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MunicipiosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ufId = false,
              produtoresRefs = false,
              propriedadesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (produtoresRefs) db.produtores,
                if (propriedadesRefs) db.propriedades
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (ufId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ufId,
                    referencedTable: $$MunicipiosTableReferences._ufIdTable(db),
                    referencedColumn:
                        $$MunicipiosTableReferences._ufIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (produtoresRefs)
                    await $_getPrefetchedData<MunicipioEntity, $MunicipiosTable,
                            ProdutorEntity>(
                        currentTable: table,
                        referencedTable: $$MunicipiosTableReferences
                            ._produtoresRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MunicipiosTableReferences(db, table, p0)
                                .produtoresRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.municipioId == item.id),
                        typedResults: items),
                  if (propriedadesRefs)
                    await $_getPrefetchedData<MunicipioEntity, $MunicipiosTable,
                            PropriedadeEntity>(
                        currentTable: table,
                        referencedTable: $$MunicipiosTableReferences
                            ._propriedadesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MunicipiosTableReferences(db, table, p0)
                                .propriedadesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.municipioId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MunicipiosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MunicipiosTable,
    MunicipioEntity,
    $$MunicipiosTableFilterComposer,
    $$MunicipiosTableOrderingComposer,
    $$MunicipiosTableAnnotationComposer,
    $$MunicipiosTableCreateCompanionBuilder,
    $$MunicipiosTableUpdateCompanionBuilder,
    (MunicipioEntity, $$MunicipiosTableReferences),
    MunicipioEntity,
    PrefetchHooks Function(
        {bool ufId, bool produtoresRefs, bool propriedadesRefs})>;
typedef $$ProdutoresTableCreateCompanionBuilder = ProdutoresCompanion Function({
  required String id,
  required String nome,
  Value<String?> nCadastro,
  required String cpfCnpj,
  Value<String?> rgIe,
  Value<String?> telefone,
  Value<String?> email,
  Value<String?> cep,
  Value<String?> endereco,
  Value<String?> bairro,
  Value<String?> ufId,
  Value<String?> municipioId,
  Value<String?> uf,
  Value<String?> municipio,
  Value<bool> ativo,
  Value<int> rowid,
});
typedef $$ProdutoresTableUpdateCompanionBuilder = ProdutoresCompanion Function({
  Value<String> id,
  Value<String> nome,
  Value<String?> nCadastro,
  Value<String> cpfCnpj,
  Value<String?> rgIe,
  Value<String?> telefone,
  Value<String?> email,
  Value<String?> cep,
  Value<String?> endereco,
  Value<String?> bairro,
  Value<String?> ufId,
  Value<String?> municipioId,
  Value<String?> uf,
  Value<String?> municipio,
  Value<bool> ativo,
  Value<int> rowid,
});

final class $$ProdutoresTableReferences
    extends BaseReferences<_$AppDatabase, $ProdutoresTable, ProdutorEntity> {
  $$ProdutoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EstadosTable _ufIdTable(_$AppDatabase db) => db.estados
      .createAlias($_aliasNameGenerator(db.produtores.ufId, db.estados.id));

  $$EstadosTableProcessedTableManager? get ufId {
    final $_column = $_itemColumn<String>('uf_id');
    if ($_column == null) return null;
    final manager = $$EstadosTableTableManager($_db, $_db.estados)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ufIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $MunicipiosTable _municipioIdTable(_$AppDatabase db) =>
      db.municipios.createAlias(
          $_aliasNameGenerator(db.produtores.municipioId, db.municipios.id));

  $$MunicipiosTableProcessedTableManager? get municipioId {
    final $_column = $_itemColumn<String>('municipio_id');
    if ($_column == null) return null;
    final manager = $$MunicipiosTableTableManager($_db, $_db.municipios)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_municipioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PropriedadesTable, List<PropriedadeEntity>>
      _propriedadesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.propriedades,
              aliasName: $_aliasNameGenerator(
                  db.produtores.id, db.propriedades.idProprietario));

  $$PropriedadesTableProcessedTableManager get propriedadesRefs {
    final manager = $$PropriedadesTableTableManager($_db, $_db.propriedades)
        .filter(
            (f) => f.idProprietario.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propriedadesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ProdutoresTableFilterComposer
    extends Composer<_$AppDatabase, $ProdutoresTable> {
  $$ProdutoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nCadastro => $composableBuilder(
      column: $table.nCadastro, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cpfCnpj => $composableBuilder(
      column: $table.cpfCnpj, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rgIe => $composableBuilder(
      column: $table.rgIe, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cep => $composableBuilder(
      column: $table.cep, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endereco => $composableBuilder(
      column: $table.endereco, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bairro => $composableBuilder(
      column: $table.bairro, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));

  $$EstadosTableFilterComposer get ufId {
    final $$EstadosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableFilterComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MunicipiosTableFilterComposer get municipioId {
    final $$MunicipiosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableFilterComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> propriedadesRefs(
      Expression<bool> Function($$PropriedadesTableFilterComposer f) f) {
    final $$PropriedadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.idProprietario,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableFilterComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProdutoresTableOrderingComposer
    extends Composer<_$AppDatabase, $ProdutoresTable> {
  $$ProdutoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nCadastro => $composableBuilder(
      column: $table.nCadastro, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cpfCnpj => $composableBuilder(
      column: $table.cpfCnpj, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rgIe => $composableBuilder(
      column: $table.rgIe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cep => $composableBuilder(
      column: $table.cep, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endereco => $composableBuilder(
      column: $table.endereco, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bairro => $composableBuilder(
      column: $table.bairro, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));

  $$EstadosTableOrderingComposer get ufId {
    final $$EstadosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableOrderingComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MunicipiosTableOrderingComposer get municipioId {
    final $$MunicipiosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableOrderingComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProdutoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProdutoresTable> {
  $$ProdutoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get nCadastro =>
      $composableBuilder(column: $table.nCadastro, builder: (column) => column);

  GeneratedColumn<String> get cpfCnpj =>
      $composableBuilder(column: $table.cpfCnpj, builder: (column) => column);

  GeneratedColumn<String> get rgIe =>
      $composableBuilder(column: $table.rgIe, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get cep =>
      $composableBuilder(column: $table.cep, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  $$EstadosTableAnnotationComposer get ufId {
    final $$EstadosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableAnnotationComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MunicipiosTableAnnotationComposer get municipioId {
    final $$MunicipiosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableAnnotationComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> propriedadesRefs<T extends Object>(
      Expression<T> Function($$PropriedadesTableAnnotationComposer a) f) {
    final $$PropriedadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.idProprietario,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableAnnotationComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProdutoresTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProdutoresTable,
    ProdutorEntity,
    $$ProdutoresTableFilterComposer,
    $$ProdutoresTableOrderingComposer,
    $$ProdutoresTableAnnotationComposer,
    $$ProdutoresTableCreateCompanionBuilder,
    $$ProdutoresTableUpdateCompanionBuilder,
    (ProdutorEntity, $$ProdutoresTableReferences),
    ProdutorEntity,
    PrefetchHooks Function(
        {bool ufId, bool municipioId, bool propriedadesRefs})> {
  $$ProdutoresTableTableManager(_$AppDatabase db, $ProdutoresTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProdutoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProdutoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProdutoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String?> nCadastro = const Value.absent(),
            Value<String> cpfCnpj = const Value.absent(),
            Value<String?> rgIe = const Value.absent(),
            Value<String?> telefone = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> cep = const Value.absent(),
            Value<String?> endereco = const Value.absent(),
            Value<String?> bairro = const Value.absent(),
            Value<String?> ufId = const Value.absent(),
            Value<String?> municipioId = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<bool> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProdutoresCompanion(
            id: id,
            nome: nome,
            nCadastro: nCadastro,
            cpfCnpj: cpfCnpj,
            rgIe: rgIe,
            telefone: telefone,
            email: email,
            cep: cep,
            endereco: endereco,
            bairro: bairro,
            ufId: ufId,
            municipioId: municipioId,
            uf: uf,
            municipio: municipio,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String nome,
            Value<String?> nCadastro = const Value.absent(),
            required String cpfCnpj,
            Value<String?> rgIe = const Value.absent(),
            Value<String?> telefone = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> cep = const Value.absent(),
            Value<String?> endereco = const Value.absent(),
            Value<String?> bairro = const Value.absent(),
            Value<String?> ufId = const Value.absent(),
            Value<String?> municipioId = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<bool> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProdutoresCompanion.insert(
            id: id,
            nome: nome,
            nCadastro: nCadastro,
            cpfCnpj: cpfCnpj,
            rgIe: rgIe,
            telefone: telefone,
            email: email,
            cep: cep,
            endereco: endereco,
            bairro: bairro,
            ufId: ufId,
            municipioId: municipioId,
            uf: uf,
            municipio: municipio,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProdutoresTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ufId = false, municipioId = false, propriedadesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (propriedadesRefs) db.propriedades],
              addJoins: <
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
                      dynamic>>(state) {
                if (ufId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ufId,
                    referencedTable: $$ProdutoresTableReferences._ufIdTable(db),
                    referencedColumn:
                        $$ProdutoresTableReferences._ufIdTable(db).id,
                  ) as T;
                }
                if (municipioId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.municipioId,
                    referencedTable:
                        $$ProdutoresTableReferences._municipioIdTable(db),
                    referencedColumn:
                        $$ProdutoresTableReferences._municipioIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (propriedadesRefs)
                    await $_getPrefetchedData<ProdutorEntity, $ProdutoresTable,
                            PropriedadeEntity>(
                        currentTable: table,
                        referencedTable: $$ProdutoresTableReferences
                            ._propriedadesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProdutoresTableReferences(db, table, p0)
                                .propriedadesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.idProprietario == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ProdutoresTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProdutoresTable,
    ProdutorEntity,
    $$ProdutoresTableFilterComposer,
    $$ProdutoresTableOrderingComposer,
    $$ProdutoresTableAnnotationComposer,
    $$ProdutoresTableCreateCompanionBuilder,
    $$ProdutoresTableUpdateCompanionBuilder,
    (ProdutorEntity, $$ProdutoresTableReferences),
    ProdutorEntity,
    PrefetchHooks Function(
        {bool ufId, bool municipioId, bool propriedadesRefs})>;
typedef $$PropriedadesTableCreateCompanionBuilder = PropriedadesCompanion
    Function({
  required String id,
  Value<String?> nCadastro,
  Value<String?> cpfCnpj,
  Value<String?> rgIe,
  required String nome,
  Value<String?> cep,
  Value<String?> endereco,
  Value<String?> bairro,
  Value<String?> municipioId,
  Value<String?> municipio,
  Value<String?> ufId,
  Value<String?> uf,
  Value<double?> areaTotal,
  Value<String?> destinoProducao,
  Value<String?> idProprietario,
  Value<String?> classificacao,
  Value<String?> producaoFamiliar,
  required double latitude,
  required double longitude,
  Value<int> rowid,
});
typedef $$PropriedadesTableUpdateCompanionBuilder = PropriedadesCompanion
    Function({
  Value<String> id,
  Value<String?> nCadastro,
  Value<String?> cpfCnpj,
  Value<String?> rgIe,
  Value<String> nome,
  Value<String?> cep,
  Value<String?> endereco,
  Value<String?> bairro,
  Value<String?> municipioId,
  Value<String?> municipio,
  Value<String?> ufId,
  Value<String?> uf,
  Value<double?> areaTotal,
  Value<String?> destinoProducao,
  Value<String?> idProprietario,
  Value<String?> classificacao,
  Value<String?> producaoFamiliar,
  Value<double> latitude,
  Value<double> longitude,
  Value<int> rowid,
});

final class $$PropriedadesTableReferences extends BaseReferences<_$AppDatabase,
    $PropriedadesTable, PropriedadeEntity> {
  $$PropriedadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MunicipiosTable _municipioIdTable(_$AppDatabase db) =>
      db.municipios.createAlias(
          $_aliasNameGenerator(db.propriedades.municipioId, db.municipios.id));

  $$MunicipiosTableProcessedTableManager? get municipioId {
    final $_column = $_itemColumn<String>('municipio_id');
    if ($_column == null) return null;
    final manager = $$MunicipiosTableTableManager($_db, $_db.municipios)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_municipioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $EstadosTable _ufIdTable(_$AppDatabase db) => db.estados
      .createAlias($_aliasNameGenerator(db.propriedades.ufId, db.estados.id));

  $$EstadosTableProcessedTableManager? get ufId {
    final $_column = $_itemColumn<String>('uf_id');
    if ($_column == null) return null;
    final manager = $$EstadosTableTableManager($_db, $_db.estados)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ufIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ProdutoresTable _idProprietarioTable(_$AppDatabase db) =>
      db.produtores.createAlias($_aliasNameGenerator(
          db.propriedades.idProprietario, db.produtores.id));

  $$ProdutoresTableProcessedTableManager? get idProprietario {
    final $_column = $_itemColumn<String>('id_proprietario');
    if ($_column == null) return null;
    final manager = $$ProdutoresTableTableManager($_db, $_db.produtores)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idProprietarioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$InspecoesTable, List<InspecaoEntity>>
      _inspecoesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.inspecoes,
              aliasName: $_aliasNameGenerator(
                  db.propriedades.id, db.inspecoes.propriedadeId));

  $$InspecoesTableProcessedTableManager get inspecoesRefs {
    final manager = $$InspecoesTableTableManager($_db, $_db.inspecoes).filter(
        (f) => f.propriedadeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_inspecoesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PropriedadesTableFilterComposer
    extends Composer<_$AppDatabase, $PropriedadesTable> {
  $$PropriedadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nCadastro => $composableBuilder(
      column: $table.nCadastro, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cpfCnpj => $composableBuilder(
      column: $table.cpfCnpj, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rgIe => $composableBuilder(
      column: $table.rgIe, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cep => $composableBuilder(
      column: $table.cep, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endereco => $composableBuilder(
      column: $table.endereco, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bairro => $composableBuilder(
      column: $table.bairro, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get areaTotal => $composableBuilder(
      column: $table.areaTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get destinoProducao => $composableBuilder(
      column: $table.destinoProducao,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get classificacao => $composableBuilder(
      column: $table.classificacao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get producaoFamiliar => $composableBuilder(
      column: $table.producaoFamiliar,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  $$MunicipiosTableFilterComposer get municipioId {
    final $$MunicipiosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableFilterComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EstadosTableFilterComposer get ufId {
    final $$EstadosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableFilterComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProdutoresTableFilterComposer get idProprietario {
    final $$ProdutoresTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idProprietario,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableFilterComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> inspecoesRefs(
      Expression<bool> Function($$InspecoesTableFilterComposer f) f) {
    final $$InspecoesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.inspecoes,
        getReferencedColumn: (t) => t.propriedadeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecoesTableFilterComposer(
              $db: $db,
              $table: $db.inspecoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PropriedadesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropriedadesTable> {
  $$PropriedadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nCadastro => $composableBuilder(
      column: $table.nCadastro, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cpfCnpj => $composableBuilder(
      column: $table.cpfCnpj, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rgIe => $composableBuilder(
      column: $table.rgIe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cep => $composableBuilder(
      column: $table.cep, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endereco => $composableBuilder(
      column: $table.endereco, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bairro => $composableBuilder(
      column: $table.bairro, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get municipio => $composableBuilder(
      column: $table.municipio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uf => $composableBuilder(
      column: $table.uf, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get areaTotal => $composableBuilder(
      column: $table.areaTotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get destinoProducao => $composableBuilder(
      column: $table.destinoProducao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get classificacao => $composableBuilder(
      column: $table.classificacao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get producaoFamiliar => $composableBuilder(
      column: $table.producaoFamiliar,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  $$MunicipiosTableOrderingComposer get municipioId {
    final $$MunicipiosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableOrderingComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EstadosTableOrderingComposer get ufId {
    final $$EstadosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableOrderingComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProdutoresTableOrderingComposer get idProprietario {
    final $$ProdutoresTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idProprietario,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableOrderingComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PropriedadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropriedadesTable> {
  $$PropriedadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nCadastro =>
      $composableBuilder(column: $table.nCadastro, builder: (column) => column);

  GeneratedColumn<String> get cpfCnpj =>
      $composableBuilder(column: $table.cpfCnpj, builder: (column) => column);

  GeneratedColumn<String> get rgIe =>
      $composableBuilder(column: $table.rgIe, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get cep =>
      $composableBuilder(column: $table.cep, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<double> get areaTotal =>
      $composableBuilder(column: $table.areaTotal, builder: (column) => column);

  GeneratedColumn<String> get destinoProducao => $composableBuilder(
      column: $table.destinoProducao, builder: (column) => column);

  GeneratedColumn<String> get classificacao => $composableBuilder(
      column: $table.classificacao, builder: (column) => column);

  GeneratedColumn<String> get producaoFamiliar => $composableBuilder(
      column: $table.producaoFamiliar, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  $$MunicipiosTableAnnotationComposer get municipioId {
    final $$MunicipiosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.municipioId,
        referencedTable: $db.municipios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MunicipiosTableAnnotationComposer(
              $db: $db,
              $table: $db.municipios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EstadosTableAnnotationComposer get ufId {
    final $$EstadosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ufId,
        referencedTable: $db.estados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EstadosTableAnnotationComposer(
              $db: $db,
              $table: $db.estados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProdutoresTableAnnotationComposer get idProprietario {
    final $$ProdutoresTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idProprietario,
        referencedTable: $db.produtores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProdutoresTableAnnotationComposer(
              $db: $db,
              $table: $db.produtores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> inspecoesRefs<T extends Object>(
      Expression<T> Function($$InspecoesTableAnnotationComposer a) f) {
    final $$InspecoesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.inspecoes,
        getReferencedColumn: (t) => t.propriedadeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecoesTableAnnotationComposer(
              $db: $db,
              $table: $db.inspecoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PropriedadesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PropriedadesTable,
    PropriedadeEntity,
    $$PropriedadesTableFilterComposer,
    $$PropriedadesTableOrderingComposer,
    $$PropriedadesTableAnnotationComposer,
    $$PropriedadesTableCreateCompanionBuilder,
    $$PropriedadesTableUpdateCompanionBuilder,
    (PropriedadeEntity, $$PropriedadesTableReferences),
    PropriedadeEntity,
    PrefetchHooks Function(
        {bool municipioId,
        bool ufId,
        bool idProprietario,
        bool inspecoesRefs})> {
  $$PropriedadesTableTableManager(_$AppDatabase db, $PropriedadesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropriedadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropriedadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropriedadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> nCadastro = const Value.absent(),
            Value<String?> cpfCnpj = const Value.absent(),
            Value<String?> rgIe = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String?> cep = const Value.absent(),
            Value<String?> endereco = const Value.absent(),
            Value<String?> bairro = const Value.absent(),
            Value<String?> municipioId = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> ufId = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<double?> areaTotal = const Value.absent(),
            Value<String?> destinoProducao = const Value.absent(),
            Value<String?> idProprietario = const Value.absent(),
            Value<String?> classificacao = const Value.absent(),
            Value<String?> producaoFamiliar = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PropriedadesCompanion(
            id: id,
            nCadastro: nCadastro,
            cpfCnpj: cpfCnpj,
            rgIe: rgIe,
            nome: nome,
            cep: cep,
            endereco: endereco,
            bairro: bairro,
            municipioId: municipioId,
            municipio: municipio,
            ufId: ufId,
            uf: uf,
            areaTotal: areaTotal,
            destinoProducao: destinoProducao,
            idProprietario: idProprietario,
            classificacao: classificacao,
            producaoFamiliar: producaoFamiliar,
            latitude: latitude,
            longitude: longitude,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> nCadastro = const Value.absent(),
            Value<String?> cpfCnpj = const Value.absent(),
            Value<String?> rgIe = const Value.absent(),
            required String nome,
            Value<String?> cep = const Value.absent(),
            Value<String?> endereco = const Value.absent(),
            Value<String?> bairro = const Value.absent(),
            Value<String?> municipioId = const Value.absent(),
            Value<String?> municipio = const Value.absent(),
            Value<String?> ufId = const Value.absent(),
            Value<String?> uf = const Value.absent(),
            Value<double?> areaTotal = const Value.absent(),
            Value<String?> destinoProducao = const Value.absent(),
            Value<String?> idProprietario = const Value.absent(),
            Value<String?> classificacao = const Value.absent(),
            Value<String?> producaoFamiliar = const Value.absent(),
            required double latitude,
            required double longitude,
            Value<int> rowid = const Value.absent(),
          }) =>
              PropriedadesCompanion.insert(
            id: id,
            nCadastro: nCadastro,
            cpfCnpj: cpfCnpj,
            rgIe: rgIe,
            nome: nome,
            cep: cep,
            endereco: endereco,
            bairro: bairro,
            municipioId: municipioId,
            municipio: municipio,
            ufId: ufId,
            uf: uf,
            areaTotal: areaTotal,
            destinoProducao: destinoProducao,
            idProprietario: idProprietario,
            classificacao: classificacao,
            producaoFamiliar: producaoFamiliar,
            latitude: latitude,
            longitude: longitude,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PropriedadesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {municipioId = false,
              ufId = false,
              idProprietario = false,
              inspecoesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (inspecoesRefs) db.inspecoes],
              addJoins: <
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
                      dynamic>>(state) {
                if (municipioId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.municipioId,
                    referencedTable:
                        $$PropriedadesTableReferences._municipioIdTable(db),
                    referencedColumn:
                        $$PropriedadesTableReferences._municipioIdTable(db).id,
                  ) as T;
                }
                if (ufId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ufId,
                    referencedTable:
                        $$PropriedadesTableReferences._ufIdTable(db),
                    referencedColumn:
                        $$PropriedadesTableReferences._ufIdTable(db).id,
                  ) as T;
                }
                if (idProprietario) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idProprietario,
                    referencedTable:
                        $$PropriedadesTableReferences._idProprietarioTable(db),
                    referencedColumn: $$PropriedadesTableReferences
                        ._idProprietarioTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inspecoesRefs)
                    await $_getPrefetchedData<PropriedadeEntity,
                            $PropriedadesTable, InspecaoEntity>(
                        currentTable: table,
                        referencedTable: $$PropriedadesTableReferences
                            ._inspecoesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PropriedadesTableReferences(db, table, p0)
                                .inspecoesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.propriedadeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PropriedadesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PropriedadesTable,
    PropriedadeEntity,
    $$PropriedadesTableFilterComposer,
    $$PropriedadesTableOrderingComposer,
    $$PropriedadesTableAnnotationComposer,
    $$PropriedadesTableCreateCompanionBuilder,
    $$PropriedadesTableUpdateCompanionBuilder,
    (PropriedadeEntity, $$PropriedadesTableReferences),
    PropriedadeEntity,
    PrefetchHooks Function(
        {bool municipioId,
        bool ufId,
        bool idProprietario,
        bool inspecoesRefs})>;
typedef $$InspecoesTableCreateCompanionBuilder = InspecoesCompanion Function({
  required String id,
  Value<String?> propriedadeId,
  Value<String?> usuarioId,
  Value<String?> auxiliarId,
  required DateTime dataInspecao,
  Value<String?> termoInspecao,
  Value<bool> termoManual,
  Value<String?> termoColeta,
  Value<bool> termoColetaManual,
  Value<String> status,
  Value<String> statusHomologacao,
  Value<String?> idUsuario,
  Value<String?> idOrgao,
  Value<int> rowid,
});
typedef $$InspecoesTableUpdateCompanionBuilder = InspecoesCompanion Function({
  Value<String> id,
  Value<String?> propriedadeId,
  Value<String?> usuarioId,
  Value<String?> auxiliarId,
  Value<DateTime> dataInspecao,
  Value<String?> termoInspecao,
  Value<bool> termoManual,
  Value<String?> termoColeta,
  Value<bool> termoColetaManual,
  Value<String> status,
  Value<String> statusHomologacao,
  Value<String?> idUsuario,
  Value<String?> idOrgao,
  Value<int> rowid,
});

final class $$InspecoesTableReferences
    extends BaseReferences<_$AppDatabase, $InspecoesTable, InspecaoEntity> {
  $$InspecoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropriedadesTable _propriedadeIdTable(_$AppDatabase db) =>
      db.propriedades.createAlias(
          $_aliasNameGenerator(db.inspecoes.propriedadeId, db.propriedades.id));

  $$PropriedadesTableProcessedTableManager? get propriedadeId {
    final $_column = $_itemColumn<String>('propriedade_id');
    if ($_column == null) return null;
    final manager = $$PropriedadesTableTableManager($_db, $_db.propriedades)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propriedadeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AreasInspecionadasTable,
      List<AreaInspecionadaEntity>> _areasInspecionadasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.areasInspecionadas,
          aliasName: $_aliasNameGenerator(
              db.inspecoes.id, db.areasInspecionadas.inspecaoId));

  $$AreasInspecionadasTableProcessedTableManager get areasInspecionadasRefs {
    final manager = $$AreasInspecionadasTableTableManager(
            $_db, $_db.areasInspecionadas)
        .filter((f) => f.inspecaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_areasInspecionadasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$InspecoesTableFilterComposer
    extends Composer<_$AppDatabase, $InspecoesTable> {
  $$InspecoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get usuarioId => $composableBuilder(
      column: $table.usuarioId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get auxiliarId => $composableBuilder(
      column: $table.auxiliarId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dataInspecao => $composableBuilder(
      column: $table.dataInspecao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get termoInspecao => $composableBuilder(
      column: $table.termoInspecao, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get termoManual => $composableBuilder(
      column: $table.termoManual, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get termoColeta => $composableBuilder(
      column: $table.termoColeta, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get termoColetaManual => $composableBuilder(
      column: $table.termoColetaManual,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idUsuario => $composableBuilder(
      column: $table.idUsuario, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idOrgao => $composableBuilder(
      column: $table.idOrgao, builder: (column) => ColumnFilters(column));

  $$PropriedadesTableFilterComposer get propriedadeId {
    final $$PropriedadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.propriedadeId,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableFilterComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> areasInspecionadasRefs(
      Expression<bool> Function($$AreasInspecionadasTableFilterComposer f) f) {
    final $$AreasInspecionadasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.areasInspecionadas,
        getReferencedColumn: (t) => t.inspecaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasInspecionadasTableFilterComposer(
              $db: $db,
              $table: $db.areasInspecionadas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$InspecoesTableOrderingComposer
    extends Composer<_$AppDatabase, $InspecoesTable> {
  $$InspecoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get usuarioId => $composableBuilder(
      column: $table.usuarioId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get auxiliarId => $composableBuilder(
      column: $table.auxiliarId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dataInspecao => $composableBuilder(
      column: $table.dataInspecao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get termoInspecao => $composableBuilder(
      column: $table.termoInspecao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get termoManual => $composableBuilder(
      column: $table.termoManual, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get termoColeta => $composableBuilder(
      column: $table.termoColeta, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get termoColetaManual => $composableBuilder(
      column: $table.termoColetaManual,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idUsuario => $composableBuilder(
      column: $table.idUsuario, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idOrgao => $composableBuilder(
      column: $table.idOrgao, builder: (column) => ColumnOrderings(column));

  $$PropriedadesTableOrderingComposer get propriedadeId {
    final $$PropriedadesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.propriedadeId,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableOrderingComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InspecoesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspecoesTable> {
  $$InspecoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get usuarioId =>
      $composableBuilder(column: $table.usuarioId, builder: (column) => column);

  GeneratedColumn<String> get auxiliarId => $composableBuilder(
      column: $table.auxiliarId, builder: (column) => column);

  GeneratedColumn<DateTime> get dataInspecao => $composableBuilder(
      column: $table.dataInspecao, builder: (column) => column);

  GeneratedColumn<String> get termoInspecao => $composableBuilder(
      column: $table.termoInspecao, builder: (column) => column);

  GeneratedColumn<bool> get termoManual => $composableBuilder(
      column: $table.termoManual, builder: (column) => column);

  GeneratedColumn<String> get termoColeta => $composableBuilder(
      column: $table.termoColeta, builder: (column) => column);

  GeneratedColumn<bool> get termoColetaManual => $composableBuilder(
      column: $table.termoColetaManual, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idOrgao =>
      $composableBuilder(column: $table.idOrgao, builder: (column) => column);

  $$PropriedadesTableAnnotationComposer get propriedadeId {
    final $$PropriedadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.propriedadeId,
        referencedTable: $db.propriedades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PropriedadesTableAnnotationComposer(
              $db: $db,
              $table: $db.propriedades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> areasInspecionadasRefs<T extends Object>(
      Expression<T> Function($$AreasInspecionadasTableAnnotationComposer a) f) {
    final $$AreasInspecionadasTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.areasInspecionadas,
            getReferencedColumn: (t) => t.inspecaoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AreasInspecionadasTableAnnotationComposer(
                  $db: $db,
                  $table: $db.areasInspecionadas,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$InspecoesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InspecoesTable,
    InspecaoEntity,
    $$InspecoesTableFilterComposer,
    $$InspecoesTableOrderingComposer,
    $$InspecoesTableAnnotationComposer,
    $$InspecoesTableCreateCompanionBuilder,
    $$InspecoesTableUpdateCompanionBuilder,
    (InspecaoEntity, $$InspecoesTableReferences),
    InspecaoEntity,
    PrefetchHooks Function({bool propriedadeId, bool areasInspecionadasRefs})> {
  $$InspecoesTableTableManager(_$AppDatabase db, $InspecoesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspecoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspecoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspecoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> propriedadeId = const Value.absent(),
            Value<String?> usuarioId = const Value.absent(),
            Value<String?> auxiliarId = const Value.absent(),
            Value<DateTime> dataInspecao = const Value.absent(),
            Value<String?> termoInspecao = const Value.absent(),
            Value<bool> termoManual = const Value.absent(),
            Value<String?> termoColeta = const Value.absent(),
            Value<bool> termoColetaManual = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> statusHomologacao = const Value.absent(),
            Value<String?> idUsuario = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InspecoesCompanion(
            id: id,
            propriedadeId: propriedadeId,
            usuarioId: usuarioId,
            auxiliarId: auxiliarId,
            dataInspecao: dataInspecao,
            termoInspecao: termoInspecao,
            termoManual: termoManual,
            termoColeta: termoColeta,
            termoColetaManual: termoColetaManual,
            status: status,
            statusHomologacao: statusHomologacao,
            idUsuario: idUsuario,
            idOrgao: idOrgao,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> propriedadeId = const Value.absent(),
            Value<String?> usuarioId = const Value.absent(),
            Value<String?> auxiliarId = const Value.absent(),
            required DateTime dataInspecao,
            Value<String?> termoInspecao = const Value.absent(),
            Value<bool> termoManual = const Value.absent(),
            Value<String?> termoColeta = const Value.absent(),
            Value<bool> termoColetaManual = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> statusHomologacao = const Value.absent(),
            Value<String?> idUsuario = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InspecoesCompanion.insert(
            id: id,
            propriedadeId: propriedadeId,
            usuarioId: usuarioId,
            auxiliarId: auxiliarId,
            dataInspecao: dataInspecao,
            termoInspecao: termoInspecao,
            termoManual: termoManual,
            termoColeta: termoColeta,
            termoColetaManual: termoColetaManual,
            status: status,
            statusHomologacao: statusHomologacao,
            idUsuario: idUsuario,
            idOrgao: idOrgao,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InspecoesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {propriedadeId = false, areasInspecionadasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (areasInspecionadasRefs) db.areasInspecionadas
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (propriedadeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.propriedadeId,
                    referencedTable:
                        $$InspecoesTableReferences._propriedadeIdTable(db),
                    referencedColumn:
                        $$InspecoesTableReferences._propriedadeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (areasInspecionadasRefs)
                    await $_getPrefetchedData<InspecaoEntity, $InspecoesTable,
                            AreaInspecionadaEntity>(
                        currentTable: table,
                        referencedTable: $$InspecoesTableReferences
                            ._areasInspecionadasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$InspecoesTableReferences(db, table, p0)
                                .areasInspecionadasRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.inspecaoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$InspecoesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InspecoesTable,
    InspecaoEntity,
    $$InspecoesTableFilterComposer,
    $$InspecoesTableOrderingComposer,
    $$InspecoesTableAnnotationComposer,
    $$InspecoesTableCreateCompanionBuilder,
    $$InspecoesTableUpdateCompanionBuilder,
    (InspecaoEntity, $$InspecoesTableReferences),
    InspecaoEntity,
    PrefetchHooks Function({bool propriedadeId, bool areasInspecionadasRefs})>;
typedef $$AreasInspecionadasTableCreateCompanionBuilder
    = AreasInspecionadasCompanion Function({
  required String id,
  required String inspecaoId,
  Value<String?> nomeLocal,
  Value<String?> tipoArea,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> obs,
  Value<int> rowid,
});
typedef $$AreasInspecionadasTableUpdateCompanionBuilder
    = AreasInspecionadasCompanion Function({
  Value<String> id,
  Value<String> inspecaoId,
  Value<String?> nomeLocal,
  Value<String?> tipoArea,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> obs,
  Value<int> rowid,
});

final class $$AreasInspecionadasTableReferences extends BaseReferences<
    _$AppDatabase, $AreasInspecionadasTable, AreaInspecionadaEntity> {
  $$AreasInspecionadasTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $InspecoesTable _inspecaoIdTable(_$AppDatabase db) =>
      db.inspecoes.createAlias($_aliasNameGenerator(
          db.areasInspecionadas.inspecaoId, db.inspecoes.id));

  $$InspecoesTableProcessedTableManager get inspecaoId {
    final $_column = $_itemColumn<String>('inspecao_id')!;

    final manager = $$InspecoesTableTableManager($_db, $_db.inspecoes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspecaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AreasProgramasTable, List<AreaProgramaEntity>>
      _areasProgramasRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.areasProgramas,
              aliasName: $_aliasNameGenerator(
                  db.areasInspecionadas.id, db.areasProgramas.areaId));

  $$AreasProgramasTableProcessedTableManager get areasProgramasRefs {
    final manager = $$AreasProgramasTableTableManager($_db, $_db.areasProgramas)
        .filter((f) => f.areaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_areasProgramasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AreasInspecionadasTableFilterComposer
    extends Composer<_$AppDatabase, $AreasInspecionadasTable> {
  $$AreasInspecionadasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeLocal => $composableBuilder(
      column: $table.nomeLocal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tipoArea => $composableBuilder(
      column: $table.tipoArea, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get obs => $composableBuilder(
      column: $table.obs, builder: (column) => ColumnFilters(column));

  $$InspecoesTableFilterComposer get inspecaoId {
    final $$InspecoesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.inspecaoId,
        referencedTable: $db.inspecoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecoesTableFilterComposer(
              $db: $db,
              $table: $db.inspecoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> areasProgramasRefs(
      Expression<bool> Function($$AreasProgramasTableFilterComposer f) f) {
    final $$AreasProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.areaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableFilterComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AreasInspecionadasTableOrderingComposer
    extends Composer<_$AppDatabase, $AreasInspecionadasTable> {
  $$AreasInspecionadasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeLocal => $composableBuilder(
      column: $table.nomeLocal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipoArea => $composableBuilder(
      column: $table.tipoArea, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get obs => $composableBuilder(
      column: $table.obs, builder: (column) => ColumnOrderings(column));

  $$InspecoesTableOrderingComposer get inspecaoId {
    final $$InspecoesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.inspecaoId,
        referencedTable: $db.inspecoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecoesTableOrderingComposer(
              $db: $db,
              $table: $db.inspecoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AreasInspecionadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AreasInspecionadasTable> {
  $$AreasInspecionadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomeLocal =>
      $composableBuilder(column: $table.nomeLocal, builder: (column) => column);

  GeneratedColumn<String> get tipoArea =>
      $composableBuilder(column: $table.tipoArea, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get obs =>
      $composableBuilder(column: $table.obs, builder: (column) => column);

  $$InspecoesTableAnnotationComposer get inspecaoId {
    final $$InspecoesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.inspecaoId,
        referencedTable: $db.inspecoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecoesTableAnnotationComposer(
              $db: $db,
              $table: $db.inspecoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> areasProgramasRefs<T extends Object>(
      Expression<T> Function($$AreasProgramasTableAnnotationComposer a) f) {
    final $$AreasProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.areaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AreasInspecionadasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AreasInspecionadasTable,
    AreaInspecionadaEntity,
    $$AreasInspecionadasTableFilterComposer,
    $$AreasInspecionadasTableOrderingComposer,
    $$AreasInspecionadasTableAnnotationComposer,
    $$AreasInspecionadasTableCreateCompanionBuilder,
    $$AreasInspecionadasTableUpdateCompanionBuilder,
    (AreaInspecionadaEntity, $$AreasInspecionadasTableReferences),
    AreaInspecionadaEntity,
    PrefetchHooks Function({bool inspecaoId, bool areasProgramasRefs})> {
  $$AreasInspecionadasTableTableManager(
      _$AppDatabase db, $AreasInspecionadasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AreasInspecionadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AreasInspecionadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AreasInspecionadasTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> inspecaoId = const Value.absent(),
            Value<String?> nomeLocal = const Value.absent(),
            Value<String?> tipoArea = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> obs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AreasInspecionadasCompanion(
            id: id,
            inspecaoId: inspecaoId,
            nomeLocal: nomeLocal,
            tipoArea: tipoArea,
            latitude: latitude,
            longitude: longitude,
            obs: obs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String inspecaoId,
            Value<String?> nomeLocal = const Value.absent(),
            Value<String?> tipoArea = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> obs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AreasInspecionadasCompanion.insert(
            id: id,
            inspecaoId: inspecaoId,
            nomeLocal: nomeLocal,
            tipoArea: tipoArea,
            latitude: latitude,
            longitude: longitude,
            obs: obs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AreasInspecionadasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {inspecaoId = false, areasProgramasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (areasProgramasRefs) db.areasProgramas
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (inspecaoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.inspecaoId,
                    referencedTable: $$AreasInspecionadasTableReferences
                        ._inspecaoIdTable(db),
                    referencedColumn: $$AreasInspecionadasTableReferences
                        ._inspecaoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (areasProgramasRefs)
                    await $_getPrefetchedData<AreaInspecionadaEntity,
                            $AreasInspecionadasTable, AreaProgramaEntity>(
                        currentTable: table,
                        referencedTable: $$AreasInspecionadasTableReferences
                            ._areasProgramasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AreasInspecionadasTableReferences(db, table, p0)
                                .areasProgramasRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.areaId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AreasInspecionadasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AreasInspecionadasTable,
    AreaInspecionadaEntity,
    $$AreasInspecionadasTableFilterComposer,
    $$AreasInspecionadasTableOrderingComposer,
    $$AreasInspecionadasTableAnnotationComposer,
    $$AreasInspecionadasTableCreateCompanionBuilder,
    $$AreasInspecionadasTableUpdateCompanionBuilder,
    (AreaInspecionadaEntity, $$AreasInspecionadasTableReferences),
    AreaInspecionadaEntity,
    PrefetchHooks Function({bool inspecaoId, bool areasProgramasRefs})>;
typedef $$AreasProgramasTableCreateCompanionBuilder = AreasProgramasCompanion
    Function({
  required String id,
  required String areaId,
  required String programaId,
  Value<String?> especie,
  Value<String?> variedade,
  Value<String?> materialMultiplicacao,
  Value<String?> origem,
  Value<String?> idadePlantio,
  Value<String?> areaPlantada,
  Value<String?> numeroPlantas,
  Value<String?> numeroInspecionadas,
  Value<String?> numeroSuspeitas,
  Value<String?> resultado,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> obs,
  Value<int> rowid,
});
typedef $$AreasProgramasTableUpdateCompanionBuilder = AreasProgramasCompanion
    Function({
  Value<String> id,
  Value<String> areaId,
  Value<String> programaId,
  Value<String?> especie,
  Value<String?> variedade,
  Value<String?> materialMultiplicacao,
  Value<String?> origem,
  Value<String?> idadePlantio,
  Value<String?> areaPlantada,
  Value<String?> numeroPlantas,
  Value<String?> numeroInspecionadas,
  Value<String?> numeroSuspeitas,
  Value<String?> resultado,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> obs,
  Value<int> rowid,
});

final class $$AreasProgramasTableReferences extends BaseReferences<
    _$AppDatabase, $AreasProgramasTable, AreaProgramaEntity> {
  $$AreasProgramasTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AreasInspecionadasTable _areaIdTable(_$AppDatabase db) =>
      db.areasInspecionadas.createAlias($_aliasNameGenerator(
          db.areasProgramas.areaId, db.areasInspecionadas.id));

  $$AreasInspecionadasTableProcessedTableManager get areaId {
    final $_column = $_itemColumn<String>('area_id')!;

    final manager =
        $$AreasInspecionadasTableTableManager($_db, $_db.areasInspecionadas)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_areaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ProgramasTable _programaIdTable(_$AppDatabase db) =>
      db.programas.createAlias(
          $_aliasNameGenerator(db.areasProgramas.programaId, db.programas.id));

  $$ProgramasTableProcessedTableManager get programaId {
    final $_column = $_itemColumn<String>('programa_id')!;

    final manager = $$ProgramasTableTableManager($_db, $_db.programas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AmostrasColetadasTable,
      List<AmostraColetadaEntity>> _amostrasColetadasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.amostrasColetadas,
          aliasName: $_aliasNameGenerator(
              db.areasProgramas.id, db.amostrasColetadas.areaProgramaId));

  $$AmostrasColetadasTableProcessedTableManager get amostrasColetadasRefs {
    final manager = $$AmostrasColetadasTableTableManager(
            $_db, $_db.amostrasColetadas)
        .filter(
            (f) => f.areaProgramaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_amostrasColetadasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InspecaoFotosTable, List<InspecaoFotoEntity>>
      _inspecaoFotosRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.inspecaoFotos,
              aliasName: $_aliasNameGenerator(
                  db.areasProgramas.id, db.inspecaoFotos.areaProgramaId));

  $$InspecaoFotosTableProcessedTableManager get inspecaoFotosRefs {
    final manager = $$InspecaoFotosTableTableManager($_db, $_db.inspecaoFotos)
        .filter(
            (f) => f.areaProgramaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_inspecaoFotosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AreasProgramasTableFilterComposer
    extends Composer<_$AppDatabase, $AreasProgramasTable> {
  $$AreasProgramasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get especie => $composableBuilder(
      column: $table.especie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get variedade => $composableBuilder(
      column: $table.variedade, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialMultiplicacao => $composableBuilder(
      column: $table.materialMultiplicacao,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get origem => $composableBuilder(
      column: $table.origem, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idadePlantio => $composableBuilder(
      column: $table.idadePlantio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get areaPlantada => $composableBuilder(
      column: $table.areaPlantada, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeroPlantas => $composableBuilder(
      column: $table.numeroPlantas, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeroInspecionadas => $composableBuilder(
      column: $table.numeroInspecionadas,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeroSuspeitas => $composableBuilder(
      column: $table.numeroSuspeitas,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get resultado => $composableBuilder(
      column: $table.resultado, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get obs => $composableBuilder(
      column: $table.obs, builder: (column) => ColumnFilters(column));

  $$AreasInspecionadasTableFilterComposer get areaId {
    final $$AreasInspecionadasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaId,
        referencedTable: $db.areasInspecionadas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasInspecionadasTableFilterComposer(
              $db: $db,
              $table: $db.areasInspecionadas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProgramasTableFilterComposer get programaId {
    final $$ProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.programaId,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableFilterComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> amostrasColetadasRefs(
      Expression<bool> Function($$AmostrasColetadasTableFilterComposer f) f) {
    final $$AmostrasColetadasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.amostrasColetadas,
        getReferencedColumn: (t) => t.areaProgramaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AmostrasColetadasTableFilterComposer(
              $db: $db,
              $table: $db.amostrasColetadas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> inspecaoFotosRefs(
      Expression<bool> Function($$InspecaoFotosTableFilterComposer f) f) {
    final $$InspecaoFotosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.inspecaoFotos,
        getReferencedColumn: (t) => t.areaProgramaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecaoFotosTableFilterComposer(
              $db: $db,
              $table: $db.inspecaoFotos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AreasProgramasTableOrderingComposer
    extends Composer<_$AppDatabase, $AreasProgramasTable> {
  $$AreasProgramasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get especie => $composableBuilder(
      column: $table.especie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get variedade => $composableBuilder(
      column: $table.variedade, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialMultiplicacao => $composableBuilder(
      column: $table.materialMultiplicacao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get origem => $composableBuilder(
      column: $table.origem, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idadePlantio => $composableBuilder(
      column: $table.idadePlantio,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get areaPlantada => $composableBuilder(
      column: $table.areaPlantada,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeroPlantas => $composableBuilder(
      column: $table.numeroPlantas,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeroInspecionadas => $composableBuilder(
      column: $table.numeroInspecionadas,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeroSuspeitas => $composableBuilder(
      column: $table.numeroSuspeitas,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get resultado => $composableBuilder(
      column: $table.resultado, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get obs => $composableBuilder(
      column: $table.obs, builder: (column) => ColumnOrderings(column));

  $$AreasInspecionadasTableOrderingComposer get areaId {
    final $$AreasInspecionadasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaId,
        referencedTable: $db.areasInspecionadas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasInspecionadasTableOrderingComposer(
              $db: $db,
              $table: $db.areasInspecionadas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProgramasTableOrderingComposer get programaId {
    final $$ProgramasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.programaId,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableOrderingComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AreasProgramasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AreasProgramasTable> {
  $$AreasProgramasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get especie =>
      $composableBuilder(column: $table.especie, builder: (column) => column);

  GeneratedColumn<String> get variedade =>
      $composableBuilder(column: $table.variedade, builder: (column) => column);

  GeneratedColumn<String> get materialMultiplicacao => $composableBuilder(
      column: $table.materialMultiplicacao, builder: (column) => column);

  GeneratedColumn<String> get origem =>
      $composableBuilder(column: $table.origem, builder: (column) => column);

  GeneratedColumn<String> get idadePlantio => $composableBuilder(
      column: $table.idadePlantio, builder: (column) => column);

  GeneratedColumn<String> get areaPlantada => $composableBuilder(
      column: $table.areaPlantada, builder: (column) => column);

  GeneratedColumn<String> get numeroPlantas => $composableBuilder(
      column: $table.numeroPlantas, builder: (column) => column);

  GeneratedColumn<String> get numeroInspecionadas => $composableBuilder(
      column: $table.numeroInspecionadas, builder: (column) => column);

  GeneratedColumn<String> get numeroSuspeitas => $composableBuilder(
      column: $table.numeroSuspeitas, builder: (column) => column);

  GeneratedColumn<String> get resultado =>
      $composableBuilder(column: $table.resultado, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get obs =>
      $composableBuilder(column: $table.obs, builder: (column) => column);

  $$AreasInspecionadasTableAnnotationComposer get areaId {
    final $$AreasInspecionadasTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.areaId,
            referencedTable: $db.areasInspecionadas,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AreasInspecionadasTableAnnotationComposer(
                  $db: $db,
                  $table: $db.areasInspecionadas,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$ProgramasTableAnnotationComposer get programaId {
    final $$ProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.programaId,
        referencedTable: $db.programas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.programas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> amostrasColetadasRefs<T extends Object>(
      Expression<T> Function($$AmostrasColetadasTableAnnotationComposer a) f) {
    final $$AmostrasColetadasTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.amostrasColetadas,
            getReferencedColumn: (t) => t.areaProgramaId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AmostrasColetadasTableAnnotationComposer(
                  $db: $db,
                  $table: $db.amostrasColetadas,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> inspecaoFotosRefs<T extends Object>(
      Expression<T> Function($$InspecaoFotosTableAnnotationComposer a) f) {
    final $$InspecaoFotosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.inspecaoFotos,
        getReferencedColumn: (t) => t.areaProgramaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InspecaoFotosTableAnnotationComposer(
              $db: $db,
              $table: $db.inspecaoFotos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AreasProgramasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AreasProgramasTable,
    AreaProgramaEntity,
    $$AreasProgramasTableFilterComposer,
    $$AreasProgramasTableOrderingComposer,
    $$AreasProgramasTableAnnotationComposer,
    $$AreasProgramasTableCreateCompanionBuilder,
    $$AreasProgramasTableUpdateCompanionBuilder,
    (AreaProgramaEntity, $$AreasProgramasTableReferences),
    AreaProgramaEntity,
    PrefetchHooks Function(
        {bool areaId,
        bool programaId,
        bool amostrasColetadasRefs,
        bool inspecaoFotosRefs})> {
  $$AreasProgramasTableTableManager(
      _$AppDatabase db, $AreasProgramasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AreasProgramasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AreasProgramasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AreasProgramasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> areaId = const Value.absent(),
            Value<String> programaId = const Value.absent(),
            Value<String?> especie = const Value.absent(),
            Value<String?> variedade = const Value.absent(),
            Value<String?> materialMultiplicacao = const Value.absent(),
            Value<String?> origem = const Value.absent(),
            Value<String?> idadePlantio = const Value.absent(),
            Value<String?> areaPlantada = const Value.absent(),
            Value<String?> numeroPlantas = const Value.absent(),
            Value<String?> numeroInspecionadas = const Value.absent(),
            Value<String?> numeroSuspeitas = const Value.absent(),
            Value<String?> resultado = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> obs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AreasProgramasCompanion(
            id: id,
            areaId: areaId,
            programaId: programaId,
            especie: especie,
            variedade: variedade,
            materialMultiplicacao: materialMultiplicacao,
            origem: origem,
            idadePlantio: idadePlantio,
            areaPlantada: areaPlantada,
            numeroPlantas: numeroPlantas,
            numeroInspecionadas: numeroInspecionadas,
            numeroSuspeitas: numeroSuspeitas,
            resultado: resultado,
            latitude: latitude,
            longitude: longitude,
            obs: obs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String areaId,
            required String programaId,
            Value<String?> especie = const Value.absent(),
            Value<String?> variedade = const Value.absent(),
            Value<String?> materialMultiplicacao = const Value.absent(),
            Value<String?> origem = const Value.absent(),
            Value<String?> idadePlantio = const Value.absent(),
            Value<String?> areaPlantada = const Value.absent(),
            Value<String?> numeroPlantas = const Value.absent(),
            Value<String?> numeroInspecionadas = const Value.absent(),
            Value<String?> numeroSuspeitas = const Value.absent(),
            Value<String?> resultado = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> obs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AreasProgramasCompanion.insert(
            id: id,
            areaId: areaId,
            programaId: programaId,
            especie: especie,
            variedade: variedade,
            materialMultiplicacao: materialMultiplicacao,
            origem: origem,
            idadePlantio: idadePlantio,
            areaPlantada: areaPlantada,
            numeroPlantas: numeroPlantas,
            numeroInspecionadas: numeroInspecionadas,
            numeroSuspeitas: numeroSuspeitas,
            resultado: resultado,
            latitude: latitude,
            longitude: longitude,
            obs: obs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AreasProgramasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {areaId = false,
              programaId = false,
              amostrasColetadasRefs = false,
              inspecaoFotosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (amostrasColetadasRefs) db.amostrasColetadas,
                if (inspecaoFotosRefs) db.inspecaoFotos
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (areaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.areaId,
                    referencedTable:
                        $$AreasProgramasTableReferences._areaIdTable(db),
                    referencedColumn:
                        $$AreasProgramasTableReferences._areaIdTable(db).id,
                  ) as T;
                }
                if (programaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.programaId,
                    referencedTable:
                        $$AreasProgramasTableReferences._programaIdTable(db),
                    referencedColumn:
                        $$AreasProgramasTableReferences._programaIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (amostrasColetadasRefs)
                    await $_getPrefetchedData<AreaProgramaEntity,
                            $AreasProgramasTable, AmostraColetadaEntity>(
                        currentTable: table,
                        referencedTable: $$AreasProgramasTableReferences
                            ._amostrasColetadasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AreasProgramasTableReferences(db, table, p0)
                                .amostrasColetadasRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.areaProgramaId == item.id),
                        typedResults: items),
                  if (inspecaoFotosRefs)
                    await $_getPrefetchedData<AreaProgramaEntity,
                            $AreasProgramasTable, InspecaoFotoEntity>(
                        currentTable: table,
                        referencedTable: $$AreasProgramasTableReferences
                            ._inspecaoFotosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AreasProgramasTableReferences(db, table, p0)
                                .inspecaoFotosRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.areaProgramaId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AreasProgramasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AreasProgramasTable,
    AreaProgramaEntity,
    $$AreasProgramasTableFilterComposer,
    $$AreasProgramasTableOrderingComposer,
    $$AreasProgramasTableAnnotationComposer,
    $$AreasProgramasTableCreateCompanionBuilder,
    $$AreasProgramasTableUpdateCompanionBuilder,
    (AreaProgramaEntity, $$AreasProgramasTableReferences),
    AreaProgramaEntity,
    PrefetchHooks Function(
        {bool areaId,
        bool programaId,
        bool amostrasColetadasRefs,
        bool inspecaoFotosRefs})>;
typedef $$AmostrasColetadasTableCreateCompanionBuilder
    = AmostrasColetadasCompanion Function({
  required String id,
  required String areaProgramaId,
  Value<String?> envelope,
  Value<bool> raiz,
  Value<bool> caule,
  Value<bool> peciolo,
  Value<bool> folha,
  Value<bool> fruto,
  Value<bool> flor,
  Value<bool> semente,
  Value<String?> parteColetada,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> dataEnvioLaboratorio,
  Value<String?> laboratorioId,
  Value<String?> processoSei,
  Value<String?> dataResultado,
  Value<String?> resultadoLaboratorio,
  Value<String?> laudoArquivo,
  Value<int> rowid,
});
typedef $$AmostrasColetadasTableUpdateCompanionBuilder
    = AmostrasColetadasCompanion Function({
  Value<String> id,
  Value<String> areaProgramaId,
  Value<String?> envelope,
  Value<bool> raiz,
  Value<bool> caule,
  Value<bool> peciolo,
  Value<bool> folha,
  Value<bool> fruto,
  Value<bool> flor,
  Value<bool> semente,
  Value<String?> parteColetada,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> dataEnvioLaboratorio,
  Value<String?> laboratorioId,
  Value<String?> processoSei,
  Value<String?> dataResultado,
  Value<String?> resultadoLaboratorio,
  Value<String?> laudoArquivo,
  Value<int> rowid,
});

final class $$AmostrasColetadasTableReferences extends BaseReferences<
    _$AppDatabase, $AmostrasColetadasTable, AmostraColetadaEntity> {
  $$AmostrasColetadasTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AreasProgramasTable _areaProgramaIdTable(_$AppDatabase db) =>
      db.areasProgramas.createAlias($_aliasNameGenerator(
          db.amostrasColetadas.areaProgramaId, db.areasProgramas.id));

  $$AreasProgramasTableProcessedTableManager get areaProgramaId {
    final $_column = $_itemColumn<String>('area_programa_id')!;

    final manager = $$AreasProgramasTableTableManager($_db, $_db.areasProgramas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_areaProgramaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LaboratoriosTable _laboratorioIdTable(_$AppDatabase db) =>
      db.laboratorios.createAlias($_aliasNameGenerator(
          db.amostrasColetadas.laboratorioId, db.laboratorios.id));

  $$LaboratoriosTableProcessedTableManager? get laboratorioId {
    final $_column = $_itemColumn<String>('laboratorio_id');
    if ($_column == null) return null;
    final manager = $$LaboratoriosTableTableManager($_db, $_db.laboratorios)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_laboratorioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AmostrasColetadasTableFilterComposer
    extends Composer<_$AppDatabase, $AmostrasColetadasTable> {
  $$AmostrasColetadasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get envelope => $composableBuilder(
      column: $table.envelope, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get raiz => $composableBuilder(
      column: $table.raiz, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get caule => $composableBuilder(
      column: $table.caule, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get peciolo => $composableBuilder(
      column: $table.peciolo, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get folha => $composableBuilder(
      column: $table.folha, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fruto => $composableBuilder(
      column: $table.fruto, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get flor => $composableBuilder(
      column: $table.flor, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get semente => $composableBuilder(
      column: $table.semente, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parteColetada => $composableBuilder(
      column: $table.parteColetada, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataEnvioLaboratorio => $composableBuilder(
      column: $table.dataEnvioLaboratorio,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get processoSei => $composableBuilder(
      column: $table.processoSei, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataResultado => $composableBuilder(
      column: $table.dataResultado, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get resultadoLaboratorio => $composableBuilder(
      column: $table.resultadoLaboratorio,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get laudoArquivo => $composableBuilder(
      column: $table.laudoArquivo, builder: (column) => ColumnFilters(column));

  $$AreasProgramasTableFilterComposer get areaProgramaId {
    final $$AreasProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableFilterComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LaboratoriosTableFilterComposer get laboratorioId {
    final $$LaboratoriosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.laboratorioId,
        referencedTable: $db.laboratorios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LaboratoriosTableFilterComposer(
              $db: $db,
              $table: $db.laboratorios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmostrasColetadasTableOrderingComposer
    extends Composer<_$AppDatabase, $AmostrasColetadasTable> {
  $$AmostrasColetadasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get envelope => $composableBuilder(
      column: $table.envelope, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get raiz => $composableBuilder(
      column: $table.raiz, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get caule => $composableBuilder(
      column: $table.caule, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get peciolo => $composableBuilder(
      column: $table.peciolo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get folha => $composableBuilder(
      column: $table.folha, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fruto => $composableBuilder(
      column: $table.fruto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get flor => $composableBuilder(
      column: $table.flor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get semente => $composableBuilder(
      column: $table.semente, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parteColetada => $composableBuilder(
      column: $table.parteColetada,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataEnvioLaboratorio => $composableBuilder(
      column: $table.dataEnvioLaboratorio,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get processoSei => $composableBuilder(
      column: $table.processoSei, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataResultado => $composableBuilder(
      column: $table.dataResultado,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get resultadoLaboratorio => $composableBuilder(
      column: $table.resultadoLaboratorio,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get laudoArquivo => $composableBuilder(
      column: $table.laudoArquivo,
      builder: (column) => ColumnOrderings(column));

  $$AreasProgramasTableOrderingComposer get areaProgramaId {
    final $$AreasProgramasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableOrderingComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LaboratoriosTableOrderingComposer get laboratorioId {
    final $$LaboratoriosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.laboratorioId,
        referencedTable: $db.laboratorios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LaboratoriosTableOrderingComposer(
              $db: $db,
              $table: $db.laboratorios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmostrasColetadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AmostrasColetadasTable> {
  $$AmostrasColetadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get envelope =>
      $composableBuilder(column: $table.envelope, builder: (column) => column);

  GeneratedColumn<bool> get raiz =>
      $composableBuilder(column: $table.raiz, builder: (column) => column);

  GeneratedColumn<bool> get caule =>
      $composableBuilder(column: $table.caule, builder: (column) => column);

  GeneratedColumn<bool> get peciolo =>
      $composableBuilder(column: $table.peciolo, builder: (column) => column);

  GeneratedColumn<bool> get folha =>
      $composableBuilder(column: $table.folha, builder: (column) => column);

  GeneratedColumn<bool> get fruto =>
      $composableBuilder(column: $table.fruto, builder: (column) => column);

  GeneratedColumn<bool> get flor =>
      $composableBuilder(column: $table.flor, builder: (column) => column);

  GeneratedColumn<bool> get semente =>
      $composableBuilder(column: $table.semente, builder: (column) => column);

  GeneratedColumn<String> get parteColetada => $composableBuilder(
      column: $table.parteColetada, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get dataEnvioLaboratorio => $composableBuilder(
      column: $table.dataEnvioLaboratorio, builder: (column) => column);

  GeneratedColumn<String> get processoSei => $composableBuilder(
      column: $table.processoSei, builder: (column) => column);

  GeneratedColumn<String> get dataResultado => $composableBuilder(
      column: $table.dataResultado, builder: (column) => column);

  GeneratedColumn<String> get resultadoLaboratorio => $composableBuilder(
      column: $table.resultadoLaboratorio, builder: (column) => column);

  GeneratedColumn<String> get laudoArquivo => $composableBuilder(
      column: $table.laudoArquivo, builder: (column) => column);

  $$AreasProgramasTableAnnotationComposer get areaProgramaId {
    final $$AreasProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LaboratoriosTableAnnotationComposer get laboratorioId {
    final $$LaboratoriosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.laboratorioId,
        referencedTable: $db.laboratorios,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LaboratoriosTableAnnotationComposer(
              $db: $db,
              $table: $db.laboratorios,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AmostrasColetadasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AmostrasColetadasTable,
    AmostraColetadaEntity,
    $$AmostrasColetadasTableFilterComposer,
    $$AmostrasColetadasTableOrderingComposer,
    $$AmostrasColetadasTableAnnotationComposer,
    $$AmostrasColetadasTableCreateCompanionBuilder,
    $$AmostrasColetadasTableUpdateCompanionBuilder,
    (AmostraColetadaEntity, $$AmostrasColetadasTableReferences),
    AmostraColetadaEntity,
    PrefetchHooks Function({bool areaProgramaId, bool laboratorioId})> {
  $$AmostrasColetadasTableTableManager(
      _$AppDatabase db, $AmostrasColetadasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AmostrasColetadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AmostrasColetadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AmostrasColetadasTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> areaProgramaId = const Value.absent(),
            Value<String?> envelope = const Value.absent(),
            Value<bool> raiz = const Value.absent(),
            Value<bool> caule = const Value.absent(),
            Value<bool> peciolo = const Value.absent(),
            Value<bool> folha = const Value.absent(),
            Value<bool> fruto = const Value.absent(),
            Value<bool> flor = const Value.absent(),
            Value<bool> semente = const Value.absent(),
            Value<String?> parteColetada = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> dataEnvioLaboratorio = const Value.absent(),
            Value<String?> laboratorioId = const Value.absent(),
            Value<String?> processoSei = const Value.absent(),
            Value<String?> dataResultado = const Value.absent(),
            Value<String?> resultadoLaboratorio = const Value.absent(),
            Value<String?> laudoArquivo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AmostrasColetadasCompanion(
            id: id,
            areaProgramaId: areaProgramaId,
            envelope: envelope,
            raiz: raiz,
            caule: caule,
            peciolo: peciolo,
            folha: folha,
            fruto: fruto,
            flor: flor,
            semente: semente,
            parteColetada: parteColetada,
            latitude: latitude,
            longitude: longitude,
            dataEnvioLaboratorio: dataEnvioLaboratorio,
            laboratorioId: laboratorioId,
            processoSei: processoSei,
            dataResultado: dataResultado,
            resultadoLaboratorio: resultadoLaboratorio,
            laudoArquivo: laudoArquivo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String areaProgramaId,
            Value<String?> envelope = const Value.absent(),
            Value<bool> raiz = const Value.absent(),
            Value<bool> caule = const Value.absent(),
            Value<bool> peciolo = const Value.absent(),
            Value<bool> folha = const Value.absent(),
            Value<bool> fruto = const Value.absent(),
            Value<bool> flor = const Value.absent(),
            Value<bool> semente = const Value.absent(),
            Value<String?> parteColetada = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String?> dataEnvioLaboratorio = const Value.absent(),
            Value<String?> laboratorioId = const Value.absent(),
            Value<String?> processoSei = const Value.absent(),
            Value<String?> dataResultado = const Value.absent(),
            Value<String?> resultadoLaboratorio = const Value.absent(),
            Value<String?> laudoArquivo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AmostrasColetadasCompanion.insert(
            id: id,
            areaProgramaId: areaProgramaId,
            envelope: envelope,
            raiz: raiz,
            caule: caule,
            peciolo: peciolo,
            folha: folha,
            fruto: fruto,
            flor: flor,
            semente: semente,
            parteColetada: parteColetada,
            latitude: latitude,
            longitude: longitude,
            dataEnvioLaboratorio: dataEnvioLaboratorio,
            laboratorioId: laboratorioId,
            processoSei: processoSei,
            dataResultado: dataResultado,
            resultadoLaboratorio: resultadoLaboratorio,
            laudoArquivo: laudoArquivo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AmostrasColetadasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {areaProgramaId = false, laboratorioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (areaProgramaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.areaProgramaId,
                    referencedTable: $$AmostrasColetadasTableReferences
                        ._areaProgramaIdTable(db),
                    referencedColumn: $$AmostrasColetadasTableReferences
                        ._areaProgramaIdTable(db)
                        .id,
                  ) as T;
                }
                if (laboratorioId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.laboratorioId,
                    referencedTable: $$AmostrasColetadasTableReferences
                        ._laboratorioIdTable(db),
                    referencedColumn: $$AmostrasColetadasTableReferences
                        ._laboratorioIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AmostrasColetadasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AmostrasColetadasTable,
    AmostraColetadaEntity,
    $$AmostrasColetadasTableFilterComposer,
    $$AmostrasColetadasTableOrderingComposer,
    $$AmostrasColetadasTableAnnotationComposer,
    $$AmostrasColetadasTableCreateCompanionBuilder,
    $$AmostrasColetadasTableUpdateCompanionBuilder,
    (AmostraColetadaEntity, $$AmostrasColetadasTableReferences),
    AmostraColetadaEntity,
    PrefetchHooks Function({bool areaProgramaId, bool laboratorioId})>;
typedef $$ParametrosAppTableCreateCompanionBuilder = ParametrosAppCompanion
    Function({
  Value<int> id,
  required String chave,
  Value<String?> valor,
});
typedef $$ParametrosAppTableUpdateCompanionBuilder = ParametrosAppCompanion
    Function({
  Value<int> id,
  Value<String> chave,
  Value<String?> valor,
});

class $$ParametrosAppTableFilterComposer
    extends Composer<_$AppDatabase, $ParametrosAppTable> {
  $$ParametrosAppTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chave => $composableBuilder(
      column: $table.chave, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnFilters(column));
}

class $$ParametrosAppTableOrderingComposer
    extends Composer<_$AppDatabase, $ParametrosAppTable> {
  $$ParametrosAppTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chave => $composableBuilder(
      column: $table.chave, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnOrderings(column));
}

class $$ParametrosAppTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParametrosAppTable> {
  $$ParametrosAppTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chave =>
      $composableBuilder(column: $table.chave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$ParametrosAppTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ParametrosAppTable,
    ParametroAppEntity,
    $$ParametrosAppTableFilterComposer,
    $$ParametrosAppTableOrderingComposer,
    $$ParametrosAppTableAnnotationComposer,
    $$ParametrosAppTableCreateCompanionBuilder,
    $$ParametrosAppTableUpdateCompanionBuilder,
    (
      ParametroAppEntity,
      BaseReferences<_$AppDatabase, $ParametrosAppTable, ParametroAppEntity>
    ),
    ParametroAppEntity,
    PrefetchHooks Function()> {
  $$ParametrosAppTableTableManager(_$AppDatabase db, $ParametrosAppTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParametrosAppTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParametrosAppTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParametrosAppTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> chave = const Value.absent(),
            Value<String?> valor = const Value.absent(),
          }) =>
              ParametrosAppCompanion(
            id: id,
            chave: chave,
            valor: valor,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String chave,
            Value<String?> valor = const Value.absent(),
          }) =>
              ParametrosAppCompanion.insert(
            id: id,
            chave: chave,
            valor: valor,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ParametrosAppTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ParametrosAppTable,
    ParametroAppEntity,
    $$ParametrosAppTableFilterComposer,
    $$ParametrosAppTableOrderingComposer,
    $$ParametrosAppTableAnnotationComposer,
    $$ParametrosAppTableCreateCompanionBuilder,
    $$ParametrosAppTableUpdateCompanionBuilder,
    (
      ParametroAppEntity,
      BaseReferences<_$AppDatabase, $ParametrosAppTable, ParametroAppEntity>
    ),
    ParametroAppEntity,
    PrefetchHooks Function()>;
typedef $$UsuariosTableCreateCompanionBuilder = UsuariosCompanion Function({
  required String id,
  required String login,
  required String nome,
  Value<String?> email,
  Value<String?> matricula,
  Value<String?> carteirafiscal,
  Value<String?> role,
  Value<bool> ativo,
  Value<int> rowid,
});
typedef $$UsuariosTableUpdateCompanionBuilder = UsuariosCompanion Function({
  Value<String> id,
  Value<String> login,
  Value<String> nome,
  Value<String?> email,
  Value<String?> matricula,
  Value<String?> carteirafiscal,
  Value<String?> role,
  Value<bool> ativo,
  Value<int> rowid,
});

class $$UsuariosTableFilterComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get login => $composableBuilder(
      column: $table.login, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get matricula => $composableBuilder(
      column: $table.matricula, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get carteirafiscal => $composableBuilder(
      column: $table.carteirafiscal,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnFilters(column));
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get login => $composableBuilder(
      column: $table.login, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get matricula => $composableBuilder(
      column: $table.matricula, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get carteirafiscal => $composableBuilder(
      column: $table.carteirafiscal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo => $composableBuilder(
      column: $table.ativo, builder: (column) => ColumnOrderings(column));
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get login =>
      $composableBuilder(column: $table.login, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get matricula =>
      $composableBuilder(column: $table.matricula, builder: (column) => column);

  GeneratedColumn<String> get carteirafiscal => $composableBuilder(
      column: $table.carteirafiscal, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);
}

class $$UsuariosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UsuariosTable,
    UsuarioEntity,
    $$UsuariosTableFilterComposer,
    $$UsuariosTableOrderingComposer,
    $$UsuariosTableAnnotationComposer,
    $$UsuariosTableCreateCompanionBuilder,
    $$UsuariosTableUpdateCompanionBuilder,
    (
      UsuarioEntity,
      BaseReferences<_$AppDatabase, $UsuariosTable, UsuarioEntity>
    ),
    UsuarioEntity,
    PrefetchHooks Function()> {
  $$UsuariosTableTableManager(_$AppDatabase db, $UsuariosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> login = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> matricula = const Value.absent(),
            Value<String?> carteirafiscal = const Value.absent(),
            Value<String?> role = const Value.absent(),
            Value<bool> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsuariosCompanion(
            id: id,
            login: login,
            nome: nome,
            email: email,
            matricula: matricula,
            carteirafiscal: carteirafiscal,
            role: role,
            ativo: ativo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String login,
            required String nome,
            Value<String?> email = const Value.absent(),
            Value<String?> matricula = const Value.absent(),
            Value<String?> carteirafiscal = const Value.absent(),
            Value<String?> role = const Value.absent(),
            Value<bool> ativo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsuariosCompanion.insert(
            id: id,
            login: login,
            nome: nome,
            email: email,
            matricula: matricula,
            carteirafiscal: carteirafiscal,
            role: role,
            ativo: ativo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UsuariosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UsuariosTable,
    UsuarioEntity,
    $$UsuariosTableFilterComposer,
    $$UsuariosTableOrderingComposer,
    $$UsuariosTableAnnotationComposer,
    $$UsuariosTableCreateCompanionBuilder,
    $$UsuariosTableUpdateCompanionBuilder,
    (
      UsuarioEntity,
      BaseReferences<_$AppDatabase, $UsuariosTable, UsuarioEntity>
    ),
    UsuarioEntity,
    PrefetchHooks Function()>;
typedef $$InspecaoFotosTableCreateCompanionBuilder = InspecaoFotosCompanion
    Function({
  required String id,
  required String areaProgramaId,
  required String arquivoPath,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<DateTime?> dataCaptura,
  Value<String?> descricao,
  Value<String> statusHomologacao,
  Value<String?> idUsuario,
  Value<String?> idOrgao,
  Value<int> rowid,
});
typedef $$InspecaoFotosTableUpdateCompanionBuilder = InspecaoFotosCompanion
    Function({
  Value<String> id,
  Value<String> areaProgramaId,
  Value<String> arquivoPath,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<DateTime?> dataCaptura,
  Value<String?> descricao,
  Value<String> statusHomologacao,
  Value<String?> idUsuario,
  Value<String?> idOrgao,
  Value<int> rowid,
});

final class $$InspecaoFotosTableReferences extends BaseReferences<_$AppDatabase,
    $InspecaoFotosTable, InspecaoFotoEntity> {
  $$InspecaoFotosTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AreasProgramasTable _areaProgramaIdTable(_$AppDatabase db) =>
      db.areasProgramas.createAlias($_aliasNameGenerator(
          db.inspecaoFotos.areaProgramaId, db.areasProgramas.id));

  $$AreasProgramasTableProcessedTableManager get areaProgramaId {
    final $_column = $_itemColumn<String>('area_programa_id')!;

    final manager = $$AreasProgramasTableTableManager($_db, $_db.areasProgramas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_areaProgramaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InspecaoFotosTableFilterComposer
    extends Composer<_$AppDatabase, $InspecaoFotosTable> {
  $$InspecaoFotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get arquivoPath => $composableBuilder(
      column: $table.arquivoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dataCaptura => $composableBuilder(
      column: $table.dataCaptura, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idUsuario => $composableBuilder(
      column: $table.idUsuario, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idOrgao => $composableBuilder(
      column: $table.idOrgao, builder: (column) => ColumnFilters(column));

  $$AreasProgramasTableFilterComposer get areaProgramaId {
    final $$AreasProgramasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableFilterComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InspecaoFotosTableOrderingComposer
    extends Composer<_$AppDatabase, $InspecaoFotosTable> {
  $$InspecaoFotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get arquivoPath => $composableBuilder(
      column: $table.arquivoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dataCaptura => $composableBuilder(
      column: $table.dataCaptura, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idUsuario => $composableBuilder(
      column: $table.idUsuario, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idOrgao => $composableBuilder(
      column: $table.idOrgao, builder: (column) => ColumnOrderings(column));

  $$AreasProgramasTableOrderingComposer get areaProgramaId {
    final $$AreasProgramasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableOrderingComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InspecaoFotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspecaoFotosTable> {
  $$InspecaoFotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get arquivoPath => $composableBuilder(
      column: $table.arquivoPath, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<DateTime> get dataCaptura => $composableBuilder(
      column: $table.dataCaptura, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get statusHomologacao => $composableBuilder(
      column: $table.statusHomologacao, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idOrgao =>
      $composableBuilder(column: $table.idOrgao, builder: (column) => column);

  $$AreasProgramasTableAnnotationComposer get areaProgramaId {
    final $$AreasProgramasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.areaProgramaId,
        referencedTable: $db.areasProgramas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AreasProgramasTableAnnotationComposer(
              $db: $db,
              $table: $db.areasProgramas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InspecaoFotosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InspecaoFotosTable,
    InspecaoFotoEntity,
    $$InspecaoFotosTableFilterComposer,
    $$InspecaoFotosTableOrderingComposer,
    $$InspecaoFotosTableAnnotationComposer,
    $$InspecaoFotosTableCreateCompanionBuilder,
    $$InspecaoFotosTableUpdateCompanionBuilder,
    (InspecaoFotoEntity, $$InspecaoFotosTableReferences),
    InspecaoFotoEntity,
    PrefetchHooks Function({bool areaProgramaId})> {
  $$InspecaoFotosTableTableManager(_$AppDatabase db, $InspecaoFotosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspecaoFotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspecaoFotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspecaoFotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> areaProgramaId = const Value.absent(),
            Value<String> arquivoPath = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<DateTime?> dataCaptura = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<String> statusHomologacao = const Value.absent(),
            Value<String?> idUsuario = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InspecaoFotosCompanion(
            id: id,
            areaProgramaId: areaProgramaId,
            arquivoPath: arquivoPath,
            latitude: latitude,
            longitude: longitude,
            dataCaptura: dataCaptura,
            descricao: descricao,
            statusHomologacao: statusHomologacao,
            idUsuario: idUsuario,
            idOrgao: idOrgao,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String areaProgramaId,
            required String arquivoPath,
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<DateTime?> dataCaptura = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<String> statusHomologacao = const Value.absent(),
            Value<String?> idUsuario = const Value.absent(),
            Value<String?> idOrgao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InspecaoFotosCompanion.insert(
            id: id,
            areaProgramaId: areaProgramaId,
            arquivoPath: arquivoPath,
            latitude: latitude,
            longitude: longitude,
            dataCaptura: dataCaptura,
            descricao: descricao,
            statusHomologacao: statusHomologacao,
            idUsuario: idUsuario,
            idOrgao: idOrgao,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InspecaoFotosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({areaProgramaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (areaProgramaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.areaProgramaId,
                    referencedTable:
                        $$InspecaoFotosTableReferences._areaProgramaIdTable(db),
                    referencedColumn: $$InspecaoFotosTableReferences
                        ._areaProgramaIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InspecaoFotosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InspecaoFotosTable,
    InspecaoFotoEntity,
    $$InspecaoFotosTableFilterComposer,
    $$InspecaoFotosTableOrderingComposer,
    $$InspecaoFotosTableAnnotationComposer,
    $$InspecaoFotosTableCreateCompanionBuilder,
    $$InspecaoFotosTableUpdateCompanionBuilder,
    (InspecaoFotoEntity, $$InspecaoFotosTableReferences),
    InspecaoFotoEntity,
    PrefetchHooks Function({bool areaProgramaId})>;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required String evento,
  required String recurso,
  Value<String?> recursoId,
  Value<String?> usuarioId,
  required DateTime dataAcesso,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<String> evento,
  Value<String> recurso,
  Value<String?> recursoId,
  Value<String?> usuarioId,
  Value<DateTime> dataAcesso,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get evento => $composableBuilder(
      column: $table.evento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recurso => $composableBuilder(
      column: $table.recurso, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recursoId => $composableBuilder(
      column: $table.recursoId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get usuarioId => $composableBuilder(
      column: $table.usuarioId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dataAcesso => $composableBuilder(
      column: $table.dataAcesso, builder: (column) => ColumnFilters(column));
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get evento => $composableBuilder(
      column: $table.evento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recurso => $composableBuilder(
      column: $table.recurso, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recursoId => $composableBuilder(
      column: $table.recursoId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get usuarioId => $composableBuilder(
      column: $table.usuarioId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dataAcesso => $composableBuilder(
      column: $table.dataAcesso, builder: (column) => ColumnOrderings(column));
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get evento =>
      $composableBuilder(column: $table.evento, builder: (column) => column);

  GeneratedColumn<String> get recurso =>
      $composableBuilder(column: $table.recurso, builder: (column) => column);

  GeneratedColumn<String> get recursoId =>
      $composableBuilder(column: $table.recursoId, builder: (column) => column);

  GeneratedColumn<String> get usuarioId =>
      $composableBuilder(column: $table.usuarioId, builder: (column) => column);

  GeneratedColumn<DateTime> get dataAcesso => $composableBuilder(
      column: $table.dataAcesso, builder: (column) => column);
}

class $$AuditLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLogEntity,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (
      AuditLogEntity,
      BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLogEntity>
    ),
    AuditLogEntity,
    PrefetchHooks Function()> {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> evento = const Value.absent(),
            Value<String> recurso = const Value.absent(),
            Value<String?> recursoId = const Value.absent(),
            Value<String?> usuarioId = const Value.absent(),
            Value<DateTime> dataAcesso = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            id: id,
            evento: evento,
            recurso: recurso,
            recursoId: recursoId,
            usuarioId: usuarioId,
            dataAcesso: dataAcesso,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String evento,
            required String recurso,
            Value<String?> recursoId = const Value.absent(),
            Value<String?> usuarioId = const Value.absent(),
            required DateTime dataAcesso,
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditLogsCompanion.insert(
            id: id,
            evento: evento,
            recurso: recurso,
            recursoId: recursoId,
            usuarioId: usuarioId,
            dataAcesso: dataAcesso,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLogEntity,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (
      AuditLogEntity,
      BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLogEntity>
    ),
    AuditLogEntity,
    PrefetchHooks Function()>;
typedef $$ControleSequencialTableCreateCompanionBuilder
    = ControleSequencialCompanion Function({
  required String login,
  required String ano,
  Value<int> seqTi,
  Value<int> seqTc,
  Value<int> rowid,
});
typedef $$ControleSequencialTableUpdateCompanionBuilder
    = ControleSequencialCompanion Function({
  Value<String> login,
  Value<String> ano,
  Value<int> seqTi,
  Value<int> seqTc,
  Value<int> rowid,
});

class $$ControleSequencialTableFilterComposer
    extends Composer<_$AppDatabase, $ControleSequencialTable> {
  $$ControleSequencialTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get login => $composableBuilder(
      column: $table.login, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ano => $composableBuilder(
      column: $table.ano, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seqTi => $composableBuilder(
      column: $table.seqTi, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seqTc => $composableBuilder(
      column: $table.seqTc, builder: (column) => ColumnFilters(column));
}

class $$ControleSequencialTableOrderingComposer
    extends Composer<_$AppDatabase, $ControleSequencialTable> {
  $$ControleSequencialTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get login => $composableBuilder(
      column: $table.login, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ano => $composableBuilder(
      column: $table.ano, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seqTi => $composableBuilder(
      column: $table.seqTi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seqTc => $composableBuilder(
      column: $table.seqTc, builder: (column) => ColumnOrderings(column));
}

class $$ControleSequencialTableAnnotationComposer
    extends Composer<_$AppDatabase, $ControleSequencialTable> {
  $$ControleSequencialTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get login =>
      $composableBuilder(column: $table.login, builder: (column) => column);

  GeneratedColumn<String> get ano =>
      $composableBuilder(column: $table.ano, builder: (column) => column);

  GeneratedColumn<int> get seqTi =>
      $composableBuilder(column: $table.seqTi, builder: (column) => column);

  GeneratedColumn<int> get seqTc =>
      $composableBuilder(column: $table.seqTc, builder: (column) => column);
}

class $$ControleSequencialTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ControleSequencialTable,
    ControleSequencialEntity,
    $$ControleSequencialTableFilterComposer,
    $$ControleSequencialTableOrderingComposer,
    $$ControleSequencialTableAnnotationComposer,
    $$ControleSequencialTableCreateCompanionBuilder,
    $$ControleSequencialTableUpdateCompanionBuilder,
    (
      ControleSequencialEntity,
      BaseReferences<_$AppDatabase, $ControleSequencialTable,
          ControleSequencialEntity>
    ),
    ControleSequencialEntity,
    PrefetchHooks Function()> {
  $$ControleSequencialTableTableManager(
      _$AppDatabase db, $ControleSequencialTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ControleSequencialTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ControleSequencialTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ControleSequencialTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> login = const Value.absent(),
            Value<String> ano = const Value.absent(),
            Value<int> seqTi = const Value.absent(),
            Value<int> seqTc = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ControleSequencialCompanion(
            login: login,
            ano: ano,
            seqTi: seqTi,
            seqTc: seqTc,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String login,
            required String ano,
            Value<int> seqTi = const Value.absent(),
            Value<int> seqTc = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ControleSequencialCompanion.insert(
            login: login,
            ano: ano,
            seqTi: seqTi,
            seqTc: seqTc,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ControleSequencialTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ControleSequencialTable,
    ControleSequencialEntity,
    $$ControleSequencialTableFilterComposer,
    $$ControleSequencialTableOrderingComposer,
    $$ControleSequencialTableAnnotationComposer,
    $$ControleSequencialTableCreateCompanionBuilder,
    $$ControleSequencialTableUpdateCompanionBuilder,
    (
      ControleSequencialEntity,
      BaseReferences<_$AppDatabase, $ControleSequencialTable,
          ControleSequencialEntity>
    ),
    ControleSequencialEntity,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProgramasTableTableManager get programas =>
      $$ProgramasTableTableManager(_db, _db.programas);
  $$HospedeirosTableTableManager get hospedeiros =>
      $$HospedeirosTableTableManager(_db, _db.hospedeiros);
  $$NormasTableTableManager get normas =>
      $$NormasTableTableManager(_db, _db.normas);
  $$OrgaosTiposTableTableManager get orgaosTipos =>
      $$OrgaosTiposTableTableManager(_db, _db.orgaosTipos);
  $$OrgaosTableTableManager get orgaos =>
      $$OrgaosTableTableManager(_db, _db.orgaos);
  $$UnidadesTableTableManager get unidades =>
      $$UnidadesTableTableManager(_db, _db.unidades);
  $$CargosTableTableManager get cargos =>
      $$CargosTableTableManager(_db, _db.cargos);
  $$FormacoesTableTableManager get formacoes =>
      $$FormacoesTableTableManager(_db, _db.formacoes);
  $$LaboratoriosTableTableManager get laboratorios =>
      $$LaboratoriosTableTableManager(_db, _db.laboratorios);
  $$EstadosTableTableManager get estados =>
      $$EstadosTableTableManager(_db, _db.estados);
  $$MunicipiosTableTableManager get municipios =>
      $$MunicipiosTableTableManager(_db, _db.municipios);
  $$ProdutoresTableTableManager get produtores =>
      $$ProdutoresTableTableManager(_db, _db.produtores);
  $$PropriedadesTableTableManager get propriedades =>
      $$PropriedadesTableTableManager(_db, _db.propriedades);
  $$InspecoesTableTableManager get inspecoes =>
      $$InspecoesTableTableManager(_db, _db.inspecoes);
  $$AreasInspecionadasTableTableManager get areasInspecionadas =>
      $$AreasInspecionadasTableTableManager(_db, _db.areasInspecionadas);
  $$AreasProgramasTableTableManager get areasProgramas =>
      $$AreasProgramasTableTableManager(_db, _db.areasProgramas);
  $$AmostrasColetadasTableTableManager get amostrasColetadas =>
      $$AmostrasColetadasTableTableManager(_db, _db.amostrasColetadas);
  $$ParametrosAppTableTableManager get parametrosApp =>
      $$ParametrosAppTableTableManager(_db, _db.parametrosApp);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$InspecaoFotosTableTableManager get inspecaoFotos =>
      $$InspecaoFotosTableTableManager(_db, _db.inspecaoFotos);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$ControleSequencialTableTableManager get controleSequencial =>
      $$ControleSequencialTableTableManager(_db, _db.controleSequencial);
}
