import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/scenarios/scenarios_page.dart';
import '../../presentation/pages/scenarios/scenario_detail_page.dart';
import '../../presentation/pages/favorites/favorites_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/onboarding/onboarding_page.dart';
import '../../presentation/widgets/navigation/main_navigation.dart';

class AppRouter {
  static const String home = '/home';
  static const String scenarios = '/scenarios';
  static const String scenarioDetail = '/scenarios/:id';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String login = '/login';
  static const String onboarding = '/onboarding';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      // Auth routes
      GoRoute(
        path: login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      
      // Main app with bottom navigation
      ShellRoute(
        builder: (context, state, child) => MainNavigation(child: child),
        routes: [
          GoRoute(
            path: home,
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: scenarios,
            builder: (context, state) => const ScenariosPage(),
          ),
          GoRoute(
            path: favorites,
            builder: (context, state) => const FavoritesPage(),
          ),
          GoRoute(
            path: profile,
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
      
      // Detail pages (outside main navigation)
      GoRoute(
        path: '/scenario-detail/:id',
        builder: (context, state) {
          final scenarioId = state.pathParameters['id']!;
          return ScenarioDetailPage(scenarioId: scenarioId);
        },
      ),
    ],
  );
}