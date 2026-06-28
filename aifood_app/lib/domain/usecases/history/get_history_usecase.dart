import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/consumption_entry.dart';
import '../../repositories/history_repository.dart';

class GetHistoryUseCase {
  final HistoryRepository _repository;

  GetHistoryUseCase(this._repository);

  Future<Either<Failure, List<ConsumptionEntry>>> call({String? period}) async {
    return await _repository.getHistory(period: period);
  }
}
