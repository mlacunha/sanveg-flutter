import 'package:sanveg_flutter/core/utils/logger.dart';
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../levantamentos/data/repositories/inspecoes_repository.dart';

final backgroundSyncServiceProvider = Provider<BackgroundSyncService>((ref) {
  final service = BackgroundSyncService(ref);
  ref.onDispose(() => service.dispose());
  return service;
});

class BackgroundSyncService {
  final Ref _ref;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  BackgroundSyncService(this._ref) {
    _init();
  }

  void _init() {
    AppLogger.info('📡 [BackgroundSync] Iniciando listener de rede...');
    _subscription = Connectivity().onConnectivityChanged.listen((results) {
      final hasInternet = results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet);

      if (hasInternet) {
        AppLogger.info('🌐 [BackgroundSync] Conexão detectada: $results. Disparando sincronia em background...');
        _triggerSync();
      } else {
        AppLogger.info('🚫 [BackgroundSync] Sem conexão: $results');
      }
    });
  }

  Future<void> _triggerSync() async {
    try {
      final inspecoesRepo = _ref.read(inspecoesRepositoryProvider);

      // Executar sincronização passiva de dados pendentes
      await inspecoesRepo.syncInspecoesPendentes();

      AppLogger.info('✅ [BackgroundSync] Sincronização em background finalizada com sucesso.');
    } catch (e) {
      AppLogger.info('❌ [BackgroundSync] Falha ao sincronizar em background: $e');
    }
  }

  void dispose() {
    _subscription?.cancel();
  }
}
