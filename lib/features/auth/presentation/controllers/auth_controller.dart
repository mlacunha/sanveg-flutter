import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../auth/domain/providers/auth_providers.dart';

/// O estado retornado pelo AuthController será um bool representando se o usuário está autenticado
class AuthController extends AsyncNotifier<bool> {
  late AuthRepository _repository;
  late SecureStorageService _storageService;
  String? currentUserRole;

  @override
  FutureOr<bool> build() async {
    _repository = ref.watch(authRepositoryProvider);
    _storageService = ref.watch(secureStorageServiceProvider);
    // Recupera o estado inicial de autenticação verificando se o token existe
    final token = await _storageService.getToken();
    currentUserRole = await _storageService.getRole();
    return token != null;
  }

  Future<void> login(String loginUser, String password) async {
    state = const AsyncValue.loading();
    
    // O Riverpod tem AsyncValue.guard que simplifica o try-catch
    state = await AsyncValue.guard(() async {
      try {
        final response = await _repository.login(loginUser, password);
        // Após o sucesso da chamada da API, salvar o token.
        await _storageService.saveToken(response.accessToken);
        await _storageService.saveRole(response.user.role);
        currentUserRole = response.user.role;
        return true; // Retorna status de autenticado
      } catch (e) {
        // As exception customizadas passarão por aqui e repassarão suas mensagens
        rethrow;
      }
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    await _storageService.deleteToken();
    await _storageService.deleteRole();
    currentUserRole = null;
    state = const AsyncValue.data(false);
  }
}

/// Provider que expõe o Notifier explicitamente ao UI
final authControllerProvider = AsyncNotifierProvider<AuthController, bool>(() {
  return AuthController();
});
