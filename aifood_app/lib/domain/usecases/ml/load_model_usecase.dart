import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../repositories/ml_repository.dart';

class LoadModelUseCase {
  final MLRepository _repository;

  LoadModelUseCase(this._repository);

  Future<Either<Failure, void>> call() async {
    return await _repository.loadModel();
  }
}
