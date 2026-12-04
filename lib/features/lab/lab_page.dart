import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/page_shell.dart';

class LabPage extends StatefulWidget {
  const LabPage({super.key});

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  double _gravity = 9.8; // পৃথিবীর মাধ্যাকর্ষণ
  double _ballY = 0.0; // বলের অবস্থান (0 থেকে 1)
  bool _isDropping = false;

  void _startSimulation() async {
    setState(() {
      _isDropping = true;
      _ballY = 0.0;
    });

    // একটি সিম্পল ফিজিক্স সিমুলেশন (বল নিচে পড়ছে)
    while (_isDropping && _ballY < 1.0) {
      await Future.delayed(const Duration(milliseconds: 30));
      if (!mounted) return;
      setState(() {
        // যত বেশি গ্র্যাভিটি, তত দ্রুত পড়বে
        _ballY += (_gravity / 500); 
      });
    }

    if (mounted) {
      setState(() {
        _ballY = 1.0;
        _isDropping = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      eyebrow: 'LAB',
      title: 'Test an idea.',
      subtitle: 'Adjust variables and observe the outcome.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // সিমুলেশন এরিয়া
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: C.panel,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: C.line),
            ),
            child: Stack(
              children: [
                // স্থলভাগ (Ground)
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    height: 10,
                    decoration: const BoxDecoration(
                      color: C.line,
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                    ),
                  ),
                ),
                // বল (Ball)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 50),
                  curve: Curves.linear,
                  bottom: 10 + (_ballY * 220), // বলের উচ্চতা
                  left: MediaQuery.of(context).size.width / 2 - 50,
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: C.cyan,
                      boxShadow: [
                        BoxShadow(color: C.cyan.withValues(alpha: 0.5), blurRadius: 15)
                      ],
                    ),
                  ),
                ),
                // ইনফো টেক্সট
                Positioned(
                  top: 16, left: 16,
                  child: Text(
                    'Gravity: ${_gravity.toStringAsFixed(1)} m/s²',
                    style: const TextStyle(color: C.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // কন্ট্রোল স্লাইডার
          const Text('Adjust Gravity', style: TextStyle(color: C.white, fontSize: 14)),
          Slider(
            value: _gravity,
            min: 1.6, // চাঁদের মাধ্যাকর্ষণ
            max: 24.8, // বৃহস্পতির মাধ্যাকর্ষণ
            activeColor: C.blue,
            inactiveColor: C.line,
            onChanged: (value) {
              setState(() => _gravity = value);
            },
          ),
          
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isDropping ? null : _startSimulation,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Drop Object'),
              style: FilledButton.styleFrom(
                backgroundColor: C.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
