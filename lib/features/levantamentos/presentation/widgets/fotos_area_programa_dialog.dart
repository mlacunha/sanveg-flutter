import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../providers/inspecao_fotos_provider.dart';

class FotosAreaProgramaDialog extends ConsumerWidget {
  final String areaProgramaId;
  final String programaNome;

  const FotosAreaProgramaDialog({
    super.key,
    required this.areaProgramaId,
    required this.programaNome,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fotosState = ref.watch(inspecaoFotosProvider(areaProgramaId));
    final notifier = ref.read(inspecaoFotosProvider(areaProgramaId).notifier);

    return AlertDialog(
      title: Text('Fotos: $programaNome'),
      content: SizedBox(
        width: double.maxFinite,
        height: 400,
        child: fotosState.when(
          data: (fotos) {
            if (fotos.isEmpty) {
              return const Center(
                child: Text('Nenhuma foto registrada para este programa.'),
              );
            }

            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: fotos.length,
              itemBuilder: (context, index) {
                final foto = fotos[index];
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(foto.arquivoPath),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: CircleAvatar(
                        backgroundColor: Colors.white70,
                        radius: 16,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                          onPressed: () {
                            _confirmarExclusao(context, () {
                              notifier.removerFoto(foto.id);
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, st) => Center(child: Text('Erro: $err')),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () => _capturarFoto(context, notifier, ImageSource.camera),
          icon: const Icon(Icons.camera_alt),
          label: const Text('Câmera'),
        ),
        TextButton.icon(
          onPressed: () => _capturarFoto(context, notifier, ImageSource.gallery),
          icon: const Icon(Icons.photo_library),
          label: const Text('Galeria'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Fechar'),
        ),
      ],
    );
  }

  Future<void> _capturarFoto(
      BuildContext context, InspecaoFotosNotifier notifier, ImageSource source) async {
    final picker = ImagePicker();
    try {
      final xFile = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (xFile != null) {
        // Option to add descriptions could be added here before saving
        await notifier.adicionarFoto(xFile);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao buscar foto: $e')),
        );
      }
    }
  }

  Future<void> _confirmarExclusao(BuildContext context, VoidCallback onConfirm) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir foto'),
        content: const Text('Tem certeza que deseja apagar esta foto?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Excluir', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      onConfirm();
    }
  }
}
