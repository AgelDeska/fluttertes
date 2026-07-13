import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/local/preferences/session_prefs.dart';
import '../../domain/entities/consumption_entry.dart';
import '../../presentation/pages/auth/splash_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/register_page.dart';
import '../../presentation/pages/auth/forgot_password_page.dart';
import '../../presentation/pages/onboarding/onboarding_page.dart';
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

  // Kunci navigasi global untuk mengelola cabang tab
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorDashboard = GlobalKey<NavigatorState>(debugLabel: 'shellDashboard');
  static final _shellNavigatorCamera = GlobalKey<NavigatorState>(debugLabel: 'shellCamera');
  static final _shellNavigatorHistory = GlobalKey<NavigatorState>(debugLabel: 'shellHistory');
  static final _shellNavigatorProfile = GlobalKey<NavigatorState>(debugLabel: 'shellProfile');

  GoRouter get router => GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/dashboard', // SOLUSI: Mengarahkan rute awal langsung ke dashboard setelah login
    redirect: _handleRedirect,
    routes: [
      // Auth routes (Layar penuh, tanpa Bottom Navbar)
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnBoardingPage(),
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

      // FIX: Menggunakan StatefulShellRoute agar Dashboard langsung muncul di dalam HomePage
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          // Menyerahkan kendali konten halaman ke HomePage melalui parameter child
          return HomePage(child: navigationShell);
        },
        branches: [
          // Tab 1: Dashboard
          StatefulShellBranch(
            navigatorKey: _shellNavigatorDashboard,
            routes: [
              GoRoute(
                path: '/dashboard',
                name: 'dashboard',
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),

          // Tab 2: Camera / Classify Flows
          StatefulShellBranch(
            navigatorKey: _shellNavigatorCamera,
            routes: [
              GoRoute(
                path: '/camera',
                name: 'camera',
                builder: (context, state) => const CameraPage(),
                routes: [
                  GoRoute(
                    path: 'classify-result',
                    name: 'classify-result',
                    builder: (context, state) => ResultPage(
                      classification: state.extra as Map<String, dynamic>?,
                    ),
                  ),
                  GoRoute(
                    path: 'manual-input',
                    name: 'manual-input',
                    builder: (context, state) => const ManualInputPage(),
                  ),
                ],
              ),
            ],
          ),

          // Tab 3: History
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHistory,
            routes: [
              GoRoute(
                path: '/history',
                name: 'history',
                builder: (context, state) => const HistoryPage(),
                routes: [
                  GoRoute(
                    path: 'history-detail/:id',
                    name: 'history-detail',
                    parentNavigatorKey: _rootNavigatorKey, // Menutupi navbar saat melihat detail riwayat
                    builder: (context, state) {
                      return HistoryDetailPage(
                        entry: state.extra as ConsumptionEntry?,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),

          // Tab 4: Profile
          StatefulShellBranch(
            navigatorKey: _shellNavigatorProfile,
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'edit-profile',
                    name: 'edit-profile',
                    builder: (context, state) => EditProfilePage(
                      initialProfile: state.extra as Map<String, dynamic>?,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // Rute layar penuh lainnya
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
      GoRoute(
        path: '/statistics',
        name: 'statistics',
        builder: (context, state) => const StatisticsPage(),
      ),
    ],
  );

  Future<String?> _handleRedirect(BuildContext context, GoRouterState state) async {
    final prefs = await SharedPreferences.getInstance();
    final bool hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

    final hasToken = await _sessionPreferences.hasToken();
    final isAuthenticated = hasToken;
    final location = state.uri.path;

    if (!hasSeenOnboarding) {
      if (location == '/onboarding') return null;
      return '/onboarding';
    }

    final isOnAuthPage = location == '/login' ||
        location == '/register' ||
        location == '/forgot-password';

    if (location == '/splash') {
      return isAuthenticated ? '/dashboard' : '/login'; // Ubah rute sukses ke /dashboard
    }

    if (!isAuthenticated && !isOnAuthPage && location != '/onboarding') {
      return '/login';
    }

    if (isAuthenticated && isOnAuthPage) {
      return '/dashboard'; // Ubah rute sukses ke /dashboard
    }

    return null;
  }
}