import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import 'package:html/parser.dart' as html_parser;

import '../../../../core/network/dio_client.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../models/norma_model.dart';
import 'normas_downloader_stub.dart'
    if (dart.library.io) 'normas_downloader_native.dart';

final normasRepositoryProvider = Provider<NormasRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final db = ref.watch(databaseProvider);
  return NormasRepository(dio, db);
});

class NormasRepository {
  final Dio _dio;
  final AppDatabase _db;

  NormasRepository(this._dio, this._db);

  Future<void> sync() async {
    try {
      final response = await _dio.get('/api/normas/');
      final items = response.data is List
          ? response.data as List
          : response.data['items'] as List;

      for (final raw in items) {
        try {
          final m = NormaModel.fromJson(raw as Map<String, dynamic>);

          // Busca o registro local para comparar versão
          final local = await (_db.select(_db.normas)
                ..where((t) => t.id.equals(m.id)))
              .getSingleOrNull();

          // Detecta se a API tem uma versão mais nova
          bool needsFlag = false;
          if (m.atualizadoEm != null && local != null) {
            final localDate = local.atualizadoEm;
            if (localDate == null || m.atualizadoEm!.isAfter(localDate)) {
              if (local.textoIntegral != null && local.textoIntegral!.isNotEmpty) {
                needsFlag = true;
              }
            }
          }

          await _db.into(_db.normas).insertOnConflictUpdate(
            NormasCompanion.insert(
              id: m.id,
              idPrograma: m.idPrograma,
              numero: m.numero,
              ano: m.ano,
              descricao: m.descricao,
              urlDocumento: Value(m.urlDocumento),
              atualizadoEm: Value(m.atualizadoEm),
              needsUpdate: needsFlag
                  ? const Value(true)
                  : local != null
                      ? Value(local.needsUpdate)
                      : const Value(false),
            ),
          );
        } catch (e) {
          // ignore: avoid_print
          AppLogger.info('❌ [NormasRepository] Erro ao converter item: $e\n  → item=$raw');
        }
      }
    } catch (e) {
      // ignore: avoid_print
      AppLogger.info('⚠️ [NormasRepository] sync() falhou: $e');
    }
  }

  /// Limpa o flag needsUpdate e atualiza atualizadoEm após re-download bem sucedido
  Future<void> resetUpdateFlag(String normaId, {DateTime? novaData}) async {
    await (_db.update(_db.normas)..where((t) => t.id.equals(normaId))).write(
      NormasCompanion(
        needsUpdate: const Value(false),
        atualizadoEm: novaData != null ? Value(novaData) : const Value.absent(),
      ),
    );
  }


  // ---------------------------------------------------------------------------
  // DOWNLOAD INTELIGENTE: detecta PDF vs HTML
  // ---------------------------------------------------------------------------

  static const _baseUrl = 'https://sanveg-api.vps5908.panel.icontainer.run';

