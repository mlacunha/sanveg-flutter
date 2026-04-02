import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/widgets/geo_location_block.dart';
import '../../../auth/data/repositories/usuarios_repository.dart';
import '../../../programas/data/repositories/hospedeiros_repository.dart';
import '../../../programas/data/repositories/programas_repository.dart';
import '../../data/repositories/inspecoes_repository.dart';
import '../../data/repositories/levantamentos_repository.dart';
import '../widgets/amostra_form_dialog.dart';
import '../widgets/fotos_area_programa_dialog.dart';

/// Canônicos: NORMAL, SUSPEITA, POSITIVO (FOCO legado normalizado em [normalizeResultadoCampo]).
const _kResultados = ['NORMAL', 'SUSPEITA', 'POSITIVO'];

/// Formulário multi-etapas: Identificação → Áreas e programas → Resumo.
class InspecoesFormScreen extends ConsumerStatefulWidget {
  final String? id;

  const InspecoesFormScreen({super.key, this.id});

  @override
  ConsumerState<InspecoesFormScreen> createState() =>
      _InspecoesFormScreenState();
}

class _InspecoesFormScreenState extends ConsumerState<InspecoesFormScreen> {
  bool _isLoading = true;
  bool _fichaSalva = false;

  late InspecaoCompleta _inspecaoCompleta;

  final _fichaFormKey = GlobalKey<FormState>();
  final _termoInspecaoCtrl = TextEditingController();
  final _termoFocus = FocusNode();

  bool _termoManual = false;
  DateTime _dataInspecao = DateTime.now();

  PropriedadeEntity? _propriedadeSelecionada;
  List<PropriedadeEntity> _propriedadesDisponiveis = [];
  List<ProgramaEntity> _programasDisponiveis = [];

  UsuarioEntity? _responsavelSelecionado;
  UsuarioEntity? _auxiliarSelecionado;
  List<UsuarioEntity> _fiscaisDisponiveis = [];

  int _currentStep = 0;

  bool get _somenteLeitura =>
      _inspecaoCompleta.inspecao.statusHomologacao == 'homologado';

  @override
  void initState() {
    super.initState();
    _initData();
  }

  @override
  void dispose() {
    _termoInspecaoCtrl.dispose();
    _termoFocus.dispose();
    super.dispose();
  }

  String _tituloPropriedade(PropriedadeEntity p) {
    final m = p.municipio?.trim();
    if (m != null && m.isNotEmpty) return '${p.nome} – $m';
    return p.nome;
  }

