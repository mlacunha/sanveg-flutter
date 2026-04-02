import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/network/dio_client.dart';

final usuariosRepositoryProvider = Provider<UsuariosRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final dio = ref.watch(dioProvider);
  return UsuariosRepository(db, dio);
});

class UsuariosRepository {
  final AppDatabase _db;
  final Dio _dio;

  UsuariosRepository(this._db, this._dio);

  // ── Leitura ──────────────────────────────────────────────────────────────

  Future<List<UsuarioEntity>> getAll() => _db.select(_db.usuarios).get();

  Future<List<UsuarioEntity>> getFiscais() {
    return (_db.select(_db.usuarios)
          ..where((u) => u.ativo.equals(true))
          ..orderBy([(u) => OrderingTerm(expression: u.nome)]))
        .get();
  }

  Future<UsuarioEntity?> getById(String id) {
    return (_db.select(_db.usuarios)..where((u) => u.id.equals(id)))
        .getSingleOrNull();
  }

  // ── Controle sequencial (tabela `controle_sequencial`: login + ano) ─────

  /// Ano civil usado na chave (igual ao MySQL `varchar(4)`).
  String _anoReferencia(DateTime d) => d.year.toString();

  /// Carteira fiscal tem prioridade sobre matrícula; fallback curto do id.
  String _identificadorFiscal(UsuarioEntity usuario) {
    final cf = usuario.carteirafiscal?.trim();
    if (cf != null && cf.isNotEmpty) return cf;
    final mat = usuario.matricula?.trim();
    if (mat != null && mat.isNotEmpty) return mat;
    return usuario.id.substring(0, 6).toUpperCase();
  }

  Future<String?> _readParamLegacy(String chave) async {
    final r = await (_db.select(_db.parametrosApp)
          ..where((p) => p.chave.equals(chave)))
        .getSingleOrNull();
    return r?.valor;
  }

  /// Garante linha em [controleSequencial] para `(login, ano)`.
  /// Na primeira criação, tenta carregar valores legados de `ParametrosApp`
  /// (`termo_seq_<userId>`, `termo_tc_seq_<userId>`) para não “reiniciar” seq.
  Future<ControleSequencialEntity> _ensureControle(
    UsuarioEntity usuario,
    String ano,
  ) async {
    final login = usuario.login;
    final existing = await (_db.select(_db.controleSequencial)
          ..where((t) => t.login.equals(login) & t.ano.equals(ano)))
        .getSingleOrNull();
    if (existing != null) return existing;

    var seedTi = 0;
    var seedTc = 0;
    final lt = await _readParamLegacy('termo_seq_${usuario.id}');
    final ltc = await _readParamLegacy('termo_tc_seq_${usuario.id}');
    if (lt != null) seedTi = int.tryParse(lt) ?? 0;
    if (ltc != null) seedTc = int.tryParse(ltc) ?? 0;

    await _db.into(_db.controleSequencial).insert(
          ControleSequencialCompanion.insert(
            login: login,
            ano: ano,
            seqTi: Value(seedTi),
            seqTc: Value(seedTc),
          ),
        );
    return (await (_db.select(_db.controleSequencial)
          ..where((t) => t.login.equals(login) & t.ano.equals(ano)))
        .getSingle());
  }

  /// Formato exibido: `seq_ti / identificador / ano` (identificador = CF ou matrícula).
  /// [dataReferencia] define o **ano** da linha em `controle_sequencial` (ex.: data da inspeção).
  ///
  /// Não incrementa o sequencial — apenas calcula o próximo número a partir do último gravado.
  /// Após persistir a ficha com esse termo, chame [incrementarSequencialTi].
  Future<String> gerarNumeroTermo(
    UsuarioEntity usuario, {
    DateTime? dataReferencia,
  }) async {
    final ano = _anoReferencia(dataReferencia ?? DateTime.now());
    final row = await _ensureControle(usuario, ano);
    final next = row.seqTi + 1;
    final idFiscal = _identificadorFiscal(usuario);
    return '${next.toString().padLeft(3, '0')} / $idFiscal / $ano';
  }

  /// Incrementa `seq_ti` para `(login, ano)` após uso confirmado do termo automático.
  Future<void> incrementarSequencialTi(
    UsuarioEntity usuario, {
    DateTime? dataReferencia,
  }) async {
    final ano = _anoReferencia(dataReferencia ?? DateTime.now());
    await _db.transaction(() async {
      final row = await _ensureControle(usuario, ano);
      await (_db.update(_db.controleSequencial)
            ..where(
              (t) => t.login.equals(usuario.login) & t.ano.equals(ano),
            ))
          .write(
        ControleSequencialCompanion(
          seqTi: Value(row.seqTi + 1),
        ),
      );
    });
  }

  /// Termo de coleta: usa `seq_tc` na mesma linha `(login, ano)`.
  /// Próximo número sem gravar — após confirmar amostra com termo gerado, chame [incrementarSequencialTc].
  Future<String> gerarNumeroTermoColeta(
    UsuarioEntity usuario, {
    DateTime? dataReferencia,
  }) async {
    final ano = _anoReferencia(dataReferencia ?? DateTime.now());
    final row = await _ensureControle(usuario, ano);
    final next = row.seqTc + 1;
    final idFiscal = _identificadorFiscal(usuario);
    return '${next.toString().padLeft(3, '0')} / $idFiscal / $ano';
  }

  Future<void> incrementarSequencialTc(
    UsuarioEntity usuario, {
    DateTime? dataReferencia,
  }) async {
    final ano = _anoReferencia(dataReferencia ?? DateTime.now());
    await _db.transaction(() async {
      final row = await _ensureControle(usuario, ano);
      await (_db.update(_db.controleSequencial)
            ..where(
              (t) => t.login.equals(usuario.login) & t.ano.equals(ano),
            ))
          .write(
        ControleSequencialCompanion(
          seqTc: Value(row.seqTc + 1),
        ),
      );
    });
  }

  // ── Sincronização com API ─────────────────────────────────────────────────

  Future<void> syncFromApi() async {
    try {
      final response = await _dio.get('/api/users/', queryParameters: {'limit': 500});
      final List<dynamic> lista = response.data is List
          ? response.data as List<dynamic>
          : (response.data['items'] as List<dynamic>? ?? []);

      final entities = lista.map((j) => UsuariosCompanion(
            id: Value(j['id']?.toString() ?? ''),
            login: Value(j['login']?.toString() ?? ''),
            nome: Value(j['nome']?.toString() ?? j['name']?.toString() ?? ''),
            email: Value(j['email']?.toString()),
            matricula: Value(j['matricula']?.toString()),
            carteirafiscal: Value(j['carteirafiscal']?.toString()),
            role: Value(j['role']?.toString()),
            ativo: Value(j['active'] as bool? ?? true),
          ));

      await _db.batch((batch) {
        for (final e in entities) {
          batch.insert(_db.usuarios, e, mode: InsertMode.insertOrReplace);
        }
      });
    } catch (_) {
      // Offline: usa dados locais
    }
  }
}
