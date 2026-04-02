import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../data/repositories/hospedeiros_repository.dart';
import '../../data/models/hospedeiro_model.dart';
import '../../../home/presentation/widgets/sidebar_menu.dart';

class HospedeiroFormScreen extends ConsumerStatefulWidget {
  final HospedeiroEntity? hospedeiroToEdit;

  const HospedeiroFormScreen({super.key, this.hospedeiroToEdit});

  @override
  ConsumerState<HospedeiroFormScreen> createState() => _HospedeiroFormScreenState();
}

class _HospedeiroFormScreenState extends ConsumerState<HospedeiroFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nomeComumCtrl;
  late TextEditingController _nomeCientificoCtrl;
  String? _selectedProgramaId;
  late Stream<List<ProgramaEntity>> _programasStream;

  @override
  void initState() {
    super.initState();
    _nomeComumCtrl = TextEditingController(text: widget.hospedeiroToEdit?.nomeComum ?? '');
    _nomeCientificoCtrl = TextEditingController(text: widget.hospedeiroToEdit?.nomeCientifico ?? '');
    _selectedProgramaId = widget.hospedeiroToEdit?.idPrograma;
    // Dispara o stream imediatamente no initState, sem depender do build
    _programasStream = ref.read(databaseProvider).select(ref.read(databaseProvider).programas).watch();
  }

  @override
  void dispose() {
    _nomeComumCtrl.dispose();
    _nomeCientificoCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedProgramaId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selecione um programa para vincular.')));
      return;
    }

    final isEditing = widget.hospedeiroToEdit != null;
    final repo = ref.read(hospedeirosRepositoryProvider);

    try {
      final req = HospedeiroRequest(
        idPrograma: _selectedProgramaId!,
        nomeComum: _nomeComumCtrl.text,
        nomeCientifico: _nomeCientificoCtrl.text.isEmpty ? null : _nomeCientificoCtrl.text,
      );

      if (isEditing) {
        await repo.update(widget.hospedeiroToEdit!.id, req);
      } else {
        await repo.insert(req);
      }
      
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(isEditing ? 'Hospedeiro atualizado.' : 'Hospedeiro criado.')),
      );
      context.go('/programas/hospedeiros');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 800;
    // Usa o stream iniciado no initState, evitando reset a cada rebuild
    final programasStream = _programasStream;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: isDesktop
          ? null
          : AppBar(
              title: Text(widget.hospedeiroToEdit == null ? 'Novo Hospedeiro' : 'Editar Hospedeiro'),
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
                    if (isDesktop)
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () => context.go('/programas/hospedeiros'),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.hospedeiroToEdit == null ? 'Novo Hospedeiro' : 'Editar Hospedeiro',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                          ),
                        ],
                      ),
                    const SizedBox(height: 24),
                    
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
                           // PROGRAMA LINK
                          const Text('Programa Vinculado *', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF374151))),
                          const SizedBox(height: 8),
                          StreamBuilder<List<ProgramaEntity>>(
                            stream: programasStream,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return const LinearProgressIndicator();
                              }
                              final programas = snapshot.data ?? [];
                              // Garante que o valor selecionado existe na lista carregada
                              final ids = programas.map((p) => p.id).toSet();
                              final selectedIsInList = _selectedProgramaId != null && ids.contains(_selectedProgramaId);
                              // Monta itens com fallback para ID ainda não sincronizado
                              final items = [
                                if (_selectedProgramaId != null && !selectedIsInList)
                                  DropdownMenuItem(
                                    value: _selectedProgramaId,
                                    child: Text(
                                      'ID: ${_selectedProgramaId!.substring(0, 8)}... (sincronizando)',
                                      style: const TextStyle(color: Color(0xFF9CA3AF)),
                                    ),
                                  ),
                                ...programas.map((p) => DropdownMenuItem(
                                  value: p.id,
                                  child: Text('${p.codigo ?? ''} - ${p.nome}', overflow: TextOverflow.ellipsis),
                                )),
                              ];
                              return DropdownButtonFormField<String>(
                                initialValue: _selectedProgramaId,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                ),
                                hint: const Text('Selecione um programa'),
                                items: items,
                                onChanged: (val) {
                                  setState(() {
                                    _selectedProgramaId = val;
                                  });
                                },
                                validator: (val) => val == null ? 'Selecione um programa' : null,
                              );
                            }
                          ),
                          const SizedBox(height: 24),

                          // NOME COMUM
                          const Text('Nome Comum *', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF374151))),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _nomeComumCtrl,
                            decoration: InputDecoration(
                              hintText: 'Ex: Café, Soja...',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                            validator: (val) => val == null || val.isEmpty ? 'Campo obrigatório' : null,
                          ),
                          const SizedBox(height: 24),

                          // NOME CIENTÍFICO
                          const Text('Nome Científico', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF374151))),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _nomeCientificoCtrl,
                            decoration: InputDecoration(
                              hintText: 'Ex: Coffea arabica...',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => context.go('/programas/hospedeiros'),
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
                          label: Text(widget.hospedeiroToEdit == null ? 'Salvar Hospedeiro' : 'Salvar Alterações'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14349A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
