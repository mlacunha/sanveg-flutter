import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';

/// Provider que lista todos os Órgãos para o dropdown
final orgaosDropdownProvider = StreamProvider.autoDispose<List<OrgaoEntity>>(
  (ref) => ref.watch(auxiliaresRepositoryProvider).watchOrgaosSimple(),
);

class UnidadeFormScreen extends ConsumerStatefulWidget {
  final UnidadeEntity? unidadeToEdit;

  const UnidadeFormScreen({super.key, this.unidadeToEdit});

  @override
  ConsumerState<UnidadeFormScreen> createState() => _UnidadeFormScreenState();
}

class _UnidadeFormScreenState extends ConsumerState<UnidadeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nomeCtrl;
  late final TextEditingController _siglaCtrl;
  late final TextEditingController _municipioCtrl;
  late final TextEditingController _ufCtrl;
  String? _selectedOrgaoId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final u = widget.unidadeToEdit;
    _nomeCtrl = TextEditingController(text: u?.nome ?? '');
    _siglaCtrl = TextEditingController(text: u?.sigla ?? '');
    _municipioCtrl = TextEditingController(text: u?.municipio ?? '');
    _ufCtrl = TextEditingController(text: u?.uf ?? '');
    _selectedOrgaoId = u?.idOrgao;
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _siglaCtrl.dispose();
    _municipioCtrl.dispose();
    _ufCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(auxiliaresRepositoryProvider);
      final unidade = UnidadeEntity(
        id: widget.unidadeToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        sigla: _siglaCtrl.text.trim().toUpperCase(),
        idOrgao: _selectedOrgaoId,
        municipio: _municipioCtrl.text.trim().isEmpty
            ? null
            : _municipioCtrl.text.trim(),
        uf: _ufCtrl.text.trim().toUpperCase(),
        ativo: widget.unidadeToEdit?.ativo ?? true,
      );
      await repo.saveUnidade(unidade);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unidade salva com sucesso!')),
        );
        context.go('/unidades');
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
    final isEdit = widget.unidadeToEdit != null;
    final orgaosAsync = ref.watch(orgaosDropdownProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Unidade' : 'Nova Unidade'),
        leading: BackButton(onPressed: () => context.go('/unidades')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Seletor de Órgão (Dropdown searchable) ────────────
                  Text(
                    'Órgão Vinculado *',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  orgaosAsync.when(
                    data: (orgaos) => DropdownButtonFormField<String>(
                      initialValue: _selectedOrgaoId,
                      isExpanded: true,
                      decoration: InputDecoration(
                        hintText: 'Selecione um órgão',
                        prefixIcon: const Icon(Icons.account_balance_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: orgaos.map((o) {
                        final label =
                            '${o.sigla ?? '??'} — ${o.nome ?? 'Sem nome'}';
                        return DropdownMenuItem(
                          value: o.id,
                          child: Text(label,
                              overflow: TextOverflow.ellipsis),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => _selectedOrgaoId = val),
                      validator: (v) =>
                          v == null ? 'Selecione um órgão' : null,
                    ),
                    loading: () => const LinearProgressIndicator(),
                    error: (_, __) =>
                        const Text('Erro ao carregar órgãos'),
                  ),
                  const SizedBox(height: 20),

                  // ── Nome ───────────────────────────────────────────────
                  TextFormField(
                    controller: _nomeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nome da Unidade *',
                      prefixIcon: const Icon(Icons.business_outlined),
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

                  // ── Sigla ──────────────────────────────────────────────
                  TextFormField(
                    controller: _siglaCtrl,
                    decoration: InputDecoration(
                      labelText: 'Sigla *',
                      prefixIcon: const Icon(Icons.label_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    textCapitalization: TextCapitalization.characters,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty)
                            ? 'Sigla é obrigatória'
                            : null,
                  ),
                  const SizedBox(height: 16),

                  // ── Município e UF lado a lado ─────────────────────────
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _municipioCtrl,
                          decoration: InputDecoration(
                            labelText: 'Município',
                            prefixIcon:
                                const Icon(Icons.location_city_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: TextFormField(
                          controller: _ufCtrl,
                          decoration: InputDecoration(
                            labelText: 'UF *',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          maxLength: 2,
                          textCapitalization: TextCapitalization.characters,
                          validator: (v) =>
                              (v == null || v.trim().length != 2)
                                  ? 'UF inválida'
                                  : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // ── Botão Salvar ───────────────────────────────────────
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
