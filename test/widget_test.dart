import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_depi/main.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  testWidgets('InputPage UI Components Test', (WidgetTester tester) async {
    // Arrange: Build the app and trigger a frame.
    await tester.pumpWidget(const BMICalculator());

    // Assert: Check if initial UI components are present
    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('MALE'), findsOneWidget);
    expect(find.text('FEMALE'), findsOneWidget);
    expect(find.text('HEIGHT'), findsOneWidget);
    expect(find.text('WEIGHT'), findsOneWidget);
    expect(find.text('AGE'), findsOneWidget);
    expect(find.text('CALCULATE'), findsOneWidget);
  });

  testWidgets('Weight increment button increases weight value', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const BMICalculator());
    
    // Act
    // Find the '+' button for weight (it uses FontAwesomeIcons.plus)
    final addButton = find.byWidgetPredicate((widget) => 
      widget is FaIcon && widget.icon == FontAwesomeIcons.plus
    ).first;
    
    await tester.tap(addButton);
    await tester.pump();

    // Assert
    expect(find.text('61'), findsOneWidget);
  });

  testWidgets('Tapping Calculate button navigates to ResultsPage', (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(const BMICalculator());

    // Act
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('RE-CALCULATE'), findsOneWidget);
  });
}
