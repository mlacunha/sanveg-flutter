import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../models/programa_model.dart';

final programasRepositoryProvider = Provider<ProgramasRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final db = ref.watch(databaseProvider);
  return ProgramasRepository(dio, db);
});

class ProgramasRepository {
  final Dio _dio;
  final AppDatabase _db;

  ProgramasRepository(this._dio, this._db);

  Future<void> fetchFromApi() async {
    try {
      // Usando query params se houver paginação. Por agora limitando ou pegando tudo.
      final response = await _dio.get('/api/programas/');
      
      // Dependendo da estrutura da API pode ser response.data ou response.data['items']
      // Assumindo que retorna uma lista direto
      final items = response.data is List ? response.data as List : response.data['items'] as List;
      final modelos = items.map((e) => ProgramaModel.fromJson(e)).toList();

      await _db.batch((batch) {
        batch.insertAll(
          _db.programas,
          modelos.map((m) => ProgramasCompanion.insert(
            id: m.id,
            codigo: Value(m.codigo),
            nome: m.nome,
            nomesComuns: Value(m.nomesComuns),
            nomeCientifico: Value(m.nomeCientifico),
            lastSync: Value(DateTime.now()),
          )),
          mode: InsertMode.insertOrReplace,
        );
      });
    } catch (e) {
      throw Exception('Erro ao buscar programas da API: $e');
    }
  }

  Stream<List<ProgramaEntity>> watchLocal() {
    return _db.select(_db.programas).watch();
  }

  Future<List<ProgramaEntity>> getAllLocal() async {
    return _db.select(_db.programas).get();
  }

  Future<ProgramaEntity?> getProgramaById(String id) async {
    return (_db.select(_db.programas)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<ProgramaModel> create(ProgramaRequest request) async {
    try {
      final response = await _dio.post(
        '/api/programas/',
        data: request.toJson(),
      );
      return ProgramaModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Erro ao criar programa: $e');
    }
  }

  Future<void> update(String id, ProgramaRequest request) async {
    try {
      await _dio.put(
        '/api/programas/$id/',
        data: request.toJson(),
      );
    } catch (e) {
      throw Exception('Erro ao atualizar programa: $e');
    }
  }

  Future<void> delete(String id) async {
    try {
      await _dio.delete('/api/programas/$id/');
      // Remove locally to reflect immediately
      await (_db.delete(_db.programas)..where((t) => t.id.equals(id))).go();
    } catch (e) {
      throw Exception('Erro ao excluir programa: $e');
    }
  }
}
