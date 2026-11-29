part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<RosterImportPageRoute>(path: rosterImportPath)
class RosterImportPageRoute extends GoRouteData with $RosterImportPageRoute {
  const RosterImportPageRoute({required this.yearId, required this.classId});

  final String yearId;
  final String classId;

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<RosterImportCubit>(
      create: (_) =>
          RosterImportCubit(teacher: account.id, year: SchoolYearId(yearId), schoolClass: ClassId(classId))
            ..watchExisting(),
      child: const RosterImportScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
