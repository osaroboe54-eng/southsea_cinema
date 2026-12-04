// test/widgets/squared_button_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/widgets/squared_button.dart';

void main() {
  group('SquaredButton widget tests', () {
    testWidgets('SquaredButton renders its label', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SquaredButton(
              label: 'BOOK NOW',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('BOOK NOW'), findsOneWidget);
    });

    testWidgets('SquaredButton calls onPressed when tapped', (
      WidgetTester tester,
    ) async {
      bool wasPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SquaredButton(
              label: 'BOOK NOW',
              onPressed: () {
                wasPressed = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('BOOK NOW'));
      await tester.pump();

      expect(wasPressed, isTrue);
    });
  });
}
