import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';
import '../../data/repositories/normas_repository.dart';
import '../widgets/programa_filter_bar.dart';

final syncNormasProvider = FutureProvider.autoDispose((ref) async {
  final repository = ref.watch(normasRepositoryProvider);
  await repository.sync();
});

final normasSearchProvider = StateProvider<String>((ref) => '');
final normasFilterProvider = StateProvider<ProgramaFiltro?>((ref) => null);

/// Provider com JOIN: retorna NormaWithPrograma
final normasListProvider = StreamProvider<List<NormaWithPrograma>>((ref) {
  final db = ref.watch(databaseProvider);
  final search = ref.watch(normasSearchProvider);
  final filtro = ref.watch(normasFilterProvider);
  return db.watchNormasWithPrograma(
    search: search,
    idPrograma: filtro?.id,
  );
});

/// Rastreia quais normas estão em processo de download
final _downloadingProvider = StateProvider<Set<String>>((ref) => {});

class NormasListScreen extends ConsumerWidget {
  const NormasListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(syncNormasProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: isDesktop
          ? null
          : AppBar(
              title: const Text('Normas',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1F2937))),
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
                  const Text('Normas',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  const SizedBox(height: 4),
                  const Text(
                      'Listagem contendo informações normativas que regem os programas nacionais de controle sanitário.',
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
                  const SizedBox(height: 24),

                  // Barra de busca e botão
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
                              hintText: 'Buscar por número, ano ou descrição...',
                              prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                            ),
                            onChanged: (val) => ref.read(normasSearchProvider.notifier).state = val,
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () => context.go('/programas/normas/nova'),
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Nova Norma'),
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
                    filtroAtual: ref.watch(normasFilterProvider),
                    onFiltroChanged: (f) =>
                        ref.read(normasFilterProvider.notifier).state = f,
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
                            final normAsync = ref.watch(normasListProvider);
                            final downloading = ref.watch(_downloadingProvider);

                            return normAsync.when(
                              data: (items) {
                                final filtroAtivo = ref.watch(normasFilterProvider);
                                final buscaAtiva = ref.watch(normasSearchProvider);
                                if (items.isEmpty) {
                                  return Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(32),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.receipt_long_outlined,
                                              size: 56,
                                              color: Colors.grey.shade300),
                                          const SizedBox(height: 16),
                                          Text(
                                            filtroAtivo != null || buscaAtiva.isNotEmpty
                                                ? 'Nenhuma norma encontrada para este filtro.'
                                                : 'Nenhuma norma encontrada localmente.',
                                            style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF374151)),
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            filtroAtivo != null || buscaAtiva.isNotEmpty
                                                ? 'Tente limpar os filtros para ver todas as normas.'
                                                : 'Aguarde a sincronização concluir ou verifique sua conexão com a internet.',
                                            style: const TextStyle(
                                                color: Color(0xFF9CA3AF),
                                                fontSize: 13),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) =>
                                      const Divider(height: 1, color: Color(0xFFE5E7EB)),
                                  itemBuilder: (context, index) {
                                    final item = items[index];
                                    final norma = item.norma;
                                    final prog = item.programa;
                                    final isDownloading = downloading.contains(norma.id);
                                    final hasOfflineText = norma.textoIntegral != null &&
                                        norma.textoIntegral!.isNotEmpty;
                                    final hasUrl = norma.urlDocumento != null &&
                                        norma.urlDocumento!.isNotEmpty;

                                    return _NormaListItem(
                                      norma: norma,
                                      programaNome: prog?.nome,
                                      isDownloading: isDownloading,
                                      hasOfflineText: hasOfflineText,
                                      hasUrl: hasUrl,
                                      onTap: () =>
                                          context.go('/programas/normas/ler', extra: norma),
                                      onEdit: () =>
                                          context.go('/programas/normas/nova', extra: norma),
                                      onDownload: (hasUrl && !isDownloading && !hasOfflineText)
                                          ? () => _downloadContent(context, ref, norma.id)
                                          : null,
                                    );
                                  },
                                );
                              },
                              loading: () => const Center(child: CircularProgressIndicator()),
                              error: (err, __) => Center(
                                  child: Text('Erro: $err',
                                      style: const TextStyle(color: Colors.red))),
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

  Future<void> _downloadContent(
      BuildContext context, WidgetRef ref, String normaId) async {
    // Marca como "baixando"
    ref.read(_downloadingProvider.notifier).update((s) => {...s, normaId});
    try {
      await ref.read(normasRepositoryProvider).downloadNormaContent(normaId);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Texto salvo para leitura offline!'),
            ]),
            backgroundColor: Color(0xFF16A34A),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        // Extrai mensagem amigável da exceção
        String msg = e.toString();
        if (msg.contains('404') || msg.contains('não foi encontrado')) {
          msg = 'Verifique o link da norma, pois o documento não foi encontrado no servidor.';
        } else if (msg.contains('403') || msg.contains('incorreto ou inacessível')) {
          msg = 'Verifique o link da norma, pois parece estar incorreto ou inacessível.';
        } else if (msg.contains('URL de documento cadastrada')) {
          msg = 'Esta norma não possui link de documento.\nCadastre a URL no formulário de edição.';
        } else if (msg.contains('SocketException') ||
            msg.contains('Connection refused') ||
            msg.contains('Network') ||
            msg.contains('HandshakeException')) {
          msg = 'Sem conexão com a internet. Tente novamente quando estiver online.';
        } else if (msg.contains('TypeError') || msg.contains('is not a subtype')) {
          msg = 'Erro interno ao iniciar o download. Reinicie o aplicativo e tente novamente.';
        } else if (msg.startsWith('Exception:')) {
          msg = msg.replaceFirst('Exception: ', '');
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(msg, style: const TextStyle(fontSize: 13)),
                ),
              ],
            ),
            backgroundColor: const Color(0xFFB45309), // âmbar escuro
            duration: const Duration(seconds: 6),
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );
      }
    } finally {
      // Remove do estado de download
      ref.read(_downloadingProvider.notifier).update((s) {
        final copy = Set<String>.from(s);
        copy.remove(normaId);
        return copy;
      });
    }
  }
}

