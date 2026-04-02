import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/repositories/produtores_repository.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

final searchProdutoresProvider = StateProvider<String>((ref) => '');

final produtoresListProvider =
    StreamProvider.autoDispose<List<ProdutorWithLocalidade>>((ref) {
  final repo = ref.watch(produtoresRepositoryProvider);
  final search = ref.watch(searchProdutoresProvider);
  return repo.watchProdutores(search);
});

class ProdutoresListScreen extends ConsumerWidget {
  const ProdutoresListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(produtoresListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtores'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar com API',
            onPressed: () =>
                ref.read(produtoresRepositoryProvider).syncProdutores(),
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
                  // ── Barra de busca e Novo ───────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Buscar por nome ou CPF/CNPJ',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (val) => ref
                              .read(searchProdutoresProvider.notifier)
                              .state = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(Icons.person_add_alt_1),
                        label: const Text('Novo Produtor'),
                        onPressed: () => context.go('/produtores/novo'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Listagem de Cards ──────────────────────────────
                  Expanded(
                    child: stream.when(
                      data: (list) {
                        if (list.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.people_outline,
                                    size: 64, color: colorScheme.outline),
                                const SizedBox(height: 12),
                                Text(
                                  'Nenhum produtor encontrado.\nClique em Sincronizar para baixar da nuvem.',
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
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = list[index];
                            return _ProdutorCard(item: item);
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

class _ProdutorCard extends ConsumerWidget {
  final ProdutorWithLocalidade item;
  const _ProdutorCard({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final produtor = item.produtor;

    final municipioNome = item.municipio?.nome ?? produtor.municipio ?? '';
    final ufSigla = item.estado?.sigla ?? produtor.uf ?? '';

    if (municipioNome.isEmpty) {
      AppLogger.info('🔍 [DEBUG] Produtor ${produtor.nome} sem município no banco');
    }

    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.go('/produtores/novo', extra: produtor),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colorScheme.secondaryContainer,
                    child: Icon(Icons.person,
                        color: colorScheme.onSecondaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          produtor.nome,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          produtor.cpfCnpj,
                          style: TextStyle(
                              color: colorScheme.outline, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    color: colorScheme.primary,
                    onPressed: () =>
                        context.go('/produtores/novo', extra: produtor),
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 16, color: colorScheme.outline),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${municipioNome.isNotEmpty ? municipioNome : 'Município n/i'} - ${ufSigla.isNotEmpty ? ufSigla : 'UF'}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: colorScheme.outline, fontSize: 13),
                    ),
                  ),
                  const Spacer(),
                  if (produtor.telefone != null && produtor.telefone!.isNotEmpty) ...[
                    _QuickAction(
                      icon: Icons.call,
                      color: Colors.green,
                      onTap: () => _launchUrl('tel:${produtor.telefone}'),
                    ),
                    const SizedBox(width: 8),
                    _QuickAction(
                      icon: Icons.message,
                      color: Colors.blue,
                      onTap: () => _launchUrl('sms:${produtor.telefone}'),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }
}
