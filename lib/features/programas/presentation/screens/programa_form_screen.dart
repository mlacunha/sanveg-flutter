import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/database/app_database.dart';
import '../../../../features/home/presentation/widgets/sidebar_menu.dart';
import '../../data/models/programa_model.dart';
import '../controllers/programas_controller.dart';

class ProgramaFormScreen extends ConsumerStatefulWidget {
  final ProgramaEntity? programaToEdit;

  const ProgramaFormScreen({super.key, this.programaToEdit});

  @override
  ConsumerState<ProgramaFormScreen> createState() => _ProgramaFormScreenState();
}

class _ProgramaFormScreenState extends ConsumerState<ProgramaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _codigoController = TextEditingController();
  final _nomeController = TextEditingController();
  final _nomesComunsController = TextEditingController();
  final _nomeCientificoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.programaToEdit != null) {
      _codigoController.text = widget.programaToEdit!.codigo ?? '';
      _nomeController.text = widget.programaToEdit!.nome;
      _nomesComunsController.text = widget.programaToEdit!.nomesComuns ?? '';
      _nomeCientificoController.text = widget.programaToEdit!.nomeCientifico ?? '';
    }
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _nomeController.dispose();
    _nomesComunsController.dispose();
    _nomeCientificoController.dispose();
    super.dispose();
  }

  void _salvar() async {
    if (_formKey.currentState!.validate()) {
      final request = ProgramaRequest(
        codigo: _codigoController.text.trim().isEmpty ? null : _codigoController.text.trim(),
        nome: _nomeController.text.trim(),
        nomesComuns: _nomesComunsController.text.trim().isEmpty ? null : _nomesComunsController.text.trim(),
        nomeCientifico: _nomeCientificoController.text.trim().isEmpty ? null : _nomeCientificoController.text.trim(),
      );

      final isEditing = widget.programaToEdit != null;
      final success = isEditing
          ? await ref.read(programasControllerProvider.notifier).updatePrograma(widget.programaToEdit!.id, request)
          : await ref.read(programasControllerProvider.notifier).createPrograma(request);
      
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isEditing ? 'Programa atualizado com sucesso!' : 'Programa cadastrado com sucesso!'), backgroundColor: Colors.green),
        );
        context.go('/programas');
      } else if (mounted) {
        final error = ref.read(programasControllerProvider).error;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar: $error'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final state = ref.watch(programasControllerProvider);
    final isLoading = state.isLoading;

    Widget mainContent = Container(
      color: const Color(0xFFF4F6F8),
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isDesktop ? 32.0 : 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // HEADER COM SETA DE VOLTAR E TITULO
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
                    onPressed: () => context.go('/programas'),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.programaToEdit != null ? 'Editar Programa' : 'Novo Programa',
                    style: TextStyle(
                      fontSize: isDesktop ? 24 : 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // CARD DO FORMULÁRIO
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 600),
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
                padding: const EdgeInsets.all(32.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // NOME E CODIGO
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: _buildInputField(
                              label: 'Nome',
                              controller: _nomeController,
                              enabled: !isLoading,
                              isRequired: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 1,
                            child: _buildInputField(
                              label: 'Código',
                              controller: _codigoController,
                              enabled: !isLoading,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // NOMES COMUNS
                      _buildInputField(
                        label: 'Nomes Comuns',
                        controller: _nomesComunsController,
                        enabled: !isLoading,
                        maxLines: 3,
                      ),
                      const SizedBox(height: 16),
                      // NOME CIENTIFICO
                      _buildInputField(
                        label: 'Nome Científico',
                        controller: _nomeCientificoController,
                        enabled: !isLoading,
                      ),
                      const SizedBox(height: 32),
                      // BOTAO SALVAR
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: isLoading ? null : _salvar,
                          icon: isLoading 
                              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Icon(Icons.save, size: 18),
                          label: const Text('Salvar Programa'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14349A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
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

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required bool enabled,
    bool isRequired = false,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF4A5568),
              ),
            ),
            if (isRequired)
              const Text(' *', style: TextStyle(color: Colors.red, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: !enabled,
          maxLines: maxLines,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            filled: !enabled,
            fillColor: enabled ? Colors.white : Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Colors.black26),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Colors.black26),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Color(0xFF14349A), width: 1.5),
            ),
          ),
          validator: isRequired
              ? (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }
}
