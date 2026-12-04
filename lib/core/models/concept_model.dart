import 'package:flutter/material.dart';

class Concept {
  final String id;
  final String title;
  final String category;
  final String description;
  final IconData icon;
  final Color color;
  final String difficulty; // Beginner, Intermediate, Advanced

  const Concept({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
    required this.difficulty,
  });
}

// আপাতত ডামি ডেটা, ভবিষ্যতে এখানে API বা ডেটাবেস থেকে ডেটা আসবে
const List<Concept> sampleConcepts = [
  Concept(
    id: 'c1',
    title: 'Black Holes',
    category: 'Astrophysics',
    description: 'A region of spacetime where gravity is so strong that nothing, not even light, can escape it.',
    icon: Icons.blur_on,
    color: Color(0xFFB39BFF),
    difficulty: 'Advanced',
  ),
  Concept(
    id: 'c2',
    title: 'Quantum Entanglement',
    category: 'Physics',
    description: 'When particles become linked, the state of one instantly influences the other, no matter the distance.',
    icon: Icons.grain,
    color: Color(0xFF65D5FF),
    difficulty: 'Expert',
  ),
  Concept(
    id: 'c3',
    title: 'CRISPR Gene Editing',
    category: 'Biology',
    description: 'A technology that acts as a precise pair of molecular scissors to edit DNA sequences.',
    icon: Icons.biotech,
    color: Color(0xFF42DDB1),
    difficulty: 'Intermediate',
  ),
  Concept(
    id: 'c4',
    title: 'Gravity & Motion',
    category: 'Physics',
    description: 'The fundamental force that attracts objects with mass towards one another.',
    icon: Icons.sports_baseball,
    color: Color(0xFF1684FF),
    difficulty: 'Beginner',
  ),
];
