import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class LabPage extends StatefulWidget {
  const LabPage({super.key});

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  double _gravity = 9.8;
  double _ballY = 0.0; // 0 থেকে 1.0 (1.0 মানে মাটিতে)
  bool _isDropping = false;

  void _startDrop() async {
    if (_ballY >= 0.95) {
      setState(() => _ballY = 0.0); // আবার উপরে তুলে দেবে
    }
    
    setState(() => _isDropping = true);

    while (_ballY < 1.0 && _isDropping) {
      await Future.delayed(const Duration(milliseconds: 20));
      if (!mounted) return;
      setState(() {
        // মাধ্যাকর্ষণের গতি অনুযায়ী বল নিচে পড়বে
        _ballY += (_gravity / 400);
        if (_ballY > 1.0) _ballY = 1.0;
      });
    }
    setState(() => _isDropping = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      appBar: AppBar(
        backgroundColor: C.bg,
        title: const Text('Virtual Lab', style: TextStyle(color: C.white, fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('Drag the ball to the top, then let go!', style: TextStyle(color: C.muted, fontSize: 13)),
            const SizedBox(height: 20),
            // 🎯 ড্র্যাগ এরিয়া
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: C.panel,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: C.line),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final maxHeight = constraints.maxHeight - 60;
                  
                  return Stack(
                    children: [
                      Positioned(
                        top: 16, left: 16,
                        child: Text('Gravity: ${_gravity.toStringAsFixed(1)} m/s²', style: const TextStyle(color: C.cyan, fontWeight: FontWeight.bold)),
                      ),
                      // 🟢 বল (Drag করা যাবে)
                      Positioned(
                        bottom: 20 + (_ballY * maxHeight),
                        left: (constraints.maxWidth / 2) - 25,
                        child: GestureDetector(
                          onVerticalDragUpdate: _isDropping ? null : (details) {
                            setState(() {
                              // স্ক্রিনে টানলে বলের অবস্থান পরিবর্তন হবে
                              _ballY -= details.delta.dy / maxHeight;
                              _ballY = _ballY.clamp(0.0, 1.0);
                            });
                          },
                          onVerticalDragEnd: _isDropping ? null : (_) => _startDrop(),
                          child: Container(
                            width: 50, height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: C.cyan,
                              boxShadow: [BoxShadow(color: C.cyan.withValues(alpha: .5), blurRadius: 20)],
                            ),
                            child: const Icon(Icons.drag_handle, color: C.white),
                          ),
                        ),
                      ),
                      // মাটি
                      Positioned(
                        bottom: 0, left: 0, right: 0,
                        child: Container(
                          height: 15,
                          decoration: BoxDecoration(
                            color: C.line,
                            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              ),
            ),
            const SizedBox(height: 30),
            
            // স্লাইডার
            Row(
              children: [
                const Icon(Icons.arrow_downward, color: C.cyan, size: 20),
                Expanded(
                  child: Slider(
                    value: _gravity,
                    min: 1.6, max: 24.8,
                    activeColor: C.blue,
                    inactiveColor: C.line,
                    onChanged: (val) => setState(() => _gravity = val),
                  ),
                ),
                const Icon(Icons.arrow_upward, color: C.cyan, size: 20),
              ],
            ),
            const Text('Adjust Gravity (Low to High)', style: TextStyle(color: C.muted, fontSize: 11)),
            
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isDropping ? null : _startDrop,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Drop Object', style: TextStyle(fontSize: 16)),
                style: FilledButton.styleFrom(
                  backgroundColor: C.blue,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
