import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/calorie_calculator.dart';
import '../../repositories/food_repository.dart';

class EstimateCaloriesUseCase {
  final FoodRepository _repository;

  EstimateCaloriesUseCase(this._repository);

  Future<Either<Failure, Map<String, double>>> call(
    int foodId,
    double portionGrams,
  ) async {
    final result = await _repository.getFoodById(foodId);
    return result.fold(
      (failure) => Left(failure),
      (food) {
        final calories = CalorieCalculator.calculateCalories(
          food.caloriesPer100g,
          portionGrams,
        );
        return Right({
          'calories': calories,
          'protein': (food.proteinPer100g * portionGrams) / 100,
        });
      },
    );
  }
}
