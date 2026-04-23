import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test_depi/bloc/bmi_bloc.dart';
import 'package:test_depi/bloc/bmi_event.dart';
import 'package:test_depi/bloc/bmi_state.dart';
import 'package:test_depi/services/bmi_service.dart';

class MockBmiService extends Mock implements BmiService {}

void main() {
  late BmiBloc bmiBloc;
  late MockBmiService mockBmiService;

  setUp(() {
    mockBmiService = MockBmiService();
    bmiBloc = BmiBloc(mockBmiService);
  });

  tearDown(() {
    bmiBloc.close();
  });

  group('BmiBloc Tests', () {
    test('initial state is correct', () {
      expect(bmiBloc.state.isMale, true);
      expect(bmiBloc.state.height, 180);
      expect(bmiBloc.state.weight, 60);
      expect(bmiBloc.state.age, 20);
    });

    blocTest<BmiBloc, BmiState>(
      'emits new state with updated gender when GenderChanged is added',
      build: () => bmiBloc,
      act: (bloc) => bloc.add(GenderChanged(false)),
      expect: () => [
        isA<BmiState>().having((s) => s.isMale, 'isMale', false),
      ],
    );

    blocTest<BmiBloc, BmiState>(
      'emits new state with updated height when HeightChanged is added',
      build: () => bmiBloc,
      act: (bloc) => bloc.add(HeightChanged(170)),
      expect: () => [
        isA<BmiState>().having((s) => s.height, 'height', 170),
      ],
    );

    blocTest<BmiBloc, BmiState>(
      'emits state with incremented weight when WeightIncremented is added',
      build: () => bmiBloc,
      act: (bloc) => bloc.add(WeightIncremented()),
      expect: () => [
        isA<BmiState>().having((s) => s.weight, 'weight', 61),
      ],
    );

    blocTest<BmiBloc, BmiState>(
      'emits state with calculated BMI when CalculateBmiPressed is added',
      // Arrange
      build: () {
        when(() => mockBmiService.calculateBmi(height: 180, weight: 60))
            .thenReturn(18.5);
        when(() => mockBmiService.getResult(18.5)).thenReturn('Normal');
        when(() => mockBmiService.getInterpretation(18.5))
            .thenReturn('Normal body weight');
        return bmiBloc;
      },
      // Act
      act: (bloc) => bloc.add(CalculateBmiPressed()),
      // Assert
      expect: () => [
        isA<BmiState>()
            .having((s) => s.bmi, 'bmi', 18.5)
            .having((s) => s.result, 'result', 'Normal')
            .having((s) => s.interpretation, 'interpretation', 'Normal body weight'),
      ],
      verify: (_) {
        verify(() => mockBmiService.calculateBmi(height: 180, weight: 60)).called(1);
      },
    );
  });
}
