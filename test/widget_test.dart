// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Calculator adds two numbers', (WidgetTester tester) async {
    // Build the CalculatorApp widget
    await tester.pumpWidget(const CalculatorApp());

    // Enter first number
    await tester.enterText(find.byType(TextField).at(0), '5');

    // Enter second number
    await tester.enterText(find.byType(TextField).at(1), '3');

    // Tap the "+" button
    await tester.tap(find.text('+'));
    await tester.pump(); // Rebuild after tap

    // Verify the result
    expect(find.text('Result: 8.0'), findsOneWidget);
  });

  testWidgets('Calculator handles division by zero', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.enterText(find.byType(TextField).at(0), '10');
    await tester.enterText(find.byType(TextField).at(1), '0');

    await tester.tap(find.text('÷'));
    await tester.pump();

    expect(find.text('Error: Division by zero'), findsOneWidget);
  });
}
