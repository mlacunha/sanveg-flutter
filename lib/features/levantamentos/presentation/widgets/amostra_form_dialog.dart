import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/widgets/geo_location_block.dart';

// Opções fixas de partes coletadas — ordem canônica da UI
const List<String> kPartesOptions = [
  'Raiz',
  'Caule',
  'Pecíolo',
  'Folha',
  'Fruto',
  'Flor',
  'Semente',
];

typedef OnSaveAmostra = void Function(AmostraColetadaEntity amostra);

/// Dialog StatefulWidget para criar ou editar uma AmostraColetada.
/// Usa Map<String, bool> como mapa de controle de estado dos checkboxes,
/// inicializado via _inicializarPartes() no initState e didUpdateWidget.
class AmostraFormDialog extends StatefulWidget {
  final AmostraColetadaEntity? existing;
  final String areaProgramaId;
  final String nomePrograma;
  final String termoGeradoTC;
  final bool termoColetaManualInicial;
  final OnSaveAmostra onSave;

  const AmostraFormDialog({
    super.key,
    this.existing,
    required this.areaProgramaId,
    required this.nomePrograma,
    required this.termoGeradoTC,
    required this.termoColetaManualInicial,
    required this.onSave,
  });

  @override
  State<AmostraFormDialog> createState() => _AmostraFormDialogState();
}

class _AmostraFormDialogState extends State<AmostraFormDialog> {
  // ── Controladores ──
  late final TextEditingController _envelopeCtrl;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lngCtrl;
  late final TextEditingController _termoCtrl;

  // ── Mapa de controle de estado dos checkboxes ──
  final Map<String, bool> _mapaPartes = {
    'Raiz': false,
    'Caule': false,
    'Pecíolo': false,
    'Folha': false,
    'Fruto': false,
    'Flor': false,
    'Semente': false,
  };

  // ── Termo de coleta ──
  late bool _termoManual;

  // ── Inicializa o mapa a partir da string vinda do banco/API ──
  void _inicializarPartes(String? partesVindoDoBanco) {
    // Diagnóstico: exibe o dado bruto recebido
    debugPrint('🔍 [AmostraForm] DADO BRUTO DO BANCO: "$partesVindoDoBanco"');

    // Reseta tudo para false
    _mapaPartes.updateAll((key, value) => false);

    if (partesVindoDoBanco != null && partesVindoDoBanco.isNotEmpty) {
      // Quebra "Folha, Fruto" → ["Folha", "Fruto"]
      final lista = partesVindoDoBanco.split(',').map((e) => e.trim());
      for (final item in lista) {
        if (_mapaPartes.containsKey(item)) {
          _mapaPartes[item] = true;
        }
      }
    } else {
      // Fallback: usa campos booleanos individuais (registros legados sem string)
      final ex = widget.existing;
      if (ex != null) {
        if (ex.raiz) _mapaPartes['Raiz'] = true;
        if (ex.caule) _mapaPartes['Caule'] = true;
        if (ex.peciolo) _mapaPartes['Pecíolo'] = true;
        if (ex.folha) _mapaPartes['Folha'] = true;
        if (ex.fruto) _mapaPartes['Fruto'] = true;
        if (ex.flor) _mapaPartes['Flor'] = true;
        if (ex.semente) _mapaPartes['Semente'] = true;
      }
    }

    debugPrint('✅ [AmostraForm] MAPA PROCESSADO: $_mapaPartes');
  }

  @override
  void initState() {
    super.initState();

    final ex = widget.existing;

    // Inicializa controllers
    _envelopeCtrl = TextEditingController(text: ex?.envelope ?? '');
    _latCtrl = TextEditingController(text: ex?.latitude?.toString() ?? '');
    _lngCtrl = TextEditingController(text: ex?.longitude?.toString() ?? '');
    _termoCtrl = TextEditingController(text: widget.termoGeradoTC);
    _termoManual = widget.termoColetaManualInicial;

    // Inicializa o mapa de partes
    _inicializarPartes(ex?.parteColetada);
  }

