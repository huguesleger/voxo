part of 'package:voxo/core/router/routes.dart';

@TypedStatefulShellRoute<MainShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<ClassesBranch>(
      routes: <TypedRoute<RouteData>>[TypedGoRoute<ClassesPageRoute>(path: classesPath)],
    ),
    TypedStatefulShellBranch<ExportBranch>(
      routes: <TypedRoute<RouteData>>[TypedGoRoute<ExportTabPageRoute>(path: exportTabPath)],
    ),
    TypedStatefulShellBranch<SettingsBranch>(
      routes: <TypedRoute<RouteData>>[TypedGoRoute<AccountPageRoute>(path: accountPath)],
    ),
  ],
)
class MainShellRoute extends StatefulShellRouteData {
  const MainShellRoute();

  @override
  Widget builder(BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) =>
      MainShell(navigationShell: navigationShell);
}

class ClassesBranch extends StatefulShellBranchData {
  const ClassesBranch();
}

class ExportBranch extends StatefulShellBranchData {
  const ExportBranch();
}

class SettingsBranch extends StatefulShellBranchData {
  const SettingsBranch();
}
