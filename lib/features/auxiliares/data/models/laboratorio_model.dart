class LaboratorioModel {
  final String id;
  final String? nome;
  final String? sigla;
  final String? cnpj;
  final String? municipio;
  final String? uf;
  final String? tipo;
  final bool ativo;

  LaboratorioModel({
    required this.id,
    this.nome,
    this.sigla,
    this.cnpj,
    this.municipio,
    this.uf,
    this.tipo,
    this.ativo = true,
  });

  factory LaboratorioModel.fromJson(Map<String, dynamic> json) {
    return LaboratorioModel(
      id: json['id']?.toString() ?? '',
      nome: (json['nome']?.toString() ?? '').trim(),
      sigla: json['sigla']?.toString().trim(),
      cnpj: json['cnpj']?.toString().trim(),
      municipio: json['municipio']?.toString().trim(),
      uf: json['uf']?.toString().trim(),
      tipo: json['tipo']?.toString().trim(),
      ativo: json['ativo'] as bool? ?? true,
    );
  }
}
