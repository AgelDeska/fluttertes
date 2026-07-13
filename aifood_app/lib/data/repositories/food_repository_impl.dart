import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/food_item.dart';
import '../../domain/repositories/food_repository.dart';
import '../models/food_model.dart';
import '../remote/food_remote_datasource.dart';
import '../remote/statistics_remote_datasource.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource _remoteDataSource;
  final StatisticsRemoteDataSource _statisticsRemoteDataSource;

  FoodRepositoryImpl(
    this._remoteDataSource,
    this._statisticsRemoteDataSource,
  );

  @override
  Future<Either<Failure, List<FoodItem>>> searchFood(String query) async {
    try {
      final foods = await _remoteDataSource.searchFood(query);
      return Right(foods.map(_mapModelToEntity).toList());
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FoodItem>>> getAllFood() async {
    try {
      final foods = await _remoteDataSource.getAllFood();
      return Right(foods.map(_mapModelToEntity).toList());
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FoodItem>> getFoodById(int id) async {
    try {
      final food = await _remoteDataSource.getFoodById(id);
      return Right(_mapModelToEntity(food));
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getStatistics({String? period}) async {
    try {
      final stats = await _statisticsRemoteDataSource.getStatistics(period: period);
      return Right(stats);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  FoodItem _mapModelToEntity(FoodModel model) {
    return FoodItem(
      id: model.id,
      name: model.name,
      caloriesPer100g: model.caloriesPer100g,
      proteinPer100g: model.proteinPer100g,
    );
  }
}
