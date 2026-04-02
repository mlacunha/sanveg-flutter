import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchUnidadesProvider = StateProvider<String>((ref) => '');

final unidadesListProvider =
    StreamProvider.autoDispose<List<UnidadeWithOrgao>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchUnidadesProvider);
  return repo.watchUnidades(search);
});

class UnidadesListScreen extends ConsumerWidget {
  const UnidadesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(unidadesListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unidades'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () =>
                ref.read(auxiliaresRepositoryProvider).syncUnidades(),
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
                              ref
                                  .read(searchUnidadesProvider.notifier)
                                  .state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Nova Unidade'),
                        onPressed: () => context.go('/unidades/novo'),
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
                                Icon(Icons.location_city_outlined,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhuma unidade encontrada.\nClique em Sincronizar para carregar.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: colorScheme.outline),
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
                            final item = list[index];
                            final unidade = item.unidade;
                            final orgao = item.orgao;
                            final uf = (unidade.uf?.trim().isNotEmpty == true)
                                ? unidade.uf!
                                : null;
                            final municipio =
                                (unidade.municipio?.trim().isNotEmpty == true)
                                    ? unidade.municipio!
                                    : null;

                            return Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                leading: CircleAvatar(
                                  backgroundColor:
                                      colorScheme.primaryContainer,
                                  child: Text(
                                    (unidade.sigla?.isNotEmpty == true)
                                        ? unidade.sigla!.substring(
                                            0,
                                            unidade.sigla!.length.clamp(0, 2))
                                        : '?',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  // Exibe "Sigla [ORGAO]" ou só nome
                                  orgao != null
                                      ? '${unidade.nome ?? unidade.sigla ?? 'Sem nome'}'
                                          ' [${orgao.sigla ?? orgao.nome ?? 'Órgão'}]'
                                      : unidade.nome ??
                                          unidade.sigla ??
                                          'Sem nome',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        if (orgao != null)
                                          Chip(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            padding: EdgeInsets.zero,
                                            labelPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 8),
                                            label: Text(
                                              orgao.sigla ??
                                                  orgao.nome ??
                                                  'Órgão',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: colorScheme
                                                    .onSecondaryContainer,
                                              ),
                                            ),
                                            backgroundColor: colorScheme
                                                .secondaryContainer,
                                          ),
                                        if (uf != null) ...[
                                          const SizedBox(width: 6),
                                          Chip(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            padding: EdgeInsets.zero,
                                            labelPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 8),
                                            label: Text(
                                              uf,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: colorScheme
                                                    .onTertiaryContainer,
                                              ),
                                            ),
                                            backgroundColor:
                                                colorScheme.tertiaryContainer,
                                          ),
                                        ],
                                      ],
                                    ),
                                    if (municipio != null)
                                      Text(
                                        municipio,
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: colorScheme.outline),
                                      ),
                                  ],
                                ),
                                isThreeLine: true,
                                trailing: IconButton(
                                  icon: const Icon(Icons.edit_outlined),
                                  color: colorScheme.primary,
                                  onPressed: () => context.go(
                                      '/unidades/novo',
                                      extra: unidade),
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
}
