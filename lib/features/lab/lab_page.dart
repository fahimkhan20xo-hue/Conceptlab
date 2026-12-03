import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';

class LabPage extends StatelessWidget {
  const LabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      eyebrow: 'LAB',
      title: 'Test an idea.',
      subtitle: 'Interactive experiments coming soon.',
      child: Column(
        children: [
          _buildLabTile('Gravity Simulator', 'Drop objects and measure acceleration.', Icons.south),
          const SizedBox(height: 12),
          _buildLabTile('Wave Interference', 'Combine light waves to see patterns.', Icons.waves),
        ],
      ),
    );
  }

  Widget _buildLabTile(String title, String desc, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: C.panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: C.line)),
      child: Row(
        children: [
          Icon(icon, color: C.cyan, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: C.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: C.muted, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