  Future<void> _initData() async {
    setState(() => _isLoading = true);
    try {
      final levRepo = ref.read(levantamentosRepositoryProvider);
      _propriedadesDisponiveis = await levRepo.getAllPropriedades();

      final progRepo = ref.read(programasRepositoryProvider);
      try {
        await progRepo.fetchFromApi();
      } catch (e) {
        AppLogger.info('⚠️ [InspecaoForm] Programas: $e');
      }
      _programasDisponiveis = await progRepo.getAllLocal();

      final usuRepo = ref.read(usuariosRepositoryProvider);
      await usuRepo.syncFromApi();
      _fiscaisDisponiveis = await usuRepo.getFiscais();

      final inspRepo = ref.read(inspecoesRepositoryProvider);
      final idAlvo = widget.id;

      if (idAlvo != null) {
        final completa = await inspRepo.getInspecaoCompleta(idAlvo);
        if (completa != null) {
          _inspecaoCompleta = completa;
          _fichaSalva = true;
          _termoManual = completa.inspecao.termoManual;
          _termoInspecaoCtrl.text = completa.inspecao.termoInspecao ?? '';
          _dataInspecao = completa.inspecao.dataInspecao;

          if (completa.inspecao.propriedadeId != null) {
            _propriedadeSelecionada = _propriedadesDisponiveis.firstWhereOrNull(
              (p) => p.id == completa.inspecao.propriedadeId,
            );
          }
          if (completa.inspecao.usuarioId != null) {
            _responsavelSelecionado = _fiscaisDisponiveis.firstWhereOrNull(
              (u) => u.id == completa.inspecao.usuarioId,
            );
          }
          if (completa.inspecao.auxiliarId != null) {
            _auxiliarSelecionado = _fiscaisDisponiveis.firstWhereOrNull(
              (u) => u.id == completa.inspecao.auxiliarId,
            );
          }

          if (completa.inspecao.statusHomologacao == 'homologado') {
            await inspRepo.logAuditAccess(
              evento: 'ACESSO_VISUALIZACAO_HOMOLOGADA',
              recurso: 'InspecaoCompleta',
              recursoId: completa.inspecao.id,
            );
          }
        } else {
          _inicializarNovaInspecao();
        }
      } else {
        _inicializarNovaInspecao();
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _inicializarNovaInspecao() {
    final nid = const Uuid().v4();
    _inspecaoCompleta = InspecaoCompleta(
      inspecao: InspecaoEntity(
        id: nid,
        dataInspecao: DateTime.now(),
        status: 'rascunho',
        termoManual: false,
        termoColetaManual: false,
        statusHomologacao: 'aberto',
      ),
      areas: [],
    );
    _dataInspecao = DateTime.now();
    _fichaSalva = false;
  }

  Future<void> _persistir({bool quiet = false}) async {
    final repo = ref.read(inspecoesRepositoryProvider);
    await repo.saveInspecaoCompleta(_inspecaoCompleta);
    if (!quiet && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Salvo no dispositivo.')),
      );
    }
  }

  Future<void> _salvarPassoIdentificacao({bool avancar = false}) async {
    if (_somenteLeitura) {
      if (avancar) setState(() => _currentStep = 1);
      return;
    }
    if (!_fichaFormKey.currentState!.validate()) return;
    if (_propriedadeSelecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione a propriedade rural.')),
      );
      return;
    }
    if (_responsavelSelecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione o responsável técnico / fiscal.')),
      );
      return;
    }

    final usuRepo = ref.read(usuariosRepositoryProvider);
    var termo = _termoInspecaoCtrl.text.trim();
    if (!_termoManual) {
      if (termo.isEmpty) {
        termo = await usuRepo.gerarNumeroTermo(
          _responsavelSelecionado!,
          dataReferencia: _dataInspecao,
        );
        await usuRepo.incrementarSequencialTi(
          _responsavelSelecionado!,
          dataReferencia: _dataInspecao,
        );
        _termoInspecaoCtrl.text = termo;
      }
    }

    setState(() {
      _inspecaoCompleta = InspecaoCompleta(
        inspecao: InspecaoEntity(
          id: _inspecaoCompleta.inspecao.id,
          propriedadeId: _propriedadeSelecionada!.id,
          usuarioId: _responsavelSelecionado!.id,
          auxiliarId: _auxiliarSelecionado?.id,
          dataInspecao: _dataInspecao,
          termoInspecao: termo.isEmpty ? null : termo,
          termoManual: _termoManual,
          termoColeta: _inspecaoCompleta.inspecao.termoColeta,
          termoColetaManual: _inspecaoCompleta.inspecao.termoColetaManual,
          status: _inspecaoCompleta.inspecao.status,
          statusHomologacao: _inspecaoCompleta.inspecao.statusHomologacao,
          idUsuario: _responsavelSelecionado!.id,
          idOrgao: _inspecaoCompleta.inspecao.idOrgao,
        ),
        areas: _inspecaoCompleta.areas,
      );
      _fichaSalva = true;
    });

    await _persistir(quiet: !avancar);
    if (avancar && mounted) setState(() => _currentStep = 1);
  }

  int _totalProgramas() {
    var n = 0;
    for (final a in _inspecaoCompleta.areas) {
      n += a.programas.length;
    }
    return n;
  }

  int _totalAmostras() {
    var n = 0;
    for (final a in _inspecaoCompleta.areas) {
      for (final p in a.programas) {
        n += p.amostras.length;
      }
    }
    return n;
  }

  int _totalSuspeitas() {
    var n = 0;
    for (final a in _inspecaoCompleta.areas) {
      for (final p in a.programas) {
        final s = p.programa.numeroSuspeitas;
        if (s != null && s.isNotEmpty) {
          n += int.tryParse(s) ?? 0;
        }
      }
    }
    return n;
  }

  Future<void> _showDialogNovaArea() async {
    final nomeCtrl = TextEditingController();
    final tipoCtrl = TextEditingController();
    final latCtrl = TextEditingController();
    final lngCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nova área inspecionada'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nome do local (ex.: Lote 2) *',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tipoCtrl,
                decoration: const InputDecoration(
                  labelText: 'Tipo (ex.: Pomar, Lavouras)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GeoLocationBlock(
                latController: latCtrl,
                lngController: lngCtrl,
                title: 'Coordenadas da área',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );

    if (ok == true && nomeCtrl.text.trim().isNotEmpty) {
      final area = AreaInspecionadaEntity(
        id: const Uuid().v4(),
        inspecaoId: _inspecaoCompleta.inspecao.id,
        nomeLocal: nomeCtrl.text.trim(),
        tipoArea: tipoCtrl.text.trim().isEmpty ? null : tipoCtrl.text.trim(),
        latitude: double.tryParse(latCtrl.text.replaceAll(',', '.')),
        longitude: double.tryParse(lngCtrl.text.replaceAll(',', '.')),
      );
      setState(() {
        _inspecaoCompleta = InspecaoCompleta(
          inspecao: _inspecaoCompleta.inspecao,
          areas: [
            ..._inspecaoCompleta.areas,
            AreaCompleta(area: area, programas: []),
          ],
        );
      });
      await _persistir(quiet: true);
    }
  }

