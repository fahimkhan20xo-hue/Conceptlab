import 'package:flutter/material.dart';
import '../../core/models/concept_model.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  void _showConceptDetails(BuildContext context, Concept concept) {
    showModalBottomSheet(
      context: context,
      backgroundColor: C.panel,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(concept.category.toUpperCase(), style: TextStyle(color: concept.color, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: C.blue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                  child: Text(concept.difficulty, style: const TextStyle(color: C.cyan, fontSize: 10)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(concept.title, style: const TextStyle(color: C.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text(concept.description, style: const TextStyle(color: C.muted, fontSize: 14, height: 1.5)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(ctx),
                style: FilledButton.styleFrom(backgroundColor: C.blue, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Start Learning', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      eyebrow: 'EXPLORE',
      title: 'The universe, indexed.',
      subtitle: 'Browse every concept, subject, and discovery.',
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: sampleConcepts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final concept = sampleConcepts[index];
          return InkWell(
            onTap: () => _showConceptDetails(context, concept),
            borderRadius: BorderRadius.circular(16),
            child: Container(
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
                    decoration: BoxDecoration(color: concept.color.withValues(alpha: .15), shape: BoxShape.circle),
                    child: Icon(concept.icon, color: concept.color, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(concept.category, style: const TextStyle(color: C.muted, fontSize: 10, letterSpacing: 1)),
                        const SizedBox(height: 4),
                        Text(concept.title, style: const TextStyle(color: C.white, fontSize: 16, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: C.muted, size: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
