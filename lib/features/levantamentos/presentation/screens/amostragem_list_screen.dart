import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/inspecoes_repository.dart';
import '../widgets/amostra_form_dialog.dart' show kPartesOptions;

// ─────────────────────────────────────────────────────────────────────────────
// TELA – lista todas as amostras coletadas com botão de edição
// ─────────────────────────────────────────────────────────────────────────────

class AmostragemListScreen extends ConsumerWidget {
  const AmostragemListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(inspecoesRepositoryProvider);
    final stream = repo.watchAllAmostrasComDetalhes();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Amostragem'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/inspecoes'),
        ),
      ),
      body: StreamBuilder<List<AmostraComDetalhes>>(
        stream: stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }
          final amostras = snapshot.data ?? [];
          if (amostras.isEmpty) {
            return _buildEmpty(context);
          }
          return _buildList(context, ref, amostras);
        },
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.biotech_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'Nenhuma amostra coletada',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'As amostras são registradas nas inspeções\ncom resultado suspeito ou foco.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[500]),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: const Icon(Icons.assignment_turned_in_outlined),
            label: const Text('Ver Inspeções'),
            onPressed: () => context.go('/inspecoes'),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
      BuildContext context, WidgetRef ref, List<AmostraComDetalhes> amostras) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: amostras.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return _AmostraCard(
          dado: amostras[index],
          onEdit: () => _openEditModal(context, ref, amostras[index]),
        );
      },
    );
  }

  Future<void> _openEditModal(
      BuildContext context, WidgetRef ref, AmostraComDetalhes dado) async {
    final repo = ref.read(inspecoesRepositoryProvider);

    // Busca sempre do banco para garantir dado fresco
    final fresh = await repo.getAmostraById(dado.amostra.id);
    if (fresh == null || !context.mounted) return;

    // Reconstrói AmostraComDetalhes com a amostra fresca do banco
    final dadoFresco = AmostraComDetalhes(
      amostra: fresh,
      areaPrograma: dado.areaPrograma,
      area: dado.area,
      inspecao: dado.inspecao,
      propriedade: dado.propriedade,
    );

    await showDialog(
      context: context,
      builder: (ctx) => _AmostraEditDialog(
        dado: dadoFresco,
        onSave: (updated) async {
          await repo.saveAmostraSimples(updated);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Amostra atualizada com sucesso!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CARD na lista
// ─────────────────────────────────────────────────────────────────────────────

class _AmostraCard extends StatelessWidget {
  final AmostraComDetalhes dado;
  final VoidCallback onEdit;
  const _AmostraCard({required this.dado, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final amostra = dado.amostra;
    final inspecao = dado.inspecao;
    final propriedade = dado.propriedade;
    final area = dado.area;

    final resultado = amostra.resultadoLaboratorio;
    final temResultado = resultado != null && resultado.isNotEmpty;
    final isPositivo = resultado == 'POSITIVO' || resultado == 'FOCO';

    final partes = _resolvePartes(amostra);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.biotech, color: Colors.orange, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        amostra.envelope ?? 'Sem lacre',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        propriedade?.nome ?? 'Propriedade não informada',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (temResultado)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isPositivo ? Colors.red[50] : Colors.green[50],
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                        color: isPositivo
                            ? Colors.red.shade300
                            : Colors.green.shade300,
                      ),
                    ),
                    child: Text(
                      isPositivo ? 'POSITIVO' : resultado,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color:
                            isPositivo ? Colors.red[800] : Colors.green[800],
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                // ── Botão de edição ──
                IconButton(
                  icon: const Icon(Icons.edit_outlined,
                      size: 20, color: Colors.orange),
                  tooltip: 'Editar amostra',
                  onPressed: onEdit,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Info Grid ──
            Wrap(
              spacing: 16,
              runSpacing: 6,
              children: [
                if (area.nomeLocal != null)
                  _InfoChip(
                      icon: Icons.location_on_outlined, label: area.nomeLocal!),
                if (partes.isNotEmpty)
                  _InfoChip(icon: Icons.grass_outlined, label: partes),
                if (inspecao.termoColeta != null)
                  _InfoChip(
                      icon: Icons.receipt_long_outlined,
                      label: 'TC: ${inspecao.termoColeta}'),
                if (amostra.dataEnvioLaboratorio != null)
                  _InfoChip(
                      icon: Icons.local_shipping_outlined,
                      label: 'Envio: ${amostra.dataEnvioLaboratorio}'),
                if (amostra.processoSei != null)
                  _InfoChip(
                      icon: Icons.assignment_outlined,
                      label: 'SEI: ${amostra.processoSei}'),
                if (amostra.latitude != null)
                  _InfoChip(
                      icon: Icons.gps_fixed,
                      label:
                          '${amostra.latitude!.toStringAsFixed(4)}, ${amostra.longitude?.toStringAsFixed(4) ?? "?"}'),
              ],
            ),

            const SizedBox(height: 10),
            // ── Footer ──
            Row(
              children: [
                Expanded(
                  child: Text(
                    inspecao.termoInspecao != null
                        ? 'TI: ${inspecao.termoInspecao}'
                        : 'Sem Termo de Inspeção',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  _fmt(inspecao.dataInspecao),
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _resolvePartes(AmostraColetadaEntity a) {
    if (a.parteColetada != null && a.parteColetada!.isNotEmpty) {
      return a.parteColetada!;
    }
    final lista = <String>[];
    if (a.raiz) lista.add('Raiz');
    if (a.caule) lista.add('Caule');
    if (a.peciolo) lista.add('Pecíolo');
    if (a.folha) lista.add('Folha');
    if (a.fruto) lista.add('Fruto');
    if (a.flor) lista.add('Flor');
    if (a.semente) lista.add('Semente');
    return lista.join(', ');
  }

  static String _fmt(DateTime dt) =>
      '${dt.day.toString().padLeft(2, '0')}/'
      '${dt.month.toString().padLeft(2, '0')}/'
      '${dt.year}';
}

// ─────────────────────────────────────────────────────────────────────────────
// DIALOG DE EDIÇÃO
// ─────────────────────────────────────────────────────────────────────────────

class _AmostraEditDialog extends StatefulWidget {
  final AmostraComDetalhes dado;
  final Future<void> Function(AmostraColetadaEntity updated) onSave;

  const _AmostraEditDialog({required this.dado, required this.onSave});

  @override
  State<_AmostraEditDialog> createState() => _AmostraEditDialogState();
}

class _AmostraEditDialogState extends State<_AmostraEditDialog> {
  late final TextEditingController _envelopeCtrl;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lngCtrl;
  late final TextEditingController _dataEnvioCtrl;
  late final TextEditingController _processoSeiCtrl;
  late final TextEditingController _dataResultadoCtrl;

  String? _resultadoLab; // POSITIVO / NEGATIVO / INCONCLUSIVO
  bool _saving = false;

  // Mapa de checkboxes — idêntico ao AmostraFormDialog
  final Map<String, bool> _mapaPartes = {
    for (final k in kPartesOptions) k: false,
  };

  static const _resultadosLab = ['POSITIVO', 'NEGATIVO', 'INCONCLUSIVO'];

  @override
  void initState() {
    super.initState();
    final am = widget.dado.amostra;

    _envelopeCtrl = TextEditingController(text: am.envelope ?? '');
    _latCtrl = TextEditingController(text: am.latitude?.toString() ?? '');
    _lngCtrl = TextEditingController(text: am.longitude?.toString() ?? '');
    _dataEnvioCtrl =
        TextEditingController(text: am.dataEnvioLaboratorio ?? '');
    _processoSeiCtrl = TextEditingController(text: am.processoSei ?? '');
    _dataResultadoCtrl = TextEditingController(text: am.dataResultado ?? '');
    _resultadoLab = am.resultadoLaboratorio;

    // ── inicializa checkboxes ──────────────────────────────────────────────
    final parteStr = am.parteColetada ?? '';
    if (parteStr.isNotEmpty) {
      for (final item in parteStr.split(',').map((e) => e.trim())) {
        if (_mapaPartes.containsKey(item)) _mapaPartes[item] = true;
      }
    } else {
      // fallback booleanos legados
      if (am.raiz) _mapaPartes['Raiz'] = true;
      if (am.caule) _mapaPartes['Caule'] = true;
      if (am.peciolo) _mapaPartes['Pecíolo'] = true;
      if (am.folha) _mapaPartes['Folha'] = true;
      if (am.fruto) _mapaPartes['Fruto'] = true;
      if (am.flor) _mapaPartes['Flor'] = true;
      if (am.semente) _mapaPartes['Semente'] = true;
    }
  }

  @override
  void dispose() {
    _envelopeCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    _dataEnvioCtrl.dispose();
    _processoSeiCtrl.dispose();
    _dataResultadoCtrl.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    setState(() => _saving = true);
    try {
      final am = widget.dado.amostra;
      final partesStr = _mapaPartes.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .join(', ');

      final envelopeVal = _envelopeCtrl.text.trim();
      final latVal = double.tryParse(_latCtrl.text);
      final lngVal = double.tryParse(_lngCtrl.text);
      final envioVal = _dataEnvioCtrl.text.trim();
      final seiVal = _processoSeiCtrl.text.trim();
      final dtResultVal = _dataResultadoCtrl.text.trim();

      final updated = am.copyWith(
        envelope: Value(envelopeVal.isEmpty ? null : envelopeVal),
        parteColetada: Value(partesStr.isEmpty ? null : partesStr),
        raiz: _mapaPartes['Raiz']!,
        caule: _mapaPartes['Caule']!,
        peciolo: _mapaPartes['Pecíolo']!,
        folha: _mapaPartes['Folha']!,
        fruto: _mapaPartes['Fruto']!,
        flor: _mapaPartes['Flor']!,
        semente: _mapaPartes['Semente']!,
        latitude: Value(latVal),
        longitude: Value(lngVal),
        dataEnvioLaboratorio: Value(envioVal.isEmpty ? null : envioVal),
        processoSei: Value(seiVal.isEmpty ? null : seiVal),
        dataResultado: Value(dtResultVal.isEmpty ? null : dtResultVal),
        resultadoLaboratorio: Value(_resultadoLab),
      );

      await widget.onSave(updated);
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dado = widget.dado;
    final inspecao = dado.inspecao;
    final area = dado.area;
    final propriedade = dado.propriedade;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Título ──
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.biotech,
                        color: Colors.orange, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Editar Amostra',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ══════════════════════════════════════════════════════════════
              // BLOCO CONTEXTO (somente leitura)
              // ══════════════════════════════════════════════════════════════
              const _SectionHeader(
                  icon: Icons.info_outline, label: 'Contexto (não editável)'),
              const SizedBox(height: 8),
              Card(
                color: Colors.grey[50],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      if (inspecao.termoInspecao != null)
                        _InfoRow(
                            icon: Icons.receipt_long_outlined,
                            label: 'Termo Inspeção',
                            value: inspecao.termoInspecao!),
                      _InfoRow(
                          icon: Icons.calendar_today_outlined,
                          label: 'Data Inspeção',
                          value: _fmt(inspecao.dataInspecao)),
                      if (propriedade != null)
                        _InfoRow(
                            icon: Icons.home_work_outlined,
                            label: 'Propriedade',
                            value: propriedade.nome),
                      if (area.nomeLocal != null)
                        _InfoRow(
                            icon: Icons.location_on_outlined,
                            label: 'Área / Local',
                            value: area.nomeLocal!),
                      if (inspecao.termoColeta != null)
                        _InfoRow(
                            icon: Icons.receipt_long_outlined,
                            label: 'Termo Coleta',
                            value: inspecao.termoColeta!),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ══════════════════════════════════════════════════════════════
              // CAMPOS EDITÁVEIS DA AMOSTRA
              // ══════════════════════════════════════════════════════════════
              _SectionHeader(icon: Icons.edit_outlined, label: 'Dados da Amostra'),
              const SizedBox(height: 12),

              // Lacre / Envelope
              TextField(
                controller: _envelopeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nº do Lacre / Envelope',
                  prefixIcon: Icon(Icons.inventory_2_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // ── Partes Coletadas ──
              const Text(
                'Partes Coletadas *',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                runSpacing: 2,
                children: kPartesOptions.map((parte) {
                  final sel = _mapaPartes[parte] ?? false;
                  return FilterChip(
                    label: Text(parte),
                    selected: sel,
                    onSelected: (v) => setState(() => _mapaPartes[parte] = v),
                    selectedColor: Colors.orange[100],
                    checkmarkColor: Colors.orange[800],
                    labelStyle: TextStyle(
                      color: sel ? Colors.orange[900] : null,
                      fontWeight:
                          sel ? FontWeight.bold : FontWeight.normal,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // Coordenadas
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _latCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true, signed: true),
                      decoration: const InputDecoration(
                        labelText: 'Latitude',
                        prefixIcon: Icon(Icons.gps_fixed, size: 18),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _lngCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true, signed: true),
                      decoration: const InputDecoration(
                        labelText: 'Longitude',
                        prefixIcon: Icon(Icons.gps_fixed, size: 18),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ── Dados laboratoriais ──
              _SectionHeader(
                  icon: Icons.science_outlined, label: 'Dados Laboratoriais'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _dataEnvioCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Data Envio ao Lab.',
                        hintText: 'AAAA-MM-DD',
                        prefixIcon: Icon(Icons.local_shipping_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _processoSeiCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Processo SEI',
                        prefixIcon: Icon(Icons.assignment_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _dataResultadoCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Data do Resultado',
                        hintText: 'AAAA-MM-DD',
                        prefixIcon: Icon(Icons.event_available_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _resultadoLab,
                      decoration: const InputDecoration(
                        labelText: 'Resultado Laboratorial',
                        prefixIcon: Icon(Icons.biotech_outlined),
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        const DropdownMenuItem(
                            value: null, child: Text('Aguardando')),
                        ..._resultadosLab.map((r) =>
                            DropdownMenuItem(value: r, child: Text(r))),
                      ],
                      onChanged: (v) => setState(() => _resultadoLab = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── Botões ──
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: _saving ? null : () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    icon: _saving
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.save_outlined, size: 18),
                    label: Text(_saving ? 'Salvando...' : 'Salvar Amostra'),
                    onPressed: _saving ? null : _salvar,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _fmt(DateTime dt) =>
      '${dt.day.toString().padLeft(2, '0')}/'
      '${dt.month.toString().padLeft(2, '0')}/'
      '${dt.year}';
}

// ─────────────────────────────────────────────────────────────────────────────
// WIDGETS AUXILIARES
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SectionHeader({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Divider(color: Colors.grey[300])),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.grey[500]),
          const SizedBox(width: 8),
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[700]),
        ),
      ],
    );
  }
}
