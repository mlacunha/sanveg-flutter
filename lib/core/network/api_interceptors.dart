import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';

import '../storage/secure_storage_service.dart';

/// Interceptor responsável por injetar o token de autenticação (JWT)
/// nas requisições destinadas ao backend FastAPI.
class AuthInterceptor extends Interceptor {
  final Ref ref;

  AuthInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Recuperar o JWT token através do Storage criado
    final storage = ref.read(secureStorageServiceProvider);
    final token = await storage.getToken();
    
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Tratamento para token expirado (ex: 401/403 do FastAPI)
    if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
      ref.read(authControllerProvider.notifier).logout();
    }
    super.onError(err, handler);
  }
}

/// Interceptor genérico para tratamento unificado de erros da API.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Mapeamento e transformação de erros específicos do FastAPI (ex: validation errors em 422)
    super.onError(err, handler);
  }
}
