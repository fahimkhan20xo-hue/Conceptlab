import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

void showDailyDiscovery(BuildContext context) {
  // দিনের সংখ্যা অনুযায়ী ফ্যাক্ট পরিবর্তন হবে (Day of the year)
  final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
  
  final facts = [
    {
      'title': 'WHY SUNSETS LOOK ORANGE',
      'desc': 'Sunlight contains many colours. At sunset, light travels through more of Earth’s atmosphere. Shorter blue wavelengths are scattered away more strongly, so more red and orange light reaches your eyes directly.',
      'icon': Icons.wb_twilight_rounded,
    },
    {
      'title': 'THE SPEED OF LIGHT',
      'desc': 'Light travels at exactly 299,792,458 metres per second. At this speed, you could travel around the Earth 7.5 times in just one second!',
      'icon': Icons.speed_rounded,
    },
    {
      'title': 'WHY THE SKY IS BLUE',
      'desc': 'When sunlight reaches Earth\'s atmosphere, it is scattered in all directions by the gases and particles in the air. Blue light is scattered more than other colours because it travels as shorter, smaller waves.',
      'icon': Icons.cloud_rounded,
    },
    {
      'title': 'THE POWER OF ATOMS',
      'desc': 'There are roughly 10^80 atoms in the observable universe. If you lined them up, they would stretch for billions of light-years.',
      'icon': Icons.bubble_chart_rounded,
    },
  ];

  // দিনের ভিত্তিতে ফ্যাক্ট সিলেক্ট করা
  final todayFact = facts[dayOfYear % facts.length];

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: C.panel,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(todayFact['icon'] as IconData, color: C.cyan, size: 34),
          const SizedBox(height: 14),
          Text(todayFact['title'] as String, style: const TextStyle(color: C.cyan, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.4)),
          const SizedBox(height: 10),
          Text(todayFact['desc'] as String, style: const TextStyle(color: C.white, fontSize: 14, height: 1.55)),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(backgroundColor: C.blue),
              child: const Text('Got it'),
            ),
          ),
        ],
      ),
    ),
  );
}
