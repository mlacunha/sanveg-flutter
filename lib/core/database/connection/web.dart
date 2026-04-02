/// Conexão Web via WASM + IndexedDB para PWA Offline-First.
///
/// Requer os seguintes arquivos estáticos em /web/:
///   - sqlite3.wasm   (baixe de: https://github.com/simolus3/sqlite3.dart/releases)
///   - drift_worker.js (gerado pelo drift_dev, ou baixe do repositório do drift)
///
/// O banco é persistido automaticamente no IndexedDB do navegador.
library;

import 'package:sanveg_flutter/core/utils/logger.dart';
import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

DatabaseConnection openConnection() {
  return DatabaseConnection.delayed(Future(() async {
    final db = await WasmDatabase.open(
      databaseName: 'sanveg_db',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );

    if (db.missingFeatures.isNotEmpty) {
      // Loga features que o browser não suporta (ex: SharedArrayBuffer)
      // mas continua normalmente — o drift usa fallback automático.
      debugPrintWasmUnsupported(db.missingFeatures);
    }

    return db.resolvedExecutor;
  }));
}

/// Imprime no console as features ausentes sem quebrar o app.
void debugPrintWasmUnsupported(Set<MissingBrowserFeature> features) {
  for (final f in features) {
    // ignore: avoid_print
    AppLogger.info('[SVEGPA/DB] Feature WASM não disponível: $f');
  }
}
