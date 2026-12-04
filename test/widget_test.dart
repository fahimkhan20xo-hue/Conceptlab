import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:conceptlab/main.dart';
import 'package:conceptlab/features/learn/progress_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App loads and shows Home screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPrefsProvider.overrideWithValue(prefs),
        ],
        child: const ConceptLabApp(),
      ),
    );
    
    // UI লোড হওয়া পর্যন্ত অপেক্ষা করা (অ্যানিমেশনের জন্য)
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('CONCEPTLAB'), findsOneWidget);
    expect(find.text('Discover how the\nworld works.'), findsOneWidget);
  });
}
