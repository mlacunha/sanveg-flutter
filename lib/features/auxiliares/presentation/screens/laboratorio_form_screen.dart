import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';

class LaboratorioFormScreen extends ConsumerStatefulWidget {
  final LaboratorioEntity? laboratorioToEdit;

  const LaboratorioFormScreen({super.key, this.laboratorioToEdit});

  @override
  ConsumerState<LaboratorioFormScreen> createState() =>
      _LaboratorioFormScreenState();
}

class _LaboratorioFormScreenState extends ConsumerState<LaboratorioFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _siglaCtrl;
  late final TextEditingController _cnpjCtrl;
  late final TextEditingController _municipioCtrl;
  late final TextEditingController _ufCtrl;
  String? _selectedTipo;
  bool _saving = false;

  final _tipos = ['Oficial', 'Credenciado'];

  @override
  void initState() {
    super.initState();
    _nomeCtrl =
        TextEditingController(text: widget.laboratorioToEdit?.nome ?? '');
    _siglaCtrl =
        TextEditingController(text: widget.laboratorioToEdit?.sigla ?? '');
    _cnpjCtrl =
        TextEditingController(text: widget.laboratorioToEdit?.cnpj ?? '');
    _municipioCtrl =
        TextEditingController(text: widget.laboratorioToEdit?.municipio ?? '');
    _ufCtrl = TextEditingController(text: widget.laboratorioToEdit?.uf ?? '');
    _selectedTipo = widget.laboratorioToEdit?.tipo;
    if (_selectedTipo != null && !_tipos.contains(_selectedTipo)) {
      _selectedTipo = null;
    }
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _siglaCtrl.dispose();
    _cnpjCtrl.dispose();
    _municipioCtrl.dispose();
    _ufCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(auxiliaresRepositoryProvider);
      final lab = LaboratorioEntity(
        id: widget.laboratorioToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        sigla: _siglaCtrl.text.trim().isEmpty ? null : _siglaCtrl.text.trim(),
        cnpj: _cnpjCtrl.text.trim().isEmpty ? null : _cnpjCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim().isEmpty
            ? null
            : _municipioCtrl.text.trim(),
        uf: _ufCtrl.text.trim().isEmpty ? null : _ufCtrl.text.trim(),
        tipo: _selectedTipo,
        ativo: widget.laboratorioToEdit?.ativo ?? true,
      );
      await repo.saveLaboratorio(lab);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Laboratório salvo com sucesso!')),
        );
        context.go('/laboratorios');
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
    final isEdit = widget.laboratorioToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Laboratório' : 'Novo Laboratório'),
        leading: BackButton(onPressed: () => context.go('/laboratorios')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _nomeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nome do Laboratório *',
                      prefixIcon: const Icon(Icons.science_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Nome é obrigatório'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _siglaCtrl,
                          decoration: InputDecoration(
                            labelText: 'Sigla',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _cnpjCtrl,
                          decoration: InputDecoration(
                            labelText: 'CNPJ',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: TextFormField(
                          controller: _municipioCtrl,
                          decoration: InputDecoration(
                            labelText: 'Município',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: TextFormField(
                          controller: _ufCtrl,
                          decoration: InputDecoration(
                            labelText: 'UF',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          maxLength: 2,
                          textCapitalization: TextCapitalization.characters,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedTipo,
                    decoration: InputDecoration(
                      labelText: 'Tipo de Laboratório *',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    items: _tipos
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedTipo = val),
                    validator: (v) =>
                        v == null ? 'Selecione o tipo' : null,
                  ),
                  const SizedBox(height: 32),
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
