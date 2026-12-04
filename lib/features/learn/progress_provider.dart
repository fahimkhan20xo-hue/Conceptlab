import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPrefsProvider must be overridden in main.dart');
});

// লেসনের রিয়েল প্রোগ্রেস ম্যানেজার
class LessonProgressNotifier extends StateNotifier<Map<String, double>> {
  final SharedPreferences prefs;

  LessonProgressNotifier(this.prefs) : super({}) {
    _loadProgress();
  }

  void _loadProgress() {
    final keys = prefs.getKeys().where((k) => k.startsWith('progress_'));
    final Map<String, double> loaded = {};
    for (var key in keys) {
      loaded[key.replaceFirst('progress_', '')] = prefs.getDouble(key) ?? 0.0;
    }
    state = loaded;
  }

  void updateProgress(String conceptId, double newValue) {
    final clamped = newValue.clamp(0.0, 1.0);
    prefs.setDouble('progress_$conceptId', clamped);
    
    // State আপডেট
    final newState = Map<String, double>.from(state);
    newState[conceptId] = clamped;
    state = newState;
  }

  double getProgress(String conceptId) => state[conceptId] ?? 0.0;
}

final progressProvider = StateNotifierProvider<LessonProgressNotifier, Map<String, double>>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  return LessonProgressNotifier(prefs);
});
