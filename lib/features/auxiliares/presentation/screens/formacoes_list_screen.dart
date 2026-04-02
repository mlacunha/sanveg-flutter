import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchFormacoesProvider = StateProvider<String>((ref) => '');

final formacoesListProvider =
    StreamProvider.autoDispose<List<FormacaoEntity>>((ref) {
  final repo = ref.watch(auxiliaresRepositoryProvider);
  final search = ref.watch(searchFormacoesProvider);
  return repo.watchFormacoes(search);
});

/// Retorna a cor do badge por nível acadêmico
Color _nivelColor(String? nivel, ColorScheme cs) {
  switch ((nivel ?? '').toLowerCase()) {
    case 'doutorado':
      return const Color(0xFFB8860B); // dourado
    case 'mestrado':
      return const Color(0xFF6A0DAD); // roxo
    case 'especialização':
    case 'especializacao':
      return cs.tertiary;
    case 'graduação':
    case 'graduacao':
      return cs.primary;
    default:
      return cs.outline;
  }
}

Color _nivelTextColor(String? nivel) {
  switch ((nivel ?? '').toLowerCase()) {
    case 'doutorado':
    case 'mestrado':
      return Colors.white;
    default:
      return Colors.white;
  }
}

class FormacoesListScreen extends ConsumerWidget {
  const FormacoesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(formacoesListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Formações'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () =>
                ref.read(auxiliaresRepositoryProvider).syncFormacoes(),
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
                            labelText: 'Buscar por nome ou nível',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (val) => ref
                              .read(searchFormacoesProvider.notifier)
                              .state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Nova Formação'),
                        onPressed: () => context.go('/formacoes/novo'),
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
                                Icon(Icons.school_outlined,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhuma formação encontrada.\nClique em Sincronizar para carregar.',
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
                            final formacao = list[index];
                            final badgeColor =
                                _nivelColor(formacao.nivel, colorScheme);
                            final textColor =
                                _nivelTextColor(formacao.nivel);

                            return Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                leading: CircleAvatar(
                                  backgroundColor:
                                      colorScheme.primaryContainer,
                                  child: Icon(
                                    Icons.school,
                                    color: colorScheme.onPrimaryContainer,
                                    size: 20,
                                  ),
                                ),
                                title: Text(
                                  formacao.nome ?? 'Sem nome',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                subtitle: formacao.sigla != null
                                    ? Text(
                                        formacao.sigla!,
                                        style: TextStyle(
                                            color: colorScheme.outline,
                                            fontSize: 12),
                                      )
                                    : null,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Badge de nível com cor semântica
                                    if (formacao.nivel != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: badgeColor,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          formacao.nivel!,
                                          style: TextStyle(
                                            color: textColor,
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
                                          '/formacoes/novo',
                                          extra: formacao),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                          Icons.delete_outline),
                                      color: colorScheme.error,
                                      onPressed: () => _confirmDelete(
                                          context, ref, formacao),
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
      BuildContext context, WidgetRef ref, FormacaoEntity formacao) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir Formação'),
        content: Text(
            'Deseja excluir "${formacao.nome ?? 'esta formação'}"?\nEsta ação não pode ser desfeita.'),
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
                  .deleteFormacao(formacao.id);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}
