import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';

Future<void> checkForAppUpdates(BuildContext context) async {
  try {
    final response = await http.get(
      Uri.parse('https://api.github.com/repos/fahimkhan20xo-hue/Conceptlab/releases/latest'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final latestVersion = (data['tag_name'] ?? '').toString().replaceAll('v', '');
      
      const currentVersion = '0.1.2'; 
      
      final prefs = await SharedPreferences.getInstance();
      final isDismissed = prefs.getBool('update_dismissed_$latestVersion') ?? false;

      if (latestVersion.isNotEmpty && latestVersion != currentVersion && !isDismissed) {
        if (!context.mounted) return;
        
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            backgroundColor: C.panel,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Row(
              children: [
                Icon(Icons.system_update_rounded, color: C.cyan),
                SizedBox(width: 10),
                Text('New Update!', style: TextStyle(color: C.white, fontWeight: FontWeight.bold)),
              ],
            ),
            content: Text(
              'Version $latestVersion is available. Update now to get the latest features!',
              style: const TextStyle(color: C.muted),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await prefs.setBool('update_dismissed_$latestVersion', true);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Later', style: TextStyle(color: C.muted)),
              ),
              FilledButton(
                onPressed: () {
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                style: FilledButton.styleFrom(backgroundColor: C.blue),
                child: const Text('Update'),
              ),
            ],
          ),
        );
      }
    }
  } catch (e) {
    // ❌ কোনো এরর মেসেজ আর দেখাবে না, শুধু লগে থাকবে
    debugPrint('Update check failed: $e');
  }
}
