
import 'package:flutter_test/flutter_test.dart';

import 'package:mechenical_calculator/main.dart';

void main() {
  testWidgets('Calculator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MechanicalCalculatorApp());

    // Verify that our calculator starts at '0'
    expect(find.text('0'), findsWidgets);

    // Tap the '1' icon and trigger a frame.
    await tester.tap(find.text('1'));
    await tester.pump();

    // Verify that our display has '1' and '0' still exists on keypad
    expect(find.text('1'), findsWidgets);
  });
}
