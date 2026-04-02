import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/database/database_provider.dart';
import '../models/orgao_model.dart';
import '../models/unidade_model.dart';
import '../models/cargo_model.dart';
import '../models/formacao_model.dart';
import '../models/laboratorio_model.dart';

final auxiliaresRepositoryProvider = Provider<AuxiliaresRepository>((ref) {
  return AuxiliaresRepository(
    ref.watch(dioProvider),
    ref.watch(databaseProvider),
  );
});

class AuxiliaresRepository {
  final Dio _dio;
  final AppDatabase _db;

  AuxiliaresRepository(this._dio, this._db);

  /// Sincroniza os órgãos a partir da API (Leitura/Get)
  Future<void> syncOrgaos() async {
    try {
      AppLogger.info('🌐 [API] Iniciando chamada GET /orgaos...');
      final response = await _dio.get('/api/orgaos/');
      
      // DIAGNÓSTICO: log bruto da resposta
      AppLogger.info('🌐 [API RAW] Status: ${response.statusCode}');
      AppLogger.info('🌐 [API RAW] Tipo do dado: ${response.data.runtimeType}');
      if (response.data is Map) {
        AppLogger.info('🌐 [API RAW] Chaves do Map: ${(response.data as Map).keys.toList()}');
      } else if (response.data is List) {
        AppLogger.info('🌐 [API RAW] É uma Lista com ${(response.data as List).length} itens');
        if ((response.data as List).isNotEmpty) {
          AppLogger.info('🌐 [API RAW] Chaves do 1º item: ${((response.data as List).first as Map).keys.toList()}');
        }
      }

      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          // Tenta chaves comuns de paginação
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? map['payload'] ?? map['orgaos'] ?? [];
          AppLogger.info('🌐 [API] Extraiu ${data.length} itens do Map (chave encontrada)');
        }

        if (data.isEmpty) {
          AppLogger.info('⚠️ [API] Nenhum dado encontrado para processar. Verifique a chave do JSON.');
          return;
        }

        AppLogger.info('📦 [DEBUG ÓRGÃOS] Quantidade a processar: ${data.length}');

        // === INSERÇÃO UNITÁRIA DE TIPOS (para isolar erros) ===
        final Map<String, OrgaosTiposCompanion> tiposMap = {};
        for (var item in data) {
          try {
            final m = OrgaoModel.fromJson(item as Map<String, dynamic>);
            if (m.tipoOrgaoId != null && m.tipoOrgaoId!.isNotEmpty) {
              tiposMap[m.tipoOrgaoId!] = OrgaosTiposCompanion.insert(
                id: m.tipoOrgaoId!,
                nome: drift.Value(m.tipoNome ?? 'Tipo Desconhecido'),
              );
            }
          } catch (e) {
            AppLogger.info('❌ [PARSE] Erro ao parsear item para extração de tipo: $e | item: $item');
          }
        }

        AppLogger.info('💾 [DRIFT] Inserindo ${tiposMap.length} tipos unitariamente...');
        for (final entry in tiposMap.entries) {
          try {
            await _db.into(_db.orgaosTipos).insertOnConflictUpdate(OrgaoTipoEntity(
              id: entry.value.id.value,
              nome: entry.value.nome.value,
            ));
            AppLogger.info('✅ [TIPO] ID=${entry.value.id} gravado.');
          } catch (e) {
            AppLogger.info('❌ [TIPO FATAL] id=${entry.value.id} | erro: $e');
          }
        }

        // === INSERÇÃO UNITÁRIA DE ÓRGÃOS (para isolar erros) ===
        AppLogger.info('💾 [DRIFT] Inserindo órgãos unitariamente...');
        for (var item in data) {
          try {
            final m = OrgaoModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.orgaos).insertOnConflictUpdate(OrgaoEntity(
              id: m.id,
              nome: m.nome,
              sigla: m.sigla,
              cnpj: m.cnpj,
              uf: m.uf,
              tipoOrgaoId: m.tipoOrgaoId,
              ativo: m.ativo,
            ));
            AppLogger.info('✅ [DRIFT] Órgão ${m.sigla} gravado com sucesso no SQLite.');
          } catch (e) {
            AppLogger.info('❌ [ÓRGÃO FATAL] item=$item | erro: $e');
          }
        }
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha ao sincronizar órgãos da API: $e');
      AppLogger.info(st);
    }
  }

  /// Observa as mudanças no banco local (Drift) com filtro de buscas
  Stream<List<OrgaoWithTipo>> watchOrgaos(String search) {
    final query = _db.select(_db.orgaos).join([
      drift.leftOuterJoin(_db.orgaosTipos, _db.orgaosTipos.id.equalsExp(_db.orgaos.tipoOrgaoId)),
    ]);
    
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(_db.orgaos.nome.lower().like(term) | _db.orgaos.sigla.lower().like(term));
    }
    
    query.orderBy([drift.OrderingTerm(expression: _db.orgaos.nome)]);
    
    return query.watch().map((rows) {
      return rows.map((row) {
        AppLogger.info('🔍 [DRIFT DEBUG] Órgão encontrado: ${row.readTable(_db.orgaos).nome} | Tipo: ${row.readTableOrNull(_db.orgaosTipos)?.nome}');
        return OrgaoWithTipo(
          orgao: row.readTable(_db.orgaos),
          tipo: row.readTableOrNull(_db.orgaosTipos),
        );
      }).toList();
    });
  }

  /// Observa as mudanças no banco local para os Tipos de Órgãos
  Stream<List<OrgaoTipoEntity>> watchOrgaosTipos(String search) {
    final query = _db.select(_db.orgaosTipos);
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where((t) => t.nome.lower().like(term));
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Limpa os dados de órgãos
  Future<void> clearDatabase() async {
    try {
      await _db.delete(_db.orgaos).go();
      await _db.delete(_db.orgaosTipos).go();
      AppLogger.info('✅ [DRIFT] Banco de órgãos (Orgaos / OrgaosTipos) limpo!');
    } catch (e) {
      AppLogger.info('❌ [DRIFT ERROR] Erro ao limpar DB: $e');
    }
  }

  /// Salva ou atualiza um órgão no Banco Local
  Future<void> saveOrgao(OrgaoEntity orgao) async {
    await _db.into(_db.orgaos).insertOnConflictUpdate(orgao);
  }

  /// Salva ou atualiza um Tipo de Órgão no banco local
  Future<void> saveOrgaoTipo({String? id, required String nome}) async {
    final uuid = id ?? DateTime.now().millisecondsSinceEpoch.toString();
    await _db.into(_db.orgaosTipos).insertOnConflictUpdate(
      OrgaoTipoEntity(id: uuid, nome: nome),
    );
  }

  /// Retorna a lista simples de Órgãos (para uso em dropdowns)
  Stream<List<OrgaoEntity>> watchOrgaosSimple() {
    final query = _db.select(_db.orgaos)
      ..orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Sincroniza as Unidades da API (após garantir que Órgãos já foram sincronizados)
  Future<void> syncUnidades() async {
    // Garante Órgãos sincronizados antes
    await syncOrgaos();
    try {
      AppLogger.info('🌐 [API] Iniciando chamada GET /api/unidades/...');
      final response = await _dio.get('/api/unidades/');
      AppLogger.info('🌐 [API RAW] Status Unidades: \${response.statusCode}');

      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? map['unidades'] ?? [];
        }
        AppLogger.info('📦 [DEBUG UNIDADES] Quantidade a processar: \${data.length}');

        for (var item in data) {
          try {
            final m = UnidadeModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.unidades).insertOnConflictUpdate(UnidadeEntity(
              id: m.id,
              nome: m.nome,
              sigla: m.sigla,
              idOrgao: m.idOrgao,
              municipio: m.municipio,
              uf: m.uf,
              ativo: m.ativo,
            ));
            AppLogger.info('✅ [DRIFT] Unidade \${m.sigla ?? m.id} gravada.');
          } catch (e) {
            AppLogger.info('❌ [UNIDADE FATAL] \$e | item: \$item');
          }
        }
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha ao sincronizar unidades: \$e');
      AppLogger.info(st);
    }
  }

  /// Observa as Unidades com JOIN no Órgão pai
  Stream<List<UnidadeWithOrgao>> watchUnidades(String search) {
    final query = _db.select(_db.unidades).join([
      drift.leftOuterJoin(_db.orgaos, _db.orgaos.id.equalsExp(_db.unidades.idOrgao)),
    ]);
    if (search.isNotEmpty) {
      const term = '%\${search.toLowerCase()}%';
      query.where(
        _db.unidades.nome.lower().like(term) |
        _db.unidades.sigla.lower().like(term),
      );
    }
    query.orderBy([drift.OrderingTerm(expression: _db.unidades.nome)]);
    return query.watch().map((rows) => rows.map((row) => UnidadeWithOrgao(
      unidade: row.readTable(_db.unidades),
      orgao: row.readTableOrNull(_db.orgaos),
    )).toList());
  }

  /// Salva ou atualiza uma Unidade no banco local
  Future<void> saveUnidade(UnidadeEntity unidade) async {
    await _db.into(_db.unidades).insertOnConflictUpdate(unidade);
  }

  // ═══════════════════════════════════════════
  // CARGOS
  // ═══════════════════════════════════════════

  /// Sincroniza os Cargos da API
  Future<void> syncCargos() async {
    try {
      AppLogger.info('🌐 [API] GET /api/cargos/...');
      final response = await _dio.get('/api/cargos/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        AppLogger.info('📦 [CARGOS] Quantidade: ${data.length}');
        for (var item in data) {
          try {
            final m = CargoModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.cargos).insertOnConflictUpdate(CargoEntity(
              id: m.id,
              nome: m.nome,
              sigla: m.sigla,
              descricao: m.descricao,
              ativo: m.ativo,
            ));
          } catch (e) {
            AppLogger.info('❌ [CARGO FATAL] $e | item: $item');
          }
        }
        AppLogger.info('✅ [CARGOS] Sync concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha cargos: $e');
      AppLogger.info(st);
    }
  }

  /// Observa os Cargos reativamente
  Stream<List<CargoEntity>> watchCargos(String search) {
    final query = _db.select(_db.cargos);
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        (t) => t.nome.lower().like(term) | t.sigla.lower().like(term),
      );
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Salva ou atualiza um Cargo no banco local
  Future<void> saveCargo(CargoEntity cargo) async {
    await _db.into(_db.cargos).insertOnConflictUpdate(cargo);
  }

  /// Remove um Cargo do banco local
  Future<void> deleteCargo(String id) async {
    await (_db.delete(_db.cargos)..where((t) => t.id.equals(id))).go();
  }

  // ═══════════════════════════════════════════
  // FORMACOES
  // ═══════════════════════════════════════════

  /// Sincroniza as Formacoes da API
  Future<void> syncFormacoes() async {
    try {
      AppLogger.info('🌐 [API] GET /api/formacoes/...');
      final response = await _dio.get('/api/formacoes/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        AppLogger.info('📦 [FORMACOES] Quantidade: ${data.length}');
        for (var item in data) {
          try {
            final m = FormacaoModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.formacoes).insertOnConflictUpdate(FormacaoEntity(
              id: m.id,
              nome: m.nome,
              sigla: m.sigla,
              nivel: m.nivel,
              ativo: m.ativo,
            ));
          } catch (e) {
            AppLogger.info('❌ [FORMACAO FATAL] $e | item: $item');
          }
        }
        AppLogger.info('✅ [FORMACOES] Sync concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha formacoes: $e');
      AppLogger.info(st);
    }
  }

  /// Observa as Formacoes reativamente
  Stream<List<FormacaoEntity>> watchFormacoes(String search) {
    final query = _db.select(_db.formacoes);
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        (t) => t.nome.lower().like(term) | t.nivel.lower().like(term),
      );
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Salva ou atualiza uma Formacao no banco local
  Future<void> saveFormacao(FormacaoEntity formacao) async {
    await _db.into(_db.formacoes).insertOnConflictUpdate(formacao);
  }

  /// Remove uma Formacao do banco local
  Future<void> deleteFormacao(String id) async {
    await (_db.delete(_db.formacoes)..where((t) => t.id.equals(id))).go();
  }

  // ═══════════════════════════════════════════
  // LABORATORIOS
  // ═══════════════════════════════════════════

  /// Sincroniza os Laboratórios da API
  Future<void> syncLaboratorios() async {
    try {
      AppLogger.info('🌐 [API] GET /api/laboratorios/...');
      final response = await _dio.get('/api/laboratorios/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        AppLogger.info('📦 [LABORATORIOS] Quantidade: ${data.length}');
        for (var item in data) {
          try {
            final m = LaboratorioModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.laboratorios).insertOnConflictUpdate(LaboratorioEntity(
              id: m.id,
              nome: m.nome,
              sigla: m.sigla,
              cnpj: m.cnpj,
              municipio: m.municipio,
              uf: m.uf,
              tipo: m.tipo,
              ativo: m.ativo,
            ));
          } catch (e) {
            AppLogger.info('❌ [LABORATORIO FATAL] $e | item: $item');
          }
        }
        AppLogger.info('✅ [LABORATORIOS] Sync concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha laboratorios: $e');
      AppLogger.info(st);
    }
  }

  /// Observa os Laboratórios reativamente
  Stream<List<LaboratorioEntity>> watchLaboratorios(String search) {
    final query = _db.select(_db.laboratorios);
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        (t) => t.nome.lower().like(term) | t.sigla.lower().like(term),
      );
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Salva ou atualiza um Laboratório no banco local
  Future<void> saveLaboratorio(LaboratorioEntity laboratorio) async {
    await _db.into(_db.laboratorios).insertOnConflictUpdate(laboratorio);
  }

  /// Remove um Laboratório do banco local
  Future<void> deleteLaboratorio(String id) async {
    await (_db.delete(_db.laboratorios)..where((t) => t.id.equals(id))).go();
  }
  // ═══════════════════════════════════════════
  // ESTADOS E MUNICIPIOS
  // ═══════════════════════════════════════════

  /// Sincroniza Estados da API
  Future<void> syncEstados() async {
    try {
      final response = await _dio.get('/api/estados/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        for (var item in data) {
          final m = item as Map<String, dynamic>;
          await _db.into(_db.estados).insertOnConflictUpdate(EstadoEntity(
            id: m['id']?.toString() ?? '',
            sigla: m['sigla']?.toString() ?? '',
            nome: m['nome']?.toString() ?? '',
          ));
        }
      }
    } catch (e) {
      AppLogger.info('❌ [ESTADOS Sync Error] $e');
    }
  }

  /// Sincroniza Municípios da API para uma UF específica
  Future<void> syncMunicipios(int ufId) async {
    try {
      // 1. Verificar se já existem municípios no banco local para este uf_id
      final existing = await (_db.select(_db.municipios)
            ..where((t) => t.ufId.equals(ufId.toString()))
            ..limit(1))
          .getSingleOrNull();

      if (existing != null) {
        AppLogger.info('ℹ️ [MUNICIPIOS] Cidades da UF $ufId já sincronizadas localmente.');
        return;
      }

      AppLogger.info('🌐 [API] Solicitando municípios para UF ID: $ufId');

      final response = await _dio.get(
        '/api/municipios/', 
        queryParameters: {'uf_id': ufId},
      );

      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }

        for (var item in data) {
          final m = item as Map<String, dynamic>;
          await _db.into(_db.municipios).insertOnConflictUpdate(MunicipioEntity(
                id: m['id']?.toString() ?? '',
                nome: m['nome']?.toString() ?? '',
                ufId: m['uf_id']?.toString() ?? m['uf']?.toString() ?? ufId.toString(),
              ));
        }
      }
    } catch (e) {
      AppLogger.info('❌ [MUNICIPIOS Sync Error] $e');
    }
  }

  /// Sincroniza Municípios da API (Global - mantenha para compatibilidade opcional)
  Future<void> syncMunicipiosGlobal() async {
    try {
      final response = await _dio.get('/api/municipios/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        for (var item in data) {
          final m = item as Map<String, dynamic>;
          await _db.into(_db.municipios).insertOnConflictUpdate(MunicipioEntity(
                id: m['id']?.toString() ?? '',
                nome: m['nome']?.toString() ?? '',
                ufId: m['uf_id']?.toString() ?? m['uf']?.toString() ?? '',
              ));
        }
      }
    } catch (e) {
      AppLogger.info('❌ [MUNICIPIOS Sync Error] $e');
    }
  }

  /// Observa Estados reativamente
  Stream<List<EstadoEntity>> watchEstados({String search = ''}) {
    final query = _db.select(_db.estados);
    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where((t) => t.nome.lower().like(term) | t.sigla.lower().like(term));
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.sigla)]);
    return query.watch();
  }

  /// Observa Municípios filtrados por UF
  Stream<List<MunicipioEntity>> watchMunicipiosByUf(String? ufId) {
    final query = _db.select(_db.municipios);
    if (ufId != null && ufId.isNotEmpty) {
      query.where((t) => t.ufId.equals(ufId));
    }
    query.orderBy([(t) => drift.OrderingTerm(expression: t.nome)]);
    return query.watch();
  }

  /// Observa todos os Municípios com pesquisa e join
  Stream<List<MunicipioWithEstado>> watchMunicipios(String search, [String? ufId]) {
    final query = _db.select(_db.municipios).join([
      drift.leftOuterJoin(_db.estados, _db.estados.id.equalsExp(_db.municipios.ufId)),
    ]);

    drift.Expression<bool>? condition;

    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      condition = _db.municipios.nome.lower().like(term);
    }

    if (ufId != null && ufId.isNotEmpty) {
      final ufCondition = _db.municipios.ufId.equals(ufId);
      condition = condition != null ? condition & ufCondition : ufCondition;
    }

    if (condition != null) {
      query.where(condition);
    }

    query.orderBy([drift.OrderingTerm(expression: _db.municipios.nome)]);

    return query.watch().map((rows) => rows.map((row) => MunicipioWithEstado(
          municipio: row.readTable(_db.municipios),
          estado: row.readTableOrNull(_db.estados),
        )).toList());
  }
}

class MunicipioWithEstado {
  final MunicipioEntity municipio;
  final EstadoEntity? estado;
  MunicipioWithEstado({required this.municipio, this.estado});
}
