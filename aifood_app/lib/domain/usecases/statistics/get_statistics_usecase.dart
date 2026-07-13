import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../repositories/food_repository.dart';

class GetStatisticsUseCase {
  final FoodRepository _repository;

  GetStatisticsUseCase(this._repository);

  Future<Either<Failure, Map<String, dynamic>>> call({String? period}) async {
    return await _repository.getStatistics(period: period);
  }
}
