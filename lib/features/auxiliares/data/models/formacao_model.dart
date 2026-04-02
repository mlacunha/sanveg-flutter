class FormacaoModel {
  final String id;
  final String? nome;
  final String? sigla;
  final String? nivel;
  final bool ativo;

  FormacaoModel({
    required this.id,
    this.nome,
    this.sigla,
    this.nivel,
    this.ativo = true,
  });

  factory FormacaoModel.fromJson(Map<String, dynamic> json) {
    return FormacaoModel(
      id: json['id']?.toString() ?? '',
      nome: (json['nome']?.toString() ?? '').trim(),
      sigla: json['sigla']?.toString().trim(),
      nivel: json['nivel']?.toString().trim(),
      ativo: json['ativo'] as bool? ?? true,
    );
  }
}
