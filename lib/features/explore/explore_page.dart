import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      eyebrow: 'EXPLORE',
      title: 'The universe, indexed.',
      subtitle: 'Browse every concept, subject, and discovery.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildExploreCard('Black Holes', 'Astrophysics', Icons.blur_on, C.violet),
          const SizedBox(height: 12),
          _buildExploreCard('Quantum Entanglement', 'Physics', Icons.grain, C.cyan),
          const SizedBox(height: 12),
          _buildExploreCard('CRISPR Gene Editing', 'Biology', Icons.biotech, C.mint),
        ],
      ),
    );
  }

  Widget _buildExploreCard(String title, String category, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.line),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withValues(alpha: .15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category, style: const TextStyle(color: C.muted, fontSize: 10, letterSpacing: 1)),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(color: C.white, fontSize: 16, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: C.muted, size: 16),
        ],
      ),
    );
  }
}
