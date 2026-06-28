import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/consumption_entry.dart';
import '../../domain/repositories/history_repository.dart';
import '../remote/history_remote_datasource.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryRemoteDataSource _remoteDataSource;

  HistoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<ConsumptionEntry>>> getHistory({String? period}) async {
    try {
      final entries = await _remoteDataSource.getHistory(period: period);
      return Right(entries.map((e) => ConsumptionEntry(
        id: e.id,
        userId: e.userId,
        foodId: e.foodId,
        foodName: e.foodName,
        portionGrams: e.portionGrams,
        calories: e.calories,
        protein: e.protein,
        fat: e.fat,
        carbs: e.carbs,
        timestamp: e.timestamp,
      )).toList());
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConsumptionEntry>> saveConsumption({
    required int foodId,
    required double portionGrams,
    double? confidenceScore,
  }) async {
    try {
      final entry = await _remoteDataSource.saveConsumption(
        foodId: foodId,
        portionGrams: portionGrams,
        confidenceScore: confidenceScore,
      );
      return Right(ConsumptionEntry(
        id: entry.id,
        userId: entry.userId,
        foodId: entry.foodId,
        foodName: entry.foodName,
        portionGrams: entry.portionGrams,
        calories: entry.calories,
        protein: entry.protein,
        fat: entry.fat,
        carbs: entry.carbs,
        timestamp: entry.timestamp,
      ));
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteHistory(int id) async {
    try {
      await _remoteDataSource.deleteHistory(id);
      return const Right(null);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
