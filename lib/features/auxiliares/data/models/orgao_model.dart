class OrgaoModel {
  final String id;
  final String nome;
  final String sigla;
  final String? cnpj;
  final String? uf;
  final String? tipoOrgaoId;
  final String? tipoNome;
  final bool ativo;

  OrgaoModel({
    required this.id,
    required this.nome,
    required this.sigla,
    this.cnpj,
    this.uf,
    this.tipoOrgaoId,
    this.tipoNome,
    required this.ativo,
  });

  factory OrgaoModel.fromJson(Map<String, dynamic> json) {
    String? tipoId = json['id_tipo_orgao']?.toString();
    String? tipoNome;
    
    if (json['orgao_tipo_data'] != null) {
      if (json['orgao_tipo_data']['id'] != null) {
        tipoId = json['orgao_tipo_data']['id'].toString();
      }
      if (json['orgao_tipo_data']['nome'] != null) {
        tipoNome = json['orgao_tipo_data']['nome'].toString();
      }
    }
    
    return OrgaoModel(
      id: json['id']?.toString() ?? '',
      nome: (json['nome']?.toString() ?? '').trim(),
      sigla: (json['sigla']?.toString() ?? '').trim(),
      cnpj: json['cnpj']?.toString(),
      uf: json['UF_sede']?.toString(),
      tipoOrgaoId: tipoId,
      tipoNome: tipoNome,
      ativo: json['ativo'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'sigla': sigla,
      'cnpj': cnpj,
      'uf': uf,
      'tipoOrgaoId': tipoOrgaoId,
      'tipoNome': tipoNome,
      'ativo': ativo,
    };
  }
}
