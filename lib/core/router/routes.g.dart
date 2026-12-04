// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $mainShellRoute,
  $appreciationPageRoute,
  $classCompletedPageRoute,
  $signInPageRoute,
  $registerPageRoute,
  $forgotPasswordPageRoute,
  $dictationPageRoute,
  $exportFilePageRoute,
  $exportPageRoute,
  $galleryPageRoute,
  $onboardingPageRoute,
  $rosterImportPageRoute,
  $schoolYearPageRoute,
  $launchPageRoute,
  $studentsPageRoute,
  $welcomePageRoute,
];

RouteBase get $mainShellRoute => StatefulShellRouteData.$route(
  factory: $MainShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/classes',
          hasOverriddenOnExit: false,
          factory: $ClassesPageRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/export',
          hasOverriddenOnExit: false,
          factory: $ExportTabPageRoute._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/account',
          hasOverriddenOnExit: false,
          factory: $AccountPageRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $MainShellRouteExtension on MainShellRoute {
  static MainShellRoute _fromState(GoRouterState state) =>
      const MainShellRoute();
}

mixin $ClassesPageRoute on GoRouteData {
  static ClassesPageRoute _fromState(GoRouterState state) =>
      const ClassesPageRoute();

  @override
  String get location => GoRouteData.$location('/classes');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ExportTabPageRoute on GoRouteData {
  static ExportTabPageRoute _fromState(GoRouterState state) =>
      const ExportTabPageRoute();

  @override
  String get location => GoRouteData.$location('/export');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AccountPageRoute on GoRouteData {
  static AccountPageRoute _fromState(GoRouterState state) =>
      const AccountPageRoute();

  @override
  String get location => GoRouteData.$location('/account');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $appreciationPageRoute => GoRouteData.$route(
  path: '/years/:yearId/classes/:classId/students/:studentId',
  hasOverriddenOnExit: false,
  factory: $AppreciationPageRoute._fromState,
);

mixin $AppreciationPageRoute on GoRouteData {
  static AppreciationPageRoute _fromState(GoRouterState state) =>
      AppreciationPageRoute(
        yearId: state.pathParameters['yearId']!,
        classId: state.pathParameters['classId']!,
        studentId: state.pathParameters['studentId']!,
      );

  AppreciationPageRoute get _self => this as AppreciationPageRoute;

  @override
  String get location => GoRouteData.$location(
    '/years/${Uri.encodeComponent(_self.yearId)}/classes/${Uri.encodeComponent(_self.classId)}/students/${Uri.encodeComponent(_self.studentId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $classCompletedPageRoute => GoRouteData.$route(
  path: '/class-completed',
  hasOverriddenOnExit: false,
  factory: $ClassCompletedPageRoute._fromState,
);

mixin $ClassCompletedPageRoute on GoRouteData {
  static ClassCompletedPageRoute _fromState(GoRouterState state) =>
      ClassCompletedPageRoute($extra: state.extra as ClassCompletion);

  ClassCompletedPageRoute get _self => this as ClassCompletedPageRoute;

  @override
  String get location => GoRouteData.$location('/class-completed');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $signInPageRoute => GoRouteData.$route(
  path: '/sign-in',
  hasOverriddenOnExit: false,
  factory: $SignInPageRoute._fromState,
);

mixin $SignInPageRoute on GoRouteData {
  static SignInPageRoute _fromState(GoRouterState state) =>
      const SignInPageRoute();

  @override
  String get location => GoRouteData.$location('/sign-in');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $registerPageRoute => GoRouteData.$route(
  path: '/register',
  hasOverriddenOnExit: false,
  factory: $RegisterPageRoute._fromState,
);

mixin $RegisterPageRoute on GoRouteData {
  static RegisterPageRoute _fromState(GoRouterState state) =>
      const RegisterPageRoute();

  @override
  String get location => GoRouteData.$location('/register');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $forgotPasswordPageRoute => GoRouteData.$route(
  path: '/forgot-password',
  hasOverriddenOnExit: false,
  factory: $ForgotPasswordPageRoute._fromState,
);

mixin $ForgotPasswordPageRoute on GoRouteData {
  static ForgotPasswordPageRoute _fromState(GoRouterState state) =>
      const ForgotPasswordPageRoute();

  @override
  String get location => GoRouteData.$location('/forgot-password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $dictationPageRoute => GoRouteData.$route(
  path: '/dictation',
  hasOverriddenOnExit: false,
  factory: $DictationPageRoute._fromState,
);

mixin $DictationPageRoute on GoRouteData {
  static DictationPageRoute _fromState(GoRouterState state) =>
      DictationPageRoute($extra: state.extra as DictationRequest);

  DictationPageRoute get _self => this as DictationPageRoute;

  @override
  String get location => GoRouteData.$location('/dictation');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $exportFilePageRoute => GoRouteData.$route(
  path: '/export-file',
  hasOverriddenOnExit: false,
  factory: $ExportFilePageRoute._fromState,
);

mixin $ExportFilePageRoute on GoRouteData {
  static ExportFilePageRoute _fromState(GoRouterState state) =>
      ExportFilePageRoute($extra: state.extra as ExportedFile);

  ExportFilePageRoute get _self => this as ExportFilePageRoute;

  @override
  String get location => GoRouteData.$location('/export-file');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $exportPageRoute => GoRouteData.$route(
  path: '/years/:yearId/export',
  hasOverriddenOnExit: false,
  factory: $ExportPageRoute._fromState,
);

mixin $ExportPageRoute on GoRouteData {
  static ExportPageRoute _fromState(GoRouterState state) => ExportPageRoute(
    yearId: state.pathParameters['yearId']!,
    classId: state.uri.queryParameters['class-id'],
  );

  ExportPageRoute get _self => this as ExportPageRoute;

  @override
  String get location => GoRouteData.$location(
    '/years/${Uri.encodeComponent(_self.yearId)}/export',
    queryParams: {if (_self.classId != null) 'class-id': _self.classId},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $galleryPageRoute => GoRouteData.$route(
  path: '/gallery',
  hasOverriddenOnExit: false,
  factory: $GalleryPageRoute._fromState,
);

mixin $GalleryPageRoute on GoRouteData {
  static GalleryPageRoute _fromState(GoRouterState state) =>
      const GalleryPageRoute();

  @override
  String get location => GoRouteData.$location('/gallery');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingPageRoute => GoRouteData.$route(
  path: '/onboarding',
  hasOverriddenOnExit: false,
  factory: $OnboardingPageRoute._fromState,
);

mixin $OnboardingPageRoute on GoRouteData {
  static OnboardingPageRoute _fromState(GoRouterState state) =>
      const OnboardingPageRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $rosterImportPageRoute => GoRouteData.$route(
  path: '/years/:yearId/classes/:classId/import',
  hasOverriddenOnExit: false,
  factory: $RosterImportPageRoute._fromState,
);

mixin $RosterImportPageRoute on GoRouteData {
  static RosterImportPageRoute _fromState(GoRouterState state) =>
      RosterImportPageRoute(
        yearId: state.pathParameters['yearId']!,
        classId: state.pathParameters['classId']!,
      );

  RosterImportPageRoute get _self => this as RosterImportPageRoute;

  @override
  String get location => GoRouteData.$location(
    '/years/${Uri.encodeComponent(_self.yearId)}/classes/${Uri.encodeComponent(_self.classId)}/import',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $schoolYearPageRoute => GoRouteData.$route(
  path: '/school-year',
  hasOverriddenOnExit: false,
  factory: $SchoolYearPageRoute._fromState,
);

mixin $SchoolYearPageRoute on GoRouteData {
  static SchoolYearPageRoute _fromState(GoRouterState state) =>
      const SchoolYearPageRoute();

  @override
  String get location => GoRouteData.$location('/school-year');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $launchPageRoute => GoRouteData.$route(
  path: '/launch',
  hasOverriddenOnExit: false,
  factory: $LaunchPageRoute._fromState,
);

mixin $LaunchPageRoute on GoRouteData {
  static LaunchPageRoute _fromState(GoRouterState state) =>
      const LaunchPageRoute();

  @override
  String get location => GoRouteData.$location('/launch');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $studentsPageRoute => GoRouteData.$route(
  path: '/years/:yearId/classes/:classId',
  hasOverriddenOnExit: false,
  factory: $StudentsPageRoute._fromState,
);

mixin $StudentsPageRoute on GoRouteData {
  static StudentsPageRoute _fromState(GoRouterState state) => StudentsPageRoute(
    yearId: state.pathParameters['yearId']!,
    classId: state.pathParameters['classId']!,
  );

  StudentsPageRoute get _self => this as StudentsPageRoute;

  @override
  String get location => GoRouteData.$location(
    '/years/${Uri.encodeComponent(_self.yearId)}/classes/${Uri.encodeComponent(_self.classId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $welcomePageRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $WelcomePageRoute._fromState,
);

mixin $WelcomePageRoute on GoRouteData {
  static WelcomePageRoute _fromState(GoRouterState state) =>
      const WelcomePageRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
