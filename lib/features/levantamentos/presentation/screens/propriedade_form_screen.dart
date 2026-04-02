import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/repositories/levantamentos_repository.dart';
import '../../data/repositories/produtores_repository.dart';
import '../../../auxiliares/data/repositories/auxiliares_repository.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/utils/geo_utils.dart';
import 'package:flutter/services.dart';

class CpfCnpjFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;

    String text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length > 14) {
      text = text.substring(0, 14);
    }
    
    String formattedText = '';
    if (text.length <= 11) {
      // CPF: ###.###.###-##
      for (int i = 0; i < text.length; i++) {
        if (i == 3 || i == 6) {
          formattedText += '.';
        } else if (i == 9) {
          formattedText += '-';
        }
        formattedText += text[i];
      }
    } else {
      // CNPJ: ##.###.###/####-##
      for (int i = 0; i < text.length; i++) {
        if (i == 2 || i == 5) {
          formattedText += '.';
        } else if (i == 8) {
          formattedText += '/';
        } else if (i == 12) {
          formattedText += '-';
        }
        formattedText += text[i];
      }
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class PropriedadeFormScreen extends ConsumerStatefulWidget {
  final PropriedadeEntity? propriedadeToEdit;

  const PropriedadeFormScreen({super.key, this.propriedadeToEdit});

  @override
  ConsumerState<PropriedadeFormScreen> createState() =>
      _PropriedadeFormScreenState();
}

class _PropriedadeFormScreenState extends ConsumerState<PropriedadeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nomeCtrl;
  late final TextEditingController _nCadastroCtrl;
  late final TextEditingController _cpfCnpjCtrl;
  late final TextEditingController _rgIeCtrl;
  late final TextEditingController _cepCtrl;
  late final TextEditingController _enderecoCtrl;
  late final TextEditingController _bairroCtrl;
  late final TextEditingController _areaTotalCtrl;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lngCtrl;

  EstadoEntity? _selectedUf;
  MunicipioEntity? _selectedMunicipio;
  ProdutorWithLocalidade? _selectedProdutor;

  String? _selectedDestino;
  String? _selectedClassificacao;
  bool _producaoFamiliar = false;

  bool _saving = false;
  bool _loadingInitialData = true;
  bool _syncingMunicipios = false;
  bool _isLoadingCep = false;

  @override
  void initState() {
    super.initState();
    _nomeCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.nome ?? '');
    _nCadastroCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.nCadastro ?? '');
    _cpfCnpjCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.cpfCnpj ?? '');
    _rgIeCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.rgIe ?? '');
    _cepCtrl = TextEditingController(text: widget.propriedadeToEdit?.cep ?? '');
    _enderecoCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.endereco ?? '');
    _bairroCtrl =
        TextEditingController(text: widget.propriedadeToEdit?.bairro ?? '');
    _areaTotalCtrl = TextEditingController(
        text: widget.propriedadeToEdit?.areaTotal?.toString() ?? '');
    _latCtrl = TextEditingController(
        text: widget.propriedadeToEdit?.latitude.toString() ?? '');
    _lngCtrl = TextEditingController(
        text: widget.propriedadeToEdit?.longitude.toString() ?? '');

    final validDestinos = ['Mercado Municipal', 'Mercado Estadual', 'Mercado Nacional', 'Mercado Internacional'];
    _selectedDestino = validDestinos.contains(widget.propriedadeToEdit?.destinoProducao)
        ? widget.propriedadeToEdit!.destinoProducao
        : null;

    final validClassificacoes = ['Pequeno produtor', 'Médio produtor', 'Grande produtor'];
    _selectedClassificacao = validClassificacoes.contains(widget.propriedadeToEdit?.classificacao)
        ? widget.propriedadeToEdit!.classificacao
        : null;
        
    _producaoFamiliar = widget.propriedadeToEdit?.producaoFamiliar == 'SIM';

    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    if (widget.propriedadeToEdit != null) {
      final pToEdit = widget.propriedadeToEdit!;

      final estados =
          await ref.read(auxiliaresRepositoryProvider).watchEstados().first;
      _selectedUf = estados.firstWhereOrNull((e) => e.id == pToEdit.ufId);

      if (_selectedUf != null) {
        final municipios = await ref
            .read(auxiliaresRepositoryProvider)
            .watchMunicipiosByUf(_selectedUf!.id)
            .first;
        _selectedMunicipio =
            municipios.firstWhereOrNull((m) => m.id == pToEdit.municipioId);
      }

      if (pToEdit.idProprietario != null) {
        final produtores = await ref
            .read(produtoresRepositoryProvider)
            .watchProdutores("")
            .first;
        _selectedProdutor = produtores
            .firstWhereOrNull((p) => p.produtor.id == pToEdit.idProprietario);
      }
    }
    if (mounted) setState(() => _loadingInitialData = false);
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _nCadastroCtrl.dispose();
    _cpfCnpjCtrl.dispose();
    _rgIeCtrl.dispose();
    _cepCtrl.dispose();
    _enderecoCtrl.dispose();
    _bairroCtrl.dispose();
    _areaTotalCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    super.dispose();
  }

  Future<void> _capturarGps() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Serviço de localização desativado.')));
      }
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Permissão de localização negada.')));
        }
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content:
                Text('Permissões de localização permanentemente negadas.')));
      }
      return;
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Obtendo localização (Alta Precisão)...')));
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high));
      if (mounted) {
        setState(() {
          _latCtrl.text = position.latitude.toString();
          _lngCtrl.text = position.longitude.toString();
        });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Localização capturada com sucesso!')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao obter localização: $e')));
      }
    }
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


  void _abrirModalGMS() {
    final grauCtrl = TextEditingController();
    final minCtrl = TextEditingController();
    final segCtrl = TextEditingController();
    String direcao = 'S';

    showDialog(
        context: context,
        builder: (ctx) {
          return StatefulBuilder(builder: (context, setModalState) {
            return AlertDialog(
              title: const Text('Inserir Coordenada (GMS)'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: TextField(
                              controller: grauCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'Graus'),
                              keyboardType: TextInputType.number)),
                      const SizedBox(width: 8),
                      Expanded(
                          child: TextField(
                              controller: minCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'Minutos'),
                              keyboardType: TextInputType.number)),
                      const SizedBox(width: 8),
                      Expanded(
                          child: TextField(
                              controller: segCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'Segundos'),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true))),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: direcao,
                    decoration: const InputDecoration(labelText: 'Direção'),
                    items: const [
                      DropdownMenuItem(value: 'N', child: Text('Norte (N)')),
                      DropdownMenuItem(value: 'S', child: Text('Sul (S)')),
                      DropdownMenuItem(value: 'E', child: Text('Leste (E)')),
                      DropdownMenuItem(value: 'W', child: Text('Oeste (W)')),
                    ],
                    onChanged: (val) {
                      if (val != null) setModalState(() => direcao = val);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Cancelar')),
                FilledButton(
                  onPressed: () {
                    final deg = int.tryParse(grauCtrl.text) ?? 0;
                    final min = int.tryParse(minCtrl.text) ?? 0;
                    final seg =
                        double.tryParse(segCtrl.text.replaceAll(',', '.')) ?? 0;
                    final decimal =
                        GeoUtils.dmsToDecimal(deg, min, seg, direcao);

                    if (direcao == 'N' || direcao == 'S') {
                      _latCtrl.text = decimal.toString();
                    } else {
                      _lngCtrl.text = decimal.toString();
                    }
                    Navigator.pop(ctx);
                  },
                  child: const Text('Confirmar'),
                ),
              ],
            );
          });
        });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedUf == null || _selectedMunicipio == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Selecione UF e Município.')));
      return;
    }
    final lat = double.tryParse(_latCtrl.text);
    final lng = double.tryParse(_lngCtrl.text);
    if (lat == null || lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Coordenadas inválidas. Utilize Graus Decimais.')));
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(levantamentosRepositoryProvider);
      final propriedade = PropriedadeEntity(
        id: widget.propriedadeToEdit?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nome: _nomeCtrl.text.trim(),
        nCadastro: _nCadastroCtrl.text.trim().isEmpty
            ? null
            : _nCadastroCtrl.text.trim(),
        cpfCnpj:
            _cpfCnpjCtrl.text.trim().isEmpty ? null : _cpfCnpjCtrl.text.trim(),
        rgIe: _rgIeCtrl.text.trim().isEmpty ? null : _rgIeCtrl.text.trim(),
        cep: _cepCtrl.text.trim().isEmpty ? null : _cepCtrl.text.trim(),
        endereco: _enderecoCtrl.text.trim().isEmpty
            ? null
            : _enderecoCtrl.text.trim(),
        bairro:
            _bairroCtrl.text.trim().isEmpty ? null : _bairroCtrl.text.trim(),
        ufId: _selectedUf!.id,
        uf: _selectedUf!.sigla,
        municipioId: _selectedMunicipio!.id,
        municipio: _selectedMunicipio!.nome,
        idProprietario: _selectedProdutor?.produtor.id,
        areaTotal: double.tryParse(_areaTotalCtrl.text.trim()),
        destinoProducao: _selectedDestino,
        classificacao: _selectedClassificacao,
        producaoFamiliar: _producaoFamiliar ? 'SIM' : 'NAO',
        latitude: lat,
        longitude: lng,
      );
      await repo.savePropriedade(propriedade);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Propriedade salva com sucesso!')));
        context.go('/propriedades');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro ao salvar: $e')));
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

    final isEdit = widget.propriedadeToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Propriedade' : 'Nova Propriedade'),
        leading: BackButton(onPressed: () => context.go('/propriedades')),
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
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.blueGrey)),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nomeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nome da Fazenda/Sítio *',
                      prefixIcon: const Icon(Icons.landscape_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nCadastroCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nº do CAR / Cadastro',
                      prefixIcon: const Icon(Icons.assignment_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _cpfCnpjCtrl,
                          inputFormatters: [CpfCnpjFormatter()],
                          decoration: InputDecoration(
                            labelText: 'CPF/CNPJ (Opcional)',
                            prefixIcon: const Icon(Icons.badge_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _rgIeCtrl,
                          decoration: InputDecoration(
                            labelText: 'RG/IE (Opcional)',
                            prefixIcon: const Icon(Icons.credit_card_outlined),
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
                        flex: 2,
                        child: TextFormField(
                          controller: _cepCtrl,
                          decoration: InputDecoration(
                            labelText: 'CEP',
                            prefixIcon: const Icon(Icons.markunread_mailbox_outlined),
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
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 4,
                        child: TextFormField(
                          controller: _enderecoCtrl,
                          decoration: InputDecoration(
                            labelText: 'Endereço',
                            prefixIcon: const Icon(Icons.home_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _bairroCtrl,
                    decoration: InputDecoration(
                      labelText: 'Bairro',
                      prefixIcon: const Icon(Icons.signpost_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _areaTotalCtrl,
                          decoration: InputDecoration(
                            labelText: 'Área Total',
                            prefixIcon: const Icon(Icons.square_foot_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedDestino,
                          decoration: InputDecoration(
                            labelText: 'Destino da Produção',
                            prefixIcon:
                                const Icon(Icons.local_shipping_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'Mercado Municipal', child: Text('Mercado Municipal')),
                            DropdownMenuItem(value: 'Mercado Estadual', child: Text('Mercado Estadual')),
                            DropdownMenuItem(value: 'Mercado Nacional', child: Text('Mercado Nacional')),
                            DropdownMenuItem(value: 'Mercado Internacional', child: Text('Mercado Internacional')),
                          ],
                          onChanged: (val) => setState(() => _selectedDestino = val),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedClassificacao,
                          decoration: InputDecoration(
                            labelText: 'Classificação',
                            prefixIcon: const Icon(Icons.category_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'Pequeno produtor', child: Text('Pequeno produtor')),
                            DropdownMenuItem(value: 'Médio produtor', child: Text('Médio produtor')),
                            DropdownMenuItem(value: 'Grande produtor', child: Text('Grande produtor')),
                          ],
                          onChanged: (val) => setState(() => _selectedClassificacao = val),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: CheckboxListTile(
                          title: const Text('Produção Familiar', style: TextStyle(fontSize: 14)),
                          value: _producaoFamiliar,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          onChanged: (val) {
                            if (val != null) setState(() => _producaoFamiliar = val);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownSearch<ProdutorWithLocalidade>(
                    items: (filter, infiniteScrollProps) => ref
                        .read(produtoresRepositoryProvider)
                        .watchProdutores("")
                        .first,
                    itemAsString: (ProdutorWithLocalidade p) =>
                        "${p.produtor.nome} (CPF/CNPJ: ${p.produtor.cpfCnpj})",
                    compareFn:
                        (ProdutorWithLocalidade a, ProdutorWithLocalidade b) =>
                            a.produtor.id == b.produtor.id,
                    onChanged: (ProdutorWithLocalidade? data) {
                      setState(() => _selectedProdutor = data);
                    },
                    selectedItem: _selectedProdutor,
                    decoratorProps: DropDownDecoratorProps(
                      decoration: InputDecoration(
                        labelText: "Produtor (Opcional)",
                        hintText: "Selecione o Produtor",
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    popupProps: const PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: "Pesquisar produtor...",
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text('LOCALIZAÇÃO E COORDENADAS',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.blueGrey)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownSearch<EstadoEntity>(
                          items: (filter, infiniteScrollProps) => ref
                              .read(auxiliaresRepositoryProvider)
                              .watchEstados()
                              .first,
                          itemAsString: (EstadoEntity u) => u.sigla,
                          compareFn: (EstadoEntity a, EstadoEntity b) =>
                              a.id == b.id,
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
                                await ref
                                    .read(auxiliaresRepositoryProvider)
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
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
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
                            return ref
                                .read(auxiliaresRepositoryProvider)
                                .watchMunicipiosByUf(_selectedUf!.id)
                                .first;
                          },
                          itemAsString: (MunicipioEntity m) => m.nome,
                          compareFn: (MunicipioEntity a, MunicipioEntity b) =>
                              a.id == b.id,
                          onChanged: (MunicipioEntity? data) =>
                              setState(() => _selectedMunicipio = data),
                          selectedItem: _selectedMunicipio,
                          enabled: _selectedUf != null,
                          decoratorProps: DropDownDecoratorProps(
                            decoration: InputDecoration(
                              labelText: "Município *",
                              hintText: _selectedUf == null
                                  ? "Selecione a UF primeiro"
                                  : "Selecione o Município",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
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
                    const Text('Sincronizando municípios...',
                        style: TextStyle(
                            fontSize: 11,
                            color: Colors.blueAccent,
                            fontStyle: FontStyle.italic)),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _latCtrl,
                          decoration: InputDecoration(
                            labelText: 'Latitude (GD) *',
                            prefixIcon: const Icon(Icons.explore_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true, signed: true),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Obrigatório'
                              : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _lngCtrl,
                          decoration: InputDecoration(
                            labelText: 'Longitude (GD) *',
                            prefixIcon: const Icon(Icons.explore_outlined),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true, signed: true),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Obrigatório'
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FilledButton.icon(
                        onPressed: _capturarGps,
                        icon: const Icon(Icons.gps_fixed),
                        label: const Text('Capturar GPS'),
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.teal),
                      ),
                      FilledButton.icon(
                        onPressed: _abrirModalGMS,
                        icon: const Icon(Icons.calculate_outlined),
                        label: const Text('Inserir GMS'),
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.indigo),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      icon: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.save),
                      label: Text(
                          _saving ? 'Salvando...' : 'Salvar Propriedade',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      onPressed: _saving ? null : _save,
                      style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12))),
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
