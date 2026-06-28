import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/nutrition/estimate_calories_usecase.dart';
import '../../../domain/usecases/nutrition/get_recommendation_usecase.dart';
import 'nutrition_state.dart';

class NutritionCubit extends Cubit<NutritionState> {
  final EstimateCaloriesUseCase _estimateCaloriesUseCase;
  final GetRecommendationUseCase _getRecommendationUseCase;

  NutritionCubit(
    this._estimateCaloriesUseCase,
    this._getRecommendationUseCase,
  ) : super(const NutritionInitial());

  Future<void> estimateCalories(int foodId, double portionGrams) async {
    final _ = _estimateCaloriesUseCase;
    emit(const NutritionLoading());
    // TODO: Implement with actual use case call
    emit(const NutritionSuccess({}));
  }

  Future<void> getRecommendation() async {
    final _ = _getRecommendationUseCase;
    emit(const NutritionLoading());
    // TODO: Implement with actual use case call
    emit(const NutritionSuccess({}));
  }
}
