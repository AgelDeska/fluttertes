import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../repositories/history_repository.dart';

class DeleteHistoryUseCase {
  final HistoryRepository _repository;

  DeleteHistoryUseCase(this._repository);

  Future<Either<Failure, void>> call(int id) async {
    return await _repository.deleteHistory(id);
  }
}