/// Item individual da lista de normas
class _NormaListItem extends StatelessWidget {
  final NormaEntity norma;
  final String? programaNome;
  final bool isDownloading;
  final bool hasOfflineText;
  final bool hasUrl;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback? onDownload;

  const _NormaListItem({
    required this.norma,
    this.programaNome,
    required this.isDownloading,
    required this.hasOfflineText,
    required this.hasUrl,
    required this.onTap,
    required this.onEdit,
    this.onDownload,
  });

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'data desconhecida';
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year}';
  }

  void _handleTap(BuildContext context) {
    if (norma.needsUpdate && hasOfflineText) {
      // Mostra diálogo informando sobre nova versão
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.sync_problem, color: Color(0xFFF59E0B)),
              SizedBox(width: 8),
              Text('Nova versão disponível',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Text(
            'Uma nova versão desta norma foi publicada em '
            '${_formatDate(norma.atualizadoEm)}.\n\n'
            'Você pode continuar lendo a versão atual ou atualizar para a mais recente.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                onTap(); // Abre a versão atual
              },
              child: const Text('Ler versão atual'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(ctx).pop();
                onTap(); // Abre o reader, onde o botão de atualizar está disponível
              },
              icon: const Icon(Icons.update, size: 16),
              label: const Text('Ver e Atualizar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14349A),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    } else {
      onTap();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: Stack(
            alignment: Alignment.bottomRight,
            children: [
              const Icon(Icons.receipt_long_outlined, color: Color(0xFF3B82F6), size: 26),
              if (norma.needsUpdate)
                const Icon(Icons.sync_problem, color: Color(0xFFF59E0B), size: 14)
              else if (hasOfflineText)
                const Icon(Icons.offline_pin, color: Color(0xFF16A34A), size: 14),
            ],
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  '${norma.numero}/${norma.ano}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Color(0xFF1F2937), fontSize: 14),
                ),
              ),
              if (norma.needsUpdate)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xFFF59E0B)),
                  ),
                  child: const Text(
                    'ATUALIZAR',
                    style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB45309),
                        letterSpacing: 0.5),
                  ),
                ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                norma.descricao,
                style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                programaNome != null ? 'Programa: $programaNome' : 'Programa: —',
                style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 11),
              ),
            ],
          ),
          isThreeLine: true,
          dense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onDownload != null)
                IconButton(
                  icon: const Icon(Icons.cloud_download_outlined, color: Color(0xFF6B7280)),
                  tooltip: 'Baixar para leitura offline',
                  onPressed: onDownload,
                )
              else if (hasOfflineText)
                Tooltip(
                  message: norma.needsUpdate
                      ? 'Nova versão disponível — clique para atualizar'
                      : 'Disponível offline',
                  child: Icon(
                    norma.needsUpdate ? Icons.sync_problem : Icons.offline_pin,
                    color: norma.needsUpdate
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFF16A34A),
                    size: 20,
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: Color(0xFF9CA3AF), size: 18),
                tooltip: 'Editar norma',
                onPressed: onEdit,
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF), size: 18),
            ],
          ),
          onTap: () => _handleTap(context),
        ),
        if (isDownloading)
          const LinearProgressIndicator(
            minHeight: 2,
            color: Color(0xFF14349A),
            backgroundColor: Color(0xFFE5E7EB),
          ),
      ],
    );
  }
}
