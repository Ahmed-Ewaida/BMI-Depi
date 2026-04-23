import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/bmi_service.dart';
import 'bmi_event.dart';
import 'bmi_state.dart';

class BmiBloc extends Bloc<BmiEvent, BmiState> {
  final BmiService _bmiService;

  BmiBloc(this._bmiService) : super(BmiState.initial()) {
    on<GenderChanged>((event, emit) {
      emit(state.copyWith(isMale: event.isMale));
    });

    on<HeightChanged>((event, emit) {
      emit(state.copyWith(height: event.height));
    });

    on<WeightIncremented>((event, emit) {
      emit(state.copyWith(weight: state.weight + 1));
    });

    on<WeightDecremented>((event, emit) {
      if (state.weight > 1) {
        emit(state.copyWith(weight: state.weight - 1));
      }
    });

    on<AgeIncremented>((event, emit) {
      emit(state.copyWith(age: state.age + 1));
    });

    on<AgeDecremented>((event, emit) {
      if (state.age > 1) {
        emit(state.copyWith(age: state.age - 1));
      }
    });

    on<CalculateBmiPressed>((event, emit) {
      final bmi = _bmiService.calculateBmi(
        height: state.height,
        weight: state.weight,
      );
      final result = _bmiService.getResult(bmi);
      final interpretation = _bmiService.getInterpretation(bmi);

      emit(state.copyWith(
        bmi: bmi,
        result: result,
        interpretation: interpretation,
      ));
    });
  }
}
