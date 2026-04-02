import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';

/// Níveis acadêmicos disponíveis para seleção
const _niveisAcademicos = [
  'Ensino Médio',
  'Técnico',
  'Graduação',
  'Especialização',
  'Mestrado',
  'Doutorado',
  'Pós-Doutorado',
];

class FormacaoFormScreen extends ConsumerStatefulWidget {
  final FormacaoEntity? formacaoToEdit;

  const FormacaoFormScreen({super.key, this.formacaoToEdit});

  @override
  ConsumerState<FormacaoFormScreen> createState() =>
      _FormacaoFormScreenState();
}

class _FormacaoFormScreenState extends ConsumerState<FormacaoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _siglaCtrl;
  String? _selectedNivel;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nomeCtrl =
        TextEditingController(text: widget.formacaoToEdit?.nome ?? '');
    _siglaCtrl =
        TextEditingController(text: widget.formacaoToEdit?.sigla ?? '');
    // Garante que o nível salvo esteja na lista; caso contrário, null
    final nivelSalvo = widget.formacaoToEdit?.nivel;
    _selectedNivel =
        (nivelSalvo != null && _niveisAcademicos.contains(nivelSalvo))
            ? nivelSalvo
            : null;
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _siglaCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(auxiliaresRepositoryProvider);
      final formacao = FormacaoEntity(
        id: widget.formacaoToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        sigla: _siglaCtrl.text.trim().isEmpty ? null : _siglaCtrl.text.trim(),
        nivel: _selectedNivel,
        ativo: widget.formacaoToEdit?.ativo ?? true,
      );
      await repo.saveFormacao(formacao);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Formação salva com sucesso!')),
        );
        context.go('/formacoes');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.formacaoToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Formação' : 'Nova Formação'),
        leading: BackButton(onPressed: () => context.go('/formacoes')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Nome ─────────────────────────────────────
                  TextFormField(
                    controller: _nomeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nome da Formação *',
                      hintText: 'Ex: Engenharia Agronômica',
                      prefixIcon: const Icon(Icons.school_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Nome é obrigatório'
                        : null,
                  ),
                  const SizedBox(height: 16),

                  // ── Sigla ────────────────────────────────────
                  TextFormField(
                    controller: _siglaCtrl,
                    decoration: InputDecoration(
                      labelText: 'Sigla / Abreviação',
                      hintText: 'Ex: Agron.',
                      prefixIcon: const Icon(Icons.label_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Nível Acadêmico (Dropdown) ────────────────
                  DropdownButtonFormField<String>(
                    initialValue: _selectedNivel,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'Nível Acadêmico *',
                      prefixIcon: const Icon(Icons.layers_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    items: _niveisAcademicos
                        .map((nivel) => DropdownMenuItem(
                              value: nivel,
                              child: Text(nivel),
                            ))
                        .toList(),
                    onChanged: (val) =>
                        setState(() => _selectedNivel = val),
                    validator: (v) =>
                        v == null ? 'Selecione o nível acadêmico' : null,
                  ),
                  const SizedBox(height: 32),

                  // ── Salvar ───────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      icon: _saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.save),
                      label: Text(_saving ? 'Salvando...' : 'Salvar'),
                      onPressed: _saving ? null : _save,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
