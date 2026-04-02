import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Provider nativo para prover a instância estática do FlutterSecureStorage
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

/// Provider para a camada de Serviço do Storage
final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return SecureStorageService(storage);
});

/// Serviço simples para leitura, escrita e deleção de dados no armazenamento nativo seguro
class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService(this._storage);

  static const String _jwtTokenKey = 'jwt_token';
  static const String _userRoleKey = 'user_role';

  Future<void> saveToken(String token) async {
    await _storage.write(key: _jwtTokenKey, value: token);
  }

  Future<void> saveRole(String role) async {
    await _storage.write(key: _userRoleKey, value: role);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _jwtTokenKey);
  }

  Future<String?> getRole() async {
    return await _storage.read(key: _userRoleKey);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _jwtTokenKey);
  }

  Future<void> deleteRole() async {
    await _storage.delete(key: _userRoleKey);
  }

  /// Limpa todos os dados de forma segura (Útil em ações de Logout de emergência)
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
