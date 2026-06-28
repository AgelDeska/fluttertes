import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userModel = await _remoteDataSource.login(email, password);
      return Right(User(
        id: userModel.id,
        name: userModel.name,
        email: userModel.email,
        age: userModel.age,
        gender: userModel.gender,
        weight: userModel.weight,
        height: userModel.height,
        token: userModel.token,
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> register(
    String name,
    String email,
    String password,
    int age,
    String gender,
    double weight,
    double height,
    String activityLevel,
  ) async {
    try {
      final userModel = await _remoteDataSource.register(
        name,
        email,
        password,
        age,
        gender,
        weight,
        height,
        activityLevel,
      );
      return Right(User(
        id: userModel.id,
        name: userModel.name,
        email: userModel.email,
        age: userModel.age,
        gender: userModel.gender,
        weight: userModel.weight,
        height: userModel.height,
        token: userModel.token,
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