  @override
  void didUpdateWidget(AmostraFormDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reinicializa se a amostra mudou (ex: chegou via stream após a abertura)
    if (oldWidget.existing?.parteColetada != widget.existing?.parteColetada) {
      setState(() {
        _inicializarPartes(widget.existing?.parteColetada);
      });
    }
  }

  @override
  void dispose() {
    _envelopeCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    _termoCtrl.dispose();
    super.dispose();
  }

  void _salvar() {
    // Validação: ao menos uma parte selecionada
    final algumaSelecionada = _mapaPartes.values.any((v) => v);
    if (!algumaSelecionada) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione pelo menos uma parte da planta.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Converte mapa → String (apenas os true)
    final parteColetadaStr = _mapaPartes.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .join(', ');

    final termoFinal =
        _termoManual ? _termoCtrl.text.trim() : widget.termoGeradoTC;

    final amostra = AmostraColetadaEntity(
      id: widget.existing?.id ?? const Uuid().v4(),
      areaProgramaId: widget.areaProgramaId,
      envelope: _envelopeCtrl.text.trim().isEmpty
          ? null
          : _envelopeCtrl.text.trim(),
      raiz: _mapaPartes['Raiz'] ?? false,
      caule: _mapaPartes['Caule'] ?? false,
      peciolo: _mapaPartes['Pecíolo'] ?? false,
      folha: _mapaPartes['Folha'] ?? false,
      fruto: _mapaPartes['Fruto'] ?? false,
      flor: _mapaPartes['Flor'] ?? false,
      semente: _mapaPartes['Semente'] ?? false,
      parteColetada: parteColetadaStr,
      latitude: double.tryParse(_latCtrl.text),
      longitude: double.tryParse(_lngCtrl.text),
    );

    debugPrint('💾 [AmostraForm] Salvando parteColetada: "$parteColetadaStr"');

    widget.onSave(amostra);
    Navigator.pop(context, termoFinal);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(children: [
                  const Icon(Icons.science_outlined, color: Colors.orange),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isEdit
                              ? 'Editar Amostra Coletada'
                              : 'Nova Amostra Coletada',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                              fontSize: 16),
                        ),
                        Text(
                          'Programa: ${widget.nomePrograma}',
                          style: const TextStyle(
                              fontSize: 11, color: Colors.orange),
                        ),
                      ],
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 20),

              // ── ID Lacre + Partes Coletadas ──
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _envelopeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'ID Lacre / Amostra',
                        hintText: 'Ex: AM-00123',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Partes Coletadas',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                        Wrap(
                          children: kPartesOptions.map((opcao) {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: _mapaPartes[opcao] ?? false,
                                  onChanged: (checked) {
                                    setState(() {
                                      _mapaPartes[opcao] = checked ?? false;
                                    });
                                  },
                                ),
                                Text(opcao,
                                    style: const TextStyle(fontSize: 13)),
                                const SizedBox(width: 8),
                              ],
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ── Nº Termo de Coleta ──
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nº Termo de Coleta',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Checkbox(
                        value: _termoManual,
                        onChanged: (v) => setState(() {
                          _termoManual = v ?? false;
                          if (!_termoManual) {
                            _termoCtrl.text = widget.termoGeradoTC;
                          }
                        }),
                      ),
                      const Text('Preencher manualmente',
                          style: TextStyle(fontSize: 13)),
                    ]),
                    TextField(
                      controller: _termoCtrl,
                      enabled: _termoManual,
                      decoration: InputDecoration(
                        hintText: widget.termoGeradoTC.isNotEmpty
                            ? widget.termoGeradoTC
                            : 'Gerado automaticamente (seq_tc/ano)',
                        filled: true,
                        fillColor: _termoManual ? null : Colors.grey[100],
                        border: InputBorder.none,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Coordenadas GPS ──
              GeoLocationBlock(
                latController: _latCtrl,
                lngController: _lngCtrl,
                title: 'Coordenadas GPS da Coleta',
                accentColor: Colors.orange,
              ),
              const SizedBox(height: 24),

              // ── Botões ──
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    icon: const Icon(Icons.science_outlined, size: 18),
                    label: Text(isEdit ? 'Atualizar' : 'Salvar Amostra'),
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.orange),
                    onPressed: _salvar,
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
