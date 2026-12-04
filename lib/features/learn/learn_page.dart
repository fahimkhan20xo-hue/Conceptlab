import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/concept_model.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';
import 'progress_provider.dart';

class LearnPage extends ConsumerWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressMap = ref.watch(progressProvider);

    return PageShell(
      eyebrow: 'LEARN',
      title: 'Your Learning Paths.',
      subtitle: 'Continue where you left off or start something new.',
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: sampleConcepts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final concept = sampleConcepts[index];
          final progress = progressMap[concept.id] ?? 0.0;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: C.panel,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: C.line),
            ),
            child: Row(
              children: [
                Icon(concept.icon, color: concept.color, size: 30),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(concept.title, style: const TextStyle(color: C.white, fontSize: 15, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        backgroundColor: C.line,
                        valueColor: AlwaysStoppedAnimation(concept.color),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      const SizedBox(height: 6),
                      Text('${(progress * 100).round()}% completed', style: const TextStyle(color: C.muted, fontSize: 10)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
