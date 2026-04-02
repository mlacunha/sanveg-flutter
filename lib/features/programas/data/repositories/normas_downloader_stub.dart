// Stub de plataforma para Web — download de arquivo não suportado.
import 'package:dio/dio.dart';
import '../../../../core/database/app_database.dart';

/// Na Web, não há sistema de arquivos — lança UnsupportedError.
Dio createTrustAllDio() {
  return Dio(); // Web não precisa de bypass SSL
}

Future<void> downloadAsPdf(
  String normaId,
  String url,
  AppDatabase db,
  Map<String, String> headers,
) async {
  throw UnsupportedError(
    'Download de PDF para arquivo não é suportado na versão web. '
    'Use o botão "Ver no Site Oficial".',
  );
}
