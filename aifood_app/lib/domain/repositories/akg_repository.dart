import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/akg_standard.dart';

abstract class AkgRepository {
  Future<Either<Failure, AkgStandard>> getAkgStandard({String? jenisKelamin, int? usia});
}
