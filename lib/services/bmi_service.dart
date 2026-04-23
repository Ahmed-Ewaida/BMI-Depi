import 'dart:math';

class BmiService {
  double calculateBmi({required int height, required int weight}) {
    if (height <= 0 || weight <= 0) return 0;
    // BMI = weight (kg) / height^2 (m)
    return weight / pow(height / 100, 2);
  }

  String getResult(double bmi) {
    if (bmi >= 25) {
      return 'Overweight';
    } else if (bmi > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpretation(double bmi) {
    if (bmi >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (bmi >= 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
  }
}
