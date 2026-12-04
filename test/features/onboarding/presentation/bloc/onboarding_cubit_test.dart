import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/onboarding/domain/onboarding_failure.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late MockOnboardingRepository repository;

  setUp(() => repository = MockOnboardingRepository());

  blocTest<OnboardingCubit, OnboardingStep>(
    'follows the page shown',
    build: () => OnboardingCubit(repository: repository),
    act: (OnboardingCubit cubit) => cubit
      ..show(1)
      ..show(2),
    expect: () => <OnboardingStep>[OnboardingStep.review, OnboardingStep.export],
  );

  test('remembers that the onboarding was seen', () async {
    when(() => repository.complete()).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    await OnboardingCubit(repository: repository).finish();
    verify(() => repository.complete()).called(1);
  });

  test('lets the teacher go on when the flag cannot be saved', () async {
    when(() => repository.complete()).thenReturn(TaskEither<AppFailure, Unit>.left(const OnboardingSaveFailure()));
    expect(await OnboardingCubit(repository: repository).finish(), unit);
  });
}
