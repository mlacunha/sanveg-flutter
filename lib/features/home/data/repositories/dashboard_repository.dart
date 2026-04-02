import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../../../core/database/app_database.dart';
import '../models/dashboard_models.dart';

/// Provider exposto para o Repositório do Dashboard
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return DashboardRepository(db);
});

/// Repositório de integração de dados da Home (Dashboard)
class DashboardRepository {
  final AppDatabase _db;

  DashboardRepository(this._db);

  Future<DashboardResponse> getDashboardData() async {
    try {
      // Helper to gracefully fallback
      Future<int> safeCount(Future<int> Function() caller) async {
        try { return await caller(); } catch (_) { return 0; }
      }
      
      Future<List<T>> safeList<T>(Future<List<T>> Function() caller) async {
        try { return await caller(); } catch (_) { return <T>[]; }
      }

      // Offline-first: Buscar dados primariamente do banco local AppDatabase
      final totalProdutores = await safeCount(() => _db.getTotalProdutores());
      final totalMunicipios = await safeCount(() => _db.getTotalMunicipios());
      final totalOrgaos = await safeCount(() => _db.getTotalOrgaos());
      final totalUnidades = await safeCount(() => _db.getTotalUnidades());

      final recentDbProdutores = await safeList<ProdutorEntity>(() => _db.getRecentProdutores(limitCount: 5));

      final stats = DashboardStats(
        totalProdutores: totalProdutores,
        totalMunicipios: totalMunicipios,
        totalOrgaos: totalOrgaos,
        totalUnidades: totalUnidades,
      );

      final recentItems = recentDbProdutores.map((p) => DashboardRecentItem(
        id: p.id,
        primary: p.nome,
        secondary: '${p.municipio ?? 'Sem Mun.'} - ${p.uf ?? 'Sem UF'}',
      )).toList();

      return DashboardResponse(
        stats: stats,
        recentProdutores: recentItems,
      );
    } catch (e, stackTrace) {
      debugPrint('DASHBOARD ERROR: $e');
      debugPrint('$stackTrace');
      throw Exception('Erro ao carregar dados do dashboard: $e');
    }
  }
}
