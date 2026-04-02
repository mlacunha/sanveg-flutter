/// Arquivo de conexão para plataformas não suportadas.
/// Lança [UnsupportedError] se chamado acidentalmente.
library;

import 'package:drift/drift.dart';

DatabaseConnection openConnection() {
  throw UnsupportedError(
    'Plataforma não suportada. O banco de dados só funciona em '
    'plataformas nativas (Windows/Android/iOS/macOS/Linux) ou Web (WASM).',
  );
}
