import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchOrgaosProvider = StateProvider<String>((ref) => '');

final orgaosListProvider = StreamProvider.autoDispose<List<OrgaoWithTipo>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchOrgaosProvider);
  return repo.watchOrgaos(search);
});

class OrgaosListScreen extends ConsumerWidget {
  const OrgaosListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orgaosStream = ref.watch(orgaosListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Órgãos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Limpar banco (debug)',
            onPressed: () async {
              await ref.read(auxiliaresRepositoryProvider).clearDatabase();
              ref.read(auxiliaresRepositoryProvider).syncOrgaos();
            },
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () => ref.read(auxiliaresRepositoryProvider).syncOrgaos(),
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
                              ref.read(searchOrgaosProvider.notifier).state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Novo Órgão'),
                        onPressed: () => context.go('/orgaos/novo'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: orgaosStream.when(
                      data: (list) {
                        if (list.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.account_balance_outlined,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhum órgão encontrado.\nClique em Sincronizar para carregar.',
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
                            final orgaoStruct = list[index];
                            final orgao = orgaoStruct.orgao;
                            final tipoNome = orgaoStruct.tipo?.nome;
                            final uf = (orgao.uf?.trim().isNotEmpty == true)
                                ? orgao.uf!
                                : null;
                            final cnpj = (orgao.cnpj?.trim().isNotEmpty == true)
                                ? orgao.cnpj!
                                : 'CNPJ não informado';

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
                                    (orgao.sigla?.isNotEmpty == true)
                                        ? orgao.sigla!.substring(
                                            0,
                                            orgao.sigla!.length.clamp(0, 2))
                                        : '?',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  orgao.nome ?? 'Nome não definido',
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
                                        // Chip do tipo
                                        Chip(
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          padding: EdgeInsets.zero,
                                          labelPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 8),
                                          label: Text(
                                            tipoNome ?? 'Tipo não definido',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: colorScheme.onSecondaryContainer,
                                            ),
                                          ),
                                          backgroundColor:
                                              colorScheme.secondaryContainer,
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
                                    const SizedBox(height: 2),
                                    Text(
                                      cnpj,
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
                                  onPressed: () =>
                                      context.go('/orgaos/novo', extra: orgao),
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
