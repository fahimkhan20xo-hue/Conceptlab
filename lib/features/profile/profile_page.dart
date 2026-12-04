import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';
import '../learn/progress_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressMap = ref.watch(progressProvider);
    
    // কতগুলো লেসন সম্পূর্ণ হয়েছে তা হিসাব
    final completedLessons = progressMap.values.where((p) => p >= 1.0).length;
    final totalStarted = progressMap.entries.where((e) => e.value > 0).length;

    return PageShell(
      eyebrow: 'PROFILE',
      title: 'Your Journey.',
      subtitle: 'Track your progress and achievements.',
      child: Column(
        children: [
          // প্রোফাইল অ্যাভাটার
          const CircleAvatar(
            radius: 40,
            backgroundColor: C.panel2,
            child: Icon(Icons.person, color: C.cyan, size: 40),
          ),
          const SizedBox(height: 16),
          const Text('Curious Explorer', style: TextStyle(color: C.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),

          // স্ট্যাটস কার্ড
          Row(
            children: [
              _buildStatCard('Lessons Started', totalStarted.toString(), Icons.play_circle_outline),
              const SizedBox(width: 12),
              _buildStatCard('Lessons Mastered', completedLessons.toString(), Icons.check_circle_outline),
            ],
          ),
          const SizedBox(height: 30),

          // সেটিংস লিস্ট
          Container(
            decoration: BoxDecoration(
              color: C.panel,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: C.line),
            ),
            child: ListTile(
              leading: const Icon(Icons.info_outline, color: C.cyan),
              title: const Text('About ConceptLab', style: TextStyle(color: C.white)),
              subtitle: const Text('Version 0.1.1', style: TextStyle(color: C.muted, fontSize: 12)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: C.muted),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ConceptLab: Understand, Experiment, Discover.')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: C.panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: C.line),
        ),
        child: Column(
          children: [
            Icon(icon, color: C.cyan, size: 28),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(color: C.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(color: C.muted, fontSize: 11), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
