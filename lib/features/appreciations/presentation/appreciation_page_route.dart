part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<AppreciationPageRoute>(path: appreciationPath)
class AppreciationPageRoute extends GoRouteData with $AppreciationPageRoute {
  const AppreciationPageRoute({required this.yearId, required this.classId, required this.studentId});

  final String yearId;
  final String classId;
  final String studentId;

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<AppreciationCubit>(
      create: (_) => AppreciationCubit(
        teacher: account.id,
        year: SchoolYearId(yearId),
        schoolClass: ClassId(classId),
        student: StudentId(studentId),
      )..watch(),
      child: const AppreciationScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
