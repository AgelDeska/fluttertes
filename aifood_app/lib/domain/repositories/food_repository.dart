import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/food_item.dart';

abstract class FoodRepository {
  Future<Either<Failure, List<FoodItem>>> searchFood(String query);
  Future<Either<Failure, List<FoodItem>>> getAllFood();
  Future<Either<Failure, FoodItem>> getFoodById(int id);
  Future<Either<Failure, Map<String, dynamic>>> getStatistics({String? period});
}
