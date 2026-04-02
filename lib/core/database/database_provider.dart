import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Provider global e persistente para garantir uma única instância de conexão
/// ao banco de dados durante a execução do aplicativo.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  
  // Garante que o banco seja fechado corretamente se o provider for descartado
  ref.onDispose(() {
    db.close();
  });
  
  return db;
});
