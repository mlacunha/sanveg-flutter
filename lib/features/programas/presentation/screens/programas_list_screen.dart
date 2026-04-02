import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../features/home/presentation/widgets/sidebar_menu.dart';
import '../controllers/programas_controller.dart';

class ProgramasListScreen extends ConsumerWidget {
  const ProgramasListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    
    // Instancia o controller para garantir que o sync com a API seja disparado
    ref.watch(programasControllerProvider);

    final programasStream = ref.watch(programasListStreamProvider);

    Widget mainContent = Container(
      color: const Color(0xFFF4F6F8),
      child: Padding(
        padding: EdgeInsets.all(isDesktop ? 32.0 : 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cadastro de Programas',
                  style: TextStyle(
                    fontSize: isDesktop ? 24 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    context.go('/programas/novo');
                  },
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Novo Programa'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF14349A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // BUSCA E TABELA
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // BARRA DE BUSCA
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Buscar programas por nome ou código...',
                                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                                filled: true,
                                fillColor: const Color(0xFFF9FAFB),
                                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          if (isDesktop) const Spacer(flex: 2), // Empurra o campo pra esquerda
                        ],
                      ),
                    ),
                    // GRID DE CARDS OU EMPTY STATE
                    Expanded(
                      child: programasStream.when(
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (err, st) => Center(child: Text('Erro: $err')),
                        data: (programas) {
                          if (programas.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.spa_outlined, size: 80, color: Colors.grey[300]),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Nenhum programa encontrado.',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey[500]
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Clique em "Novo Programa" para adicionar.',
                                    style: TextStyle(color: Colors.grey[400]),
                                  ),
                                ],
                              ),
                            );
                          }
                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: programas.length,
                            itemBuilder: (context, index) {
                              final prog = programas[index];
                              final isZebra = index % 2 != 0;
                              
                              return Container(
                                color: isZebra ? const Color(0xFFF9FAFB) : Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                                child: isDesktop
                                    ? Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Text(
                                              prog.codigo ?? '-',
                                              style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: Text(
                                              prog.nome,
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1F2937)),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                if (prog.nomesComuns != null && prog.nomesComuns!.isNotEmpty)
                                                  Text(prog.nomesComuns!, style: const TextStyle(color: Color(0xFF4B5563))),
                                                if (prog.nomeCientifico != null && prog.nomeCientifico!.isNotEmpty)
                                                  Text(prog.nomeCientifico!, style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF6B7280), fontSize: 13)),
                                              ],
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                                                tooltip: 'Editar',
                                                onPressed: () => context.go('/programas/novo', extra: prog),
                                              ),
                                              IconButton(
                                                icon: const Icon(Icons.delete_outline, color: Colors.red),
                                                tooltip: 'Excluir',
                                                onPressed: () => _confirmDelete(context, ref, prog),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  prog.nome,
                                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1F2937)),
                                                ),
                                              ),
                                              if (prog.codigo != null && prog.codigo!.isNotEmpty)
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFFE5E7EB),
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  child: Text(
                                                    prog.codigo!,
                                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF4B5563)),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          if (prog.nomesComuns != null && prog.nomesComuns!.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 4),
                                              child: Text(prog.nomesComuns!, style: const TextStyle(color: Color(0xFF4B5563))),
                                            ),
                                          if (prog.nomeCientifico != null && prog.nomeCientifico!.isNotEmpty)
                                            Text(prog.nomeCientifico!, style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF6B7280), fontSize: 13)),
                                          const SizedBox(height: 12),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              TextButton.icon(
                                                icon: const Icon(Icons.edit_outlined, size: 18),
                                                label: const Text('Editar'),
                                                onPressed: () => context.go('/programas/novo', extra: prog),
                                              ),
                                              const SizedBox(width: 8),
                                              TextButton.icon(
                                                icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                                                label: const Text('Excluir', style: TextStyle(color: Colors.red)),
                                                onPressed: () => _confirmDelete(context, ref, prog),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: !isDesktop ? AppBar(title: const Text('Sanveg PA'), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1) : null,
      drawer: !isDesktop ? const Drawer(child: SidebarMenu()) : null,
      body: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  width: 260,
                  child: SidebarMenu(),
                ),
                Expanded(child: mainContent),
              ],
            )
          : mainContent,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, ProgramaEntity prog) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir programa?'),
        content: Text('Deseja realmente excluir o programa "${prog.nome}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true), 
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      final success = await ref.read(programasControllerProvider.notifier).deletePrograma(prog.id);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Excluído com sucesso!'), backgroundColor: Colors.green));
      } else if (context.mounted) {
        final error = ref.read(programasControllerProvider).error;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro ao excluir: $error'), backgroundColor: Colors.red));
      }
    }
  }
}
