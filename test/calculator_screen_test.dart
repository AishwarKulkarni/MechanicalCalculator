import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mechenical_calculator/calculator_screen.dart';
import 'package:mechenical_calculator/theme/calculator_theme.dart';

void main() {
  testWidgets('CalculatorScreen renders without overflow in light theme', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(
          extensions: <ThemeExtension<dynamic>>[
            CalculatorTheme.light,
          ],
        ),
        home: const CalculatorScreen(),
      ),
    );

    // Verify that the screen is rendered
    expect(find.byType(CalculatorScreen), findsOneWidget);
    
    // Verify that the display Text widget for the result is present
    expect(find.text('Result'), findsOneWidget);
    
    // tester.takeException() returns the first uncaught exception, or null if none
    expect(tester.takeException(), isNull);
  });

  testWidgets('CalculatorScreen renders without overflow in dark theme', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark().copyWith(
          extensions: <ThemeExtension<dynamic>>[
            CalculatorTheme.dark,
          ],
        ),
        home: const CalculatorScreen(),
      ),
    );

    // Verify that the screen is rendered
    expect(find.byType(CalculatorScreen), findsOneWidget);
    
    // Verify that the display Text widget for the result is present
    expect(find.text('Result'), findsOneWidget);
    
    // Ensure no overflow exception
    expect(tester.takeException(), isNull);
  });
}
