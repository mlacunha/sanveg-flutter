import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/dashboard_controller.dart';
import '../widgets/recent_list_card.dart';
import '../widgets/sidebar_menu.dart';
import '../widgets/stat_card.dart';

import '../../../sync/application/sync_orchestrator.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Breakpoint de responsividade do sistema
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    
    // Breakpoints do Grid para não deixar lacunas na tela
    final int topCardsColumns = screenWidth >= 1400 ? 5 : (screenWidth >= 1024 ? 3 : (screenWidth >= 600 ? 2 : 1));
    final int listCardsColumns = screenWidth >= 1400 ? 4 : (screenWidth >= 1024 ? 2 : 1);
    
    final dashboardState = ref.watch(dashboardControllerProvider);

    // O conteúdo principal que sofre scroll e agrupa as informações vitais
    Widget mainContent = SingleChildScrollView(
      padding: EdgeInsets.all(isDesktop ? 32.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- ITEM 1: CABEÇALHO ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Principal - Sanidade Vegetal',
                      style: TextStyle(
                        fontSize: isDesktop ? 24 : 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1F2937),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Resumo operacional e monitoramento fitossanitário',
                      style: TextStyle(
                        fontSize: isDesktop ? 14 : 12,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              if (isDesktop)
                Row(
                  children: [
                    _statusBadge('ONLINE', Colors.green, Icons.wifi),
                    const SizedBox(width: 12),
                    _syncButton(context, ref),
                  ],
                )
            ],
          ),
          
          if (!isDesktop) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                _statusBadge('ONLINE', Colors.green, Icons.wifi),
                const SizedBox(width: 8),
                _syncButton(context, ref),
              ],
            ),
          ],
          
          // --- ITEM 2: RESPIRO ---
          const SizedBox(height: 32),

          // --- ITEM 3: ESTADO DO DASHBOARD ---
          dashboardState.when(
            // Loading
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(40.0),
                child: CircularProgressIndicator(),
              ),
            ),

            // Erro
            error: (err, stack) => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32.0),
              color: Colors.redAccent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, color: Colors.white, size: 60),
                  const SizedBox(height: 16),
                  Text(
                    'ERROR DASHBOARD:\n${err.toString()}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      ref.read(dashboardControllerProvider.notifier).refresh();
                    },
                    icon: const Icon(Icons.refresh, color: Colors.redAccent),
                    label: const Text('Tentar Novamente', style: TextStyle(color: Colors.redAccent)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  )
                ],
              ),
            ),

            // Sucesso
            data: (data) {
              final stats = data.stats;
              
              // Pré-lista de StatCards
              final statCardsList = [
                StatCard(title: 'Produtores', value: stats.totalProdutores, icon: Icons.people_alt_outlined),
                StatCard(title: 'Municípios', value: stats.totalMunicipios, icon: Icons.location_on_outlined),
                StatCard(title: 'Órgãos', value: stats.totalOrgaos, icon: Icons.business_outlined),
                StatCard(title: 'Unidades', value: stats.totalUnidades, icon: Icons.store_outlined),
              ];
              
              // Pré-lista de RecentListCards
              final recentCardsList = [
                RecentListCard(title: 'Produtores Recentes', icon: Icons.people_alt_outlined, iconColor: const Color(0xFF10B981), items: data.recentProdutores, onViewAll: () {}),
              ];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- ESTÁTISTICAS ---
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: topCardsColumns,
                      mainAxisSpacing: 16.0,
                      crossAxisSpacing: 16.0,
                      mainAxisExtent: 180, // Aumentado para 180 a fim de evitar overflow
                    ),
                    itemCount: statCardsList.length,
                    itemBuilder: (context, index) {
                      return statCardsList[index];
                    },
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // --- ÁREA DE LISTAS RECENTES ---
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: listCardsColumns,
                      mainAxisSpacing: 16.0,
                      crossAxisSpacing: 16.0,
                      mainAxisExtent: 460, // Aumentado para 460 a fim de acomodar as listas longas
                    ),
                    itemCount: recentCardsList.length,
                    itemBuilder: (context, index) {
                      return recentCardsList[index];
                    },
                  ),
                  
                  const SizedBox(height: 48),
                ],
              );
            },
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8), // Fundo Cinza Claro do Design System
      appBar: !isDesktop ? AppBar(title: const Text('Sanveg PA'), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1) : null,
      drawer: !isDesktop ? const Drawer(child: SidebarMenu()) : null,
      body: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. SidebarMenu com largura fixa para Desktop
                const SizedBox(
                  width: 260,
                  child: SidebarMenu(),
                ),

                // 2. OBRIGATÓRIO: Expanded para conter o conteúdo
                Expanded(child: mainContent),
              ],
            )
          : mainContent,
    );
  }

  // Mini Widgets internos
  Widget _statusBadge(String text, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Future<void> _startUniversalSync(BuildContext context, WidgetRef ref) async {
    final orchestrator = ref.read(syncOrchestratorProvider);
    final progressNotifier = ValueNotifier<String>('Iniciando sincronização...');
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Sincronização Universal'),
          content: ValueListenableBuilder<String>(
            valueListenable: progressNotifier,
            builder: (context, value, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!value.contains('concluída') && !value.contains('Erro'))
                    const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(value, textAlign: TextAlign.center),
                ],
              );
            },
          ),
          actions: [
            ValueListenableBuilder<String>(
              valueListenable: progressNotifier,
              builder: (context, value, child) {
                if (value.contains('concluída') || value.contains('Erro')) {
                  return TextButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      ref.read(dashboardControllerProvider.notifier).refresh(); // Atualiza dashboard
                    },
                    child: const Text('Fechar'),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        );
      }
    );

    try {
      await orchestrator.startUniversalSync(
        onProgress: (etapa) {
          progressNotifier.value = etapa;
        },
      );
    } catch (e) {
      progressNotifier.value = 'Erro: $e';
    }
  }

  Widget _syncButton(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () => _startUniversalSync(context, ref),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFEBEDF8),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Row(
          children: [
            Icon(Icons.sync, color: Color(0xFF14349A), size: 16),
            SizedBox(width: 6),
            Text('Sincronizar Agora', style: TextStyle(color: Color(0xFF14349A), fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
