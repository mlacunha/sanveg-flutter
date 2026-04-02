import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/database/app_database.dart';

class NormaViewScreen extends StatelessWidget {
  final NormaEntity norma;

  const NormaViewScreen({super.key, required this.norma});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('${norma.numero}/${norma.ano}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/programas/normas'),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE5E7EB), height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabeçalho do documento
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF14349A).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF14349A).withValues(alpha: 0.15)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.receipt_long, color: Color(0xFF14349A), size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${norma.numero}/${norma.ano}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xFF14349A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    norma.descricao,
                    style: const TextStyle(color: Color(0xFF4B5563), fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Texto integral
            if (norma.textoIntegral != null && norma.textoIntegral!.isNotEmpty) ...[
              const Text(
                'Texto Integral',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              Container(height: 2, color: const Color(0xFFE5E7EB)),
              const SizedBox(height: 16),
              SelectableText(
                norma.textoIntegral!,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF374151),
                  height: 1.7,
                ),
              ),
            ] else
              Center(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Icon(Icons.wifi_off_rounded, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'Texto não disponível offline.',
                      style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Acesse pelo link externo com conexão à internet.',
                      style: TextStyle(fontSize: 13, color: Colors.grey[400]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
