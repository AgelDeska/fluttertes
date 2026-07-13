import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/akg_standard.dart';
import '../../domain/repositories/akg_repository.dart';
import '../models/akg_model.dart';
import '../remote/akg_remote_datasource.dart';

class AkgRepositoryImpl implements AkgRepository {
  final AkgRemoteDataSource _remoteDataSource;

  AkgRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, AkgStandard>> getAkgStandard({String? jenisKelamin, int? usia}) async {
    try {
      final AKGModel akgModel = await _remoteDataSource.getAkgStandard(
        jenisKelamin: jenisKelamin,
        usia: usia,
      );
      return Right(AkgStandard(
        id: akgModel.id,
        akgKalori: akgModel.akgKalori,
        akgProtein: akgModel.akgProtein,
        akgLemak: akgModel.akgLemak,
        akgKarbohidrat: akgModel.akgKarbohidrat,
        jenisKelamin: akgModel.jenisKelamin,
        usiaMin: akgModel.usiaMin,
        usiaMax: akgModel.usiaMax,
      ));
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
