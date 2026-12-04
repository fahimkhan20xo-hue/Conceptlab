import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressState {
  final String subject;
  final String topic;
  final double value;
  const ProgressState({required this.subject, required this.topic, required this.value});

  ProgressState copyWith({double? value}) => ProgressState(
        subject: subject,
        topic: topic,
        value: value ?? this.value,
      );
}

// SharedPreferences এর জন্য গ্লোবাল প্রোভাইডার
final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPrefsProvider must be overridden in main.dart');
});

class ProgressNotifier extends StateNotifier<ProgressState> {
  final SharedPreferences prefs;

  ProgressNotifier(this.prefs)
      : super(ProgressState(
          subject: 'PHYSICS  /  FUNDAMENTALS',
          topic: 'Gravity & Motion',
          value: prefs.getDouble('gravity_progress') ?? 0.7,
        ));

  void update(double newValue) {
    final clamped = newValue.clamp(0.0, 1.0);
    state = state.copyWith(value: clamped);
    prefs.setDouble('gravity_progress', clamped);
  }
}

final progressProvider = StateNotifierProvider<ProgressNotifier, ProgressState>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  return ProgressNotifier(prefs);
});
