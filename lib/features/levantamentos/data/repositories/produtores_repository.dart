import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/database/app_database.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/database/database_provider.dart';
import '../models/produtor_model.dart';

final produtoresRepositoryProvider = Provider<ProdutoresRepository>((ref) {
  return ProdutoresRepository(
    db: ref.watch(databaseProvider),
    dio: ref.watch(dioProvider),
  );
});

class ProdutorWithLocalidade {
  final ProdutorEntity produtor;
  final EstadoEntity? estado;
  final MunicipioEntity? municipio;

  ProdutorWithLocalidade({
    required this.produtor,
    this.estado,
    this.municipio,
  });
}

class ProdutoresRepository {
  final AppDatabase _db;
  final Dio _dio;

  ProdutoresRepository({
    required AppDatabase db,
    required Dio dio,
  })  : _db = db,
        _dio = dio;

  // ═══════════════════════════════════════════
  // PRODUTORES
  // ═══════════════════════════════════════════

  /// Sincroniza os Produtores da API
  Future<void> syncProdutores() async {
    try {
      AppLogger.info('🌐 [API] GET /api/produtores/...');
      final response = await _dio.get('/api/produtores/');
      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> data = [];
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map) {
          final map = response.data as Map;
          data = map['results'] ?? map['data'] ?? map['items'] ?? [];
        }
        
        AppLogger.info('📦 [PRODUTORES] Quantidade: ${data.length}');
        for (var item in data) {
          try {
            final m = ProdutorModel.fromJson(item as Map<String, dynamic>);
            await _db.into(_db.produtores).insertOnConflictUpdate(ProdutorEntity(
              id: m.id,
              nome: m.nome,
              nCadastro: m.nCadastro,
              cpfCnpj: m.cpfCnpj,
              rgIe: m.rgIe,
              telefone: m.telefone,
              email: m.email,
              cep: m.cep,
              endereco: m.endereco,
              bairro: m.bairro,
              ufId: m.ufId,
              municipioId: m.municipioId,
              uf: m.uf,
              municipio: m.municipio,
              ativo: m.ativo,
            ));
          } catch (e) {
            AppLogger.info('❌ [PRODUTOR Sync Error] $e | item: $item');
          }
        }

        AppLogger.info('✅ [PRODUTORES] Sync concluído.');
      }
    } catch (e, st) {
      AppLogger.info('❌ [API ERROR] Falha produtores: $e');
      AppLogger.info(st);
    }
  }

  /// Observa os Produtores reativamente com nomes de Estado e Município
  Stream<List<ProdutorWithLocalidade>> watchProdutores(String search) {
    final query = _db.select(_db.produtores).join([
      drift.leftOuterJoin(_db.estados, _db.estados.id.equalsExp(_db.produtores.ufId)),
      drift.leftOuterJoin(_db.municipios, _db.municipios.id.equalsExp(_db.produtores.municipioId)),
    ]);

    if (search.isNotEmpty) {
      final term = '%${search.toLowerCase()}%';
      query.where(
        _db.produtores.nome.lower().like(term) | 
        _db.produtores.cpfCnpj.lower().like(term)
      );
    }

    query.orderBy([drift.OrderingTerm(expression: _db.produtores.nome)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return ProdutorWithLocalidade(
          produtor: row.readTable(_db.produtores),
          estado: row.readTableOrNull(_db.estados),
          municipio: row.readTableOrNull(_db.municipios),
        );
      }).toList();
    });
  }

  /// Salva ou atualiza um Produtor no banco local
  Future<void> saveProdutor(ProdutorEntity produtor) async {
    await _db.into(_db.produtores).insertOnConflictUpdate(produtor);
  }

  /// Remove um Produtor do banco local
  Future<void> deleteProdutor(String id) async {
    await (_db.delete(_db.produtores)..where((t) => t.id.equals(id))).go();
  }
}
