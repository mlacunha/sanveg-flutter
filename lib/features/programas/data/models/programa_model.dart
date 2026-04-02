class ProgramaModel {
  final String id;
  final String? codigo;
  final String nome;
  final String? nomesComuns;
  final String? nomeCientifico;
  final DateTime? lastSync;

  ProgramaModel({
    required this.id,
    this.codigo,
    required this.nome,
    this.nomesComuns,
    this.nomeCientifico,
    this.lastSync,
  });

  factory ProgramaModel.fromJson(Map<String, dynamic> json) {
    return ProgramaModel(
      id: json['id'] ?? '',
      codigo: json['codigo'],
      nome: json['nome'] ?? '',
      nomesComuns: json['nomes_comuns'],
      nomeCientifico: json['nome_cientifico'],
      lastSync: json['last_sync'] != null ? DateTime.tryParse(json['last_sync']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigo': codigo,
      'nome': nome,
      'nomes_comuns': nomesComuns,
      'nome_cientifico': nomeCientifico,
      'last_sync': lastSync?.toIso8601String(),
    };
  }
}

class ProgramaRequest {
  final String? codigo;
  final String nome;
  final String? nomesComuns;
  final String? nomeCientifico;

  ProgramaRequest({
    this.codigo,
    required this.nome,
    this.nomesComuns,
    this.nomeCientifico,
  });

  Map<String, dynamic> toJson() {
    return {
      'codigo': codigo,
      'nome': nome,
      'nomes_comuns': nomesComuns,
      'nome_cientifico': nomeCientifico,
    };
  }
}
