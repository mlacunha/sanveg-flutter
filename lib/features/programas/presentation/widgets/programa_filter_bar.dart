import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show OrderingTerm;

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';

// ---------------------------------------------------------------------------
// State: programa selecionado como filtro (id → nome)
// ---------------------------------------------------------------------------

/// Representa um filtro de programa ativo: {id, nome}
class ProgramaFiltro {
  final String id;
  final String nome;
  const ProgramaFiltro({required this.id, required this.nome});
}

/// Provider que carrega todos os Programas do banco local para exibição no diálogo
final programasParaFiltroProvider = StreamProvider<List<ProgramaEntity>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.programas)..orderBy([(t) => OrderingTerm.asc(t.nome)]))
      .watch();
});

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

/// Barra de filtro por Programa com Chips e diálogo de seleção.
///
/// Uso:
/// ```dart
/// ProgramaFilterBar(
///   filtroAtual: _filtro,          // ProgramaFiltro?
///   onFiltroChanged: (f) => ...,   // null para limpar
/// )
/// ```
class ProgramaFilterBar extends ConsumerWidget {
  final ProgramaFiltro? filtroAtual;
  final ValueChanged<ProgramaFiltro?> onFiltroChanged;

  const ProgramaFilterBar({
    super.key,
    required this.filtroAtual,
    required this.onFiltroChanged,
  });

  Future<void> _abrirDialog(BuildContext context, WidgetRef ref) async {
    final programasAsync = ref.read(programasParaFiltroProvider);
    final programas = programasAsync.valueOrNull ?? [];

    if (programas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nenhum programa disponível para filtrar.'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420, maxHeight: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Row(
                  children: [
                    const Icon(Icons.filter_list, color: Color(0xFF14349A), size: 20),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Filtrar por Programa',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Lista de programas
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: programas.length,
                  itemBuilder: (_, i) {
                    final prog = programas[i];
                    final isSelected = filtroAtual?.id == prog.id;
                    final label = prog.codigo != null && prog.codigo!.isNotEmpty
                        ? '${prog.codigo} — ${prog.nome}'
                        : prog.nome;
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: isSelected
                            ? const Color(0xFF14349A)
                            : const Color(0xFF9CA3AF),
                        size: 18,
                      ),
                      title: Text(
                        label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          color: isSelected
                              ? const Color(0xFF14349A)
                              : const Color(0xFF374151),
                        ),
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        onFiltroChanged(
                          isSelected
                              ? null // deseleciona se clicar no mesmo
                              : ProgramaFiltro(id: prog.id, nome: prog.nome),
                        );
                      },
                    );
                  },
                ),
              ),
              // Rodapé — limpar
              if (filtroAtual != null) ...[
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      onFiltroChanged(null);
                    },
                    icon: const Icon(Icons.clear_all, size: 16),
                    label: const Text('Limpar filtro'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFB45309),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final temFiltro = filtroAtual != null;

    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      child: Row(
        children: [
          // Botão de abrir filtro
          Tooltip(
            message: 'Filtrar por Programa',
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => _abrirDialog(context, ref),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: temFiltro
                      ? const Color(0xFF14349A)
                      : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: temFiltro
                        ? const Color(0xFF14349A)
                        : const Color(0xFFD1D5DB),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.filter_list,
                      size: 16,
                      color: temFiltro ? Colors.white : const Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Programa',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: temFiltro
                            ? Colors.white
                            : const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Chips ativos
          if (temFiltro) ...[
            const SizedBox(width: 8),
            InputChip(
              label: Text(
                filtroAtual!.nome,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              backgroundColor: const Color(0xFF14349A),
              deleteIconColor: Colors.white70,
              deleteIcon: const Icon(Icons.close, size: 14),
              onDeleted: () => onFiltroChanged(null),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
          ],

          // Espaçador + Limpar (só aparece com filtro ativo)
          if (temFiltro) ...[
            const Spacer(),
            TextButton.icon(
              onPressed: () => onFiltroChanged(null),
              icon: const Icon(Icons.clear_all, size: 14),
              label: const Text('Limpar', style: TextStyle(fontSize: 12)),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF9CA3AF),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
