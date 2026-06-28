import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/history/get_history_usecase.dart';
import '../../bloc/dashboard/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetHistoryUseCase _getHistoryUseCase;

  DashboardCubit(this._getHistoryUseCase) : super(const DashboardInitial());

  Future<void> getDashboardData() async {
    emit(const DashboardLoading());
    final result = await _getHistoryUseCase(period: 'today');
    result.fold(
      (failure) => emit(DashboardError(failure.message)),
      (history) {
        final totalCalories = history.fold<double>(0.0, (sum, item) => sum + item.calories);
        final totalProtein = history.fold<double>(0.0, (sum, item) => sum + item.protein);
        final totalFat = history.fold<double>(0.0, (sum, item) => sum + item.fat);
        final totalCarbs = history.fold<double>(0.0, (sum, item) => sum + item.carbs);
        final recentMeals = history.take(3).toList();

        emit(DashboardLoaded(
          totalCalories: totalCalories,
          nutrition: {
            'Protein': totalProtein,
            'Fat': totalFat,
            'Carbs': totalCarbs,
          },
          recentMeals: recentMeals,
        ));
      },
    );
  }
}
