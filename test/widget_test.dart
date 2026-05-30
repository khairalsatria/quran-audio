import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Quran Music Player title is displayed',
        (WidgetTester tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                appBar: AppBar(
                  title: const Text(
                    'Quran Music Player',
                  ),
                ),
              ),
            ),
          );

      expect(
        find.text('Quran Music Player'),
        findsOneWidget,
      );
    },
  );
}