part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<StudentsPageRoute>(path: studentsPath)
class StudentsPageRoute extends GoRouteData with $StudentsPageRoute {
  const StudentsPageRoute({required this.yearId, required this.classId});

  final String yearId;
  final String classId;

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<StudentsCubit>(
      create: (_) =>
          StudentsCubit(teacher: account.id, year: SchoolYearId(yearId), schoolClass: ClassId(classId))..watch(),
      child: StudentsScreen(location: (year: SchoolYearId(yearId), schoolClass: ClassId(classId))),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
