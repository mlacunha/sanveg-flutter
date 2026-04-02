import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/controllers/auth_controller.dart';

// ---------------------------------------------------------------------------
// Constantes de rota do sidebar
// ---------------------------------------------------------------------------

// Rotas de nível raiz
const _rootPrincipal = '/';
const _rootMapas = '/mapas';

// Grupo Programas
const _routeProgramas = '/programas';
const _routeHospedeiros = '/programas/hospedeiros';
const _routeNormas = '/programas/normas';

// Grupo Auxiliares
const _routeUsuarios = '/usuarios';
const _routeTiposOrgao = '/tipos-orgao';
const _routeOrgaos = '/orgaos';
const _routeUnidades = '/unidades';
const _routeCargos = '/cargos';
const _routeFormacoes = '/formacoes';
const _routeLaboratorios = '/laboratorios';
const _routeEstados = '/estados';
const _routeMunicipios = '/municipios';

// Grupo Levantamentos
const _routeProdutores = '/produtores';
const _routePropriedades = '/propriedades';
const _routeInspecoes = '/inspecoes';
const _routeAmostragem = '/amostragem';

// ---------------------------------------------------------------------------
// SidebarMenu
// ---------------------------------------------------------------------------

class SidebarMenu extends ConsumerWidget {
  const SidebarMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Garante que o menu reaja a mudanças na autenticação
    ref.watch(authControllerProvider);
    final currentUserRole = ref.read(authControllerProvider.notifier).currentUserRole;
    final isAdmin = currentUserRole == 'admin' || currentUserRole == 'superuser';

    // GoRouterState.of(context) reconstrói automaticamente quando a rota muda
    final currentLocation = GoRouterState.of(context).matchedLocation;

    // Determina qual grupo está ativo para controle de expansão automática
    final inProgramas = _isInGroup(currentLocation, [
      _routeProgramas,
      _routeHospedeiros,
      _routeNormas,
    ]);
    final inCadastro = inProgramas || _isInGroup(currentLocation, [
      _routeUsuarios,
      _routeTiposOrgao,
      _routeOrgaos,
      _routeUnidades,
      _routeCargos,
      _routeFormacoes,
      _routeLaboratorios,
      _routeEstados,
      _routeMunicipios,
    ]);

    final inLevantamentos = _isInGroup(currentLocation, [
      _routeProdutores,
      _routePropriedades,
      _routeInspecoes,
      _routeAmostragem,
    ]);

    return Container(
      width: 250,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Logo ──────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0033A0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.energy_savings_leaf,
                      color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Sanveg PA',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),

          // ── Menu Items ────────────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _SidebarItem(
                  icon: Icons.pie_chart_outline,
                  label: 'PRINCIPAL',
                  isActive: currentLocation == _rootPrincipal,
                  onTap: () => context.go(_rootPrincipal),
                ),
                _SidebarItem(
                  icon: Icons.map_outlined,
                  label: 'MAPAS',
                  isActive: currentLocation.startsWith(_rootMapas),
                  onTap: null, // não implementado
                ),

                const SizedBox(height: 4),

                // ── CADASTRO ──────────────────────────────────────────────
                _SidebarGroup(
                  icon: Icons.dns_outlined,
                  label: 'CADASTRO',
                  initiallyExpanded: inCadastro,
                  children: [
                    // ── PROGRAMAS ────────────────────────────────────────
                    _SidebarGroup(
                      icon: Icons.folder_outlined,
                      label: 'PROGRAMAS',
                      isSubGroup: true,
                      initiallyExpanded: inProgramas,
                      children: [
                        _SidebarSubItem(
                          icon: Icons.description_outlined,
                          label: 'Programas',
                          isActive: currentLocation == _routeProgramas,
                          onTap: () => context.go(_routeProgramas),
                        ),
                        _SidebarSubItem(
                          icon: Icons.eco_outlined,
                          label: 'Hospedeiros',
                          isActive:
                              currentLocation.startsWith(_routeHospedeiros),
                          onTap: () => context.go(_routeHospedeiros),
                        ),
                        _SidebarSubItem(
                          icon: Icons.gavel_outlined,
                          label: 'Normas',
                          isActive: currentLocation.startsWith(_routeNormas),
                          onTap: () => context.go(_routeNormas),
                        ),
                      ],
                    ),

                    // ── AUXILIARES ───────────────────────────────────────
                    if (isAdmin)
                      _SidebarGroup(
                        icon: Icons.settings_outlined,
                        label: 'AUXILIARES',
                      isSubGroup: true,
                      initiallyExpanded: _isInGroup(currentLocation, [
                        _routeUsuarios,
                        _routeTiposOrgao,
                        _routeEstados,
                        _routeMunicipios,
                      ]),
                      children: [
                        _SidebarSubItem(
                          icon: Icons.person_outline,
                          label: 'Usuários',
                          isActive:
                              currentLocation.startsWith(_routeUsuarios),
                          onTap: null,
                        ),
                        _SidebarSubItem(
                          icon: Icons.bookmark_border_outlined,
                          label: 'Tipos de Órgão',
                          isActive: currentLocation
                              .startsWith(_routeTiposOrgao),
                          onTap: () => context.go(_routeTiposOrgao),
                        ),
                        _SidebarSubItem(
                          icon: Icons.business_outlined,
                          label: 'Órgãos',
                          isActive:
                              currentLocation.startsWith(_routeOrgaos),
                          onTap: () => context.go(_routeOrgaos),
                        ),
                        _SidebarSubItem(
                          icon: Icons.location_on_outlined,
                          label: 'Unidades',
                          isActive:
                              currentLocation.startsWith(_routeUnidades),
                          onTap: () => context.go(_routeUnidades),
                        ),
                        _SidebarSubItem(
                          icon: Icons.work_outline,
                          label: 'Cargos',
                          isActive:
                              currentLocation.startsWith(_routeCargos),
                          onTap: () => context.go(_routeCargos),
                        ),
                        _SidebarSubItem(
                          icon: Icons.school_outlined,
                          label: 'Formações',
                          isActive:
                              currentLocation.startsWith(_routeFormacoes),
                          onTap: () => context.go(_routeFormacoes),
                        ),
                        _SidebarSubItem(
                          icon: Icons.science_outlined,
                          label: 'Laboratórios',
                          isActive: currentLocation
                              .startsWith(_routeLaboratorios),
                          onTap: () => context.go(_routeLaboratorios),
                        ),
                        _SidebarSubItem(
                          icon: Icons.map_outlined,
                          label: 'Estados (UFs)',
                          isActive: currentLocation.startsWith(_routeEstados),
                          onTap: () => context.go(_routeEstados),
                        ),
                        _SidebarSubItem(
                          icon: Icons.location_city_outlined,
                          label: 'Municípios',
                          isActive: currentLocation.startsWith(_routeMunicipios),
                          onTap: () => context.go(_routeMunicipios),
                        ),
                      ],
                    ),
                  ],
                ),

