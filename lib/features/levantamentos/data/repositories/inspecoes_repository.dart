import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/database/app_database.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/database/database_provider.dart';

final inspecoesRepositoryProvider = Provider<InspecoesRepository>((ref) {
  return InspecoesRepository(
    db: ref.watch(databaseProvider),
    dio: ref.watch(dioProvider),
  );
});

class InspecaoWithPropriedade {
  final InspecaoEntity inspecao;
  final PropriedadeEntity? propriedade;
  final String? resultadoGeral;

  InspecaoWithPropriedade({
    required this.inspecao,
    this.propriedade,
    this.resultadoGeral,
  });

  InspecaoWithPropriedade copyWith({
    InspecaoEntity? inspecao,
    PropriedadeEntity? propriedade,
    String? resultadoGeral,
  }) {
    return InspecaoWithPropriedade(
      inspecao: inspecao ?? this.inspecao,
      propriedade: propriedade ?? this.propriedade,
      resultadoGeral: resultadoGeral ?? this.resultadoGeral,
    );
  }
}

/// Valores canônicos em [AreaProgramaEntity.resultado]: `NORMAL`, `SUSPEITA`, `POSITIVO`.
/// Dados legados: `FOCO` e `POSITIVO` antigo convergem para `POSITIVO`.
String? normalizeResultadoCampo(String? valor) {
  if (valor == null || valor.trim().isEmpty) return null;
  final u = valor.trim().toUpperCase();
  if (u == 'FOCO' || u == 'POSITIVO') return 'POSITIVO';
  if (u == 'SUSPEITA') return 'SUSPEITA';
  if (u == 'NORMAL') return 'NORMAL';
  return valor.trim();
}

String? piorResultadoGeral(String? r1, String? r2) {
  final a = normalizeResultadoCampo(r1);
  final b = normalizeResultadoCampo(r2);
  if (a == null || a.isEmpty) return b;
  if (b == null || b.isEmpty) return a;
  const rank = {'POSITIVO': 3, 'SUSPEITA': 2, 'NORMAL': 1};
  final va = rank[a.toUpperCase()] ?? 0;
  final vb = rank[b.toUpperCase()] ?? 0;
  return va >= vb ? a : b;
}

class InspecaoCompleta {
  final InspecaoEntity inspecao;
  final List<AreaCompleta> areas;

  InspecaoCompleta({
    required this.inspecao,
    required this.areas,
  });
}

class AreaCompleta {
  final AreaInspecionadaEntity area;
  final List<ProgramaCompleto> programas;

  AreaCompleta({
    required this.area,
    required this.programas,
  });
}

class ProgramaCompleto {
  final AreaProgramaEntity programa;
  final List<AmostraColetadaEntity> amostras;

  ProgramaCompleto({
    required this.programa,
    required this.amostras,
  });
}

class AmostraComDetalhes {
  final AmostraColetadaEntity amostra;
  final AreaProgramaEntity areaPrograma;
  final AreaInspecionadaEntity area;
  final InspecaoEntity inspecao;
  final PropriedadeEntity? propriedade;

  AmostraComDetalhes({
    required this.amostra,
    required this.areaPrograma,
    required this.area,
    required this.inspecao,
    this.propriedade,
  });
}

class InspecoesRepository {
  final AppDatabase _db;
  final Dio _dio;

  InspecoesRepository({
    required AppDatabase db,
    required Dio dio,
  })  : _db = db,
        _dio = dio;

