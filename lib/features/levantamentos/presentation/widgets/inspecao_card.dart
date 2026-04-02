import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/repositories/inspecoes_repository.dart';

class InspecaoCard extends StatelessWidget {
  final InspecaoWithPropriedade inspecaoData;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const InspecaoCard({
    super.key,
    required this.inspecaoData,
    required this.onEdit,
    required this.onDelete,
  });

  Color _getResultadoColor(String resultadoCanonico) {
    final res = resultadoCanonico.toUpperCase();
    if (res == 'POSITIVO') return Colors.red[100]!;
    if (res == 'SUSPEITA') return Colors.orange[100]!;
    return Colors.green[100]!;
  }

  Color _getResultadoTextColor(String resultadoCanonico) {
    final res = resultadoCanonico.toUpperCase();
    if (res == 'POSITIVO') return Colors.red[900]!;
    if (res == 'SUSPEITA') return Colors.orange[900]!;
    return Colors.green[900]!;
  }

  String _textoBadgeLista(String resultadoCanonico) {
    return switch (resultadoCanonico.toUpperCase()) {
      'POSITIVO' => 'POSITIVO',
      'SUSPEITA' => 'SUSPEITA',
      _ => 'NORMAL',
    };
  }

  @override
  Widget build(BuildContext context) {
    final insp = inspecaoData.inspecao;
    final prop = inspecaoData.propriedade;
    final colorScheme = Theme.of(context).colorScheme;
    final isRascunho = insp.status == 'rascunho';

    final textTheme = Theme.of(context).textTheme;
    final resultadoGeralNorm =
        normalizeResultadoCampo(inspecaoData.resultadoGeral);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onEdit,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Cabeçalho (Ficha e Termo) usando Wrap
              Wrap(
                spacing: 16,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.assignment,
                          size: 20, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Ficha: ${insp.id.length > 8 ? insp.id.substring(0, 8).toUpperCase() : insp.id}',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (insp.termoInspecao != null &&
                      insp.termoInspecao!.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.description,
                            size: 20, color: colorScheme.secondary),
                        const SizedBox(width: 8),
                        Text(
                          'Termo: ${insp.termoInspecao}',
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 12),

              const Divider(),
              const SizedBox(height: 12),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Propriedade
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.home_work_outlined,
                                size: 18, color: colorScheme.outline),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                prop?.nome ?? "Sem Propriedade Vinculada",
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Município e UF
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.location_on_outlined,
                                size: 18, color: colorScheme.outline),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                (prop?.municipio != null)
                                    ? '${prop!.municipio} - ${prop.uf ?? ""}'
                                    : 'Município não informado',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Data
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_today_outlined,
                                size: 18, color: colorScheme.outline),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                DateFormat('dd/MM/yyyy HH:mm')
                                    .format(insp.dataInspecao),
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Status Chip & Actions
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (resultadoGeralNorm != null &&
                          resultadoGeralNorm.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getResultadoColor(resultadoGeralNorm),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: _getResultadoTextColor(resultadoGeralNorm)
                                    .withValues(alpha: 0.2)),
                          ),
                          child: Text(
                            _textoBadgeLista(resultadoGeralNorm),
                            style: textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: _getResultadoTextColor(resultadoGeralNorm),
                            ),
                          ),
                        ),
                      // Badge para Status de Homologação
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: insp.statusHomologacao == 'homologado'
                              ? Colors.purple[100]
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: (insp.statusHomologacao == 'homologado'
                                      ? Colors.purple[900]!
                                      : Colors.grey[700]!)
                                  .withValues(alpha: 0.2)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              insp.statusHomologacao == 'homologado'
                                  ? Icons.lock
                                  : Icons.lock_open,
                              size: 14,
                              color: insp.statusHomologacao == 'homologado'
                                  ? Colors.purple[900]
                                  : Colors.grey[700],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              insp.statusHomologacao.toUpperCase(),
                              style: textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: insp.statusHomologacao == 'homologado'
                                    ? Colors.purple[900]
                                    : Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: isRascunho
                              ? colorScheme.errorContainer
                              : colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isRascunho
                                  ? Icons.warning_amber
                                  : Icons.cloud_done,
                              size: 16,
                              color: isRascunho
                                  ? colorScheme.onErrorContainer
                                  : colorScheme.onPrimaryContainer,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              insp.status.toUpperCase(),
                              style: textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isRascunho
                                    ? colorScheme.onErrorContainer
                                    : colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (insp.statusHomologacao != 'homologado')
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          color: colorScheme.error,
                          onPressed: onDelete,
                          tooltip: 'Excluir Inspeção',
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
