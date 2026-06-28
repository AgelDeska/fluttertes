import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';

abstract class MLRepository {
  Future<Either<Failure, void>> loadModel();
  Future<Either<Failure, Map<String, dynamic>>> classifyFood(String imagePath);
}
