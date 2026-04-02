/// Factory de conexão universal para o AppDatabase.
///
/// O compilador Dart seleciona automaticamente a implementação correta:
///   - Plataformas nativas (Windows/Android/iOS/macOS/Linux) → [native.dart]
///   - Web/PWA (WASM) → [web.dart]
///   - Outras → [unsupported.dart] (lança UnsupportedError)
library;

export 'unsupported.dart'
    if (dart.library.ffi) 'native.dart'
    if (dart.library.html) 'web.dart';
