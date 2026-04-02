// Implementação nativa — usa dart:io para verificar arquivos.
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

bool fileExists(String path) {
  return File(path).existsSync();
}

Future<void> deleteFile(String path) async {
  final f = File(path);
  if (await f.exists()) {
    await f.delete();
  }
}

Widget nativePdfViewer(String filePath) {
  return SfPdfViewer.file(
    File(filePath),
    enableDoubleTapZooming: true,
    canShowScrollHead: true,
    canShowScrollStatus: true,
  );
}
