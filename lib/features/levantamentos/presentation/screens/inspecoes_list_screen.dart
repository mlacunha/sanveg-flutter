import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/repositories/inspecoes_repository.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';
import '../widgets/inspecao_card.dart';

final respecoesListProvider = StreamProvider.autoDispose<List<InspecaoWithPropriedade>>((ref) {
  final repo = ref.watch(inspecoesRepositoryProvider);
  return repo.watchInspecoes();
});

class InspecoesListScreen extends ConsumerWidget {
  const InspecoesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(respecoesListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inspeções Fitossanitárias'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar Inspeções',
            onPressed: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enviando inspeções pendentes...')),
              );
              try {
                await ref.read(inspecoesRepositoryProvider).syncInspecoesPendentes();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sincronização concluída!')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erro: $e')),
                  );
                }
              }
            },
          ),
        ],
      ),
      drawer: isDesktop ? null : const Drawer(child: SidebarMenu()),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop) const SidebarMenu(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                            'Gerencie as inspeções realizadas em campo. As inspeções com status "rascunho" ficarão salvas no dispositivo até a sincronização.'),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Nova Inspeção'),
                        onPressed: () => context.go('/inspecoes/nova'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: stream.when(
                      data: (list) {
                        if (list.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.assignment,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 16),
                                Text(
                                  'Nenhuma inspeção encontrada',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ],
                            ),
                          );
                        }
                        return ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final iwp = list[index];
                            final insp = iwp.inspecao;

                            return InspecaoCard(
                              inspecaoData: iwp,
                              onEdit: () {
                                context.go('/inspecoes/nova', extra: insp.id);
                              },
                              onDelete: () => _confirmDelete(context, ref, insp.id),
                            );
                          },
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, st) => Center(child: Text('Erro ao carregar: $err')),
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

  void _confirmDelete(BuildContext context, WidgetRef ref, String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir Inspeção?'),
        content: const Text(
            'Tem certeza que deseja apagar esta inspeção e todos os seus dados coletados? Esta ação não pode ser desfeita.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(inspecoesRepositoryProvider).deleteInspecao(id);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Inspeção excluída do dispositivo')),
                );
              }
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