  Future<void> _editarArea(int areaIndex) async {
    final ac = _inspecaoCompleta.areas[areaIndex];
    final nomeCtrl = TextEditingController(text: ac.area.nomeLocal ?? '');
    final tipoCtrl = TextEditingController(text: ac.area.tipoArea ?? '');
    final latCtrl = TextEditingController(
        text: ac.area.latitude?.toString() ?? '');
    final lngCtrl = TextEditingController(
        text: ac.area.longitude?.toString() ?? '');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar área'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nome do local *',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tipoCtrl,
                decoration: const InputDecoration(
                  labelText: 'Tipo',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GeoLocationBlock(
                latController: latCtrl,
                lngController: lngCtrl,
                title: 'Coordenadas',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );

    if (ok == true && nomeCtrl.text.trim().isNotEmpty) {
      final atualizada = ac.area.copyWith(
        nomeLocal: drift.Value(nomeCtrl.text.trim()),
        tipoArea: drift.Value(
            tipoCtrl.text.trim().isEmpty ? null : tipoCtrl.text.trim()),
        latitude: drift.Value(double.tryParse(
            latCtrl.text.replaceAll(',', '.'))),
        longitude: drift.Value(double.tryParse(
            lngCtrl.text.replaceAll(',', '.'))),
      );
      setState(() {
        final list = [..._inspecaoCompleta.areas];
        list[areaIndex] =
            AreaCompleta(area: atualizada, programas: ac.programas);
        _inspecaoCompleta =
            InspecaoCompleta(inspecao: _inspecaoCompleta.inspecao, areas: list);
      });
      await _persistir(quiet: true);
    }
  }

  Future<void> _removerArea(int areaIndex) async {
    final c = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remover área?'),
        content: const Text('Programas e amostras desta área serão excluídos.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remover'),
          ),
        ],
      ),
    );
    if (c == true) {
      setState(() {
        final list = [..._inspecaoCompleta.areas]..removeAt(areaIndex);
        _inspecaoCompleta =
            InspecaoCompleta(inspecao: _inspecaoCompleta.inspecao, areas: list);
      });
      await _persistir(quiet: true);
    }
  }

  /// Modal "Inspeção de Programa (Praga)"
  Future<void> _showModalPrograma(int areaIndex, {int? progIndex}) async {
    final areaC = _inspecaoCompleta.areas[areaIndex];
    final hospRepo = ref.read(hospedeirosRepositoryProvider);

    AreaProgramaEntity? existente;
    if (progIndex != null) {
      existente = areaC.programas[progIndex].programa;
    }

    String? programaId = existente?.programaId;
    List<HospedeiroEntity> hospLista = [];
    if (programaId != null) {
      hospLista = await hospRepo.getByProgramaId(programaId);
    }

    final variedadeCtrl = TextEditingController(text: existente?.variedade ?? '');
    final materialCtrl =
        TextEditingController(text: existente?.materialMultiplicacao ?? '');
    final origemCtrl = TextEditingController(text: existente?.origem ?? '');
    final idadeCtrl = TextEditingController(text: existente?.idadePlantio ?? '');
    final areaPlantadaCtrl =
        TextEditingController(text: existente?.areaPlantada ?? '');
    final plantasCtrl =
        TextEditingController(text: existente?.numeroPlantas ?? '');
    final inspecionadasCtrl =
        TextEditingController(text: existente?.numeroInspecionadas ?? '');
    final suspeitasCtrl =
        TextEditingController(text: existente?.numeroSuspeitas ?? '');
    final latCtrl = TextEditingController(
        text: existente?.latitude?.toString() ?? '');
    final lngCtrl = TextEditingController(
        text: existente?.longitude?.toString() ?? '');

    String? especieSel = existente?.especie;
    final resExistente = existente?.resultado;
    var resultado = normalizeResultadoCampo(resExistente) ?? 'NORMAL';
    if (!_kResultados.contains(resultado)) resultado = 'NORMAL';

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModal) {
            return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Inspeção de Programa (Praga)',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Área: ${areaC.area.nomeLocal ?? "—"}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: programaId != null &&
                                  _programasDisponiveis
                                      .any((p) => p.id == programaId)
                              ? programaId
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Programa Fitossanitário (Praga Alvo) *',
                            border: OutlineInputBorder(),
                          ),
                          hint: const Text('Selecione o programa'),
                          items: _programasDisponiveis
                              .map((p) => DropdownMenuItem(
                                    value: p.id,
                                    child: Text(p.nome,
                                        overflow: TextOverflow.ellipsis),
                                  ))
                              .toList(),
                          onChanged: _somenteLeitura
                              ? null
                              : (v) async {
                                  if (v == null) return;
                                  final h =
                                      await hospRepo.getByProgramaId(v);
                                  setModal(() {
                                    programaId = v;
                                    hospLista = h;
                                    especieSel = null;
                                  });
                                },
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: hospLista.isEmpty
                                  ? TextFormField(
                                      initialValue: especieSel,
                                      decoration: const InputDecoration(
                                        labelText: 'Espécie hospedeira / avaliada',
                                        border: OutlineInputBorder(),
                                      ),
                                      onChanged: (v) => especieSel =
                                          v.trim().isEmpty ? null : v.trim(),
                                    )
                                  : DropdownButtonFormField<String>(
                                      isExpanded: true,
                                      initialValue: () {
                                        if (especieSel == null) return null;
                                        final ex = hospLista.any(
                                            (h) => h.nomeComum == especieSel);
                                        return ex ? especieSel : especieSel;
                                      }(),
                                      decoration: const InputDecoration(
                                        labelText: 'Espécie hospedeira / avaliada',
                                        border: OutlineInputBorder(),
                                      ),
                                      items: [
                                        ...hospLista.map((h) =>
                                            DropdownMenuItem(
                                              value: h.nomeComum,
                                              child: Text(
                                                '${h.nomeComum}${h.nomeCientifico != null && h.nomeCientifico!.isNotEmpty ? " (${h.nomeCientifico})" : ""}',
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            )),
                                        if (especieSel != null &&
                                            especieSel!.isNotEmpty &&
                                            !hospLista.any((h) =>
                                                h.nomeComum == especieSel))
                                          DropdownMenuItem(
                                            value: especieSel,
                                            child: Text(
                                              '$especieSel ★',
                                              style: const TextStyle(
                                                  color: Colors.orange),
                                            ),
                                          ),
                                      ],
                                      onChanged: _somenteLeitura
                                          ? null
                                          : (v) =>
                                              setModal(() => especieSel = v),
                                    ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: variedadeCtrl,
                                readOnly: _somenteLeitura,
                                decoration: const InputDecoration(
                                  labelText: 'Variedade',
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
                                controller: materialCtrl,
                                readOnly: _somenteLeitura,
                                decoration: const InputDecoration(
                                  labelText: 'Material de multiplicação',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: origemCtrl,
                                readOnly: _somenteLeitura,
                                decoration: const InputDecoration(
                                  labelText: 'Origem',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: idadeCtrl,
                                readOnly: _somenteLeitura,
                                decoration: const InputDecoration(
                                  labelText: 'Idade do plantio',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: areaPlantadaCtrl,
                          readOnly: _somenteLeitura,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: const InputDecoration(
                            labelText: 'Área plantada (ha)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        GeoLocationBlock(
                          latController: latCtrl,
                          lngController: lngCtrl,
                          title: 'Coordenadas da inspeção deste programa',
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: plantasCtrl,
                                readOnly: _somenteLeitura,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Total no lote',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: inspecionadasCtrl,
                                readOnly: _somenteLeitura,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Inspecionadas',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: suspeitasCtrl,
                                readOnly: _somenteLeitura,
                                keyboardType: TextInputType.number,
                                style: const TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold),
                                decoration: const InputDecoration(
                                  labelText: 'Nº suspeitas',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: resultado,
                          decoration: const InputDecoration(
                            labelText: 'Parecer / resultado',
                            border: OutlineInputBorder(),
                          ),
                          items: _kResultados
                              .map((r) => DropdownMenuItem(
                                    value: r,
                                    child: Text(switch (r) {
                                      'NORMAL' => 'Normal',
                                      'SUSPEITA' => 'Suspeita',
                                      'POSITIVO' => 'Positivo',
                                      _ => r,
                                    }),
                                  ))
                              .toList(),
                          onChanged: _somenteLeitura
                              ? null
                              : (v) =>
                                  setModal(() => resultado = v ?? 'NORMAL'),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancelar'),
                            ),
                            const SizedBox(width: 8),
                            FilledButton(
                              onPressed: _somenteLeitura
                                  ? null
                                  : () {
                                      if (programaId == null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Selecione o programa fitossanitário.'),
                                          ),
                                        );
                                        return;
                                      }
                                      final novo = AreaProgramaEntity(
                                        id: existente?.id ?? const Uuid().v4(),
                                        areaId: areaC.area.id,
                                        programaId: programaId!,
                                        especie: (especieSel == null ||
                                                especieSel!.trim().isEmpty)
                                            ? null
                                            : especieSel!.trim(),
                                        variedade: variedadeCtrl.text
                                                .trim()
                                                .isEmpty
                                            ? null
                                            : variedadeCtrl.text.trim(),
                                        materialMultiplicacao:
                                            materialCtrl.text.trim().isEmpty
                                                ? null
                                                : materialCtrl.text.trim(),
                                        origem: origemCtrl.text.trim().isEmpty
                                            ? null
                                            : origemCtrl.text.trim(),
                                        idadePlantio:
                                            idadeCtrl.text.trim().isEmpty
                                                ? null
                                                : idadeCtrl.text.trim(),
                                        areaPlantada: areaPlantadaCtrl
                                                .text
                                                .trim()
                                                .isEmpty
                                            ? null
                                            : areaPlantadaCtrl.text.trim(),
                                        numeroPlantas: plantasCtrl
                                                .text
                                                .trim()
                                                .isEmpty
                                            ? null
                                            : plantasCtrl.text.trim(),
                                        numeroInspecionadas: inspecionadasCtrl
                                                .text
                                                .trim()
                                                .isEmpty
                                            ? null
                                            : inspecionadasCtrl.text.trim(),
                                        numeroSuspeitas: suspeitasCtrl
                                                .text
                                                .trim()
                                                .isEmpty
                                            ? null
                                            : suspeitasCtrl.text.trim(),
                                        resultado:
                                            normalizeResultadoCampo(
                                                    resultado) ??
                                                resultado,
                                        latitude: double.tryParse(latCtrl.text
                                            .replaceAll(',', '.')),
                                        longitude: double.tryParse(lngCtrl.text
                                            .replaceAll(',', '.')),
                                      );

                                      final existAmostras = progIndex != null
                                          ? List<AmostraColetadaEntity>.from(
                                              areaC.programas[progIndex]
                                                  .amostras)
                                          : <AmostraColetadaEntity>[];

                                      final novoCompleto = ProgramaCompleto(
                                        programa: novo,
                                        amostras: existAmostras,
                                      );

                                      setState(() {
                                        final areas = [
                                          ..._inspecaoCompleta.areas
                                        ];
                                        final progs = [
                                          ...areas[areaIndex].programas
                                        ];
                                        if (progIndex != null) {
                                          progs[progIndex] = novoCompleto;
                                        } else {
                                          progs.add(novoCompleto);
                                        }
                                        areas[areaIndex] = AreaCompleta(
                                          area: areas[areaIndex].area,
                                          programas: progs,
                                        );
                                        _inspecaoCompleta = InspecaoCompleta(
                                          inspecao: _inspecaoCompleta.inspecao,
                                          areas: areas,
                                        );
                                      });
                                      Navigator.pop(ctx);
                                      _persistir(quiet: true);
                                    },
                              child: const Text('Salvar'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showModalAmostra(int areaIndex, int progIndex,
      {AmostraColetadaEntity? existing, int? amostraIndex}) async {
    final progCompleto =
        _inspecaoCompleta.areas[areaIndex].programas[progIndex];
    final programa = _programasDisponiveis.firstWhereOrNull(
      (p) => p.id == progCompleto.programa.programaId,
    );

    AmostraColetadaEntity? existingFinal = existing;
    if (existing != null) {
      final repo = ref.read(inspecoesRepositoryProvider);
      final fresh = await repo.getAmostraById(existing.id);
      existingFinal = fresh ?? existing;
    }

    bool termoColetaManual = _inspecaoCompleta.inspecao.termoColetaManual;
    String termoGeradoTC = _inspecaoCompleta.inspecao.termoColeta ?? '';

    if (termoGeradoTC.isEmpty && _responsavelSelecionado != null) {
      final usuRepo = ref.read(usuariosRepositoryProvider);
      termoGeradoTC = await usuRepo.gerarNumeroTermoColeta(
        _responsavelSelecionado!,
        dataReferencia: _inspecaoCompleta.inspecao.dataInspecao,
      );
    }

    if (!mounted) return;

    final termoRetornado = await showDialog<String>(
      context: context,
      builder: (ctx) => AmostraFormDialog(
        existing: existingFinal,
        areaProgramaId: progCompleto.programa.id,
        nomePrograma: programa?.nome ?? 'Programa',
        termoGeradoTC: termoGeradoTC,
        termoColetaManualInicial: termoColetaManual,
        onSave: (novaAmostra) async {
          final isNova = existing == null;
          final termoAntigo = _inspecaoCompleta.inspecao.termoColeta;
          if (isNova &&
              !termoColetaManual &&
              termoAntigo == null &&
              _responsavelSelecionado != null) {
            await ref.read(usuariosRepositoryProvider).incrementarSequencialTc(
                  _responsavelSelecionado!,
                  dataReferencia: _inspecaoCompleta.inspecao.dataInspecao,
                );
          }

          setState(() {
            if (amostraIndex != null && existing != null) {
              _inspecaoCompleta.areas[areaIndex].programas[progIndex]
                  .amostras[amostraIndex] = novaAmostra;
            } else {
              _inspecaoCompleta.areas[areaIndex].programas[progIndex].amostras
                  .add(novaAmostra);
            }
          });

          try {
            await ref
                .read(inspecoesRepositoryProvider)
                .saveInspecaoCompleta(_inspecaoCompleta);
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Erro ao salvar: $e')));
            }
          }
        },
      ),
    );

    if (termoRetornado != null && termoRetornado.isNotEmpty) {
      final base = _inspecaoCompleta.inspecao;
      setState(() {
        _inspecaoCompleta = InspecaoCompleta(
          inspecao: InspecaoEntity(
            id: base.id,
            propriedadeId: base.propriedadeId,
            usuarioId: base.usuarioId,
            auxiliarId: base.auxiliarId,
            dataInspecao: base.dataInspecao,
            termoInspecao: base.termoInspecao,
            termoManual: base.termoManual,
            termoColeta: termoRetornado,
            termoColetaManual: termoColetaManual,
            status: base.status,
            statusHomologacao: base.statusHomologacao,
            idUsuario: base.idUsuario,
            idOrgao: base.idOrgao,
          ),
          areas: _inspecaoCompleta.areas,
        );
      });
    }
  }

  void _abrirFotos(String areaProgramaId, String nomePrograma) {
    showDialog<void>(
      context: context,
      builder: (ctx) => FotosAreaProgramaDialog(
        areaProgramaId: areaProgramaId,
        programaNome: nomePrograma,
      ),
    );
  }

  Color _corResultado(String? r) {
    final u = (r ?? '').toUpperCase();
    if (u == 'FOCO' || u == 'POSITIVO') return Colors.red[100]!;
    if (u == 'SUSPEITA') return Colors.orange[100]!;
    return Colors.green[100]!;
  }

  Color _corTextoResultado(String? r) {
    final u = (r ?? '').toUpperCase();
    if (u == 'FOCO' || u == 'POSITIVO') return Colors.red[900]!;
    if (u == 'SUSPEITA') return Colors.orange[900]!;
    return Colors.green[900]!;
  }

  String _rotuloResultado(String canonico) {
    return switch (canonico) {
      'POSITIVO' => 'Positivo',
      'SUSPEITA' => 'Suspeita',
      _ => 'Normal',
    };
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildIdentificacao();
      case 1:
        return _buildAreasEProgramas();
      case 2:
        return _buildResumo();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildIdentificacao() {
    final df = DateFormat('yyyy-MM-dd');
    return Form(
      key: _fichaFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _stepHeader(
            icon: Icons.verified,
            title: 'Identificação',
            subtitle: 'Dados da inspeção e responsáveis',
          ),
          const SizedBox(height: 16),
          CheckboxListTile(
            value: _termoManual,
            onChanged: _somenteLeitura
                ? null
                : (v) => setState(() {
                      _termoManual = v ?? false;
                    }),
            title: const Text(
                'Preenchido manualmente (via impressa em campo)'),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          TextFormField(
            controller: _termoInspecaoCtrl,
            readOnly: _somenteLeitura,
            decoration: const InputDecoration(
              labelText: 'Nº do Termo de Inspeção (TI)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Data da inspeção *'),
            subtitle: Text(df.format(_dataInspecao)),
            trailing: const Icon(Icons.calendar_today),
            onTap: _somenteLeitura
                ? null
                : () async {
                    final d = await showDatePicker(
                      context: context,
                      initialDate: _dataInspecao,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (d != null) setState(() => _dataInspecao = d);
                  },
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<PropriedadeEntity>(
            initialValue: _propriedadeSelecionada,
            decoration: const InputDecoration(
              labelText: 'Propriedade rural *',
              border: OutlineInputBorder(),
            ),
            isExpanded: true,
            items: _propriedadesDisponiveis
                .map((p) => DropdownMenuItem(
                      value: p,
                      child: Text(
                        _tituloPropriedade(p),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ))
                .toList(),
            onChanged: _somenteLeitura
                ? null
                : (v) => setState(() => _propriedadeSelecionada = v),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('💡 ', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: Text(
                    'Novo modelo: o programa fitossanitário (praga) é selecionado em cada área inspecionada, '
                    'permitindo que uma mesma área seja avaliada por múltiplos programas. Após salvar a ficha principal, '
                    "acesse a etapa 'Áreas e programas'.",
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<UsuarioEntity>(
            initialValue: _responsavelSelecionado,
            decoration: const InputDecoration(
              labelText: 'Responsável técnico / fiscal *',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.badge_outlined),
            ),
            isExpanded: true,
            items: _fiscaisDisponiveis
                .map((u) => DropdownMenuItem(
                      value: u,
                      child: Text(
                        u.nome,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ))
                .toList(),
            onChanged: _somenteLeitura
                ? null
                : (v) => setState(() => _responsavelSelecionado = v),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<UsuarioEntity?>(
            initialValue: _auxiliarSelecionado,
            decoration: const InputDecoration(
              labelText: 'Técnico auxiliar (opcional)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_add_alt_1_outlined),
            ),
            isExpanded: true,
            items: [
              const DropdownMenuItem<UsuarioEntity?>(
                value: null,
                child: Text('Nenhum'),
              ),
              ..._fiscaisDisponiveis.map((u) => DropdownMenuItem(
                    value: u,
                    child: Text(u.nome, overflow: TextOverflow.ellipsis),
                  )),
            ],
            onChanged: _somenteLeitura
                ? null
                : (v) => setState(() => _auxiliarSelecionado = v),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.go('/inspecoes'),
                  child: const Text('Sair'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Próximo'),
                  onPressed: () => _salvarPassoIdentificacao(avancar: true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAreasEProgramas() {
    if (!_fichaSalva) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Salve a identificação antes de adicionar áreas.'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => setState(() => _currentStep = 0),
                child: const Text('Voltar à identificação'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Cada área pode ser avaliada por um ou mais programas (pragas).',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            if (!_somenteLeitura)
              FilledButton.icon(
                icon: const Icon(Icons.add_location_alt),
                label: const Text('Nova área'),
                onPressed: _showDialogNovaArea,
              ),
          ],
        ),
        const SizedBox(height: 16),
        ...List.generate(_inspecaoCompleta.areas.length, (ai) {
          final ac = _inspecaoCompleta.areas[ai];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.place, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          ac.area.nomeLocal ?? 'Área',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      if (!_somenteLeitura) ...[
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _editarArea(ai),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () => _removerArea(ai),
                        ),
                      ],
                    ],
                  ),
                  if (ac.area.latitude != null && ac.area.longitude != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${ac.area.latitude!.toStringAsFixed(5)}, ${ac.area.longitude!.toStringAsFixed(5)}',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  const SizedBox(height: 8),
                  if (!_somenteLeitura)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.green[700],
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text('Programa'),
                        onPressed: () => _showModalPrograma(ai),
                      ),
                    ),
                  const Divider(height: 24),
                  ...List.generate(ac.programas.length, (pi) {
                    final pc = ac.programas[pi];
                    final progNome = _programasDisponiveis
                        .firstWhereOrNull(
                          (p) => p.id == pc.programa.programaId,
                        )
                        ?.nome;
                    final titulo = progNome ?? 'Programa';
                    final res =
                        normalizeResultadoCampo(pc.programa.resultado) ??
                            'NORMAL';
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: _corTextoResultado(res),
                            width: 4,
                          ),
                        ),
                        color: Colors.grey[50],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(titulo,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(
                              'Espécie: ${pc.programa.especie ?? "—"}  ·  Plantas: ${pc.programa.numeroPlantas ?? "—"}  ·  Insp: ${pc.programa.numeroInspecionadas ?? "—"}'),
                          if ((pc.programa.numeroSuspeitas ?? '')
                              .isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Suspeitas: ${pc.programa.numeroSuspeitas}',
                              style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Chip(
                                label: Text(_rotuloResultado(res)),
                                backgroundColor: _corResultado(res),
                                labelStyle: TextStyle(
                                    color: _corTextoResultado(res),
                                    fontWeight: FontWeight.w600),
                              ),
                              if (!_somenteLeitura) ...[
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () =>
                                      _showModalPrograma(ai, progIndex: pi),
                                ),
                                if (res.toUpperCase() == 'SUSPEITA')
                                  IconButton(
                                    icon: const Icon(Icons.biotech,
                                        color: Colors.orange),
                                    tooltip: 'Amostra',
                                    onPressed: () => _showModalAmostra(ai, pi),
                                  ),
                                IconButton(
                                  icon: const Icon(Icons.camera_alt,
                                      color: Colors.blue),
                                  onPressed: () => _abrirFotos(
                                    pc.programa.id,
                                    titulo,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.red),
                                  onPressed: () async {
                                    final ok = await showDialog<bool>(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: const Text('Remover programa?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(ctx, false),
                                            child: const Text('Cancelar'),
                                          ),
                                          FilledButton(
                                            onPressed: () =>
                                                Navigator.pop(ctx, true),
                                            child: const Text('Remover'),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (ok == true) {
                                      setState(() {
                                        final areas = [
                                          ..._inspecaoCompleta.areas
                                        ];
                                        final progs = [
                                          ...areas[ai].programas
                                        ]..removeAt(pi);
                                        areas[ai] = AreaCompleta(
                                          area: areas[ai].area,
                                          programas: progs,
                                        );
                                        _inspecaoCompleta = InspecaoCompleta(
                                          inspecao:
                                              _inspecaoCompleta.inspecao,
                                          areas: areas,
                                        );
                                      });
                                      await _persistir(quiet: true);
                                    }
                                  },
                                ),
                              ],
                            ],
                          ),
                          if (!_somenteLeitura)
                            TextButton.icon(
                              onPressed: () =>
                                  _showModalAmostra(ai, pi),
                              icon: const Icon(Icons.science_outlined, size: 18),
                              label: const Text('Amostras coletadas'),
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _currentStep = 0),
                child: const Text('Anterior'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Próximo'),
                onPressed: () => setState(() => _currentStep = 2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildResumo() {
    final i = _inspecaoCompleta.inspecao;
    final nomeResp = _responsavelSelecionado?.nome ??
        _fiscaisDisponiveis
            .firstWhereOrNull((u) => u.id == i.usuarioId)
            ?.nome ??
        '—';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _stepHeader(
          icon: Icons.summarize,
          title: 'Resumo e finalização',
          subtitle: 'Conferência e encerramento',
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _statCard('Áreas', '${_inspecaoCompleta.areas.length}', Icons.map, Colors.blue[100]!)),
            const SizedBox(width: 8),
            Expanded(child: _statCard('Programas', '${_totalProgramas()}', Icons.bug_report_outlined, Colors.green[100]!)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _statCard('Amostras', '${_totalAmostras()}', Icons.science_outlined, Colors.orange[100]!)),
            const SizedBox(width: 8),
            Expanded(child: _statCard('Suspeitas', '${_totalSuspeitas()}', Icons.warning_amber_outlined, Colors.red[100]!)),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Dados da ficha',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Text('Nº termo: ${i.termoInspecao ?? "—"}'),
                Text(
                    'Data: ${DateFormat("yyyy-MM-dd").format(i.dataInspecao)}'),
                Text('Propriedade: ${_propriedadeSelecionada?.nome ?? "—"}'),
                Text('Responsável: $nomeResp'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.save),
          onPressed: _somenteLeitura
              ? null
              : () async {
                  await _persistir();
                },
          label: const Text('Salvar inspeção completa'),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _currentStep = 1),
                child: const Text('Anterior'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.check),
                onPressed: _somenteLeitura
                    ? null
                    : () async {
                        await _persistir(quiet: true);
                        if (mounted) context.go('/inspecoes');
                      },
                label: const Text('Finalizar'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statCard(String label, String value, IconData ic, Color bg) {
    return Card(
      color: bg,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(ic, size: 28),
            Text(value,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _stepHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              Text(subtitle,
                  style: TextStyle(color: Colors.grey[700], fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stepper() {
    final steps = [
      ('Identificação', 'Dados da inspeção e responsáveis'),
      ('Áreas e programas', 'Locais e avaliações fitossanitárias'),
      ('Resumo e finalização', 'Conferência e encerramento'),
    ];
    return Column(
      children: List.generate(3, (index) {
        final active = _currentStep == index;
        final done = _currentStep > index;
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: done
                ? Colors.green
                : active
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey[300],
            child: Text(
              '${index + 1}',
              style: TextStyle(
                color: active || done ? Colors.white : Colors.black54,
              ),
            ),
          ),
          title: Text(steps[index].$1),
          subtitle: Text(steps[index].$2),
          onTap: _fichaSalva || index == 0
              ? () => setState(() => _currentStep = index)
              : null,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.id == null ? 'Nova inspeção' : 'Editar inspeção'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/inspecoes'),
          tooltip: 'Voltar à lista',
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 280,
                  child: Material(
                    elevation: 1,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [_stepper()],
                    ),
                  ),
                ),
                Expanded(child: _buildStepContent()),
              ],
            );
          }
          return Column(
            children: [
              Expanded(child: _buildStepContent()),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(8),
                child: _stepper(),
              ),
            ],
          );
        },
      ),
    );
  }
}
