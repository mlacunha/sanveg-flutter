import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/database_provider.dart';
import '../../data/repositories/normas_repository.dart';
import 'norma_reader_file_stub.dart'
    if (dart.library.io) 'norma_reader_file_native.dart';

/// Tela de leitura interna — suporta PDF (Syncfusion) e texto HTML extraído
class NormaReaderScreen extends ConsumerStatefulWidget {
  final NormaEntity norma;

  const NormaReaderScreen({super.key, required this.norma});

  @override
  ConsumerState<NormaReaderScreen> createState() => _NormaReaderScreenState();
}

class _NormaReaderScreenState extends ConsumerState<NormaReaderScreen> {
  double _fontSize = 16.0;
  late _ContentType _type;
  late String? _filePath;
  late String? _textContent;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _parseContent(widget.norma.textoIntegral);
  }

  void _parseContent(String? raw) {
    if (raw != null && raw.startsWith('FILE:')) {
      _filePath = raw.substring(5);
      _textContent = null;
      _type = (!kIsWeb && fileExists(_filePath!)) ? _ContentType.pdf : _ContentType.empty;
    } else if (raw != null && raw.isNotEmpty) {
      _filePath = null;
      _textContent = raw;
      _type = _ContentType.text;
    } else {
      _filePath = null;
      _textContent = null;
      _type = _ContentType.empty;
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  /// Apaga o arquivo antigo, baixa a nova versão e atualiza o estado
  Future<void> _atualizarDocumento() async {
    final norma = widget.norma;
    setState(() => _isUpdating = true);

    // Guarda o caminho antigo antes do download (para rollback)
    final oldPath = _filePath;

    try {
      // Apaga arquivo antigo do disco se existir (apenas em plataformas nativas)
      if (!kIsWeb && oldPath != null && fileExists(oldPath)) {
        await deleteFile(oldPath);
      }

      final repo = ref.read(normasRepositoryProvider);

      // Baixa novo arquivo
      await repo.downloadNormaContent(norma.id);

      // Limpa o flag no banco
      await repo.resetUpdateFlag(norma.id, novaData: DateTime.now());

      // Recarrega a norma do banco para atualizar o caminho
      if (mounted) {
        // Busca o novo textoIntegral no banco após download
        // A lista irá se atualizar via Stream; aqui apenas refletimos na UI local
        final snack = ScaffoldMessenger.of(context);

        // Lê o valor atualizado do banco para o reader
        final db = ref.read(databaseProvider);
        final updated = await (db.select(db.normas)
              ..where((t) => t.id.equals(norma.id)))
            .getSingleOrNull();

        if (updated != null && mounted) {
          setState(() {
            _parseContent(updated.textoIntegral);
            _isUpdating = false;
          });
          snack.showSnackBar(const SnackBar(
            content: Row(children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Documento atualizado com sucesso!'),
            ]),
            backgroundColor: Color(0xFF16A34A),
          ));
        }
      }
    } catch (e) {
      if (mounted) {
        // Restaura o arquivo antigo na UI se ainda existir (apenas nativo)
        if (!kIsWeb && oldPath != null && fileExists(oldPath)) {
          setState(() {
            _parseContent('FILE:$oldPath');
            _isUpdating = false;
          });
        } else {
          setState(() => _isUpdating = false);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Falha ao atualizar. Mantendo versão anterior para uso offline.\nErro: $e'),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  void _mostrarConfirmacaoAtualizacao() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.update, color: Color(0xFF14349A)),
            SizedBox(width: 8),
            Text('Atualizar Documento', style: TextStyle(fontSize: 16)),
          ],
        ),
        content: const Text(
          'Uma nova versão foi publicada. Deseja baixar a versão mais recente?\n\n'
          'O documento atual será substituído.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(ctx).pop();
              _atualizarDocumento();
            },
            icon: const Icon(Icons.download, size: 16),
            label: const Text('Atualizar agora'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF14349A),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final norma = widget.norma;
    final hasUrl = norma.urlDocumento != null && norma.urlDocumento!.isNotEmpty;
    final hasOffline = _type != _ContentType.empty;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF8F0),
        foregroundColor: const Color(0xFF3D2B1F),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${norma.numero}/${norma.ano}',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF3D2B1F)),
            ),
            Text(
              _isUpdating
                  ? 'Atualizando...'
                  : _type == _ContentType.pdf
                      ? 'PDF offline'
                      : _type == _ContentType.text
                          ? 'Texto offline'
                          : 'Sem conteúdo offline',
              style: TextStyle(
                fontSize: 11,
                color: _isUpdating
                    ? const Color(0xFF6B7280)
                    : hasOffline
                        ? const Color(0xFF16A34A)
                        : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/programas/normas'),
        ),
        actions: [
          // Botão de atualizar — visível quando há nova versão disponível
          if (norma.needsUpdate && hasOffline && !_isUpdating)
            IconButton(
              icon: const Icon(Icons.update, color: Color(0xFFF59E0B)),
              tooltip: 'Atualizar para nova versão',
              onPressed: _mostrarConfirmacaoAtualizacao,
            ),
          // Controles de fonte (apenas no modo texto)
          if (_type == _ContentType.text && !_isUpdating) ...[
            IconButton(
              icon: const Icon(Icons.text_decrease, size: 20),
              tooltip: 'Diminuir fonte',
              onPressed: () =>
                  setState(() => _fontSize = (_fontSize - 1).clamp(12.0, 24.0)),
            ),
            IconButton(
              icon: const Icon(Icons.text_increase, size: 20),
              tooltip: 'Aumentar fonte',
              onPressed: () =>
                  setState(() => _fontSize = (_fontSize + 1).clamp(12.0, 24.0)),
            ),
          ],
          if (hasUrl)
            IconButton(
              icon: const Icon(Icons.open_in_browser, size: 20),
              tooltip: 'Ver no site oficial',
              onPressed: () => _openUrl(norma.urlDocumento!),
            ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(_isUpdating ? 3 : 1),
          child: _isUpdating
              ? const LinearProgressIndicator(
                  color: Color(0xFF14349A),
                  backgroundColor: Color(0xFFE5E7EB),
                )
              : Container(color: const Color(0xFFE5D9C8), height: 1),
        ),
      ),
      body: switch (_type) {
        _ContentType.pdf => _PdfViewer(filePath: _filePath!),
        _ContentType.text => _TextReader(
            text: _textContent!,
            fontSize: _fontSize,
            norma: norma,
          ),
        _ContentType.empty => _EmptyContent(
            norma: norma,
            onOpenUrl: hasUrl ? () => _openUrl(norma.urlDocumento!) : null,
          ),
      },
    );
  }
}

