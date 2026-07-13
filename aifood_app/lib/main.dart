import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/local/preferences/session_prefs.dart';
import 'injection.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'presentation/bloc/auth/auth_cubit.dart';
import 'presentation/bloc/dashboard/dashboard_cubit.dart';
import 'presentation/bloc/classify/classify_bloc.dart';
import 'presentation/bloc/history/history_cubit.dart';
import 'presentation/bloc/nutrition/nutrition_cubit.dart';
import 'presentation/bloc/statistics/statistics_cubit.dart';
import 'presentation/bloc/profile/profile_cubit.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> initializeDependencies({bool clearExistingToken = false}) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi locale Indonesia agar DateFormat('...', 'id_ID') bisa dipakai
  await initializeDateFormatting('id_ID', null);

  await setupInjection();

  if (clearExistingToken) {
    await getIt<SessionPreferences>().clearToken();
  }
}

void main() async {
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter(getIt());

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        BlocProvider(create: (_) => getIt<DashboardCubit>()),
        BlocProvider(create: (_) => getIt<ClassifyBloc>()),
        BlocProvider(create: (_) => getIt<HistoryCubit>()),
        BlocProvider(create: (_) => getIt<NutritionCubit>()),
        BlocProvider(create: (_) => getIt<StatisticsCubit>()),
        BlocProvider(create: (_) => getIt<ProfileCubit>()),
      ],
      child: MaterialApp.router(
        title: 'Food Scan',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: appRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}