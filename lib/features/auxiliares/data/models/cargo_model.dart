class CargoModel {
  final String id;
  final String? nome;
  final String? sigla;
  final String? descricao;
  final bool ativo;

  CargoModel({
    required this.id,
    this.nome,
    this.sigla,
    this.descricao,
    this.ativo = true,
  });

  factory CargoModel.fromJson(Map<String, dynamic> json) {
    return CargoModel(
      id: json['id']?.toString() ?? '',
      nome: (json['nome']?.toString() ?? '').trim(),
      sigla: json['sigla']?.toString().trim(),
      descricao: json['descricao']?.toString().trim(),
      ativo: json['ativo'] as bool? ?? true,
    );
  }
}
