class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String startupVerification = '/startup-verification';
  static const String opportunityDetail = '/opportunity/:id';
  static const String createOpportunity = '/create-opportunity';

  static String opportunityDetailPath(String id) => '/opportunity/$id';
}
