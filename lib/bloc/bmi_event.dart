abstract class BmiEvent {}

class GenderChanged extends BmiEvent {
  final bool isMale;
  GenderChanged(this.isMale);
}

class HeightChanged extends BmiEvent {
  final int height;
  HeightChanged(this.height);
}

class WeightIncremented extends BmiEvent {}

class WeightDecremented extends BmiEvent {}

class AgeIncremented extends BmiEvent {}

class AgeDecremented extends BmiEvent {}

class CalculateBmiPressed extends BmiEvent {}
