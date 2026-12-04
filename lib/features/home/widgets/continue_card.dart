import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/concept_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../learn/progress_provider.dart';

class ContinueCard extends ConsumerWidget {
  final VoidCallback onTap;
  const ContinueCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // এখানে আমরা Gravity & Motion কনসেপ্টটা দেখাচ্ছি
    const concept = sampleConcepts[3]; // Gravity & Motion
    final progress = ref.watch(progressProvider)[concept.id] ?? 0.0;

    return Material(
      color: C.panel,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: C.line),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 76, height: 76,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        begin: Alignment.bottomLeft, end: Alignment.topRight,
                        colors: [concept.color.withValues(alpha: .5), C.panel],
                      ),
                    ),
                    child: Icon(concept.icon, color: C.cyan, size: 40),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(concept.category.toUpperCase(), style: const TextStyle(color: C.cyan, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                        const SizedBox(height: 5),
                        Text(concept.title, style: const TextStyle(color: C.white, fontSize: 15, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(8)),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 5,
                            backgroundColor: C.line,
                            valueColor: const AlwaysStoppedAnimation(C.blue),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('${(progress * 100).round()}% completed', style: const TextStyle(color: C.muted, fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // আসল প্রোগ্রেস আপডেট বাটন
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    final nextValue = (progress + 0.2).clamp(0.0, 1.0);
                    ref.read(progressProvider.notifier).updateProgress(concept.id, nextValue);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Lesson progress updated!'), backgroundColor: C.panel2),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: C.blue),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(progress >= 1.0 ? 'Completed!' : 'Mark Progress', style: const TextStyle(color: C.cyan)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
