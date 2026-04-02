import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/repositories/auth_repository.dart';

/// Provider que fornece o repositório de autenticação (AuthRepository)
/// ao ciclo de vida da feature.
/// Utiliza o [dioProvider] compartilhado provindo da camada core.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepository(dio);
});
