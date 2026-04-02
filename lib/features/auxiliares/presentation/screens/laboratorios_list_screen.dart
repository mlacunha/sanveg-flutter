import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchLaboratoriosProvider = StateProvider<String>((ref) => '');

final laboratoriosListProvider =
    StreamProvider.autoDispose<List<LaboratorioEntity>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchLaboratoriosProvider);
  return repo.watchLaboratorios(search);
});

class LaboratoriosListScreen extends ConsumerWidget {
  const LaboratoriosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(laboratoriosListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratórios'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () =>
                ref.read(auxiliaresRepositoryProvider).syncLaboratorios(),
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
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Buscar por nome ou sigla',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (val) => ref
                              .read(searchLaboratoriosProvider.notifier)
                              .state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Novo Laboratório'),
                        onPressed: () => context.go('/laboratorios/novo'),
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
                                Icon(Icons.science_outlined,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhum laboratório encontrado.\nClique em Sincronizar para carregar.',
                                  textAlign: TextAlign.center,
                                  style:
                                      TextStyle(color: colorScheme.outline),
                                ),
                              ],
                            ),
                          );
                        }
                        return ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final lab = list[index];
                            final isOficial =
                                (lab.tipo ?? '').toLowerCase() == 'oficial';

                            return Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                leading: CircleAvatar(
                                  backgroundColor: isOficial
                                      ? colorScheme.primaryContainer
                                      : colorScheme.secondaryContainer,
                                  child: Icon(
                                    Icons.science,
                                    color: isOficial
                                        ? colorScheme.onPrimaryContainer
                                        : colorScheme.onSecondaryContainer,
                                    size: 20,
                                  ),
                                ),
                                title: Text(
                                  lab.nome ?? 'Sem nome',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    if (lab.sigla != null)
                                      Text(
                                        lab.sigla!,
                                        style: TextStyle(
                                            color: colorScheme.outline,
                                            fontSize: 12),
                                      ),
                                    Text(
                                      '${lab.municipio ?? 'N/D'} - ${lab.uf ?? '??'}',
                                      style: TextStyle(
                                          color: colorScheme.outline,
                                          fontSize: 12),
                                    ),
                                  ],
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (lab.tipo != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: isOficial
                                              ? colorScheme.primary
                                              : colorScheme.tertiary,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          lab.tipo!,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      icon:
                                          const Icon(Icons.edit_outlined),
                                      color: colorScheme.primary,
                                      onPressed: () => context.go(
                                          '/laboratorios/novo',
                                          extra: lab),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                          Icons.delete_outline),
                                      color: colorScheme.error,
                                      onPressed: () =>
                                          _confirmDelete(context, ref, lab),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (err, stack) =>
                          Center(child: Text('Erro: $err')),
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

  void _confirmDelete(
      BuildContext context, WidgetRef ref, LaboratorioEntity lab) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir Laboratório'),
        content: Text(
            'Deseja excluir "${lab.nome ?? 'este laboratório'}"?\nEsta ação não pode ser desfeita.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () {
              Navigator.pop(context);
              ref
                  .read(auxiliaresRepositoryProvider)
                  .deleteLaboratorio(lab.id);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
