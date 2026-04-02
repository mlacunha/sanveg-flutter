import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';

class ProgramaDetailScreen extends ConsumerWidget {
  final ProgramaEntity programa;

  const ProgramaDetailScreen({super.key, required this.programa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Criar e conectar os providers reais para Hospedeiros e Normas
    // Mocando listas vazias (ou com 1 item de exemplo) para a construção da interface
    final hospedeiros = <HospedeiroEntity>[];
    final normas = <NormaEntity>[];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detalhes do Programa', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey[200], height: 1),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TOPO: Info do Programa
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  if (programa.codigo != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        programa.codigo!,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF4B5563)),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      programa.nome,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // SEÇÃO: Hospedeiros
              _SectionHeader(
                title: 'Hospedeiros',
                icon: Icons.eco_outlined,
                onAdd: () {
                  // Ação de adicionar hospedeiro
                },
              ),
              if (hospedeiros.isEmpty)
                _buildEmptyState('Nenhum hospedeiro cadastrado.')
              else
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: hospedeiros.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFE5E7EB)),
                  itemBuilder: (context, index) {
                    final hosp = hospedeiros[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          const Icon(Icons.eco, size: 20, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hosp.nomeComum,
                                  style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF374151), fontSize: 15),
                                ),
                                if (hosp.nomeCientifico != null && hosp.nomeCientifico!.isNotEmpty)
                                  Text(
                                    hosp.nomeCientifico!,
                                    style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF6B7280), fontSize: 13),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

              const SizedBox(height: 32),

              // SEÇÃO: Normas
              _SectionHeader(
                title: 'Normas e Legislações',
                icon: Icons.gavel_outlined,
                onAdd: () {
                  // Ação de adicionar norma
                },
              ),
              if (normas.isEmpty)
                _buildEmptyState('Nenhuma norma vinculada.')
              else
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: normas.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFE5E7EB)),
                  itemBuilder: (context, index) {
                    final norma = normas[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${norma.numero}/${norma.ano}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF374151), fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  norma.descricao,
                                  style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          if (norma.urlDocumento != null && norma.urlDocumento!.isNotEmpty)
                            IconButton(
                              icon: const Icon(Icons.picture_as_pdf_outlined, color: Color(0xFF14349A)),
                              tooltip: 'Ver Documento',
                              onPressed: () {
                                // Ação para abrir PDF
                              },
                            )
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        message,
        style: const TextStyle(color: Color(0xFF9CA3AF), fontStyle: FontStyle.italic),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onAdd;

  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: const Color(0xFF1F2937)),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.add, size: 20, color: Color(0xFF14349A)),
              tooltip: 'Adicionar $title',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              splashRadius: 20,
              onPressed: onAdd,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(height: 2, color: const Color(0xFF14349A).withValues(alpha: 0.1)),
        const SizedBox(height: 8),
      ],
    );
  }
}
