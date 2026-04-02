class ProdutorModel {
  final String id;
  final String nome;
  final String? nCadastro;
  final String cpfCnpj;
  final String? rgIe;
  final String? telefone;
  final String? email;
  final String? cep;
  final String? endereco;
  final String? bairro;
  final String? ufId;
  final String? municipioId;
  final String? uf;
  final String? municipio;
  final bool ativo;

  ProdutorModel({
    required this.id,
    required this.nome,
    this.nCadastro,
    required this.cpfCnpj,
    this.rgIe,
    this.telefone,
    this.email,
    this.cep,
    this.endereco,
    this.bairro,
    this.ufId,
    this.municipioId,
    this.uf,
    this.municipio,
    this.ativo = true,
  });

  factory ProdutorModel.fromJson(Map<String, dynamic> json) {
    return ProdutorModel(
      id: json['id']?.toString() ?? '',
      nome: json['nome']?.toString() ?? '',
      nCadastro: json['n_cadastro']?.toString() ?? json['nCadastro']?.toString(),
      cpfCnpj: json['cpf_cnpj']?.toString() ?? json['cpfCnpj']?.toString() ?? '',
      rgIe: json['rg_ie']?.toString() ?? json['rgIe']?.toString(),
      telefone: json['telefone']?.toString(),
      email: json['email']?.toString(),
      cep: json['cep']?.toString(),
      endereco: json['endereco']?.toString(),
      bairro: json['bairro']?.toString(),
      ufId: json['uf_id']?.toString() ?? json['ufId']?.toString(),
      municipioId: json['municipio_id']?.toString() ?? json['municipioId']?.toString(),
      uf: json['uf_info'] != null ? json['uf_info']['sigla']?.toString() : json['uf']?.toString(),
      municipio: json['municipio_info'] != null ? json['municipio_info']['nome']?.toString() : json['municipio']?.toString(),
      ativo: json['ativo'] == true || json['ativo'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'n_cadastro': nCadastro,
      'cpf_cnpj': cpfCnpj,
      'rg_ie': rgIe,
      'telefone': telefone,
      'email': email,
      'cep': cep,
      'endereco': endereco,
      'bairro': bairro,
      'uf_id': ufId,
      'municipio_id': municipioId,
      'uf': uf,
      'municipio': municipio,
      'ativo': ativo,
    };
  }
}

