import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/akg_standard.dart';
import '../../repositories/akg_repository.dart';

class GetAkgUseCase {
  final AkgRepository _repository;

  GetAkgUseCase(this._repository);

  Future<Either<Failure, AkgStandard>> call({String? jenisKelamin, int? usia}) async {
    return await _repository.getAkgStandard(jenisKelamin: jenisKelamin, usia: usia);
  }
}
