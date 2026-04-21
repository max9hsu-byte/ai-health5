import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class StatChip extends StatelessWidget {
  final String label;
  final String value;
  final String tone;
  const StatChip({
    super.key,
    required this.label,
    required this.value,
    required this.tone,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (tone) {
      case 'high':
        bg = const Color(0xFFFEE2E2);
        fg = AppTheme.danger;
        break;
      case 'mid':
        bg = const Color(0xFFFEF3C7);
        fg = AppTheme.warn;
        break;
      default:
        bg = const Color(0xFFDCFCE7);
        fg = AppTheme.mint;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: fg)),
        ],
      ),
    );
  }
}
