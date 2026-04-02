import 'package:sanveg_flutter/core/utils/logger.dart';
class HospedeiroModel {
  final String id;
  final String idPrograma;
  final String nomeComum;
  final String? nomeCientifico;
  // Campos extras do programa aninhado (somente leitura, não persistidos no Drift)
  final String? programaNome;
  final String? programaCodigo;

  HospedeiroModel({
    required this.id,
    required this.idPrograma,
    required this.nomeComum,
    this.nomeCientifico,
    this.programaNome,
    this.programaCodigo,
  });

  factory HospedeiroModel.fromJson(Map<String, dynamic> json) {
    // ── id_programa ────────────────────────────────────────────────────────────
    // Prioridade: campo direto > objeto aninhado programa.id
    String pId = json['id_programa']?.toString() ?? '';
    String? pNome;
    String? pCodigo;

    if (json['programa'] != null && json['programa'] is Map) {
      final prog = json['programa'] as Map<String, dynamic>;
      if (pId.isEmpty) pId = prog['id']?.toString() ?? '';
      pNome   = prog['nome']?.toString();
      pCodigo = prog['codigo']?.toString();
    }

    // ── nomes_comuns (chave real da API, plural) ───────────────────────────────
    // Fallback encadeado para outros campos que a API possa retornar
    final nomeComum = _firstNonEmpty([
      json['nomes_comuns'],   // chave REAL da API (plural)
      json['nome_comum'],     // singular
      json['nome_hospedeiro'],
      json['nome'],
      json['nome_vulgar'],
    ]);

    final nomeCientifico = _firstNonEmpty([
      json['nome_cientifico'],
      json['nome_cientifico_hospedeiro'],
    ]);

    // ignore: avoid_print
    AppLogger.info('[HospedeiroModel] keys=${json.keys.toList()} '
        '| nomeComum=$nomeComum | nomeCientifico=$nomeCientifico '
        '| idPrograma=$pId | pNome=$pNome | pCodigo=$pCodigo');

    return HospedeiroModel(
      id: json['id']?.toString() ?? '',
      idPrograma: pId,
      nomeComum: nomeComum,
      nomeCientifico: nomeCientifico,
      programaNome: pNome,
      programaCodigo: pCodigo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_programa': idPrograma,
      'nome_comum': nomeComum,
      'nome_cientifico': nomeCientifico,
    };
  }

  /// Retorna o primeiro valor não-nulo e não-vazio da lista.
  static String _firstNonEmpty(List<dynamic> values) {
    for (final v in values) {
      final s = v?.toString() ?? '';
      if (s.isNotEmpty) return s;
    }
    return '';
  }
}

class HospedeiroRequest {
  final String idPrograma;
  final String nomeComum;
  final String? nomeCientifico;

  HospedeiroRequest({
    required this.idPrograma,
    required this.nomeComum,
    this.nomeCientifico,
  });

  Map<String, dynamic> toJson() {
    return {
      'id_programa': idPrograma,
      'nome_comum': nomeComum,
      'nome_cientifico': nomeCientifico,
    };
  }
}