                _SidebarGroup(
                  icon: Icons.show_chart_outlined,
                  label: 'LEVANTAMENTOS',
                  initiallyExpanded: inLevantamentos,
                  children: [
                    _SidebarSubItem(
                      icon: Icons.people_outline,
                      label: 'Produtores',
                      isActive: currentLocation.startsWith(_routeProdutores),
                      onTap: () => context.go(_routeProdutores),
                    ),
                    _SidebarSubItem(
                      icon: Icons.landscape_outlined,
                      label: 'Propriedades Rurais',
                      isActive: currentLocation.startsWith(_routePropriedades),
                      onTap: () => context.go(_routePropriedades),
                    ),
                    _SidebarSubItem(
                      icon: Icons.assignment_turned_in_outlined,
                      label: 'Inspeções',
                      isActive: currentLocation.startsWith(_routeInspecoes),
                      onTap: () => context.go(_routeInspecoes),
                    ),
                    _SidebarSubItem(
                      icon: Icons.biotech_outlined,
                      label: 'Amostragem',
                      isActive: currentLocation.startsWith(_routeAmostragem),
                      onTap: () => context.go(_routeAmostragem),
                    ),
                  ],
                ),

                const _SidebarGroup(
                  icon: Icons.assignment_outlined,
                  label: 'RELATÓRIOS',
                  initiallyExpanded: false,
                  children: [],
                ),
              ],
            ),
          ),

          // ── Footer ────────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFF14349A),
                  radius: 18,
                  child: Text('AD',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Administrador',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'superusuario',
                        style:
                            TextStyle(color: Colors.black54, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.logout,
                      size: 20, color: Colors.black45),
                  onPressed: () {
                    ref.read(authControllerProvider.notifier).logout();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _isInGroup(String location, List<String> routes) =>
      routes.any((r) => location.startsWith(r));
}

// ---------------------------------------------------------------------------
// Itens do Menu
// ---------------------------------------------------------------------------

/// Item simples de nível raiz (ex: Principal, Mapas)
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF14349A) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon,
            color: isActive ? Colors.white : const Color(0xFF6B7280),
            size: 20),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF4B5563),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            fontSize: 13,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        dense: true,
        horizontalTitleGap: 0,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        onTap: onTap,
      ),
    );
  }
}

/// Item de submenu folha (ex: Programas, Hospedeiros, Normas)
class _SidebarSubItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const _SidebarSubItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 3, left: 16, right: 8),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF14349A)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon,
            color: isActive ? Colors.white : const Color(0xFF6B7280),
            size: 18),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF4B5563),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            fontSize: 13,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        dense: true,
        horizontalTitleGap: 0,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        onTap: onTap,
      ),
    );
  }
}

/// Grupo expansível com estado controlado via `key` ao mudar de rota
class _SidebarGroup extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSubGroup;
  final bool initiallyExpanded;
  final List<Widget> children;

  const _SidebarGroup({
    required this.icon,
    required this.label,
    this.isSubGroup = false,
    required this.initiallyExpanded,
    required this.children,
  });

  @override
  State<_SidebarGroup> createState() => _SidebarGroupState();
}

class _SidebarGroupState extends State<_SidebarGroup> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  @override
  void didUpdateWidget(_SidebarGroup old) {
    super.didUpdateWidget(old);
    // Se a rota mudou e o grupo deveria estar expandido, garante expansão
    if (widget.initiallyExpanded && !_expanded) {
      setState(() => _expanded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF14349A);
    final textIconColor =
        _expanded ? primaryColor : const Color(0xFF4B5563);

    return Container(
      margin: EdgeInsets.only(bottom: widget.isSubGroup ? 4 : 8),
      decoration: BoxDecoration(
        color: (!widget.isSubGroup && _expanded)
            ? const Color(0xFFEEF2FF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Theme(
        data: Theme.of(context)
            .copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: _expanded,
          onExpansionChanged: (v) => setState(() => _expanded = v),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          iconColor: primaryColor,
          collapsedIconColor: const Color(0xFF6B7280),
          leading: Icon(widget.icon,
              color: textIconColor,
              size: widget.isSubGroup ? 18 : 20),
          title: Text(
            widget.label,
            style: TextStyle(
              color: textIconColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          childrenPadding: widget.isSubGroup
              ? EdgeInsets.zero
              : const EdgeInsets.only(left: 8),
          children: widget.children.isEmpty
              ? [const SizedBox.shrink()]
              : widget.children,
        ),
      ),
    );
  }
}
