import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/startups/presentation/screens/startup_verification_screen.dart';
import '../../features/startups/presentation/screens/feed_screen.dart';
import '../../features/startups/presentation/screens/opportunity_detail_screen.dart';
import '../../features/startups/presentation/screens/create_opportunity_screen.dart';
import '../routing/routes.dart';
import '../../services/firebase_service.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = firebaseService.auth;

  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final isLoggedIn = auth.currentUser != null;
      final isAuthPage =
          state.matchedLocation == AppRoutes.splash ||
          state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register;

      if (!isLoggedIn && !isAuthPage) {
        return AppRoutes.login;
      }

      if (isLoggedIn && isAuthPage) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      GoRoute(
        path: AppRoutes.startupVerification,
        name: 'startupVerification',
        builder: (context, state) => const StartupVerificationScreen(),
      ),

      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const FeedScreen(),
      ),
      GoRoute(
        path: AppRoutes.opportunityDetail,
        name: 'opportunityDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return OpportunityDetailScreen(opportunityId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.createOpportunity,
        name: 'createOpportunity',
        builder: (context, state) => const CreateOpportunityScreen(),
      ),
    ],
  );
});
