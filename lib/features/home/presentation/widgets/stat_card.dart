import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final Color highlightColor;
  final bool isLargeNumber;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.highlightColor = const Color(0xFF6B7280), // Default Dark Gray
    this.isLargeNumber = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04), // Sombra hiper leve baseada no React
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Força a Coluna a usar o tamanho mínimo
        children: [
          // Icon Box
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFF3F4F6), // light grey background inside circle
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: highlightColor,
              size: 20,
            ),
          ),
          // REMOVIDO: Spacer() que causava o Unbounded Flex Error
          const SizedBox(height: 24),
          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          // Value
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: isLargeNumber ? highlightColor : const Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }
}
