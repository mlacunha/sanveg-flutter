import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchCargosProvider = StateProvider<String>((ref) => '');

final cargosListProvider = StreamProvider.autoDispose<List<CargoEntity>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchCargosProvider);
  return repo.watchCargos(search);
});

class CargosListScreen extends ConsumerWidget {
  const CargosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(cargosListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cargos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () => ref.read(auxiliaresRepositoryProvider).syncCargos(),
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
                          onChanged: (val) =>
                              ref.read(searchCargosProvider.notifier).state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Novo Cargo'),
                        onPressed: () => context.go('/cargos/novo'),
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
                                Icon(Icons.work_outline,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhum cargo encontrado.\nClique em Sincronizar para carregar.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: colorScheme.outline),
                                ),
                              ],
                            ),
                          );
                        }
                        return ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final cargo = list[index];
                            return Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                leading: CircleAvatar(
                                  backgroundColor: colorScheme.primaryContainer,
                                  child: Icon(
                                    Icons.work_outline,
                                    color: colorScheme.onPrimaryContainer,
                                    size: 20,
                                  ),
                                ),
                                title: Text(
                                  cargo.nome ?? 'Cargo sem nome',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: cargo.sigla != null
                                    ? Row(
                                        children: [
                                          const SizedBox(height: 4),
                                          Chip(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize.shrinkWrap,
                                            padding: EdgeInsets.zero,
                                            labelPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 8),
                                            label: Text(
                                              cargo.sigla!,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: colorScheme
                                                    .onSecondaryContainer,
                                              ),
                                            ),
                                            backgroundColor:
                                                colorScheme.secondaryContainer,
                                          ),
                                        ],
                                      )
                                    : null,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      color: colorScheme.primary,
                                      onPressed: () =>
                                          context.go('/cargos/novo', extra: cargo),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      color: colorScheme.error,
                                      onPressed: () => _confirmDelete(
                                          context, ref, cargo),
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
      BuildContext context, WidgetRef ref, CargoEntity cargo) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir Cargo'),
        content: Text(
            'Deseja excluir "${cargo.nome ?? 'este cargo'}"?\nEsta ação não pode ser desfeita.'),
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
              ref.read(auxiliaresRepositoryProvider).deleteCargo(cargo.id);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
