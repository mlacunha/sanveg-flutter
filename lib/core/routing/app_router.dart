import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/screens/dashboard_screen.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../features/programas/presentation/screens/programas_list_screen.dart';
import '../../features/programas/presentation/screens/programa_form_screen.dart';
import '../../features/programas/presentation/screens/hospedeiros_list_screen.dart';
import '../../features/programas/presentation/screens/hospedeiro_form_screen.dart';
import '../../features/programas/presentation/screens/normas_list_screen.dart';
import '../../features/programas/presentation/screens/norma_form_screen.dart';
import '../../features/programas/presentation/screens/norma_reader_screen.dart';
import '../../features/auxiliares/presentation/screens/orgaos_list_screen.dart';
import '../../features/auxiliares/presentation/screens/orgaos_tipos_list_screen.dart';
import '../../features/auxiliares/presentation/screens/orgaos_tipos_form_screen.dart';
import '../../features/auxiliares/presentation/screens/orgao_form_screen.dart';
import '../../features/auxiliares/presentation/screens/unidades_list_screen.dart';
import '../../features/auxiliares/presentation/screens/unidade_form_screen.dart';
import '../../features/auxiliares/presentation/screens/cargos_list_screen.dart';
import '../../features/auxiliares/presentation/screens/cargo_form_screen.dart';
import '../../features/auxiliares/presentation/screens/formacoes_list_screen.dart';
import '../../features/auxiliares/presentation/screens/formacao_form_screen.dart';
import '../../features/auxiliares/presentation/screens/laboratorios_list_screen.dart';
import '../../features/auxiliares/presentation/screens/laboratorio_form_screen.dart';
import '../../features/levantamentos/presentation/screens/produtores_list_screen.dart';
import '../../features/levantamentos/presentation/screens/produtor_form_screen.dart';
import '../../features/levantamentos/presentation/screens/propriedades_list_screen.dart';
import '../../features/levantamentos/presentation/screens/propriedade_form_screen.dart';
import '../../features/levantamentos/presentation/screens/inspecoes_list_screen.dart';
import '../../features/levantamentos/presentation/screens/inspecoes_form_screen.dart';
import '../../features/levantamentos/presentation/screens/amostragem_list_screen.dart';
import '../../features/auxiliares/presentation/screens/estados_list_screen.dart';
import '../../features/auxiliares/presentation/screens/municipios_list_screen.dart';
import '../database/app_database.dart';

