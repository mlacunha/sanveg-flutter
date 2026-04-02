
import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

import '../../auxiliares/data/repositories/auxiliares_repository.dart';
import '../../levantamentos/data/repositories/levantamentos_repository.dart';
import '../../levantamentos/data/repositories/produtores_repository.dart';
import '../../levantamentos/data/repositories/inspecoes_repository.dart';

final syncOrchestratorProvider = Provider<SyncOrchestrator>((ref) {
  return SyncOrchestrator(
    db: ref.watch(databaseProvider),
    auxiliares: ref.watch(auxiliaresRepositoryProvider),
    levantamentos: ref.watch(levantamentosRepositoryProvider),
    produtores: ref.watch(produtoresRepositoryProvider),
    inspecoes: ref.watch(inspecoesRepositoryProvider),
  );
});

class SyncOrchestrator {
  final AppDatabase _db;
  final AuxiliaresRepository _auxiliares;
  final LevantamentosRepository _levantamentos;
  final ProdutoresRepository _produtores;
  final InspecoesRepository _inspecoes;

  SyncOrchestrator({
    required AppDatabase db,
    required AuxiliaresRepository auxiliares,
    required LevantamentosRepository levantamentos,
    required ProdutoresRepository produtores,
    required InspecoesRepository inspecoes,
  })  : _db = db,
        _auxiliares = auxiliares,
        _levantamentos = levantamentos,
        _produtores = produtores,
        _inspecoes = inspecoes;

  /// Retorna o valor de um parâmetro, ou o valor padrão se não existir.
  Future<String> _getParametro(String chave, String defaultValue) async {
    final param = await (_db.select(_db.parametrosApp)
          ..where((t) => t.chave.equals(chave)))
        .getSingleOrNull();
    return param?.valor ?? defaultValue;
  }

  /// Define (insere ou atualiza) um parâmetro.
  Future<void> _setParametro(String chave, String valor) async {
    await _db.into(_db.parametrosApp).insert(
          ParametrosAppCompanion.insert(chave: chave, valor: drift.Value(valor)),
          mode: drift.InsertMode.insertOrReplace,
        );
  }

  /// Sincronização Universal
  /// Recebe uma função de callback para avisar a UI sobre o progresso.
  Future<void> startUniversalSync({
    required void Function(String etapa) onProgress,
  }) async {
    try {
      // 1. Estados
      onProgress('Buscando atualizações de Estados...');
      await _auxiliares.syncEstados();

      // 2. Parâmetros de UF
      final ufsSincroniaStr = await _getParametro('ufs_sincronia', 'PA'); // Padrão: PA
      final ufsArray = ufsSincroniaStr.split(',').map((e) => e.trim()).toList();

      final estadosMap = <String, String>{};
      final todosEstados = await _db.select(_db.estados).get();
      for (var estado in todosEstados) {
        estadosMap[estado.sigla] = estado.id; // Map Sigla -> ID
      }

      // 3. Municípios (baseado nas UFs parametrizadas)
      for (var ufSigla in ufsArray) {
        if (estadosMap.containsKey(ufSigla)) {
          final ufIdVal = int.tryParse(estadosMap[ufSigla]!);
          if (ufIdVal != null) {
            onProgress('Sincronizando Municípios ($ufSigla)...');
            await _auxiliares.syncMunicipios(ufIdVal);
          }
        }
      }

      // 4. CEPs removidos pois não há rota na API.

      // 5. Tabelas Base (Sincronizações independentes)
      onProgress('Sincronizando Produtores...');
      await _produtores.syncProdutores();

      onProgress('Sincronizando Propriedades Rurais...');
      await _levantamentos.syncPropriedades();

      onProgress('Sincronizando Inspeções...');
      await _inspecoes.syncInspecoes();

      onProgress('Sincronizando Órgãos e Unidades...');
      await _auxiliares.syncOrgaos();
      await _auxiliares.syncUnidades();

      onProgress('Sincronizando Cargos, Formações e Laboratórios...');
      await _auxiliares.syncCargos();
      await _auxiliares.syncFormacoes();
      await _auxiliares.syncLaboratorios();

      // Finalização
      onProgress('Salvando data da sincronização...');
      await _setParametro('last_sync_date', DateTime.now().toIso8601String());
      
      onProgress('Sincronização concluída com sucesso!');
    } catch (e, st) {
      AppLogger.info('❌ [UNIVERSAL SYNC ERROR] $e');
      AppLogger.info(st);
      onProgress('Erro na sincronização: $e');
      rethrow;
    }
  }
}
