import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/user.dart';
import '../../repositories/user_repository.dart';

class UpdateProfileUseCase {
  final UserRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<Either<Failure, User>> call({
    required String name,
    required int age,
    required String gender,
    required double weight,
    required double height,
  }) async {
    return await _repository.updateProfile(
      name: name,
      age: age,
      gender: gender,
      weight: weight,
      height: height,
    );
  }
}