  /// Headers que mimetizam Chrome 122 no Windows para evitar bloqueios 403
  static const _browserHeaders = <String, String>{
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) '
        'AppleWebKit/537.36 (KHTML, like Gecko) '
        'Chrome/122.0.0.0 Safari/537.36',
    'Accept':
        'text/html,application/xhtml+xml,application/xml;q=0.9,'
        'image/avif,image/webp,image/apng,*/*;q=0.8,'
        'application/signed-exchange;v=b3;q=0.7',
    'Accept-Language': 'pt-BR,pt;q=0.9,en-US;q=0.8,en;q=0.7',
    'Accept-Encoding': 'gzip, deflate, br',
    'Connection': 'keep-alive',
    'Upgrade-Insecure-Requests': '1',
    'Sec-Fetch-Dest': 'document',
    'Sec-Fetch-Mode': 'navigate',
    'Sec-Fetch-Site': 'none',
    'Sec-Fetch-User': '?1',
    'Cache-Control': 'max-age=0',
  };

  /// Retorna uma URL absoluta — prefixando baseUrl se a URL for relativa ("/...")
  /// Aplica Uri.encodeFull para codificar espaços e caracteres especiais.
  String _resolveUrl(String rawUrl) {
    final trimmed = rawUrl.trim();
    final absolute = trimmed.startsWith('http://') || trimmed.startsWith('https://')
        ? trimmed
        : () {
            final base = _baseUrl.endsWith('/')
                ? _baseUrl.substring(0, _baseUrl.length - 1)
                : _baseUrl;
            final path = trimmed.startsWith('/') ? trimmed : '/$trimmed';
            return '$base$path';
          }();
    return Uri.encodeFull(absolute);
  }

  /// Detecta se a URL é um PDF ou uma página HTML e salva adequadamente.
  /// Na Web, o download de PDF não é suportado — abre no browser via URL.
  Future<void> downloadNormaContent(String normaId) async {
    if (kIsWeb) {
      throw UnsupportedError(
          'Download de arquivos não está disponível na versão web. '
          'Use o botão "Ver no Site Oficial" para acessar o documento.');
    }

    // 1. Carrega norma do banco
    final norma = await (_db.select(_db.normas)
          ..where((t) => t.id.equals(normaId)))
        .getSingleOrNull();

    if (norma == null) {
      throw Exception('Norma não encontrada no banco local (id: $normaId).');
    }

    final rawUrl = norma.urlDocumento;

    // 2. LOG DE DEPURAÇÃO
    AppLogger.info('📥 [DEBUG DOWNLOAD] url_documento bruta: "$rawUrl"');

    if (rawUrl == null || rawUrl.trim().isEmpty) {
      throw Exception('Esta norma não possui URL de documento cadastrada.\n'
          'Verifique o campo "url_publicacao" no servidor.');
    }

    // 3. Normaliza URL
    final url = _resolveUrl(rawUrl);
    AppLogger.info('📥 [DEBUG DOWNLOAD] URL resolvida: "$url"');

    // 4. HEAD request — apenas para detectar Content-Type
    String contentType = '';
    try {
      final headDio = createTrustAllDio();
      final headResp = await headDio.head(
        url,
        options: Options(
          headers: _browserHeaders,
          receiveTimeout: const Duration(seconds: 10),
          followRedirects: true,
          maxRedirects: 5,
          validateStatus: (_) => true,
        ),
      );
      final statusCode = headResp.statusCode ?? 0;
      AppLogger.info('📥 [DEBUG DOWNLOAD] HEAD status: $statusCode');

      if (statusCode == 404) {
        throw Exception(
            'Verifique o link da norma, pois o documento não foi encontrado no servidor.');
      }
      if (statusCode == 403) {
        AppLogger.info('❌ [ERRO 403] O servidor recusou o HEAD. Inferindo tipo pela URL e tentando download direto...');
      } else if (statusCode >= 400) {
        throw Exception(
            'Verifique o link da norma, pois parece estar incorreto ou inacessível.');
      } else {
        contentType = (headResp.headers.value('content-type') ?? '').toLowerCase();
        AppLogger.info('📥 [DEBUG DOWNLOAD] Content-Type via HEAD: "$contentType"');
      }
    } on DioException catch (e) {
      AppLogger.info('📥 [DEBUG DOWNLOAD] HEAD falhou (${e.message}), inferindo pelo nome da URL...');
    }

    // 5. Decide entre PDF e HTML
    final urlLower = url.toLowerCase();
    final isPdf = contentType.contains('pdf') ||
        urlLower.endsWith('.pdf') ||
        urlLower.contains('.pdf?') ||
        urlLower.contains('/pdf') ||
        urlLower.contains('pdf');

    AppLogger.info('📥 [DEBUG DOWNLOAD] Tratando como: ${isPdf ? "PDF" : "HTML"}');

    if (isPdf) {
      await downloadAsPdf(normaId, url, _db, _browserHeaders);
    } else {
      await _downloadAsHtml(normaId, url);
    }

    AppLogger.info('✅ [DOWNLOAD] Sucesso ao baixar norma: $normaId');
  }

  /// Scraping HTML: extrai texto limpo e salva diretamente em texto_integral
  Future<void> _downloadAsHtml(String normaId, String url) async {
    final response = await Dio().get<String>(
      url,
      options: Options(
        responseType: ResponseType.plain,
        headers: _browserHeaders,
        receiveTimeout: const Duration(seconds: 30),
        followRedirects: true,
        maxRedirects: 10,
      ),
    );

    final document = html_parser.parse(response.data ?? '');
    for (final el in document.querySelectorAll(
        'script, style, nav, header, footer, aside, noscript')) {
      el.remove();
    }

    final mainEl = document.querySelector(
        'main, article, .content, #content, .norma-texto, #texto-norma');
    final rawText = (mainEl ?? document.body)?.text ?? '';

    final cleanText = rawText
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .join('\n\n');

    if (cleanText.isEmpty) {
      throw Exception('Não foi possível extrair texto legível da página.');
    }

    await (_db.update(_db.normas)..where((t) => t.id.equals(normaId))).write(
      NormasCompanion(textoIntegral: Value(cleanText)),
    );
  }

  // ---------------------------------------------------------------------------
  // CRUD
  // ---------------------------------------------------------------------------

  Future<void> insert(NormaRequest request) async {
    final newId = 'local-${DateTime.now().millisecondsSinceEpoch}';
    String finalId = newId;

    try {
      final response = await _dio.post('/api/normas/', data: request.toJson());
      final model = NormaModel.fromJson(response.data);
      finalId = model.id;
    } catch (e) {
      // Mode offline
    }

    await _db.into(_db.normas).insert(
      NormasCompanion.insert(
        id: finalId,
        idPrograma: request.idPrograma,
        numero: request.numero,
        ano: request.ano,
        descricao: request.descricao,
        urlDocumento: Value(request.urlDocumento),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<void> update(String id, NormaRequest request) async {
    try {
      await _dio.put('/api/normas/$id/', data: request.toJson());
    } catch (e) {
      // Atualizar localmente em caso de falha
    }
    await (_db.update(_db.normas)..where((t) => t.id.equals(id))).write(
      NormasCompanion(
        idPrograma: Value(request.idPrograma),
        numero: Value(request.numero),
        ano: Value(request.ano),
        descricao: Value(request.descricao),
        urlDocumento: Value(request.urlDocumento),
      ),
    );
  }

  Future<void> delete(String id) async {
    try {
      await _dio.delete('/api/normas/$id/');
    } catch (e) {
      // Ignora e deleta localmente
    }
    await (_db.delete(_db.normas)..where((t) => t.id.equals(id))).go();
  }
}
