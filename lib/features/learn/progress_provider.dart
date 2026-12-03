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

class ProgressNotifier extends StateNotifier<ProgressState> {
  final SharedPreferences prefs;

  ProgressNotifier(this.prefs)
      : super(ProgressState(
          subject: 'PHYSICS  /  FUNDAMENTALS',
          topic: 'Gravity & Motion',
          value: prefs.getDouble('gravity_progress') ?? 0.7, // ডিফল্ট ৭০%
        ));

  void update(double newValue) {
    final clamped = newValue.clamp(0.0, 1.0);
    state = state.copyWith(value: clamped);
    prefs.setDouble('gravity_progress', clamped); // মোবাইলে সেভ হয়ে থাকবে
  }
}

// SharedPreferences কে লোড করার জন্য FutureProvider
final sharedPrefsProvider = FutureProvider<SharedPreferences>((ref) async {
  return await SharedPreferences.getInstance();
});

final progressProvider = StateNotifierProvider<ProgressNotifier, ProgressState>((ref) {
  final prefs = ref.watch(sharedPrefsProvider).value ?? throw UnimplementedError();
  return ProgressNotifier(prefs);
});