enum _ContentType { pdf, text, empty }

/// Verifica se o arquivo existe.
/// Implementação vem do import condicional (stub para web, nativo para desktop).
// _fileExists e _deleteFile são definidos nos arquivos condicionais importados acima.

// ---------------------------------------------------------------------------
// Visualizador de PDF usando Syncfusion (apenas nativo)
// ---------------------------------------------------------------------------
class _PdfViewer extends StatelessWidget {
  final String filePath;
  const _PdfViewer({required this.filePath});

  @override
  Widget build(BuildContext context) {
    // Na Web, o viewer de PDF nativo não está disponível
    if (kIsWeb) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.picture_as_pdf_outlined, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'Visualização de PDF offline não disponível no navegador.\n'
                'Use o botão "Ver no Site Oficial" para acessar o documento.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF4B5563)),
              ),
            ],
          ),
        ),
      );
    }
    return nativePdfViewer(filePath);
  }
}

// ---------------------------------------------------------------------------
// Leitor de texto — estilo Kindle
// ---------------------------------------------------------------------------
class _TextReader extends StatelessWidget {
  final String text;
  final double fontSize;
  final NormaEntity norma;

  const _TextReader(
      {required this.text, required this.fontSize, required this.norma});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E8D8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFD9C8A8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${norma.numero}/${norma.ano}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: fontSize + 2,
                        color: const Color(0xFF3D2B1F),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      norma.descricao,
                      style: TextStyle(
                        fontSize: fontSize - 2,
                        color: const Color(0xFF6B5744),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Divider(color: Color(0xFFD9C8A8)),
              const SizedBox(height: 24),
              SelectableText(
                text,
                style: TextStyle(
                  fontSize: fontSize,
                  color: const Color(0xFF2D1F14),
                  height: 1.8,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Estado vazio — sem conteúdo offline
// ---------------------------------------------------------------------------
class _EmptyContent extends StatelessWidget {
  final NormaEntity norma;
  final VoidCallback? onOpenUrl;

  const _EmptyContent({required this.norma, this.onOpenUrl});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 20,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_download_outlined, size: 64, color: Colors.grey[300]),
              const SizedBox(height: 20),
              Text(
                '${norma.numero}/${norma.ano}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF1F2937)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Conteúdo não disponível offline.',
                style: TextStyle(fontSize: 15, color: Color(0xFF4B5563)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                norma.urlDocumento != null
                    ? 'Use o botão "Baixar" na lista para salvar o PDF desta norma.'
                    : 'Esta norma não possui URL cadastrada.',
                style: const TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
                textAlign: TextAlign.center,
              ),
              if (onOpenUrl != null) ...[
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: onOpenUrl,
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text('Ver no site oficial'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF14349A),
                    side: const BorderSide(color: Color(0xFF14349A)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
