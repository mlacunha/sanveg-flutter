class DashboardStats {
  final int totalProdutores;
  final int totalMunicipios;
  final int totalOrgaos;
  final int totalUnidades;

  DashboardStats({
    required this.totalProdutores,
    required this.totalMunicipios,
    this.totalOrgaos = 0,
    this.totalUnidades = 0,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    int safeInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is num) return value.toInt();
      return int.tryParse(value.toString()) ?? 0;
    }

    return DashboardStats(
      totalProdutores: safeInt(json['total_produtores'] ?? json['total_produtores_cadastrados']),
      totalMunicipios: safeInt(json['total_municipios']),
      totalOrgaos: safeInt(json['total_orgaos']),
      totalUnidades: safeInt(json['total_unidades']),
    );
  }
}

/// Modelo de um item genérico das listas recentes (Produtores)
class DashboardRecentItem {
  final String id;
  final String primary;
  final String secondary;

  DashboardRecentItem({
    required this.id,
    required this.primary,
    required this.secondary,
  });

  factory DashboardRecentItem.fromJson(Map<String, dynamic> json) {
    return DashboardRecentItem(
      id: json['id']?.toString() ?? '',
      primary: json['primary']?.toString() ?? '',
      secondary: json['secondary']?.toString() ?? '',
    );
  }
}

/// Resposta completa da rota GET /api/dashboard/
class DashboardResponse {
  final DashboardStats stats;
  final List<DashboardRecentItem> recentProdutores;

  DashboardResponse({
    required this.stats,
    this.recentProdutores = const [],
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    List<DashboardRecentItem> parseList(String key) {
      if (json[key] is List) {
        return (json[key] as List)
            .map((e) => DashboardRecentItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    }

    return DashboardResponse(
      stats: DashboardStats.fromJson(json['stats'] as Map<String, dynamic>? ?? {}),
      recentProdutores: parseList('recent_produtores'),
    );
  }
}
