import 'package:flutter/material.dart';
import '../../data/models/dashboard_models.dart';

class RecentListCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final List<DashboardRecentItem> items;
  final VoidCallback onViewAll;

  const RecentListCard({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.items,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    // RESTRIÇÃO RÍGIDA de largura para evitar pânico de Layout no Wrap/Row do Flutter
    return Container(
      width: 300, // Largura FIXA para o Card dentro do Wrap. NADA pode quebrar os limites.
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04), // Sombra leve igual React
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Permite alturas relativas sem overflow
        children: [
          // --- CABEÇALHO ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 20),
                const SizedBox(width: 8),
                // REMOVIDO: Expanded. SizedBox travando na largura exata restante (300 - 40 pdd - 28 ícone = 232)
                SizedBox(
                  width: 232,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // --- CORPO DA LISTA ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: items.isEmpty 
                  ? [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Text(
                          'Nenhum registro encontrado',
                          style: TextStyle(color: Colors.black45, fontSize: 13),
                        ),
                      )
                    ]
                  : items.take(5).map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // "Bullet" (Ponto lilás/azul claro fixo)
                      Container(
                        margin: const EdgeInsets.only(top: 6, right: 12),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFFA5B4FC), // Lilás / Azul Pálido
                          shape: BoxShape.circle,
                        ),
                      ),
                      // Textos (Primary + Secondary)
                      // REMOVIDO: Expanded. SizedBox travando exato com resto da largura
                      SizedBox(
                        width: 236, // 300 (card) - 40 (padding lateral) - 24 (bullet total size)
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min, // Força não expandir
                          children: [
                            Text(
                              item.primary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF374151), // Dark Gray
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.secondary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF9CA3AF), // Medium Gray
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          // --- RODAPÉ COM BOTÃO VER TODOS ---
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24), // Espaçamento extra no fundo
            child: InkWell(
              onTap: onViewAll,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 260, // 300 do card - 40 de pdd
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF), // Fundo interativo exato do design React
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Ver Todos \u2192',
                  style: TextStyle(
                    color: Color(0xFF14349A), // Azul escuro corporativo
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
