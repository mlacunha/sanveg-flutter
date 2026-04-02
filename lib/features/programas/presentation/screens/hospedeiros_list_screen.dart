import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';
import '../../data/repositories/hospedeiros_repository.dart';
import '../widgets/programa_filter_bar.dart';

/// Monta o label do programa exibido na lista, combinando código e nome.
/// Exemplo: "Programa: PNPV / Monilíase" ou "Programa: —" se nulo.
String _buildProgramaLabel(ProgramaEntity? prog) {
  if (prog == null) return 'Programa: —';
  final parts = <String>[];
  if (prog.codigo != null && prog.codigo!.isNotEmpty) parts.add(prog.codigo!);
  if (prog.nome.isNotEmpty) parts.add(prog.nome);
  return 'Programa: ${parts.join(' / ')}';
}

final syncHospedeirosProvider = FutureProvider.autoDispose((ref) async {
  final repository = ref.watch(hospedeirosRepositoryProvider);
  await repository.sync();
});

final hospedeirosSearchProvider = StateProvider<String>((ref) => '');
final hospedeirosFilterProvider = StateProvider<ProgramaFiltro?>((ref) => null);

/// Provider com JOIN: retorna HospedeiroWithPrograma
final hospedeirosListProvider = StreamProvider<List<HospedeiroWithPrograma>>((ref) {
  final db = ref.watch(databaseProvider);
  final search = ref.watch(hospedeirosSearchProvider);
  final filtro = ref.watch(hospedeirosFilterProvider);
  return db.watchHospedeirosWithPrograma(
    search: search,
    idPrograma: filtro?.id,
  );
});

class HospedeirosListScreen extends ConsumerWidget {
  const HospedeirosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Dispara a sincronização API -> LocalDB assim que carregar a tela
    ref.watch(syncHospedeirosProvider);

    final isDesktop = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: isDesktop
          ? null
          : AppBar(
              title: const Text('Hospedeiros', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1F2937))),
              backgroundColor: Colors.white,
              elevation: 1,
            ),
      drawer: isDesktop ? null : const SidebarMenu(),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop) const SidebarMenu(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hospedeiros',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                  ),
                  const SizedBox(height: 4),
                  const Text('Listagem contendo informações dos hospedeiros de doenças de programas cadastrados.',
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
                  const SizedBox(height: 24),

                  // Bloco Superior (Pesquisa e Adicionar)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Buscar por nome comum ou científico...',
                              prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                            ),
                            onChanged: (val) => ref.read(hospedeirosSearchProvider.notifier).state = val,
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () => context.go('/programas/hospedeiros/novo'),
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Novo Hospedeiro'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14349A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Barra de filtros por Programa
                  ProgramaFilterBar(
                    filtroAtual: ref.watch(hospedeirosFilterProvider),
                    onFiltroChanged: (f) =>
                        ref.read(hospedeirosFilterProvider.notifier).state = f,
                  ),

                  const SizedBox(height: 16),
                  // Listagem com JOIN
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Consumer(
                          builder: (context, ref, _) {
                            final hospAsync = ref.watch(hospedeirosListProvider);

                            return hospAsync.when(
                              data: (items) {
                                if (items.isEmpty) {
                                  return const Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.eco_outlined, size: 48, color: Color(0xFFD1D5DB)),
                                        SizedBox(height: 12),
                                        Text('Nenhum hospedeiro encontrado.', style: TextStyle(color: Color(0xFF6B7280))),
                                        SizedBox(height: 4),
                                        Text('Aguarde a sincronização ou adicione um novo.', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                                      ],
                                    ),
                                  );
                                }
                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFE5E7EB)),
                                  itemBuilder: (context, index) {
                                    final item = items[index];
                                    final hosp = item.hospedeiro;
                                    final prog = item.programa;

                                    return ListTile(
                                      leading: const Icon(Icons.eco_outlined, color: Color(0xFF10B981)),
                                      title: Text(
                                        item.displayNome, // fallback inteligente via getter
                                        style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1F2937), fontSize: 14),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (hosp.nomeCientifico != null && hosp.nomeCientifico!.isNotEmpty)
                                            Text(
                                              hosp.nomeCientifico!,
                                              style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF6B7280), fontSize: 12),
                                            ),
                                          Text(
                                            _buildProgramaLabel(prog),
                                            style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
                                          ),
                                        ],
                                      ),
                                      dense: true,
                                      isThreeLine: hosp.nomeCientifico != null && hosp.nomeCientifico!.isNotEmpty,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                      trailing: const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF), size: 18),
                                      onTap: () {
                                        context.go('/programas/hospedeiros/novo', extra: hosp);
                                      },
                                    );
                                  },
                                );
                              },
                              loading: () => const Center(child: CircularProgressIndicator()),
                              error: (err, __) => Center(child: Text('Erro: $err', style: const TextStyle(color: Colors.red))),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
