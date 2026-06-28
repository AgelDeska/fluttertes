import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<Either<Failure, User>> call(
    String name,
    String email,
    String password,
    int age,
    String gender,
    double weight,
    double height,
    String activityLevel,
  ) async {
    return await _repository.register(
      name,
      email,
      password,
      age,
      gender,
      weight,
      height,
      activityLevel,
    );
  }
}
