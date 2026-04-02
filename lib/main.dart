import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/routing/app_router.dart';
import 'features/sync/application/background_sync_service.dart';

void main() {
  runApp(
    // Envelopa o app para o Riverpod identificar provedores globalmente
    const ProviderScope(
      child: SvegApp(),
    ),
  );
}

class SvegApp extends ConsumerWidget {
  const SvegApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Instancia o serviço de sincronização em background para mantê-lo ativo
    ref.watch(backgroundSyncServiceProvider);

    // Extrai as configurações do roteador com proteções de sessão
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'SVEGPA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF14349A), // Azul primário oficial
          primary: const Color(0xFF14349A),
        ),
        useMaterial3: true,
      ),
      // Usa o GoRouter
      routerConfig: router,
    );
  }
}
