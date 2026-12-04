import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';

final class OnboardingCubit extends SafeCubit<OnboardingStep> {
  OnboardingCubit({OnboardingRepository? repository})
    : _repository = repository ?? getIt.get<OnboardingRepository>(),
      super(OnboardingStep.dictate);

  final OnboardingRepository _repository;

  void show(int page) => emit(OnboardingStep.values[page]);

  Future<Unit> finish() => _repository.complete().getOrElse((_) => unit).run();
}
