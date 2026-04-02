class UnidadeModel {
  final String id;
  final String? nome;
  final String? sigla;
  final String? idOrgao;
  final String? municipio;
  final String? uf;
  final bool ativo;

  UnidadeModel({
    required this.id,
    this.nome,
    this.sigla,
    this.idOrgao,
    this.municipio,
    this.uf,
    this.ativo = true,
  });

  factory UnidadeModel.fromJson(Map<String, dynamic> json) {
    // Extrai o id do órgão via FK direta ou via objeto aninhado
    String? orgaoId = json['id_orgao']?.toString();
    if (orgaoId == null && json['orgao_data'] != null) {
      orgaoId = json['orgao_data']['id']?.toString();
    }

    return UnidadeModel(
      id: json['id']?.toString() ?? '',
      nome: (json['nome']?.toString() ?? '').trim(),
      sigla: (json['sigla']?.toString() ?? '').trim(),
      idOrgao: orgaoId,
      municipio: json['municipio']?.toString().trim(),
      uf: json['uf']?.toString().trim() ?? json['UF_sede']?.toString().trim(),
      ativo: json['ativo'] as bool? ?? true,
    );
  }
}
