import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

void main() {
  late MockSchoolYearRepository repository;

  setUpAll(() {
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(const SchoolYearDraft(label: 'x', periodKind: PeriodKind.trimester, characterLimit: None()));
  });

  setUp(() => repository = MockSchoolYearRepository());

  SchoolYearCubit build() => SchoolYearCubit(
    teacher: const AccountId('claire'),
    repository: repository,
    minimalLoading: Duration.zero,
    clock: () => DateTime(2026, 11, 29),
  );

  test('starts with the current school year in trimesters', () {
    final SchoolYearCubit cubit = build();
    expect(
      cubit.state,
      isA<SchoolYearEditing>()
          .having((SchoolYearEditing state) => state.form.label, 'label', '2026-2027')
          .having((SchoolYearEditing state) => state.form.periodKind, 'kind', PeriodKind.trimester),
    );
  });

  blocTest<SchoolYearCubit, SchoolYearState>(
    'creates the year with the chosen kind and limit',
    setUp: () => when(() => repository.createYear(any(), any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: build,
    act: (SchoolYearCubit cubit) {
      cubit.update(periodKind: const Some(PeriodKind.semester), characterLimit: const Some('400'));
      return cubit.submit((label: '2026-2027', periodKind: PeriodKind.semester, characterLimit: '400'));
    },
    skip: 1,
    expect: () => <Matcher>[isA<SchoolYearSaving>(), isA<SchoolYearSaved>()],
    verify: (_) {
      final SchoolYearDraft draft =
          verify(() => repository.createYear(const AccountId('claire'), captureAny())).captured.single
              as SchoolYearDraft;
      expect(draft.periodKind, PeriodKind.semester);
      expect(draft.characterLimit, const Some(400));
    },
  );

  test('refuses an invalid character limit', () {
    expect(build().canSubmit((label: '2026-2027', periodKind: PeriodKind.trimester, characterLimit: '12')), isFalse);
  });

  test('suggests the usual limit of 500 characters of the ENT', () {
    expect(
      build().state,
      isA<SchoolYearEditing>().having((SchoolYearEditing s) => s.form.characterLimit, 'limit', '500'),
    );
  });
}