/// Provider nativo encarregado pelo sistema de navegação e guardas de rota
final appRouterProvider = Provider<GoRouter>((ref) {
  // Criamos um listener que notifica o GoRouter sempre que o estado do AuthController mudar
  final listenable = ValueNotifier<bool>(false);
  
  ref.listen<AsyncValue<bool>>(
    authControllerProvider,
    (_, __) {
      listenable.value = !listenable.value;
    },
  );

  return GoRouter(
    initialLocation: '/',
    refreshListenable: listenable,
    redirect: (context, state) {
      // Usamos ref.read para acessar o valor atual sem causar recriação do GoRouter
      final authState = ref.read(authControllerProvider);

      if (authState.isLoading) return null;

      final isAuth = authState.valueOrNull ?? false;
      final isGoingToLogin = state.matchedLocation == '/login';

      if (!isAuth && !isGoingToLogin) {
        return '/login';
      }

      if (isAuth && isGoingToLogin) {
        return '/';
      }

      final role = ref.read(authControllerProvider.notifier).currentUserRole;
      final isAdmin = role == 'admin' || role == 'superuser';
      
      // Bloqueio de Admin apenas para órgãos e unidades (Auxiliares administrativos)
      if (state.matchedLocation.startsWith('/orgaos') && !isAdmin) {
        return '/';
      }
      if (state.matchedLocation.startsWith('/unidades') && !isAdmin) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/programas',
        builder: (context, state) => const ProgramasListScreen(),
      ),
      GoRoute(
        path: '/programas/novo',
        builder: (context, state) {
          final prog = state.extra as ProgramaEntity?;
          return ProgramaFormScreen(programaToEdit: prog);
        },
      ),
      GoRoute(
        path: '/programas/hospedeiros',
        builder: (context, state) => const HospedeirosListScreen(),
      ),
      GoRoute(
        path: '/programas/hospedeiros/novo',
        builder: (context, state) {
          final hosp = state.extra as HospedeiroEntity?;
          return HospedeiroFormScreen(hospedeiroToEdit: hosp);
        },
      ),
      GoRoute(
        path: '/programas/normas',
        builder: (context, state) => const NormasListScreen(),
      ),
      GoRoute(
        path: '/programas/normas/nova',
        builder: (context, state) {
          final norma = state.extra as NormaEntity?;
          return NormaFormScreen(normaToEdit: norma);
        },
      ),
      GoRoute(
        path: '/programas/normas/ler',
        builder: (context, state) {
          final norma = state.extra as NormaEntity;
          return NormaReaderScreen(norma: norma);
        },
      ),
      GoRoute(
        path: '/orgaos',
        builder: (context, state) => const OrgaosListScreen(),
      ),
      GoRoute(
        path: '/orgaos/novo',
        builder: (context, state) {
          final orgao = state.extra as OrgaoEntity?;
          return OrgaoFormScreen(orgaoToEdit: orgao);
        },
      ),
      GoRoute(
        path: '/tipos-orgao',
        builder: (context, state) => const OrgaosTiposListScreen(),
      ),
      GoRoute(
        path: '/tipos-orgao/editar',
        builder: (context, state) {
          final tipo = state.extra as OrgaoTipoEntity?;
          return OrgaosTiposFormScreen(tipoToEdit: tipo);
        },
      ),
      GoRoute(
        path: '/unidades',
        builder: (context, state) => const UnidadesListScreen(),
      ),
      GoRoute(
        path: '/unidades/novo',
        builder: (context, state) {
          final unidade = state.extra as UnidadeEntity?;
          return UnidadeFormScreen(unidadeToEdit: unidade);
        },
      ),
      GoRoute(
        path: '/cargos',
        builder: (context, state) => const CargosListScreen(),
      ),
      GoRoute(
        path: '/cargos/novo',
        builder: (context, state) {
          final cargo = state.extra as CargoEntity?;
          return CargoFormScreen(cargoToEdit: cargo);
        },
      ),
      GoRoute(
        path: '/formacoes',
        builder: (context, state) => const FormacoesListScreen(),
      ),
      GoRoute(
        path: '/formacoes/novo',
        builder: (context, state) {
          final formacao = state.extra as FormacaoEntity?;
          return FormacaoFormScreen(formacaoToEdit: formacao);
        },
      ),
      GoRoute(
        path: '/laboratorios',
        builder: (context, state) => const LaboratoriosListScreen(),
      ),
      GoRoute(
        path: '/laboratorios/novo',
        builder: (context, state) {
          final lab = state.extra as LaboratorioEntity?;
          return LaboratorioFormScreen(laboratorioToEdit: lab);
        },
      ),
      GoRoute(
        path: '/estados',
        builder: (context, state) => const EstadosListScreen(),
      ),
      GoRoute(
        path: '/municipios',
        builder: (context, state) => const MunicipiosListScreen(),
      ),

      // ── LEVANTAMENTOS (Acesso Geral) ──
      GoRoute(
        path: '/produtores',
        builder: (context, state) => const ProdutoresListScreen(),
      ),
      GoRoute(
        path: '/produtores/novo',
        builder: (context, state) {
          final p = state.extra as ProdutorEntity?;
          return ProdutorFormScreen(produtorToEdit: p);
        },
      ),
      GoRoute(
        path: '/propriedades',
        builder: (context, state) => const PropriedadesListScreen(),
      ),
      GoRoute(
        path: '/propriedades/nova',
        builder: (context, state) {
          final p = state.extra as PropriedadeEntity?;
          return PropriedadeFormScreen(propriedadeToEdit: p);
        },
      ),
      GoRoute(
        path: '/inspecoes',
        builder: (context, state) => const InspecoesListScreen(),
      ),
      GoRoute(
        path: '/inspecoes/nova',
        builder: (context, state) {
          final id = state.extra as String?; // Passar ID opcional p/ edição
          return InspecoesFormScreen(id: id);
        },
      ),
      GoRoute(
        path: '/amostragem',
        builder: (context, state) => const AmostragemListScreen(),
      ),
    ],
  );
});

