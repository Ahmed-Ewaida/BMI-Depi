import 'package:flutter_test/flutter_test.dart';
import 'package:test_depi/services/bmi_service.dart';

void main() {
  late BmiService bmiService;

  setUp(() {
    bmiService = BmiService();
  });

  group('BmiService Logic Tests', () {
    test('calculateBmi should return correct BMI for given height and weight', () {
      // Arrange
      const int height = 180;
      const int weight = 70;
      // BMI = 70 / (1.8 * 1.8) = 21.6049...

      // Act
      final result = bmiService.calculateBmi(height: height, weight: weight);

      // Assert
      expect(result, closeTo(21.6, 0.1));
    });

    test('getResult should return "Overweight" when BMI is >= 25', () {
      // Arrange
      const double bmi = 26.0;

      // Act
      final result = bmiService.getResult(bmi);

      // Assert
      expect(result, 'Overweight');
    });

    test('getResult should return "Normal" when BMI is between 18.5 and 25', () {
      // Arrange
      const double bmi = 22.0;

      // Act
      final result = bmiService.getResult(bmi);

      // Assert
      expect(result, 'Normal');
    });

    test('getResult should return "Underweight" when BMI is <= 18.5', () {
      // Arrange
      const double bmi = 17.0;

      // Act
      final result = bmiService.getResult(bmi);

      // Assert
      expect(result, 'Underweight');
    });

    test('getInterpretation should return correct string for Overweight', () {
      // Arrange
      const double bmi = 27.0;

      // Act
      final result = bmiService.getInterpretation(bmi);

      // Assert
      expect(result, 'You have a higher than normal body weight. Try to exercise more.');
    });

    test('calculateBmi should return 0 if height is 0', () {
      // Arrange
      const int height = 0;
      const int weight = 70;

      // Act
      final result = bmiService.calculateBmi(height: height, weight: weight);

      // Assert
      expect(result, 0);
    });
  });
}
