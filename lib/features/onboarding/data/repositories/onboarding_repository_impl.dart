import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/onboarding/data/data_sources/preferences_onboarding_data_source.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';

final class OnboardingRepositoryImpl implements OnboardingRepository {
  const OnboardingRepositoryImpl(this._dataSource);

  final PreferencesOnboardingDataSource _dataSource;

  @override
  bool get completed => _dataSource.readCompleted();

  @override
  TaskEither<AppFailure, Unit> complete() => _dataSource.writeCompleted();
}
