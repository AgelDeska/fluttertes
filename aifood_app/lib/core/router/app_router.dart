import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/local/preferences/session_prefs.dart';
import '../../domain/entities/consumption_entry.dart';
import '../../presentation/pages/auth/splash_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/register_page.dart';
import '../../presentation/pages/auth/forgot_password_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/dashboard/dashboard_page.dart';
import '../../presentation/pages/classify/camera_page.dart';
import '../../presentation/pages/classify/result_page.dart';
import '../../presentation/pages/classify/manual_input_page.dart';
import '../../presentation/pages/nutrition/nutrition_result_page.dart';
import '../../presentation/pages/nutrition/recommendation_page.dart';
import '../../presentation/pages/history/history_page.dart';
import '../../presentation/pages/history/history_detail_page.dart';
import '../../presentation/pages/statistics/statistics_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/profile/edit_profile_page.dart';

class AppRouter {
  final SessionPreferences _sessionPreferences;

  AppRouter(this._sessionPreferences);

  GoRouter get router => GoRouter(
    initialLocation: '/splash',
    redirect: _handleRedirect,
    routes: [
      // Auth routes
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // Home & Navigation routes
      GoRoute(
        path: '/',
        redirect: (context, state) => '/dashboard',
      ),
      ShellRoute(
        builder: (context, state, child) => HomePage(child: child),
        routes: [
          // Dashboard
          GoRoute(
            path: '/dashboard',
            name: 'dashboard',
            builder: (context, state) => const DashboardPage(),
          ),

          // Classification flows
          GoRoute(
            path: '/camera',
            name: 'camera',
            builder: (context, state) => const CameraPage(),
          ),
          GoRoute(
            path: '/classify-result',
            name: 'classify-result',
            builder: (context, state) => ResultPage(
              classification: state.extra as Map<String, dynamic>?,
            ),
          ),
          GoRoute(
            path: '/manual-input',
            name: 'manual-input',
            builder: (context, state) => const ManualInputPage(),
          ),

          // Nutrition
          GoRoute(
            path: '/nutrition-result',
            name: 'nutrition-result',
            builder: (context, state) => const NutritionResultPage(),
          ),
          GoRoute(
            path: '/recommendation',
            name: 'recommendation',
            builder: (context, state) => const RecommendationPage(),
          ),

          // History
          GoRoute(
            path: '/history',
            name: 'history',
            builder: (context, state) => const HistoryPage(),
          ),
          GoRoute(
            path: '/history-detail/:id',
            name: 'history-detail',
            builder: (context, state) {
              return HistoryDetailPage(
                entry: state.extra as ConsumptionEntry?,
              );
            },
          ),

          // Statistics
          GoRoute(
            path: '/statistics',
            name: 'statistics',
            builder: (context, state) => const StatisticsPage(),
          ),

          // Profile
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfilePage(),
          ),
          GoRoute(
            path: '/edit-profile',
            name: 'edit-profile',
            builder: (context, state) => EditProfilePage(
              initialProfile: state.extra as Map<String, dynamic>?,
            ),
          ),
        ],
      ),
    ],
  );

  Future<String?> _handleRedirect(BuildContext context, GoRouterState state) async {
    final hasToken = await _sessionPreferences.hasToken();

    // Check if user is authenticated
    final isAuthenticated = hasToken;
    final location = state.uri.toString();
    final isOnAuthPage = location == '/login' ||
        location == '/register' ||
        location == '/forgot-password';

    if (location == '/splash') {
      return isAuthenticated ? '/' : '/login';
    }

    if (!isAuthenticated && !isOnAuthPage) {
      return '/login';
    }

    if (isAuthenticated && isOnAuthPage) {
      return '/';
    }

    return null;
  }
}

