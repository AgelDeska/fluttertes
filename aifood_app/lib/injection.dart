import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Data sources
import 'data/remote/api_client.dart';
import 'data/remote/auth_remote_datasource.dart';
import 'data/remote/food_remote_datasource.dart';
import 'data/remote/history_remote_datasource.dart';
import 'data/remote/user_remote_datasource.dart';
import 'data/remote/statistics_remote_datasource.dart';
import 'data/remote/akg_remote_datasource.dart';
import 'data/local/preferences/session_prefs.dart';

// Repositories
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/food_repository_impl.dart';
import 'data/repositories/history_repository_impl.dart';
import 'data/repositories/user_repository_impl.dart';
import 'data/repositories/ml_repository_impl.dart';
import 'data/repositories/akg_repository_impl.dart';

// Domain repositories (abstract)
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/akg_repository.dart';
import 'domain/repositories/food_repository.dart';
import 'domain/repositories/history_repository.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/repositories/ml_repository.dart';

// Use cases
import 'domain/usecases/auth/login_usecase.dart';
import 'domain/usecases/auth/register_usecase.dart';
import 'domain/usecases/auth/logout_usecase.dart';
import 'domain/usecases/ml/load_model_usecase.dart';
import 'domain/usecases/ml/classify_food_usecase.dart';
import 'domain/usecases/nutrition/estimate_calories_usecase.dart';
import 'domain/usecases/nutrition/get_akg_usecase.dart';
import 'domain/usecases/nutrition/get_recommendation_usecase.dart';
import 'domain/usecases/history/save_consumption_usecase.dart';
import 'domain/usecases/history/get_history_usecase.dart';
import 'domain/usecases/history/delete_history_usecase.dart';
import 'domain/usecases/user/get_profile_usecase.dart';
import 'domain/usecases/user/update_profile_usecase.dart';
import 'domain/usecases/statistics/get_statistics_usecase.dart';

// BLoCs
import 'presentation/bloc/auth/auth_cubit.dart';
import 'presentation/bloc/classify/classify_bloc.dart';
import 'presentation/bloc/nutrition/nutrition_cubit.dart';
import 'presentation/bloc/history/history_cubit.dart';
import 'presentation/bloc/dashboard/dashboard_cubit.dart';
import 'presentation/bloc/statistics/statistics_cubit.dart';
import 'presentation/bloc/profile/profile_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupInjection() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  final sessionPreferences = SessionPreferences(getIt<SharedPreferences>());
  getIt.registerSingleton<SessionPreferences>(sessionPreferences);

  final apiClient = ApiClient(sessionPreferences);
  getIt.registerSingleton<ApiClient>(apiClient);
  getIt.registerSingleton<Dio>(apiClient.dio);

  // Data sources

  getIt.registerSingleton<AuthRemoteDataSource>(
    AuthRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerSingleton<FoodRemoteDataSource>(
    FoodRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerSingleton<HistoryRemoteDataSource>(
    HistoryRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerSingleton<UserRemoteDataSource>(
    UserRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerSingleton<StatisticsRemoteDataSource>(
    StatisticsRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerSingleton<AkgRemoteDataSource>(
    AkgRemoteDataSource(getIt<Dio>()),
  );

  // Repositories
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );

  getIt.registerSingleton<FoodRepository>(
    FoodRepositoryImpl(
      getIt<FoodRemoteDataSource>(),
      getIt<StatisticsRemoteDataSource>(),
    ),
  );

  getIt.registerSingleton<HistoryRepository>(
    HistoryRepositoryImpl(getIt<HistoryRemoteDataSource>()),
  );

  getIt.registerSingleton<UserRepository>(
    UserRepositoryImpl(getIt<UserRemoteDataSource>()),
  );

  getIt.registerSingleton<AkgRepository>(
    AkgRepositoryImpl(getIt<AkgRemoteDataSource>()),
  );

  getIt.registerSingleton<MLRepository>(
    MLRepositoryImpl(),
  );

  // Use cases
  getIt.registerSingleton<LoginUseCase>(
    LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<RegisterUseCase>(
    RegisterUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<LoadModelUseCase>(
    LoadModelUseCase(getIt<MLRepository>()),
  );

  getIt.registerSingleton<ClassifyFoodUseCase>(
    ClassifyFoodUseCase(getIt<MLRepository>()),
  );

  getIt.registerSingleton<EstimateCaloriesUseCase>(
    EstimateCaloriesUseCase(getIt<FoodRepository>()),
  );

  getIt.registerSingleton<GetAkgUseCase>(
    GetAkgUseCase(getIt<AkgRepository>()),
  );

  getIt.registerSingleton<GetRecommendationUseCase>(
    GetRecommendationUseCase(getIt<UserRepository>(), getIt<AkgRepository>()),
  );

  getIt.registerSingleton<SaveConsumptionUseCase>(
    SaveConsumptionUseCase(getIt<HistoryRepository>()),
  );

  getIt.registerSingleton<GetHistoryUseCase>(
    GetHistoryUseCase(getIt<HistoryRepository>()),
  );

  getIt.registerSingleton<DeleteHistoryUseCase>(
    DeleteHistoryUseCase(getIt<HistoryRepository>()),
  );

  getIt.registerSingleton<GetProfileUseCase>(
    GetProfileUseCase(getIt<UserRepository>()),
  );

  getIt.registerSingleton<UpdateProfileUseCase>(
    UpdateProfileUseCase(getIt<UserRepository>()),
  );

  getIt.registerSingleton<GetStatisticsUseCase>(
    GetStatisticsUseCase(getIt<FoodRepository>()),
  );

  // BLoCs
  getIt.registerSingleton<AuthCubit>(
    AuthCubit(
      getIt<LoginUseCase>(),
      getIt<RegisterUseCase>(),
      getIt<LogoutUseCase>(),
      getIt<SessionPreferences>(),
    ),
  );

  getIt.registerSingleton<ClassifyBloc>(
    ClassifyBloc(getIt<ClassifyFoodUseCase>()),
  );

  getIt.registerSingleton<NutritionCubit>(
    NutritionCubit(getIt<EstimateCaloriesUseCase>(), getIt<GetRecommendationUseCase>()),
  );

  getIt.registerSingleton<HistoryCubit>(
    HistoryCubit(getIt<GetHistoryUseCase>(), getIt<DeleteHistoryUseCase>()),
  );

  getIt.registerSingleton<DashboardCubit>(
    DashboardCubit(getIt<GetHistoryUseCase>()),
  );

  getIt.registerSingleton<StatisticsCubit>(
    StatisticsCubit(getIt<GetStatisticsUseCase>()),
  );

  getIt.registerSingleton<ProfileCubit>(
    ProfileCubit(getIt<GetProfileUseCase>(), getIt<UpdateProfileUseCase>()),
  );
}
