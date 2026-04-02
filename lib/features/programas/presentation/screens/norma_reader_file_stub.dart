// Stub da plataforma Web — sem acesso a sistema de arquivos.
import 'package:flutter/material.dart';

bool fileExists(String path) => false;

Future<void> deleteFile(String path) async {}

Widget nativePdfViewer(String filePath) {
  return const SizedBox.shrink(); // Nunca chamado na Web (kIsWeb guard)
}
