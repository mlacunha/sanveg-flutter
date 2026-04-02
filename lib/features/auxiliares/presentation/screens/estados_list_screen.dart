import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchEstadosProvider = StateProvider<String>((ref) => '');

final estadosListProvider = StreamProvider.autoDispose<List<EstadoEntity>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchEstadosProvider);
  return repo.watchEstados(search: search);
});

class EstadosListScreen extends ConsumerWidget {
  const EstadosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estadosAsync = ref.watch(estadosListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estados (UFs)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () => ref.read(auxiliaresRepositoryProvider).syncEstados(),
          ),
        ],
      ),
      drawer: isDesktop ? null : const Drawer(child: SidebarMenu()),
      body: Row(
        children: [
          if (isDesktop) const SidebarMenu(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Buscar Estado ou UF',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (val) => ref.read(searchEstadosProvider.notifier).state = val,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: estadosAsync.when(
                      data: (list) {
                        if (list.isEmpty) {
                          return const Center(child: Text('Nenhum estado encontrado.'));
                        }
                        return ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (context, index) {
                            final estado = list[index];
                            return ListTile(
                              leading: CircleAvatar(
                                child: Text(estado.sigla),
                              ),
                              title: Text(estado.nome),
                              subtitle: Text('ID: ${estado.id}'),
                            );
                          },
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, stack) => Center(child: Text('Erro: $err')),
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
