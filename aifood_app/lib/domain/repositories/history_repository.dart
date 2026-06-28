import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/consumption_entry.dart';

abstract class HistoryRepository {
  Future<Either<Failure, List<ConsumptionEntry>>> getHistory({String? period});
  Future<Either<Failure, ConsumptionEntry>> saveConsumption({
    required int foodId,
    required double portionGrams,
    double? confidenceScore,
  });
  Future<Either<Failure, void>> deleteHistory(int id);
}
