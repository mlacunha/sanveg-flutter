import 'package:sanveg_flutter/core/utils/logger.dart';
class NormaModel {
  final String id;
  final String idPrograma;
  final String numero;
  final int ano;
  final String descricao;
  final String? urlDocumento;
  final DateTime? atualizadoEm;

  NormaModel({
    required this.id,
    required this.idPrograma,
    required this.numero,
    required this.ano,
    required this.descricao,
    this.urlDocumento,
    this.atualizadoEm,
  });

  factory NormaModel.fromJson(Map<String, dynamic> json) {
    // ── id_programa ────────────────────────────────────────────────────────
    // Prioridade: objeto aninhado programa.id > campo direto id_programa
    // NUNCA tenta persistir o objeto inteiro (guarda apenas o ID string)
    String pId = '';
    if (json['programa'] != null && json['programa'] is Map) {
      pId = json['programa']['id']?.toString() ?? '';
    }
    if (pId.isEmpty) {
      pId = json['id_programa']?.toString() ?? '';
    }

    // ── numero / titulo ───────────────────────────────────────────────────
    // A API usa "nome_norma" como título/número da norma
    final numero = _firstNonEmpty([
      json['nome_norma'],   // chave principal da API
      json['numero'],        // fallback
      json['titulo'],
    ]);

    // ── descricao / ementa ────────────────────────────────────────────────
    // A API usa "ementa" como descrição resumida da norma
    final descricao = _firstNonEmpty([
      json['ementa'],        // chave principal da API
      json['descricao'],     // fallback
      json['resumo'],
    ]);

    // ── ano ───────────────────────────────────────────────────────────────
    final ano = json['ano'] != null
        ? int.tryParse(json['ano'].toString()) ?? 0
        : 0;

    // ── url do documento ──────────────────────────────────────────────────
    final urlDocumento = _firstNonEmptyNullable([
      json['url_publicacao'],   // chave da API de normas do gov
      json['url_documento'],
      json['link'],
    ]);

    // ── data de atualização ───────────────────────────────────────────────
    DateTime? parsedDate;
    final rawDate = _firstNonEmptyNullable([
      json['atualizado_em'],
      json['updated_at'],
      json['data_publicacao'],
    ]);
    if (rawDate != null) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    // ignore: avoid_print
    AppLogger.info('[NormaModel] keys=${json.keys.toList()} '
        '| idPrograma=$pId | numero=$numero '
        '| descricao=${descricao.length > 40 ? "${descricao.substring(0, 40)}…" : descricao} '
        '| url=$urlDocumento');

    return NormaModel(
      id: json['id']?.toString() ?? '',
      idPrograma: pId,
      numero: numero,
      ano: ano,
      descricao: descricao,
      urlDocumento: urlDocumento,
      atualizadoEm: parsedDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_programa': idPrograma,
      'numero': numero,
      'ano': ano,
      'descricao': descricao,
      'url_documento': urlDocumento,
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

  /// Igual ao anterior, mas retorna null se todos forem vazios.
  static String? _firstNonEmptyNullable(List<dynamic> values) {
    for (final v in values) {
      final s = v?.toString() ?? '';
      if (s.isNotEmpty) return s;
    }
    return null;
  }
}

class NormaRequest {
  final String idPrograma;
  final String numero;
  final int ano;
  final String descricao;
  final String? urlDocumento;

  NormaRequest({
    required this.idPrograma,
    required this.numero,
    required this.ano,
    required this.descricao,
    this.urlDocumento,
  });

  Map<String, dynamic> toJson() {
    return {
      'id_programa': idPrograma,
      'numero': numero,
      'ano': ano,
      'descricao': descricao,
      'url_documento': urlDocumento,
    };
  }
}
