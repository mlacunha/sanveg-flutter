import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../models/hospedeiro_model.dart';

final hospedeirosRepositoryProvider = Provider<HospedeirosRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final db = ref.watch(databaseProvider);
  return HospedeirosRepository(dio, db);
});

class HospedeirosRepository {
  final Dio _dio;
  final AppDatabase _db;

  HospedeirosRepository(this._dio, this._db);

  Future<void> sync() async {
    try {
      final response = await _dio.get('/api/hospedeiros/');
      final items = response.data is List
          ? response.data as List
          : response.data['items'] as List;

      for (final raw in items) {
        try {
          final m = HospedeiroModel.fromJson(raw as Map<String, dynamic>);
          final entity = HospedeirosCompanion.insert(
            id: m.id,
            idPrograma: m.idPrograma,
            nomeComum: m.nomeComum,
            nomeCientifico: Value(m.nomeCientifico),
          );
          await _db.into(_db.hospedeiros).insertOnConflictUpdate(entity);
        } catch (e) {
          // ignore: avoid_print
          AppLogger.info('❌ [HospedeirosRepository] Erro ao converter item: $e\n  → item=$raw');
        }
      }
    } catch (e) {
      // Ignorar erro de rede/auth se estiver offline
      // ignore: avoid_print
      AppLogger.info('⚠️ [HospedeirosRepository] sync() falhou: $e');
    }
  }

  Future<void> insert(HospedeiroRequest request) async {
    final newId = 'local-${DateTime.now().millisecondsSinceEpoch}';
    String finalId = newId;

    try {
      final response = await _dio.post(
        '/api/hospedeiros/',
        data: request.toJson(),
      );
      final model = HospedeiroModel.fromJson(response.data);
      finalId = model.id;
    } catch (e) {
      // Falha na API, o ID gerado localmente será usado
    }

    await _db.into(_db.hospedeiros).insert(HospedeirosCompanion.insert(
      id: finalId,
      idPrograma: request.idPrograma,
      nomeComum: request.nomeComum,
      nomeCientifico: Value(request.nomeCientifico),
    ), mode: InsertMode.insertOrReplace);
  }

  Future<void> update(String id, HospedeiroRequest request) async {
    try {
      await _dio.put(
        '/api/hospedeiros/$id/',
        data: request.toJson(),
      );
    } catch (e) {
      // Se a API falhar, segue para a atualização local (modo offline)
    }
    
    await (_db.update(_db.hospedeiros)..where((t) => t.id.equals(id))).write(
      HospedeirosCompanion(
        idPrograma: Value(request.idPrograma),
        nomeComum: Value(request.nomeComum),
        nomeCientifico: Value(request.nomeCientifico),
      )
    );
  }

  Future<void> delete(String id) async {
    try {
      await _dio.delete('/api/hospedeiros/$id/');
    } catch (e) {
      // Ignora e deleta localmente se estiver offline
    }
    await (_db.delete(_db.hospedeiros)..where((t) => t.id.equals(id))).go();
  }

  /// Retorna todos os hospedeiros de um determinado programa (DB local).
  Future<List<HospedeiroEntity>> getByProgramaId(String programaId) {
    return (_db.select(_db.hospedeiros)
          ..where((t) => t.idPrograma.equals(programaId))
          ..orderBy([(t) => OrderingTerm.asc(t.nomeComum)]))
        .get();
  }

  /// Stream de hospedeiros de um programa (DB local).
  Stream<List<HospedeiroEntity>> watchByProgramaId(String programaId) {
    return (_db.select(_db.hospedeiros)
          ..where((t) => t.idPrograma.equals(programaId))
          ..orderBy([(t) => OrderingTerm.asc(t.nomeComum)]))
        .watch();
  }
}
