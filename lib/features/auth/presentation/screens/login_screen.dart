import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    // Esconder o teclado
    FocusScope.of(context).unfocus();

    final login = _loginController.text.trim();
    final password = _passwordController.text;

    if (login.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, preencha o login e a senha.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    ref.read(authControllerProvider.notifier).login(login, password);
  }

  @override
  Widget build(BuildContext context) {
    // Escuta mudanças de estado do Auth para tratamento de Erro com SnackBar
    ref.listen<AsyncValue<bool>>(
      authControllerProvider,
      (previous, next) {
        next.whenOrNull(
          error: (error, stackTrace) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.toString().replaceAll('AuthException: ', '').replaceAll('ValidationException: ', '')),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          data: (_) {
            // Em caso de sucesso, poderia navegar para a próxima tela usando ref.read(routerProvider).go('/home')
            // Aqui estamos apenas logando, pois a lógica de navegação será tratada posteriormente.
            if (previous is AsyncLoading) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Login efetuado com sucesso!'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
        );
      },
    );

    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8), // Fundo cinza claro idêntico à imagem
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Card Branco (Formulário)
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 400), // Limita largura máxima tal qual na versão web
                padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 32.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --- CABEÇALHO ---
                    // Placeholder para Logotipo (Icone ilustrando o da imagem)
                    Container(
                      height: 56,
                      width: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0033A0), // Azul da marca
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.energy_savings_leaf, // Ícone de folha genérico
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Título SVEG
                    const Text(
                      'SVEG',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Subtítulo
                    const Text(
                      'Coleta de Dados da Sanidade Vegetal',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),

                    // --- CAMPOS DE FORMULÁRIO ---
                    // Campo: Login
                    _buildInputField(
                      label: 'Login',
                      controller: _loginController,
                      enabled: !isLoading,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    
                    // Campo: Senha
                    _buildInputField(
                      label: 'Senha',
                      controller: _passwordController,
                      enabled: !isLoading,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.black45,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 24),

                    // --- BOTÃO ENTRAR ---
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF14349A), // Tom exato do botão (baseado na referência visual)
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: const Color(0xFF14349A).withValues(alpha: 0.6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.login, size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    'Entrar',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),

                    // --- LINK ESQUECI A SENHA ---
                    TextButton(
                      onPressed: isLoading ? null : () {}, // Adicionar rota depois
                      style: TextButton.styleFrom(
                         foregroundColor: const Color(0xFF14349A),
                         minimumSize: Size.zero,
                         padding: EdgeInsets.zero,
                         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Esqueci a senha',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // --- LINK CADASTRO ---
                    TextButton(
                      onPressed: isLoading ? null : () {}, // Adicionar rota depois
                      style: TextButton.styleFrom(
                         foregroundColor: const Color(0xFF14349A),
                         minimumSize: Size.zero,
                         padding: EdgeInsets.zero,
                         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Ainda não possui conta? Cadastre-se!',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // --- RODAPÉ FORA DO CARD ---
              const Text(
                'Acesso restrito a usuários autorizados',
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: 11,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// Construção do Campo de Input seguindo estritamente a diretriz: Label externa (acima)
  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required bool enabled,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4A5568),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: !enabled,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            isDense: true, // Diminui o espaçamento interno para alinhar com Web forms
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            suffixIcon: suffixIcon,
            filled: !enabled,
            fillColor: enabled ? Colors.white : Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Colors.black26),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Colors.black26),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide: const BorderSide(color: Color(0xFF14349A), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
