import 'package:dio/dio.dart';
import '../models/auth_models.dart';

/// Exceção customizada para erros de Autenticação
class AuthException implements Exception {
  final String message;
  final int? statusCode;

  AuthException(this.message, {this.statusCode});

  @override
  String toString() => 'AuthException: $message (Status: $statusCode)';
}

/// Exceção customizada para erros de Validação
class ValidationException implements Exception {
  final String message;
  final dynamic details;

  ValidationException(this.message, {this.details});

  @override
  String toString() => 'ValidationException: $message\nDetalhes: $details';
}

/// Repositório responsável pela comunicação da Feature de Auth com o Backend
class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  /// Realiza a chamada de Login ao servidor FastAPI
  Future<LoginResponse> login(String email, String password) async {
    try {
      final requestPayload = UserLogin(email: email, password: password);
      
      final response = await _dio.post(
        '/api/auth/login', // Use o path correto relativo à sua base URL
        data: requestPayload.toJson(),
      );

      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow; // Em caso de erro não mapeado na Exception customizada
    } catch (e) {
      throw AuthException('Erro inesperado: $e');
    }
  }

  /// Centraliza e mapeia os erros padrões do Dio baseados em seu Status Code
  void _handleDioError(DioException e) {
    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final data = e.response!.data;

      if (statusCode == 401 || statusCode == 403) {
        final msg = data is Map && data['detail'] != null 
            ? data['detail'].toString() 
            : 'Credenciais inválidas ou acesso não autorizado.';
        throw AuthException(msg, statusCode: statusCode);
      } 
      else if (statusCode == 422) {
        const msg = 'Erro de validação dos dados enviados.';
        final details = data is Map && data['detail'] != null ? data['detail'] : data;
        throw ValidationException(msg, details: details);
      }
      else if (statusCode == 500) {
        throw AuthException('Erro interno do servidor.', statusCode: statusCode);
      }
      else {
         final msg = data is Map && data['detail'] != null 
            ? data['detail'].toString() 
            : e.message ?? 'Erro na requisição.';
         throw AuthException(msg, statusCode: statusCode);
      }
    } else {
      // Erros sem response (Timeout, sem conexão com internet, etc)
      throw AuthException('Não foi possível conectar ao servidor: ${e.message}');
    }
  }
}
