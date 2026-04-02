import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';

class CargoFormScreen extends ConsumerStatefulWidget {
  final CargoEntity? cargoToEdit;

  const CargoFormScreen({super.key, this.cargoToEdit});

  @override
  ConsumerState<CargoFormScreen> createState() => _CargoFormScreenState();
}

class _CargoFormScreenState extends ConsumerState<CargoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _siglaCtrl;
  late final TextEditingController _descricaoCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nomeCtrl = TextEditingController(text: widget.cargoToEdit?.nome ?? '');
    _siglaCtrl = TextEditingController(text: widget.cargoToEdit?.sigla ?? '');
    _descricaoCtrl =
        TextEditingController(text: widget.cargoToEdit?.descricao ?? '');
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _siglaCtrl.dispose();
    _descricaoCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(auxiliaresRepositoryProvider);
      final cargo = CargoEntity(
        id: widget.cargoToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        sigla: _siglaCtrl.text.trim().isEmpty
            ? null
            : _siglaCtrl.text.trim().toUpperCase(),
        descricao: _descricaoCtrl.text.trim().isEmpty
            ? null
            : _descricaoCtrl.text.trim(),
        ativo: widget.cargoToEdit?.ativo ?? true,
      );
      await repo.saveCargo(cargo);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cargo salvo com sucesso!')),
        );
        context.go('/cargos');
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
    final isEdit = widget.cargoToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Cargo' : 'Novo Cargo'),
        leading: BackButton(onPressed: () => context.go('/cargos')),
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
                  // ── Nome ──────────────────────────────────────
                  TextFormField(
                    controller: _nomeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nome do Cargo *',
                      hintText: 'Ex: Fiscal Federal Agropecuário',
                      prefixIcon: const Icon(Icons.work_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty)
                            ? 'Nome é obrigatório'
                            : null,
                  ),
                  const SizedBox(height: 16),

                  // ── Sigla ─────────────────────────────────────
                  TextFormField(
                    controller: _siglaCtrl,
                    decoration: InputDecoration(
                      labelText: 'Sigla',
                      hintText: 'Ex: FFA',
                      prefixIcon: const Icon(Icons.label_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    textCapitalization: TextCapitalization.characters,
                  ),
                  const SizedBox(height: 16),

                  // ── Descrição ─────────────────────────────────
                  TextFormField(
                    controller: _descricaoCtrl,
                    decoration: InputDecoration(
                      labelText: 'Descrição',
                      prefixIcon: const Icon(Icons.notes_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 32),

                  // ── Salvar ────────────────────────────────────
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
