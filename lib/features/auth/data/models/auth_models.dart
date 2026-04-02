/// Request Model para Login
class UserLogin {
  final String email;
  final String password;

  UserLogin({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

/// Dados do Usuário retornados após o login
class UserLoginResponse {
  final String id;
  final String login;
  final String name;
  final String email;
  final String? cpf;
  final String? phone;
  final String? matricula;
  final String? carteirafiscal;
  final bool active;
  final String role;
  final String? idOrgao;
  final String? idUnidade;
  final String? idCargo;
  final String? idFormacao;

  UserLoginResponse({
    required this.id,
    required this.login,
    required this.name,
    required this.email,
    this.cpf,
    this.phone,
    this.matricula,
    this.carteirafiscal,
    required this.active,
    required this.role,
    this.idOrgao,
    this.idUnidade,
    this.idCargo,
    this.idFormacao,
  });

  factory UserLoginResponse.fromJson(Map<String, dynamic> json) {
    return UserLoginResponse(
      id: json['id']?.toString() ?? '',
      login: json['login']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      cpf: json['cpf']?.toString(),
      phone: json['telefone']?.toString() ?? json['phone']?.toString(), // Aceitando ambos para flexibilidade
      matricula: json['matricula']?.toString(),
      carteirafiscal: json['carteirafiscal']?.toString(),
      active: json['active'] as bool? ?? true,
      role: json['role']?.toString() ?? 'user',
      idOrgao: json['id_orgao']?.toString(),
      idUnidade: json['id_unidade']?.toString(),
      idCargo: json['id_cargo']?.toString(),
      idFormacao: json['id_formacao']?.toString(),
    );
  }
}

/// Resposta encapsulada de Sucesso no Login
class LoginResponse {
  final String accessToken;
  final String tokenType;
  final UserLoginResponse user;

  LoginResponse({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token']?.toString() ?? '',
      tokenType: json['token_type']?.toString() ?? 'bearer',
      user: UserLoginResponse.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
    );
  }
}
