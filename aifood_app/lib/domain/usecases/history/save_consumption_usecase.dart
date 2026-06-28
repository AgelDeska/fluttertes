import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/consumption_entry.dart';
import '../../repositories/history_repository.dart';

class SaveConsumptionUseCase {
  final HistoryRepository _repository;

  SaveConsumptionUseCase(this._repository);

  Future<Either<Failure, ConsumptionEntry>> call({
    required int foodId,
    required double portionGrams,
    double? confidenceScore,
  }) async {
    return await _repository.saveConsumption(
      foodId: foodId,
      portionGrams: portionGrams,
      confidenceScore: confidenceScore,
    );
  }
}
