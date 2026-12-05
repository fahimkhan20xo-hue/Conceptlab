import 'package:flutter/material.dart';
import '../../core/models/concept_model.dart';
import '../../core/theme/app_colors.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  void _openConcept(BuildContext context, Concept concept) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (ctx) => ConceptDetailsPage(concept: concept)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      appBar: AppBar(
        backgroundColor: C.bg,
        elevation: 0,
        title: const Text('Explore', style: TextStyle(color: C.white, fontWeight: FontWeight.bold)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: sampleConcepts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final concept = sampleConcepts[index];
          return InkWell(
            onTap: () => _openConcept(context, concept),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: C.panel,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: C.line),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: concept.color.withValues(alpha: .15), shape: BoxShape.circle),
                    child: Icon(concept.icon, color: concept.color, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(concept.category.toUpperCase(), style: TextStyle(color: concept.color, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        const SizedBox(height: 4),
                        Text(concept.title, style: const TextStyle(color: C.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(concept.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: C.muted, fontSize: 12)),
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

// 📌 কার্ডে ক্লিক করলে যে পেজটা খুলবে
class ConceptDetailsPage extends StatelessWidget {
  final Concept concept;
  const ConceptDetailsPage({super.key, required this.concept});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      appBar: AppBar(
        backgroundColor: C.bg,
        iconTheme: const IconThemeData(color: C.white),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: concept.color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Text(concept.category.toUpperCase(), style: TextStyle(color: concept.color, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: C.blue.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Text(concept.difficulty, style: const TextStyle(color: C.cyan, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(concept.title, style: const TextStyle(color: C.white, fontSize: 32, fontWeight: FontWeight.bold, height: 1.2)),
            const SizedBox(height: 20),
            Text(concept.description, style: const TextStyle(color: C.muted, fontSize: 16, height: 1.6)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('AI Tutor & Full Module Coming Soon!')),
                  );
                },
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Start Learning', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: FilledButton.styleFrom(
                  backgroundColor: C.blue,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
