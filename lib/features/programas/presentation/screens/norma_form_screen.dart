import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../data/repositories/normas_repository.dart';
import '../../data/models/norma_model.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

/// Provider para observar a lista de programas offline
final _programasWatchProvider = StreamProvider<List<ProgramaEntity>>((ref) {
  return ref.watch(databaseProvider).select(ref.watch(databaseProvider).programas).watch();
});

class NormaFormScreen extends ConsumerStatefulWidget {
  final NormaEntity? normaToEdit;

  const NormaFormScreen({super.key, this.normaToEdit});

  @override
  ConsumerState<NormaFormScreen> createState() => _NormaFormScreenState();
}

class _NormaFormScreenState extends ConsumerState<NormaFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _numeroCtrl;
  late TextEditingController _anoCtrl;
  late TextEditingController _descricaoCtrl;
  late TextEditingController _urlCtrl;

  /// ID do programa atualmente selecionado no dropdown
  String? _selectedProgramaId;

  /// Flag: o dropdown já foi inicializado com o valor da edição
  bool _dropdownInitialized = false;

  @override
  void initState() {
    super.initState();
    _numeroCtrl = TextEditingController(text: widget.normaToEdit?.numero ?? '');
    _anoCtrl = TextEditingController(text: widget.normaToEdit?.ano.toString() ?? '');
    _descricaoCtrl = TextEditingController(text: widget.normaToEdit?.descricao ?? '');
    _urlCtrl = TextEditingController(text: widget.normaToEdit?.urlDocumento ?? '');

    // Preserva o ID do programa já no initState — antes de qualquer build
    _selectedProgramaId = widget.normaToEdit?.idPrograma;

    if (_selectedProgramaId != null) {
      AppLogger.info('🔧 [NormaForm] initState — programa pré-selecionado: $_selectedProgramaId');
    }
  }

  @override
  void dispose() {
    _numeroCtrl.dispose();
    _anoCtrl.dispose();
    _descricaoCtrl.dispose();
    _urlCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedProgramaId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione um programa para vincular.')),
      );
      return;
    }

    final isEditing = widget.normaToEdit != null;
    final repo = ref.read(normasRepositoryProvider);

    try {
      final req = NormaRequest(
        idPrograma: _selectedProgramaId!,
        numero: _numeroCtrl.text.trim(),
        ano: int.tryParse(_anoCtrl.text.trim()) ?? DateTime.now().year,
        descricao: _descricaoCtrl.text.trim(),
        urlDocumento: _urlCtrl.text.trim().isEmpty ? null : _urlCtrl.text.trim(),
      );

      if (isEditing) {
        await repo.update(widget.normaToEdit!.id, req);
      } else {
        await repo.insert(req);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text(isEditing ? 'Norma atualizada com sucesso!' : 'Norma criada com sucesso!'),
            ]),
            backgroundColor: const Color(0xFF16A34A),
          ),
        );
        context.go('/programas/normas');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 800;
    final programasAsync = ref.watch(_programasWatchProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: isDesktop
          ? null
          : AppBar(
              title: Text(widget.normaToEdit == null ? 'Nova Norma' : 'Editar Norma'),
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1F2937),
              elevation: 1,
            ),
      drawer: isDesktop ? null : const SidebarMenu(),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop) const SidebarMenu(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── HEADER ────────────────────────────────────────────
                    if (isDesktop)
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () => context.go('/programas/normas'),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.normaToEdit == null ? 'Nova Norma' : 'Editar Norma',
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827)),
                          ),
                        ],
                      ),
                    const SizedBox(height: 24),

                    // ── CARD PRINCIPAL ────────────────────────────────────
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── DROPDOWN PROGRAMA ─────────────────────────
                          const Text(
                            'Programa Vinculado *',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: Color(0xFF374151)),
                          ),
                          const SizedBox(height: 8),
                          programasAsync.when(
                            loading: () => const SizedBox(
                              height: 48,
                              child: Center(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                    SizedBox(width: 10),
                                    Text('Carregando programas...',
                                        style: TextStyle(color: Color(0xFF6B7280))),
                                  ],
                                ),
                              ),
                            ),
                            error: (err, __) => Text(
                              'Erro ao carregar programas: $err',
                              style: const TextStyle(color: Colors.red, fontSize: 13),
                            ),
                            data: (programas) {
                              // Garante o valor inicial ao carregar pela primeira vez
                              if (!_dropdownInitialized && widget.normaToEdit != null) {
                                final editId = widget.normaToEdit!.idPrograma;
                                final exists = programas.any((p) => p.id == editId);
                                if (exists && _selectedProgramaId != editId) {
                                  // Adiamos o setState para depois do build
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    if (mounted) {
                                      setState(() => _selectedProgramaId = editId);
                                    }
                                  });
                                }
                                _dropdownInitialized = true;
                              }

                              // Valor seguro: só usa o ID se ele existir na lista
                              final safeValue = programas.any((p) => p.id == _selectedProgramaId)
                                  ? _selectedProgramaId
                                  : null;

                              AppLogger.info(
                                  '🔧 [NormaForm] Build dropdown: _selectedProgramaId=$_selectedProgramaId | safeValue=$safeValue | programas=${programas.length}');

                              return DropdownButtonFormField<String>(
                                initialValue: safeValue,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                ),
                                hint: const Text('Selecione um programa'),
                                items: programas
                                    .map((p) => DropdownMenuItem(
                                          value: p.id,
                                          child: Text(
                                            '${p.codigo ?? ''} - ${p.nome}',
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ))
                                    .toList(),
                                onChanged: (val) {
                                  AppLogger.info('🔄 [Dropdown] Programa selecionado: $val');
                                  setState(() => _selectedProgramaId = val);
                                },
                                validator: (val) =>
                                    val == null ? 'Selecione um programa' : null,
                              );
                            },
                          ),
                          const SizedBox(height: 24),

                          // ── NÚMERO E ANO ──────────────────────────────
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Número *',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                            color: Color(0xFF374151))),
                                    const SizedBox(height: 8),
                                    TextFormField(
                                      controller: _numeroCtrl,
                                      decoration: InputDecoration(
                                        hintText: 'Ex: IN 20...',
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                      ),
                                      validator: (val) =>
                                          val == null || val.isEmpty ? 'Obrigatório' : null,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Ano',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                            color: Color(0xFF374151))),
                                    const SizedBox(height: 8),
                                    TextFormField(
                                      controller: _anoCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        hintText: 'Ex: 2022',
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                      ),
                                      validator: (val) {
                                        if (val != null && val.isNotEmpty) {
                                          if (int.tryParse(val) == null) {
                                            return 'Apenas números';
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // ── DESCRIÇÃO ─────────────────────────────────
                          const Text('Descrição',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: Color(0xFF374151))),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _descricaoCtrl,
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: 'Ementa ou descrição da norma...',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // ── URL DOCUMENTO ─────────────────────────────
                          const Text('URL do Documento (PDF/Link)',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: Color(0xFF374151))),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _urlCtrl,
                            keyboardType: TextInputType.url,
                            decoration: InputDecoration(
                              hintText: 'https://...',
                              prefixIcon: const Icon(Icons.link, color: Color(0xFF9CA3AF)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── BOTÕES ────────────────────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => context.go('/programas/normas'),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            foregroundColor: const Color(0xFF4B5563),
                          ),
                          child: const Text('Cancelar'),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: _save,
                          icon: const Icon(Icons.save, size: 18),
                          label: Text(
                              widget.normaToEdit == null ? 'Salvar Norma' : 'Salvar Alterações'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14349A),
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