  /// Registra log de auditoria técnica para acesso a registros sensíveis (SVEGPA)
  Future<void> logAuditAccess({
    required String evento,
    required String recurso,
    String? recursoId,
    String? usuarioId,
  }) async {
    final log = AuditLogEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      evento: evento,
      recurso: recurso,
      recursoId: recursoId,
      usuarioId: usuarioId,
      dataAcesso: DateTime.now(),
    );
    await _db.into(_db.auditLogs).insert(log);
  }

  Stream<List<InspecaoWithPropriedade>> watchInspecoes() {
    final query = _db.select(_db.inspecoes).join([
      drift.leftOuterJoin(
        _db.propriedades,
        _db.propriedades.id.equalsExp(_db.inspecoes.propriedadeId),
      ),
      drift.leftOuterJoin(
        _db.areasInspecionadas,
        _db.areasInspecionadas.inspecaoId.equalsExp(_db.inspecoes.id),
      ),
      drift.leftOuterJoin(
        _db.areasProgramas,
        _db.areasProgramas.areaId.equalsExp(_db.areasInspecionadas.id),
      ),
    ]);

    // Ordenar pelas mais recentes
    query.orderBy([drift.OrderingTerm(expression: _db.inspecoes.dataInspecao, mode: drift.OrderingMode.desc)]);

    return query.watch().map((rows) {
      final map = <String, InspecaoWithPropriedade>{};
      for (var row in rows) {
        final insp = row.readTable(_db.inspecoes);
        final prop = row.readTableOrNull(_db.propriedades);
        final prog = row.readTableOrNull(_db.areasProgramas);

        if (!map.containsKey(insp.id)) {
          map[insp.id] = InspecaoWithPropriedade(
            inspecao: insp,
            propriedade: prop,
            resultadoGeral: prog?.resultado,
          );
        } else {
          final existing = map[insp.id]!;
          final newStatus = piorResultadoGeral(existing.resultadoGeral, prog?.resultado);
          map[insp.id] = existing.copyWith(resultadoGeral: newStatus);
        }
      }
      return map.values.toList();
    });
  }

  /// Retorna todas as amostras coletadas com contexto de inspeção e propriedade
  Stream<List<AmostraComDetalhes>> watchAllAmostrasComDetalhes() {
    final query = _db.select(_db.amostrasColetadas).join([
      drift.innerJoin(
        _db.areasProgramas,
        _db.areasProgramas.id.equalsExp(_db.amostrasColetadas.areaProgramaId),
      ),
      drift.innerJoin(
        _db.areasInspecionadas,
        _db.areasInspecionadas.id.equalsExp(_db.areasProgramas.areaId),
      ),
      drift.innerJoin(
        _db.inspecoes,
        _db.inspecoes.id.equalsExp(_db.areasInspecionadas.inspecaoId),
      ),
      drift.leftOuterJoin(
        _db.propriedades,
        _db.propriedades.id.equalsExp(_db.inspecoes.propriedadeId),
      ),
    ]);
    query.orderBy([
      drift.OrderingTerm(
          expression: _db.inspecoes.dataInspecao,
          mode: drift.OrderingMode.desc),
    ]);
    return query.watch().map((rows) => rows
        .map((row) => AmostraComDetalhes(
              amostra: row.readTable(_db.amostrasColetadas),
              areaPrograma: row.readTable(_db.areasProgramas),
              area: row.readTable(_db.areasInspecionadas),
              inspecao: row.readTable(_db.inspecoes),
              propriedade: row.readTableOrNull(_db.propriedades),
            ))
        .toList());
  }

  /// Busca uma inspeção completa (com áreas, programas e amostras) pelo seu ID
  Future<InspecaoCompleta?> getInspecaoCompleta(String inspecaoId) async {
    // 1. Busca a Inspecao
    final inspecao = await (_db.select(_db.inspecoes)..where((t) => t.id.equals(inspecaoId))).getSingleOrNull();
    if (inspecao == null) return null;

    // 2. Busca as Areas
    final areas = await (_db.select(_db.areasInspecionadas)
          ..where((t) => t.inspecaoId.equals(inspecaoId)))
        .get();

    final List<AreaCompleta> areasCompletas = [];

    for (var area in areas) {
      // 3. Busca os Programas da Area
      final programas = await (_db.select(_db.areasProgramas)
            ..where((t) => t.areaId.equals(area.id)))
          .get();

      final List<ProgramaCompleto> programasCompletos = [];

      for (var programa in programas) {
        // 4. Busca as Amostras do Programa
        final amostrasRaw = await (_db.select(_db.amostrasColetadas)
              ..where((t) => t.areaProgramaId.equals(programa.id)))
            .get();

        // 5. Normaliza: reconstrói parteColetada a partir dos booleanos
        //    para registros salvos antes do campo string existir
        final amostras = amostrasRaw.map((am) {
          final pc = am.parteColetada;
          if (pc != null && pc.isNotEmpty) return am; // já tem o campo — ok

          // Monta a string a partir dos campos booleanos
          final partes = <String>[
            if (am.raiz) 'Raiz',
            if (am.caule) 'Caule',
            if (am.peciolo) 'Pecíolo',
            if (am.folha) 'Folha',
            if (am.fruto) 'Fruto',
            if (am.flor) 'Flor',
            if (am.semente) 'Semente',
          ];
          if (partes.isEmpty) return am; // sem dados — nada a fazer

          AppLogger.info('🔧 [getInspecaoCompleta] Normalizando amostra ${am.id}: ${partes.join(', ')}');
          return am.copyWith(parteColetada: drift.Value(partes.join(', ')));
        }).toList();

        programasCompletos.add(ProgramaCompleto(programa: programa, amostras: amostras));
      }

      areasCompletas.add(AreaCompleta(area: area, programas: programasCompletos));
    }

    return InspecaoCompleta(inspecao: inspecao, areas: areasCompletas);
  }

  /// Busca uma amostra diretamente do banco pelo ID, com normalização de parteColetada.
  /// Usado para garantir dados frescos antes de abrir o modal de edição.
  Future<AmostraColetadaEntity?> getAmostraById(String id) async {
    final am = await (_db.select(_db.amostrasColetadas)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (am == null) return null;

    // Normaliza parteColetada a partir dos booleanos (registros legados)
    final pc = am.parteColetada;
    if (pc != null && pc.isNotEmpty) return am;

    final partes = <String>[
      if (am.raiz) 'Raiz',
      if (am.caule) 'Caule',
      if (am.peciolo) 'Pecíolo',
      if (am.folha) 'Folha',
      if (am.fruto) 'Fruto',
      if (am.flor) 'Flor',
      if (am.semente) 'Semente',
    ];
    if (partes.isEmpty) return am;

    AppLogger.info('🔧 [getAmostraById] Normalizando ${am.id}: ${partes.join(', ')}');
    return am.copyWith(parteColetada: drift.Value(partes.join(', ')));
  }

  /// Atualiza somente os campos editáveis da amostra (envelope, partes, lat/lng,
  /// laboratório, processo, resultado, laudo). Não toca nas outras tabelas.
  Future<void> saveAmostraSimples(AmostraColetadaEntity amostra) async {
    await _db.into(_db.amostrasColetadas).insertOnConflictUpdate(amostra);
  }

  /// Salva uma inspeção completa no banco local, usando batch para garantir atomicidade e performance.
  Future<void> saveInspecaoCompleta(InspecaoCompleta dados) async {
    await _db.transaction(() async {
      final inspecaoLocal = await (_db.select(_db.inspecoes)..where((t) => t.id.equals(dados.inspecao.id))).getSingleOrNull();
      
      InspecaoEntity inspecaoFinal = dados.inspecao;

      // Se já existe e está apenas atualizando (seja via sync ou uso local), preserva a autoria.
      if (inspecaoLocal != null) {
        inspecaoFinal = inspecaoFinal.copyWith(
          idUsuario: drift.Value(inspecaoLocal.idUsuario ?? inspecaoFinal.idUsuario),
          idOrgao: drift.Value(inspecaoLocal.idOrgao ?? inspecaoFinal.idOrgao),
        );
      }

      // Limpeza prévia: excluir filhas antigas, se for uma atualização
      final areasAntigas = await (_db.select(_db.areasInspecionadas)
            ..where((t) => t.inspecaoId.equals(dados.inspecao.id)))
          .get();
      for (var aAntiga in areasAntigas) {
        final progsAntigos = await (_db.select(_db.areasProgramas)
              ..where((t) => t.areaId.equals(aAntiga.id)))
            .get();
        for (var pAntigo in progsAntigos) {
          await (_db.delete(_db.amostrasColetadas)..where((t) => t.areaProgramaId.equals(pAntigo.id))).go();
        }
        await (_db.delete(_db.areasProgramas)..where((t) => t.areaId.equals(aAntiga.id))).go();
      }
      await (_db.delete(_db.areasInspecionadas)..where((t) => t.inspecaoId.equals(dados.inspecao.id))).go();

      await _db.batch((batch) {
        // 1. Salva a Inspeção (Upsert)
        batch.insertAllOnConflictUpdate(_db.inspecoes, [inspecaoFinal]);

        // 2. Insere Áreas e Filhas (Upsert)
        for (var areaCompleta in dados.areas) {
          batch.insertAllOnConflictUpdate(_db.areasInspecionadas, [areaCompleta.area]);

          for (var progCompleto in areaCompleta.programas) {
            batch.insertAllOnConflictUpdate(_db.areasProgramas, [progCompleto.programa]);

            if (progCompleto.amostras.isNotEmpty) {
              batch.insertAllOnConflictUpdate(_db.amostrasColetadas, progCompleto.amostras);
            }
          }
        }
      });
    });
  }

  /// Apaga a Inspeção e tudo associado a ela
  Future<void> deleteInspecao(String inspecaoId) async {
    await _db.transaction(() async {
      final areas = await (_db.select(_db.areasInspecionadas)..where((t) => t.inspecaoId.equals(inspecaoId))).get();
      for (var a in areas) {
        final progs = await (_db.select(_db.areasProgramas)..where((t) => t.areaId.equals(a.id))).get();
        for (var p in progs) {
          await (_db.delete(_db.amostrasColetadas)..where((t) => t.areaProgramaId.equals(p.id))).go();
        }
        await (_db.delete(_db.areasProgramas)..where((t) => t.areaId.equals(a.id))).go();
      }
      await (_db.delete(_db.areasInspecionadas)..where((t) => t.inspecaoId.equals(inspecaoId))).go();
      await (_db.delete(_db.inspecoes)..where((t) => t.id.equals(inspecaoId))).go();
    });
  }

  // ---------------------------------------------------------------------------
  // SINCRONIZAÇÃO
  // ---------------------------------------------------------------------------


  /// Sincroniza inspeções: envia pendentes e baixa as do servidor.
  /// IMPORTANTE: A API NÃO retorna áreas/programas/amostras inline no endpoint
  /// principal. Por isso, cada nível é buscado separadamente via seus endpoints.
  Future<void> syncInspecoes() async {
    // 1. Enviar as pendentes primeiro
    await syncInspecoesPendentes();

    // 2. Baixar as do servidor
    try {
      AppLogger.info('🌐 [API] GET /api/termo-inspecao/...');
      final response = await _dio.get('/api/termo-inspecao/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data as List<dynamic>;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = (map['results'] ?? map['data'] ?? map['items'] ?? []) as List<dynamic>;
        }

        AppLogger.info('📦 [INSPEÇÕES] Quantidade recebida: ${data.length}');
        for (var item in data) {
          try {
            final m = item as Map<String, dynamic>;
            final inspecao = InspecaoEntity(
              id: m['id']?.toString() ?? DateTime.now().toIso8601String(),
              propriedadeId: m['id_propriedade']?.toString() ?? m['propriedade_id']?.toString(),
              usuarioId: m['id_usuario']?.toString() ?? m['usuario_id']?.toString(),
              auxiliarId: m['id_auxiliar']?.toString() ?? m['auxiliar_id']?.toString(),
              dataInspecao: DateTime.tryParse(
                    m['data']?.toString() ?? m['data_inspecao']?.toString() ?? '',
                  ) ??
                  DateTime.now(),
              termoInspecao: m['ficha_inspecao']?.toString() ?? m['termo_inspecao']?.toString(),
              termoManual: m['termo_manual'] == true,
              termoColeta: m['termo_coleta']?.toString(),
              termoColetaManual: m['termo_coleta_manual'] == true,
              status: m['status']?.toString() ?? 'sincronizado',
              statusHomologacao: m['status_homologacao']?.toString() ?? 'aberto',
              idUsuario: m['id_usuario']?.toString(),
              idOrgao: m['id_orgao']?.toString(),
            );

            // Não sobrescrever inspeções locais ainda não enviadas
            final inspecaoLocal = await (_db.select(_db.inspecoes)
                  ..where((t) => t.id.equals(inspecao.id)))
                .getSingleOrNull();
            if (inspecaoLocal != null && inspecaoLocal.status == 'rascunho') {
              AppLogger.info('⚠️ [INSPEÇÕES] Ignorando ${inspecao.id} — está como "rascunho" localmente.');
              continue;
            }

            // A API retorna áreas em endpoints separados — buscar via cascata
            final areasCompletas = await _syncAreasForInspecao(inspecao.id);

            final inspecaoCompleta = InspecaoCompleta(inspecao: inspecao, areas: areasCompletas);
            await saveInspecaoCompleta(inspecaoCompleta);
          } catch (e) {
            AppLogger.info('❌ [INSPEÇÕES Sync Parse Error] $e | item: $item');
          }
        }
        AppLogger.info('✅ [INSPEÇÕES] Sync (download) concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha inspeções: $e');
      AppLogger.info(st);
    }
  }

  /// Busca áreas de uma inspeção via GET /api/area-inspecionada/?id_termo_inspecao=
  Future<List<AreaCompleta>> _syncAreasForInspecao(String inspecaoId) async {
    final List<AreaCompleta> areasCompletas = [];
    try {
      final areaResp = await _dio.get('/api/area-inspecionada/', queryParameters: {
        'id_termo_inspecao': inspecaoId,
        'limit': 200,
      });
      if (areaResp.statusCode != 200 || areaResp.data == null) return [];

      final List<dynamic> areasList = areaResp.data is List
          ? areaResp.data as List<dynamic>
          : ((areaResp.data as Map)['results'] as List<dynamic>? ?? []);

      AppLogger.info('  📍 [ÁREAS] Inspeção $inspecaoId: ${areasList.length} área(s)');

      for (var a in areasList) {
        final aMap = a as Map<String, dynamic>;
        final areaId = aMap['id']?.toString() ?? '';
        if (areaId.isEmpty) continue;

        final area = AreaInspecionadaEntity(
          id: areaId,
          inspecaoId: inspecaoId,
          nomeLocal: aMap['nome_local']?.toString(),
          tipoArea: aMap['tipo_area']?.toString(),
          latitude: double.tryParse(aMap['latitude']?.toString() ?? ''),
          longitude: double.tryParse(aMap['longitude']?.toString() ?? ''),
          obs: aMap['obs']?.toString(),
        );

        final programasCompletos = await _syncProgramasForArea(areaId);
        areasCompletas.add(AreaCompleta(area: area, programas: programasCompletos));
      }
    } catch (e) {
      AppLogger.info('❌ [ÁREAS Sync Error] inspecao=$inspecaoId: $e');
    }
    return areasCompletas;
  }

  /// Busca programas de uma área via GET /api/area-programa/?id_area=
  Future<List<ProgramaCompleto>> _syncProgramasForArea(String areaId) async {
    final List<ProgramaCompleto> programasCompletos = [];
    try {
      final progResp = await _dio.get('/api/area-programa/', queryParameters: {
        'id_area': areaId,
        'limit': 200,
      });
      if (progResp.statusCode != 200 || progResp.data == null) return [];

      final List<dynamic> progList = progResp.data is List
          ? progResp.data as List<dynamic>
          : ((progResp.data as Map)['results'] as List<dynamic>? ?? []);

      AppLogger.info('    🌿 [PROGRAMAS] Área $areaId: ${progList.length} programa(s)');

      for (var p in progList) {
        final pMap = p as Map<String, dynamic>;
        final progId = pMap['id']?.toString() ?? '';
        if (progId.isEmpty) continue;

        final programa = AreaProgramaEntity(
          id: progId,
          areaId: areaId,
          programaId: pMap['id_programa']?.toString() ?? pMap['programa_id']?.toString() ?? '',
          especie: pMap['especie']?.toString(),
          variedade: pMap['variedade']?.toString(),
          materialMultiplicacao: pMap['material_multiplicacao']?.toString(),
          origem: pMap['origem']?.toString(),
          idadePlantio: pMap['idade_plantio']?.toString(),
          areaPlantada: pMap['area_plantada']?.toString(),
          numeroPlantas: pMap['numero_plantas']?.toString(),
          numeroInspecionadas: pMap['numero_inspecionadas']?.toString(),
          numeroSuspeitas: pMap['numero_suspeitas']?.toString(),
          resultado: normalizeResultadoCampo(pMap['resultado']?.toString()),
          latitude: double.tryParse(pMap['latitude']?.toString() ?? ''),
          longitude: double.tryParse(pMap['longitude']?.toString() ?? ''),
          obs: pMap['obs']?.toString(),
        );

        final amostras = await _syncAmostrasForPrograma(progId);
        programasCompletos.add(ProgramaCompleto(programa: programa, amostras: amostras));
      }
    } catch (e) {
      AppLogger.info('❌ [PROGRAMAS Sync Error] area=$areaId: $e');
    }
    return programasCompletos;
  }

  /// Busca amostras de um programa via GET /api/amostra-coletada/?id_area_programa=
  Future<List<AmostraColetadaEntity>> _syncAmostrasForPrograma(String areaProgramaId) async {
    try {
      final amResp = await _dio.get('/api/amostra-coletada/', queryParameters: {
        'id_area_programa': areaProgramaId,
        'limit': 200,
      });
      if (amResp.statusCode != 200 || amResp.data == null) return [];

      final List<dynamic> amList = amResp.data is List
          ? amResp.data as List<dynamic>
          : ((amResp.data as Map)['results'] as List<dynamic>? ?? []);

      return amList
          .map((am) {
            final amMap = am as Map<String, dynamic>;
            final amId = amMap['id']?.toString() ?? '';
            if (amId.isEmpty) return null;
            return AmostraColetadaEntity(
              id: amId,
              areaProgramaId: areaProgramaId,
              envelope: amMap['envelope']?.toString(),
              raiz: amMap['raiz'] == true,
              caule: amMap['caule'] == true,
              peciolo: amMap['peciolo'] == true,
              folha: amMap['folha'] == true,
              fruto: amMap['fruto'] == true,
              flor: amMap['flor'] == true,
              semente: amMap['semente'] == true,
              parteColetada: amMap['parte_coletada']?.toString(),
              latitude: double.tryParse(amMap['latitude']?.toString() ?? ''),
              longitude: double.tryParse(amMap['longitude']?.toString() ?? ''),
              dataEnvioLaboratorio: amMap['data_envio_laboratorio']?.toString(),
              laboratorioId: amMap['id_laboratorio']?.toString() ?? amMap['laboratorio_id']?.toString(),
              processoSei: amMap['processo_sei']?.toString(),
              dataResultado: amMap['data_resultado']?.toString(),
              resultadoLaboratorio: amMap['resultado_laboratorio']?.toString(),
              laudoArquivo: amMap['laudo_arquivo']?.toString(),
            );
          })
          .whereType<AmostraColetadaEntity>()
          .toList();
    } catch (e) {
      AppLogger.info('❌ [AMOSTRAS Sync Error] programa=$areaProgramaId: $e');
      return [];
    }
  }

  // ---------------------------------------------------------------------------
  // ENVIO (PUSH)
  // ---------------------------------------------------------------------------

  /// Tenta enviar as inspeções pendentes para a API
  Future<void> syncInspecoesPendentes() async {
    final pendentes = await (_db.select(_db.inspecoes)..where((t) => t.status.equals('rascunho'))).get();

    for (var inspecao in pendentes) {
      // Bloquear PUT/PATCH se já estiver homologado (segurança SVEGPA)
      if (inspecao.statusHomologacao == 'homologado') {
        AppLogger.info('🔒 [INSPEÇÕES] Tentativa de sync bloqueada: Inspeção ${inspecao.id} é um documento homologado e com fé pública.');
        continue;
      }

      try {
        final completa = await getInspecaoCompleta(inspecao.id);
        if (completa == null) continue;

        final payload = _buildPayload(completa);
        AppLogger.info('🌐 [API] POST /api/termo-inspecao/ ... enviando ${inspecao.id}');

        final response = await _dio.post('/api/termo-inspecao/', data: payload);

        if (response.statusCode == 200 || response.statusCode == 201) {
          // Marca como enviada
          await _db.into(_db.inspecoes).insertOnConflictUpdate(
            inspecao.copyWith(status: 'enviado'),
          );
          AppLogger.info('✅ [INSPEÇÃO] Sincronizada ${inspecao.id}');
        }
      } catch (e) {
        AppLogger.info('❌ [API ERROR] Falha Inspecao ${inspecao.id}: $e');
      }
    }
  }

  Map<String, dynamic> _buildPayload(InspecaoCompleta ic) {
    return {
      'id': ic.inspecao.id,
      'id_propriedade': ic.inspecao.propriedadeId,
      'usuario_id': ic.inspecao.usuarioId,
      'id_auxiliar': ic.inspecao.auxiliarId,
      'data': ic.inspecao.dataInspecao.toIso8601String(),
      'ficha_inspecao': ic.inspecao.termoManual ? ic.inspecao.termoInspecao : null,
      'termo_manual': ic.inspecao.termoManual,
      'termo_coleta': ic.inspecao.termoColetaManual ? ic.inspecao.termoColeta : null,
      'termo_coleta_manual': ic.inspecao.termoColetaManual,
      'status': ic.inspecao.status,
      'status_homologacao': ic.inspecao.statusHomologacao,
      'id_usuario': ic.inspecao.idUsuario,
      'id_orgao': ic.inspecao.idOrgao,
      'areas': ic.areas
          .map((ac) => {
                'id': ac.area.id,
                'nome_local': ac.area.nomeLocal,
                'tipo_area': ac.area.tipoArea,
                'latitude': ac.area.latitude,
                'longitude': ac.area.longitude,
                'obs': ac.area.obs,
                'programas': ac.programas
                    .map((pc) => {
                          'id': pc.programa.id,
                          'id_programa': pc.programa.programaId,
                          'especie': pc.programa.especie,
                          'variedade': pc.programa.variedade,
                          'material_multiplicacao': pc.programa.materialMultiplicacao,
                          'origem': pc.programa.origem,
                          'idade_plantio': pc.programa.idadePlantio,
                          'area_plantada': pc.programa.areaPlantada,
                          'numero_plantas': pc.programa.numeroPlantas,
                          'numero_inspecionadas': pc.programa.numeroInspecionadas,
                          'numero_suspeitas': pc.programa.numeroSuspeitas,
                          'resultado': pc.programa.resultado,
                          'latitude': pc.programa.latitude,
                          'longitude': pc.programa.longitude,
                          'obs': pc.programa.obs,
                          'amostras': pc.amostras
                              .map((am) => {
                                    'id': am.id,
                                    'envelope': am.envelope,
                                    'raiz': am.raiz,
                                    'caule': am.caule,
                                    'peciolo': am.peciolo,
                                    'folha': am.folha,
                                    'fruto': am.fruto,
                                    'flor': am.flor,
                                    'semente': am.semente,
                                    'parte_coletada': am.parteColetada,
                                    'latitude': am.latitude,
                                    'longitude': am.longitude,
                                    'data_envio_laboratorio': am.dataEnvioLaboratorio,
                                    'id_laboratorio': am.laboratorioId,
                                    'processo_sei': am.processoSei,
                                    'data_resultado': am.dataResultado,
                                    'resultado_laboratorio': am.resultadoLaboratorio,
                                    'laudo_arquivo': am.laudoArquivo,
                                  })
                              .toList(),
                        })
                    .toList(),
              })
          .toList(),
    };
  }

  // ---------------------------------------------------------------------------
  // FOTOS DA INSPECÃO (ÁREA PROGRAMA)
  // ---------------------------------------------------------------------------

  Future<void> salvarFotoLocal(InspecaoFotoEntity foto) async {
    await _db.into(_db.inspecaoFotos).insertOnConflictUpdate(foto);
  }

  Future<List<InspecaoFotoEntity>> getFotosPorAreaPrograma(String areaProgramaId) async {
    return (_db.select(_db.inspecaoFotos)
          ..where((t) => t.areaProgramaId.equals(areaProgramaId)))
        .get();
  }

  Future<void> deleteFotoLocal(String id) async {
    await (_db.delete(_db.inspecaoFotos)..where((t) => t.id.equals(id))).go();
  }

  Future<void> uploadFotoDaInspecao(String areaProgramaId, String filePath) async {
    try {
      AppLogger.info('🌐 [API] POST /api/inspecoes/foto/$areaProgramaId');
      
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });

      final response = await _dio.post(
        '/api/inspecoes/foto/$areaProgramaId',
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.info('✅ [FOTO] Upload concluído para Área/Programa $areaProgramaId');
      } else {
        throw Exception('Falha ao enviar foto: STATUS ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.info('❌ [API ERROR] Erro no upload da foto: $e');
      rethrow;
    }
  }
}
