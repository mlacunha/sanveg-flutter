import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_interceptors.dart';

/// Provider for the Dio HTTP Client
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      // Substituir pela URL base da sua API FastAPI
      baseUrl: 'https://sanveg-api.vps5908.panel.icontainer.run',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // TODO: REMOVE IN PRODUCTION
  // Bypass temporário de SSL para validar conexão no Android Emulator
  if (!kIsWeb) {
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    );
  }

  // Adiciona interceptors para log, autenticação e tratamento de erros
  dio.interceptors.addAll([
    AuthInterceptor(ref),
    ErrorInterceptor(),
    LogInterceptor(
      requestHeader: true,
      responseHeader: true,
      error: true,
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => debugPrint('🚀 [DIO] $obj'), // Idealmente usar um logger robusto
    ),
  ]);

  return dio;
});
