import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropdown_search/dropdown_search.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';
import '../../../../core/database/app_database.dart';

final searchMunicipiosProvider = StateProvider<String>((ref) => '');
final selectedUfProvider = StateProvider<EstadoEntity?>((ref) => null);
final syncingProvider = StateProvider<bool>((ref) => false);

final municipiosListProvider = StreamProvider.autoDispose<List<MunicipioWithEstado>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchMunicipiosProvider);
  final uf = ref.watch(selectedUfProvider);
  return repo.watchMunicipios(search, uf?.id);
});

class MunicipiosListScreen extends ConsumerWidget {
  const MunicipiosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(municipiosListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final selectedUf = ref.watch(selectedUfProvider);
    final isSyncing = ref.watch(syncingProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Municípios'),
        actions: [
          if (isSyncing)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.sync),
              tooltip: 'Sincronizar Municípios da UF',
              onPressed: selectedUf == null
                  ? null
                  : () async {
                      final ufId = int.tryParse(selectedUf.id);
                      if (ufId != null) {
                        ref.read(syncingProvider.notifier).state = true;
                        try {
                          await ref.read(auxiliaresRepositoryProvider).syncMunicipios(ufId);
                        } finally {
                          ref.read(syncingProvider.notifier).state = false;
                        }
                      }
                    },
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
                  DropdownSearch<EstadoEntity>(
                    items: (filter, infiniteScrollProps) => 
                        ref.read(auxiliaresRepositoryProvider).watchEstados().first,
                    itemAsString: (EstadoEntity u) => '${u.sigla} - ${u.nome}',
                    compareFn: (EstadoEntity a, EstadoEntity b) => a.id == b.id,
                    onChanged: (EstadoEntity? data) {
                      ref.read(selectedUfProvider.notifier).state = data;
                    },
                    selectedItem: selectedUf,
                    decoratorProps: DropDownDecoratorProps(
                      decoration: InputDecoration(
                        labelText: "Filtrar por UF",
                        hintText: "Selecione o Estado...",
                        prefixIcon: const Icon(Icons.map),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    popupProps: const PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: "Pesquisar Estado...",
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Buscar Município',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (val) => ref.read(searchMunicipiosProvider.notifier).state = val,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: listAsync.when(
                      data: (list) {
                        if (list.isEmpty) {
                          return const Center(child: Text('Nenhum município encontrado. Sincronize usando o botão no topo.', textAlign: TextAlign.center));
                        }
                        return ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (context, index) {
                            final item = list[index];
                            return ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.location_city_outlined),
                              ),
                              title: Text(item.municipio.nome),
                              subtitle: Text('Estado: ${item.estado?.nome ?? 'ID: ${item.municipio.ufId}'}'),
                              trailing: item.estado != null 
                                ? Chip(label: Text(item.estado!.sigla)) 
                                : null,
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
