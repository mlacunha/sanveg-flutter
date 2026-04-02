import 'package:drift/drift.dart';

import 'connection/connection.dart';

part 'app_database.g.dart';

@DataClassName('ProgramaEntity')
class Programas extends Table {
  TextColumn get id => text()();
  TextColumn get codigo => text().nullable()();
  TextColumn get nome => text()();
  TextColumn get nomesComuns => text().nullable()();
  TextColumn get nomeCientifico => text().nullable()();
  DateTimeColumn get lastSync => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HospedeiroEntity')
class Hospedeiros extends Table {
  TextColumn get id => text()();
  TextColumn get idPrograma => text().references(Programas, #id)();
  TextColumn get nomeComum => text()();
  TextColumn get nomeCientifico => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('NormaEntity')
class Normas extends Table {
  TextColumn get id => text()();
  TextColumn get idPrograma => text().references(Programas, #id)();
  TextColumn get numero => text()();
  IntColumn get ano => integer()();
  TextColumn get descricao => text()();
  TextColumn get urlDocumento => text().nullable()();
  TextColumn get textoIntegral =>
      text().nullable()(); // Caminho PDF ('FILE:/...') ou texto HTML
  DateTimeColumn get atualizadoEm =>
      dateTime().nullable()(); // Data da versão da API
  BoolColumn get needsUpdate =>
      boolean().withDefault(const Constant(false))(); // Nova versão disponível

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('OrgaoTipoEntity')
class OrgaosTipos extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('OrgaoEntity')
class Orgaos extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();
  TextColumn get sigla => text().nullable()();
  TextColumn get cnpj => text().nullable()();
  TextColumn get uf => text().nullable()();
  TextColumn get tipoOrgaoId =>
      text().nullable().references(OrgaosTipos, #id)();
  BoolColumn get ativo =>
      boolean().nullable().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('UnidadeEntity')
class Unidades extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();
  TextColumn get sigla => text().nullable()();
  TextColumn get idOrgao => text().nullable().references(Orgaos, #id)();
  TextColumn get municipio => text().nullable()();
  TextColumn get uf => text().nullable()();
  BoolColumn get ativo =>
      boolean().nullable().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CargoEntity')
class Cargos extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();
  TextColumn get sigla => text().nullable()();
  TextColumn get descricao => text().nullable()();
  BoolColumn get ativo =>
      boolean().nullable().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FormacaoEntity')
class Formacoes extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();
  TextColumn get sigla => text().nullable()();
  TextColumn get nivel => text().nullable()();
  BoolColumn get ativo =>
      boolean().nullable().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LaboratorioEntity')
class Laboratorios extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text().nullable()();
  TextColumn get sigla => text().nullable()();
  TextColumn get cnpj => text().nullable()();
  TextColumn get municipio => text().nullable()();
  TextColumn get uf => text().withLength(min: 2, max: 2).nullable()();
  TextColumn get tipo => text().nullable()(); // Ex: "Oficial", "Credenciado"
  BoolColumn get ativo =>
      boolean().nullable().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('EstadoEntity')
class Estados extends Table {
  TextColumn get id => text()();
  TextColumn get sigla => text().withLength(min: 2, max: 2)();
  TextColumn get nome => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MunicipioEntity')
@TableIndex(name: 'idx_municipios_uf', columns: {#ufId})
class Municipios extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get ufId => text().references(Estados, #id)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ProdutorEntity')
class Produtores extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get nCadastro => text().nullable()();
  TextColumn get cpfCnpj => text()();
  TextColumn get rgIe => text().nullable()();
  TextColumn get telefone => text().nullable()();
  TextColumn get email => text().nullable()();

  TextColumn get cep => text().nullable()();
  TextColumn get endereco => text().nullable()();
  TextColumn get bairro => text().nullable()();

  TextColumn get ufId => text().nullable().references(Estados, #id)();
  TextColumn get municipioId => text().nullable().references(Municipios, #id)();
  TextColumn get uf => text().nullable()();
  TextColumn get municipio => text().nullable()();

  BoolColumn get ativo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PropriedadeEntity')
class Propriedades extends Table {
  TextColumn get id => text()();
  // Campos da API
  TextColumn get nCadastro => text().nullable()();
  TextColumn get cpfCnpj => text().nullable()();
  TextColumn get rgIe => text().nullable()();
  TextColumn get nome => text()();
  TextColumn get cep => text().nullable()();
  TextColumn get endereco => text().nullable()();
  TextColumn get bairro => text().nullable()();

  TextColumn get municipioId => text().nullable().references(Municipios, #id)();
  TextColumn get municipio => text().nullable()();
  TextColumn get ufId => text().nullable().references(Estados, #id)();
  TextColumn get uf => text().nullable()();

  RealColumn get areaTotal => real().nullable()();
  TextColumn get destinoProducao => text().nullable()();
  TextColumn get idProprietario =>
      text().nullable().references(Produtores, #id)();
  TextColumn get classificacao => text().nullable()();
  TextColumn get producaoFamiliar => text().nullable()();

  RealColumn get latitude => real()();
  RealColumn get longitude => real()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Classes de resultado para JOINs (não são tabelas Drift)
class HospedeiroWithPrograma {
  final HospedeiroEntity hospedeiro;
  final ProgramaEntity? programa;

  HospedeiroWithPrograma({required this.hospedeiro, this.programa});

  /// Texto de exibição do hospedeiro com fallback inteligente
  String get displayNome {
    if (hospedeiro.nomeComum.isNotEmpty) return hospedeiro.nomeComum;
    if (hospedeiro.nomeCientifico != null &&
        hospedeiro.nomeCientifico!.isNotEmpty) {
      return hospedeiro.nomeCientifico!;
    }
    return 'Hospedeiro ${hospedeiro.id.substring(0, 6)}';
  }
}

class NormaWithPrograma {
  final NormaEntity norma;
  final ProgramaEntity? programa;

  NormaWithPrograma({required this.norma, this.programa});
}

class OrgaoWithTipo {
  final OrgaoEntity orgao;
  final OrgaoTipoEntity? tipo;

  OrgaoWithTipo({required this.orgao, this.tipo});
}

class UnidadeWithOrgao {
  final UnidadeEntity unidade;
  final OrgaoEntity? orgao;

  UnidadeWithOrgao({required this.unidade, this.orgao});
}

class PropriedadeWithDetails {
  final PropriedadeEntity propriedade;
  final MunicipioEntity? municipio;
  final ProdutorEntity? produtor;

  PropriedadeWithDetails({
    required this.propriedade,
    this.municipio,
    this.produtor,
  });
}

@DataClassName('UsuarioEntity')
class Usuarios extends Table {
  TextColumn get id => text()();
  TextColumn get login => text()();
  TextColumn get nome => text()();
  TextColumn get email => text().nullable()();
  TextColumn get matricula => text().nullable()();
  TextColumn get carteirafiscal => text().nullable()();
  TextColumn get role => text().nullable()();
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InspecaoEntity')
class Inspecoes extends Table {
  TextColumn get id => text()();
  TextColumn get propriedadeId =>
      text().nullable().references(Propriedades, #id)();
  TextColumn get usuarioId => text().nullable()();
  TextColumn get auxiliarId => text().nullable()();
  DateTimeColumn get dataInspecao => dateTime()();
  TextColumn get termoInspecao => text().nullable()();
  BoolColumn get termoManual => boolean().withDefault(const Constant(false))();
  TextColumn get termoColeta => text().nullable()();
  BoolColumn get termoColetaManual =>
      boolean().withDefault(const Constant(false))();
  TextColumn get status =>
      text().withDefault(const Constant('rascunho'))(); // 'rascunho', 'enviado'

  // Governança e Segurança SVEGPA
  TextColumn get statusHomologacao => text().withDefault(const Constant('aberto'))(); // 'aberto', 'homologado'
  TextColumn get idUsuario => text().nullable()();
  TextColumn get idOrgao => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AreaInspecionadaEntity')
class AreasInspecionadas extends Table {
  TextColumn get id => text()();
  TextColumn get inspecaoId => text().references(Inspecoes, #id)();
  TextColumn get nomeLocal => text().nullable()();
  TextColumn get tipoArea => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get obs => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AreaProgramaEntity')
class AreasProgramas extends Table {
  TextColumn get id => text()();
  TextColumn get areaId => text().references(AreasInspecionadas, #id)();
  TextColumn get programaId => text().references(Programas, #id)();

  TextColumn get especie => text().nullable()();
  TextColumn get variedade => text().nullable()();
  TextColumn get materialMultiplicacao => text().nullable()();
  TextColumn get origem => text().nullable()();
  TextColumn get idadePlantio => text().nullable()();
  TextColumn get areaPlantada => text().nullable()();
  TextColumn get numeroPlantas => text().nullable()();
  TextColumn get numeroInspecionadas => text().nullable()();
  TextColumn get numeroSuspeitas => text().nullable()();

  TextColumn get resultado => text().nullable()(); // NORMAL, SUSPEITA, FOCO
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get obs => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AmostraColetadaEntity')
class AmostrasColetadas extends Table {
  TextColumn get id => text()();
  TextColumn get areaProgramaId => text().references(AreasProgramas, #id)();
  TextColumn get envelope => text().nullable()();

  BoolColumn get raiz => boolean().withDefault(const Constant(false))();
  BoolColumn get caule => boolean().withDefault(const Constant(false))();
  BoolColumn get peciolo => boolean().withDefault(const Constant(false))();
  BoolColumn get folha => boolean().withDefault(const Constant(false))();
  BoolColumn get fruto => boolean().withDefault(const Constant(false))();
  BoolColumn get flor => boolean().withDefault(const Constant(false))();
  BoolColumn get semente => boolean().withDefault(const Constant(false))();
  TextColumn get parteColetada => text().nullable()();

  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();

  TextColumn get dataEnvioLaboratorio => text().nullable()();
  TextColumn get laboratorioId =>
      text().nullable().references(Laboratorios, #id)();
  TextColumn get processoSei => text().nullable()();
  TextColumn get dataResultado => text().nullable()();
  TextColumn get resultadoLaboratorio => text().nullable()();
  TextColumn get laudoArquivo => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ParametroAppEntity')
class ParametrosApp extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get chave => text().unique()();
  TextColumn get valor => text().nullable()();
}


@DataClassName('InspecaoFotoEntity')
class InspecaoFotos extends Table {
  TextColumn get id => text()();
  TextColumn get areaProgramaId => text().references(AreasProgramas, #id)();
  TextColumn get arquivoPath => text()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  DateTimeColumn get dataCaptura => dateTime().nullable()();
  TextColumn get descricao => text().nullable()();

  // Governança e Segurança SVEGPA
  TextColumn get statusHomologacao => text().withDefault(const Constant('aberto'))(); // 'aberto', 'homologado'
  TextColumn get idUsuario => text().nullable()();
  TextColumn get idOrgao => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AuditLogEntity')
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get evento => text()(); // "VISUALIZACAO_HOMOLOGACAO", "EXPORTACAO", etc.
  TextColumn get recurso => text()();
  TextColumn get recursoId => text().nullable()();
  TextColumn get usuarioId => text().nullable()();
  DateTimeColumn get dataAcesso => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Espelha `controle_sequencial` (MySQL): `seq_ti` e `seq_tc` por `login` + `ano`.
@DataClassName('ControleSequencialEntity')
class ControleSequencial extends Table {
  TextColumn get login => text()();
  TextColumn get ano => text()();
  IntColumn get seqTi =>
      integer().withDefault(const Constant(0))(); // último TI emitido
  IntColumn get seqTc =>
      integer().withDefault(const Constant(0))(); // último TC emitido

  @override
  Set<Column> get primaryKey => {login, ano};
}

/// Banco de dados principal da aplicação utilizando Drift
@DriftDatabase(tables: [
  Programas,
  Hospedeiros,
  Normas,
  OrgaosTipos,
  Orgaos,
  Unidades,
  Cargos,
  Formacoes,
  Laboratorios,
  Estados,
  Municipios,
  Produtores,
  Propriedades,
  Inspecoes,
  AreasInspecionadas,
  AreasProgramas,
  AmostrasColetadas,
  ParametrosApp,
  Usuarios,
  InspecaoFotos,
  AuditLogs,
  ControleSequencial,
])
class AppDatabase extends _$AppDatabase {
  /// Construtor padrão: usa a factory de conexão universal (native ou WASM).
  AppDatabase() : super(openConnection());

  /// Construtor para testes: permite injetar qualquer QueryExecutor.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 36;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 32) {
            await m.addColumn(inspecoes, inspecoes.statusHomologacao);
            await m.addColumn(inspecoes, inspecoes.idUsuario);
            await m.addColumn(inspecoes, inspecoes.idOrgao);

            await m.addColumn(inspecaoFotos, inspecaoFotos.statusHomologacao);
            await m.addColumn(inspecaoFotos, inspecaoFotos.idUsuario);
            await m.addColumn(inspecaoFotos, inspecaoFotos.idOrgao);
          }
          if (from < 33) {
            await m.createTable(auditLogs);
          }
          // v34: coluna extra (removida no v36); ADD via SQL para não depender do modelo Dart.
          if (from < 34) {
            await m.database.customStatement(
              'ALTER TABLE inspecoes ADD COLUMN parecer_final TEXT',
            );
          }
          if (from < 35) {
            await m.createTable(controleSequencial);
          }
          if (from < 36) {
            await m.database.customStatement(
              'ALTER TABLE inspecoes DROP COLUMN parecer_final',
            );
          }
        },
      );

  /// Stream reativo: lista de Hospedeiros junto com o Programa via LEFT JOIN
  Stream<List<HospedeiroWithPrograma>> watchHospedeirosWithPrograma({
    String search = '',
    String? idPrograma,
  }) {
    final query = select(hospedeiros).join([
      leftOuterJoin(programas, programas.id.equalsExp(hospedeiros.idPrograma)),
    ]);

    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        hospedeiros.nomeComum.lower().like(term) |
            hospedeiros.nomeCientifico.lower().like(term),
      );
    }
    if (idPrograma != null && idPrograma.isNotEmpty) {
      query.where(hospedeiros.idPrograma.equals(idPrograma));
    }

    return query.watch().map((rows) {
      return rows.map((row) {
        return HospedeiroWithPrograma(
          hospedeiro: row.readTable(hospedeiros),
          programa: row.readTableOrNull(programas),
        );
      }).toList();
    });
  }

  /// Stream reativo: lista de Normas junto com o Programa via LEFT JOIN
  Stream<List<NormaWithPrograma>> watchNormasWithPrograma({
    String search = '',
    String? idPrograma,
  }) {
    final query = select(normas).join([
      leftOuterJoin(programas, programas.id.equalsExp(normas.idPrograma)),
    ]);

    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        normas.numero.lower().like(term) | normas.descricao.lower().like(term),
      );
    }
    if (idPrograma != null && idPrograma.isNotEmpty) {
      query.where(normas.idPrograma.equals(idPrograma));
    }

    return query.watch().map((rows) {
      return rows.map((row) {
        return NormaWithPrograma(
          norma: row.readTable(normas),
          programa: row.readTableOrNull(programas),
        );
      }).toList();
    });
  }

  Future<int> getTotalProdutores() {
    final countExp = produtores.id.count();
    final query = selectOnly(produtores)..addColumns([countExp]);
    return query.map((row) => row.read(countExp)!).getSingle();
  }

  Future<int> getTotalOrgaos() {
    final countExp = orgaos.id.count();
    final query = selectOnly(orgaos)..addColumns([countExp]);
    return query.map((row) => row.read(countExp)!).getSingle();
  }

  Future<int> getTotalMunicipios() {
    final countExp = municipios.id.count();
    final query = selectOnly(municipios)..addColumns([countExp]);
    return query.map((row) => row.read(countExp)!).getSingle();
  }

  Future<int> getTotalUnidades() {
    final countExp = unidades.id.count();
    final query = selectOnly(unidades)..addColumns([countExp]);
    return query.map((row) => row.read(countExp)!).getSingle();
  }

  Future<List<ProdutorEntity>> getRecentProdutores({int limitCount = 5}) {
    // Ordena pelo alfabeto decrescente (ou como os ids estiverem) já que não temos timestamp explícito
    return (select(produtores)
          ..orderBy(
              [(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])
          ..limit(limitCount))
        .get();
  }
}
