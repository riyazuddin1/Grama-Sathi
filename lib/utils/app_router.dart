import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_settings_provider.dart';
import '../providers/auth_provider.dart';
import '../screens/auth/auth_screen.dart';
import '../screens/dashboard/home_screen.dart';
import '../screens/digital_learning/lesson_detail_screen.dart';
import '../screens/digital_learning/lessons_screen.dart';
import '../screens/government_services/service_detail_screen.dart';
import '../screens/government_services/services_screen.dart';
import '../screens/language/language_selection_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/quiz/quiz_result_screen.dart';
import '../screens/quiz/quiz_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/survey/survey_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const language = '/language';
  static const auth = '/auth';
  static const home = '/home';
  static const learning = '/learning';
  static const services = '/services';
  static const survey = '/survey';
  static const quiz = '/quiz';
  static const profile = '/profile';
}

GoRouter buildAppRouter({
  required AppSettingsProvider settings,
  required AuthProvider auth,
}) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: Listenable.merge([settings, auth]),
    redirect: (context, state) {
      final loc = state.matchedLocation;

      // Allow splash always.
      if (loc == AppRoutes.splash) return null;

      // Settings not loaded: go splash
      if (!settings.loaded) return AppRoutes.splash;

      // Force language selection on first launch.
      if (!settings.hasChosenLocale && loc != AppRoutes.language) return AppRoutes.language;

      // Auth gating
      final public = {AppRoutes.language, AppRoutes.auth};
      if (!auth.isLoggedIn && !public.contains(loc)) return AppRoutes.auth;
      if (auth.isLoggedIn && loc == AppRoutes.auth) return AppRoutes.home;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.language,
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.auth,
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.learning,
        builder: (context, state) => const LessonsScreen(),
        routes: [
          GoRoute(
            path: 'lesson/:id',
            builder: (context, state) => LessonDetailScreen(lessonId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.services,
        builder: (context, state) => const ServicesScreen(),
        routes: [
          GoRoute(
            path: 'service/:id',
            builder: (context, state) => ServiceDetailScreen(serviceId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.survey,
        builder: (context, state) => const SurveyScreen(),
      ),
      GoRoute(
        path: AppRoutes.quiz,
        builder: (context, state) => const QuizScreen(),
        routes: [
          GoRoute(
            path: 'result',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>? ?? const {};
              return QuizResultScreen(
                total: (extra['total'] as int?) ?? 0,
                score: (extra['score'] as int?) ?? 0,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(title: const Text('GramaSathi')),
        body: Center(child: Text(state.error?.toString() ?? 'Route error')),
      );
    },
  );
}

