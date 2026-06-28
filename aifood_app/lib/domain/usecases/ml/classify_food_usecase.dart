import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../repositories/ml_repository.dart';

class ClassifyFoodUseCase {
  final MLRepository _repository;

  ClassifyFoodUseCase(this._repository);

  Future<Either<Failure, Map<String, dynamic>>> call(String imagePath) async {
    return await _repository.classifyFood(imagePath);
  }
}
