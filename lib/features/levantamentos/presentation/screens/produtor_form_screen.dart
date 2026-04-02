import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';

import '../../data/repositories/produtores_repository.dart';
import '../../../auxiliares/data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';

class ProdutorFormScreen extends ConsumerStatefulWidget {
  final ProdutorEntity? produtorToEdit;

  const ProdutorFormScreen({super.key, this.produtorToEdit});

  @override
  ConsumerState<ProdutorFormScreen> createState() => _ProdutorFormScreenState();
}

class _ProdutorFormScreenState extends ConsumerState<ProdutorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Identificação
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _nCadastroCtrl;
  late final TextEditingController _docCtrl;
  late final TextEditingController _rgIeCtrl;
  late final TextEditingController _telCtrl;
  late final TextEditingController _emailCtrl;
  
  // Endereço
  late final TextEditingController _cepCtrl;
  late final TextEditingController _enderecoCtrl;
  late final TextEditingController _bairroCtrl;
  
  EstadoEntity? _selectedUf;
  MunicipioEntity? _selectedMunicipio;
  
  bool _saving = false;
  bool _loadingInitialData = true;
  bool _syncingMunicipios = false;
  bool _isLoadingCep = false;

  @override
  void initState() {
    super.initState();
    _nomeCtrl = TextEditingController(text: widget.produtorToEdit?.nome ?? '');
    _nCadastroCtrl = TextEditingController(text: widget.produtorToEdit?.nCadastro ?? '');
    _docCtrl = TextEditingController(text: widget.produtorToEdit?.cpfCnpj ?? '');
    _rgIeCtrl = TextEditingController(text: widget.produtorToEdit?.rgIe ?? '');
    _telCtrl = TextEditingController(text: widget.produtorToEdit?.telefone ?? '');
    _emailCtrl = TextEditingController(text: widget.produtorToEdit?.email ?? '');
    
    _cepCtrl = TextEditingController(text: widget.produtorToEdit?.cep ?? '');
    _enderecoCtrl = TextEditingController(text: widget.produtorToEdit?.endereco ?? '');
    _bairroCtrl = TextEditingController(text: widget.produtorToEdit?.bairro ?? '');
    
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    if (widget.produtorToEdit != null) {
      final pToEdit = widget.produtorToEdit!;
      if (pToEdit.ufId != null) {
        final estados = await ref.read(auxiliaresRepositoryProvider).watchEstados().first;
        _selectedUf = estados.firstWhereOrNull((e) => e.id == pToEdit.ufId);
        
        // Se a entidade UF não estiver local (não sincronizada), criamos uma temporária para exibição
        if (_selectedUf == null && pToEdit.uf != null) {
          _selectedUf = EstadoEntity(id: pToEdit.ufId!, sigla: pToEdit.uf!, nome: pToEdit.uf!);
        }
      }
      if (pToEdit.municipioId != null) {
        final municipios = await ref.read(auxiliaresRepositoryProvider).watchMunicipiosByUf(pToEdit.ufId).first;
        _selectedMunicipio = municipios.firstWhereOrNull((m) => m.id == pToEdit.municipioId);

        // Se a entidade Município não estiver local, criamos uma temporária
        if (_selectedMunicipio == null && pToEdit.municipio != null) {
          _selectedMunicipio = MunicipioEntity(id: pToEdit.municipioId!, nome: pToEdit.municipio!, ufId: pToEdit.ufId!);
        }
      }
    }
    if (mounted) setState(() => _loadingInitialData = false);
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _nCadastroCtrl.dispose();
    _docCtrl.dispose();
    _rgIeCtrl.dispose();
    _telCtrl.dispose();
    _emailCtrl.dispose();
    _cepCtrl.dispose();
    _enderecoCtrl.dispose();
    _bairroCtrl.dispose();
    super.dispose();
  }

  Future<void> _buscarCep() async {
    final cep = _cepCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (cep.length != 8) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('CEP inválido. Deve conter 8 dígitos.')),
        );
      }
      return;
    }

    setState(() => _isLoadingCep = true);
    try {
      final dio = Dio();
      final response = await dio.get('https://viacep.com.br/ws/$cep/json/');
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        if (data['erro'] == true || data['erro'] == "true") {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('CEP não encontrado na base pública (ViaCEP).')),
            );
          }
        } else {
          setState(() {
            _enderecoCtrl.text = data['logradouro'] ?? _enderecoCtrl.text;
            _bairroCtrl.text = data['bairro'] ?? _bairroCtrl.text;
          });
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Endereço preenchido via CEP.')),
            );
          }
          
          final ufSigla = data['uf'];
          if (ufSigla != null) {
            final estados = await ref.read(auxiliaresRepositoryProvider).watchEstados().first;
            final uf = estados.firstWhereOrNull((e) => e.sigla == ufSigla);
            if (uf != null) {
              setState(() {
                _selectedUf = uf;
                _selectedMunicipio = null;
              });
              final municipios = await ref.read(auxiliaresRepositoryProvider).watchMunicipios(uf.id).first;
              final munName = (data['localidade'] ?? '').toString().toUpperCase();
              final mun = municipios.firstWhereOrNull((m) => m.municipio.nome.toUpperCase() == munName);
              if (mun != null) {
                setState(() {
                  _selectedMunicipio = mun.municipio;
                });
              }
            }
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erro ao buscar CEP (só funciona online).')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoadingCep = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(produtoresRepositoryProvider);
      final produtor = ProdutorEntity(
        id: widget.produtorToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        nCadastro: _nCadastroCtrl.text.trim().isEmpty ? null : _nCadastroCtrl.text.trim(),
        cpfCnpj: _docCtrl.text.trim(),
        rgIe: _rgIeCtrl.text.trim().isEmpty ? null : _rgIeCtrl.text.trim(),
        telefone: _telCtrl.text.trim().isEmpty ? null : _telCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        cep: _cepCtrl.text.trim().isEmpty ? null : _cepCtrl.text.trim(),
        endereco: _enderecoCtrl.text.trim().isEmpty ? null : _enderecoCtrl.text.trim(),
        bairro: _bairroCtrl.text.trim().isEmpty ? null : _bairroCtrl.text.trim(),
        ufId: _selectedUf?.id,
        municipioId: _selectedMunicipio?.id,
        ativo: widget.produtorToEdit?.ativo ?? true,
      );
      await repo.saveProdutor(produtor);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produtor salvo com sucesso!')),
        );
        context.go('/produtores');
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
    if (_loadingInitialData) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isEdit = widget.produtorToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Produtor' : 'Novo Produtor'),
        leading: BackButton(onPressed: () => context.go('/produtores')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('IDENTIFICAÇÃO',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.blueGrey)),
                  const SizedBox(height: 16),
                  
                  // Nome e N Cadastro
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _nomeCtrl,
                          decoration: InputDecoration(
                            labelText: 'Nome Completo / Razão Social *',
                            prefixIcon: const Icon(Icons.person_outline),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _nCadastroCtrl,
                          decoration: InputDecoration(
                            labelText: 'Nº Cadastro',
                            prefixIcon: const Icon(Icons.tag),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Documentos
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _docCtrl,
                          decoration: InputDecoration(
                            labelText: 'CPF ou CNPJ *',
                            prefixIcon: const Icon(Icons.badge_outlined),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return 'Obrigatório';
                            final cleaned = v.replaceAll(RegExp(r'\D'), '');
                            if (cleaned.length != 11 && cleaned.length != 14) return 'Inválido';
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _rgIeCtrl,
                          decoration: InputDecoration(
                            labelText: 'RG ou IE',
                            prefixIcon: const Icon(Icons.card_membership_outlined),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Contato
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _telCtrl,
                          decoration: InputDecoration(
                            labelText: 'Telefone',
                            prefixIcon: const Icon(Icons.phone_outlined),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _emailCtrl,
                          decoration: InputDecoration(
                            labelText: 'E-mail',
                            prefixIcon: const Icon(Icons.email_outlined),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  const Text('ENDEREÇO E LOCALIZAÇÃO',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.blueGrey)),
                  const SizedBox(height: 16),

                  // CEP e Bairro
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _cepCtrl,
                          decoration: InputDecoration(
                            labelText: 'CEP',
                            prefixIcon: const Icon(Icons.map_outlined),
                            suffixIcon: _isLoadingCep
                              ? const Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : IconButton(
                                  icon: const Icon(Icons.search),
                                  tooltip: 'Buscar CEP (Online)',
                                  onPressed: _buscarCep,
                                ),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _bairroCtrl,
                          decoration: InputDecoration(
                            labelText: 'Bairro',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _enderecoCtrl,
                    decoration: InputDecoration(
                      labelText: 'Logradouro / Endereço Completo',
                      prefixIcon: const Icon(Icons.home_outlined),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // UF e Município (Searchable Dropdowns)
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownSearch<EstadoEntity>(
                          items: (filter, infiniteScrollProps) => 
                              ref.read(auxiliaresRepositoryProvider).watchEstados().first,
                          itemAsString: (EstadoEntity u) => u.sigla,
                          compareFn: (EstadoEntity a, EstadoEntity b) => a.id == b.id,
                          onChanged: (EstadoEntity? data) async {
                            if (data == null) return;
                            setState(() {
                              _selectedUf = data;
                              _selectedMunicipio = null;
                              _syncingMunicipios = true;
                            });
                            
                            try {
                              int? ufId = int.tryParse(data.id);
                              if (ufId != null) {
                                await ref.read(auxiliaresRepositoryProvider)
                                    .syncMunicipios(ufId);
                              }
                            } finally {
                              if (mounted) {
                                setState(() => _syncingMunicipios = false);
                              }
                            }
                          },
                          selectedItem: _selectedUf,
                          decoratorProps: DropDownDecoratorProps(
                            decoration: InputDecoration(
                              labelText: "UF *",
                              hintText: "Selecione a UF",
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                          popupProps: const PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: TextFieldProps(
                              decoration: InputDecoration(
                                hintText: "Pesquisar UF...",
                                prefixIcon: Icon(Icons.search),
                              ),
                            ),
                          ),
                          validator: (v) => v == null ? 'Obrigatório' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: DropdownSearch<MunicipioEntity>(
                          items: (filter, infiniteScrollProps) {
                            if (_selectedUf == null) return Future.value([]);
                            return ref.read(auxiliaresRepositoryProvider).watchMunicipiosByUf(_selectedUf!.id).first;
                          },
                          itemAsString: (MunicipioEntity m) => m.nome,
                          compareFn: (MunicipioEntity a, MunicipioEntity b) => a.id == b.id,
                          onChanged: (MunicipioEntity? data) {
                            setState(() => _selectedMunicipio = data);
                          },
                          selectedItem: _selectedMunicipio,
                          enabled: _selectedUf != null,
                          decoratorProps: DropDownDecoratorProps(
                            decoration: InputDecoration(
                              labelText: "Município *",
                              hintText: _selectedUf == null ? "Selecione a UF primeiro" : "Selecione o Município",
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                          popupProps: const PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: TextFieldProps(
                              decoration: InputDecoration(
                                hintText: "Pesquisar município...",
                                prefixIcon: Icon(Icons.search),
                              ),
                            ),
                          ),
                          validator: (v) => v == null ? 'Obrigatório' : null,
                        ),
                      ),

                    ],
                  ),
                  if (_syncingMunicipios) ...[
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(minHeight: 2),
                    const SizedBox(height: 4),
                    const Text(
                      'Sincronizando municípios...',
                      style: TextStyle(fontSize: 11, color: Colors.blueAccent, fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: 32),

                  // ── Salvar ─────────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      icon: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.save),
                      label: Text(_saving ? 'Salvando...' : 'Salvar Produtor', 
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      onPressed: _saving ? null : _save,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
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

