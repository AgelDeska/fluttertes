import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../repositories/user_repository.dart';

class GetRecommendationUseCase {
  final UserRepository _repository;

  GetRecommendationUseCase(this._repository);

  Future<Either<Failure, Map<String, dynamic>>> call() async {
    final result = await _repository.getProfile();
    return result.fold(
      (failure) => Left(failure),
      (user) {
        // TODO: Implement AKG recommendation based on user profile
        return Right({
          'status': 'balanced',
          'message': 'Your nutrition is balanced',
        });
      },
    );
  }
}
