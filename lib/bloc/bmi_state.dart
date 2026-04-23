class BmiState {
  final bool isMale;
  final int height;
  final int weight;
  final int age;
  final double? bmi;
  final String? result;
  final String? interpretation;

  BmiState({
    required this.isMale,
    required this.height,
    required this.weight,
    required this.age,
    this.bmi,
    this.result,
    this.interpretation,
  });

  factory BmiState.initial() {
    return BmiState(
      isMale: true,
      height: 180,
      weight: 60,
      age: 20,
    );
  }

  BmiState copyWith({
    bool? isMale,
    int? height,
    int? weight,
    int? age,
    double? bmi,
    String? result,
    String? interpretation,
  }) {
    return BmiState(
      isMale: isMale ?? this.isMale,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      bmi: bmi ?? this.bmi,
      result: result ?? this.result,
      interpretation: interpretation ?? this.interpretation,
    );
  }
}
