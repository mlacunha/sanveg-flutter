// Implementação nativa — usa dart:io, IOHttpClientAdapter, path_provider
import 'package:sanveg_flutter/core/utils/logger.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../../../core/database/app_database.dart';

/// Cria uma instância Dio com SSL permissivo para servidores gov.br
/// que frequentemente possuem cadeias de certificado incompletas.
Dio createTrustAllDio() {
  final dio = Dio();
  (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
      (HttpClient client) {
    client.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
    return client;
  };
  return dio;
}

/// Salva o arquivo PDF em disco e guarda o caminho em texto_integral
Future<void> downloadAsPdf(
  String normaId,
  String url,
  AppDatabase db,
  Map<String, String> headers,
) async {
  final dir = await getApplicationDocumentsDirectory();
  final filePath = p.join(dir.path, 'norma_$normaId.pdf');

  final dio = createTrustAllDio();
  await dio.download(
    url,
    filePath,
    options: Options(
      headers: headers,
      receiveTimeout: const Duration(seconds: 90),
      followRedirects: true,
      maxRedirects: 10,
      validateStatus: (status) {
        if (status == 403) {
          AppLogger.info('❌ [ERRO 403] Servidor recusou o download do PDF. Verifique o link.');
        }
        return status != null && status < 500;
      },
    ),
    onReceiveProgress: (received, total) {
      if (total > 0) {
        final pct = (received / total * 100).toStringAsFixed(0);
        AppLogger.info('📥 [PDF] Baixando: $pct% ($received/$total bytes)');
      }
    },
  );

  final file = File(filePath);
  if (!await file.exists() || await file.length() < 100) {
    throw Exception(
        'Verifique o link da norma, pois o download falhou ou o arquivo recebido está vazio.');
  }

  // Prefixo "FILE:" para o reader saber que é um caminho de arquivo
  await (db.update(db.normas)..where((t) => t.id.equals(normaId))).write(
    NormasCompanion(textoIntegral: Value('FILE:$filePath')),
  );
}
