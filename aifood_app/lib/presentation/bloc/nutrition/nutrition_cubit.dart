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
    emit(const NutritionLoading());
    final result = await _estimateCaloriesUseCase(foodId, portionGrams);
    result.fold(
      (failure) => emit(NutritionError(failure.message)),
      (nutritionData) => emit(NutritionSuccess(nutritionData)),
    );
  }

  Future<void> getRecommendation() async {
    emit(const NutritionLoading());
    final result = await _getRecommendationUseCase();
    result.fold(
      (failure) => emit(NutritionError(failure.message)),
      (recommendationData) => emit(NutritionSuccess(recommendationData)),
    );
  }
}
