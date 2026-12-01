part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ExportPageRoute>(path: exportPath)
class ExportPageRoute extends GoRouteData with $ExportPageRoute {
  const ExportPageRoute({required this.yearId, this.classId});

  final String yearId;
  final String? classId;

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<ExportCubit>(
      create: (_) => ExportCubit(
        teacher: account.id,
        year: Some(SchoolYearId(yearId)),
        initialClass: Option<String>.fromNullable(classId).map(ClassId.new),
      )..watch(),
      child: const ExportScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
