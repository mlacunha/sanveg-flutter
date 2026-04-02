import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/network/dio_client.dart';

final levantamentosRepositoryProvider =
    Provider<LevantamentosRepository>((ref) {
  return LevantamentosRepository(
    db: ref.watch(databaseProvider),
    dio: ref.watch(dioProvider),
  );
});

class LevantamentosRepository {
  final AppDatabase _db;
  final Dio _dio;

  LevantamentosRepository({
    required AppDatabase db,
    required Dio dio,
  })  : _db = db,
        _dio = dio;

  // ═══════════════════════════════════════════
  // PROPRIEDADES
  // ═══════════════════════════════════════════

  Future<void> syncPropriedades() async {
    try {
      AppLogger.info('🌐 [API] GET /api/propriedades/...');
      final response = await _dio.get('/api/propriedades/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }

        AppLogger.info('📦 [PROPRIEDADES] Quantidade: ${data.length}');
        for (var item in data) {
          try {
            final m = item as Map<String, dynamic>;
            await _db
                .into(_db.propriedades)
                .insertOnConflictUpdate(PropriedadeEntity(
                  id: m['id'] ??
                      m['n_cadastro'] ??
                      DateTime.now().toIso8601String(),
                  nCadastro: m['n_cadastro'],
                  cpfCnpj: m['cpf_cnpj'],
                  rgIe: m['RG_IE'],
                  nome: m['nome'] ?? 'Sem Nome',
                  cep: m['CEP'],
                  endereco: m['endereco'],
                  bairro: m['bairro'],
                  municipio: m['municipio'],
                  uf: m['UF'],
                  areaTotal: double.tryParse(m['area_total']?.toString() ?? ''),
                  destinoProducao: m['destino_producao'],
                  idProprietario: m['proprietario_data']?['id']?.toString() ?? m['id_proprietario']?.toString(),
                  classificacao: m['classificacao'],
                  producaoFamiliar: m['producao_familiar'],
                  latitude:
                      double.tryParse(m['latitude']?.toString() ?? '0') ?? 0,
                  longitude:
                      double.tryParse(m['longitude']?.toString() ?? '0') ?? 0,
                  municipioId: (m['municipio_info']?['id'])?.toString() ?? m['municipio_id']?.toString(),
                  ufId: (m['uf_info']?['id'])?.toString() ?? m['uf_id']?.toString(),
                ));
          } catch (e) {
            AppLogger.info('❌ [PROPRIEDADE Sync Error] $e | item: $item');
          }
        }
        AppLogger.info('✅ [PROPRIEDADES] Sync concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha propriedades: $e');
      AppLogger.info(st);
    }
  }

  /// Observa as Propriedades reativamente com nomes de Município e Produtor
  Stream<List<PropriedadeWithDetails>> watchPropriedades(String search) {
    final query = _db.select(_db.propriedades).join([
      drift.leftOuterJoin(_db.municipios,
          _db.municipios.id.equalsExp(_db.propriedades.municipioId)),
      drift.leftOuterJoin(_db.produtores,
          _db.produtores.id.equalsExp(_db.propriedades.idProprietario)),
    ]);

    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(_db.propriedades.nome.lower().like(term) |
          _db.propriedades.nCadastro.lower().like(term));
    }

    query.orderBy([drift.OrderingTerm.asc(_db.propriedades.nome)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return PropriedadeWithDetails(
          propriedade: row.readTable(_db.propriedades),
          municipio: row.readTableOrNull(_db.municipios),
          produtor: row.readTableOrNull(_db.produtores),
        );
      }).toList();
    });
  }

  /// Retorna as listas de propriedades diretamente (sem stream)
  Future<List<PropriedadeEntity>> getAllPropriedades() async {
    return await _db.select(_db.propriedades).get();
  }

  /// Salva ou atualiza uma Propriedade no banco local
  Future<void> savePropriedade(PropriedadeEntity propriedade) async {
    await _db.into(_db.propriedades).insertOnConflictUpdate(propriedade);
  }

  /// Remove uma Propriedade do banco local
  Future<void> deletePropriedade(String id) async {
    await (_db.delete(_db.propriedades)..where((t) => t.id.equals(id))).go();
  }
}
