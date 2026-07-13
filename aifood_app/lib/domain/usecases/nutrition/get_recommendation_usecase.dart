import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../entities/akg_standard.dart';
import '../../entities/user.dart';
import '../../repositories/akg_repository.dart';
import '../../repositories/user_repository.dart';

class GetRecommendationUseCase {
  final UserRepository _userRepository;
  final AkgRepository _akgRepository;

  GetRecommendationUseCase(
    this._userRepository,
    this._akgRepository,
  );

  Future<Either<Failure, Map<String, dynamic>>> call() async {
    final profileResult = await _userRepository.getProfile();
    return await profileResult.fold(
      (failure) async => Left(failure),
      (user) async {
        final akgResult = await _akgRepository.getAkgStandard(
          jenisKelamin: user.gender,
          usia: user.age,
        );
        return akgResult.fold(
          (failure) => Left(failure),
          (akg) {
            return Right(_buildRecommendation(user, akg));
          },
        );
      },
    );
  }

  Map<String, dynamic> _buildRecommendation(User user, AkgStandard akg) {
    final advice = <String>[];

    advice.add('AKG standard for ${akg.jenisKelamin == 'L' ? 'male' : 'female'} age ${akg.usiaMin}-${akg.usiaMax}.');
    advice.add('Keep your daily calories close to ${akg.akgKalori.toStringAsFixed(0)} kcal.');
    advice.add('Aim for ${akg.akgProtein.toStringAsFixed(0)} g protein, ${akg.akgLemak.toStringAsFixed(0)} g fat, and ${akg.akgKarbohidrat.toStringAsFixed(0)} g carbs.');

    return {
      'status': 'AKG loaded',
      'message': 'Personalized AKG recommendation based on your profile.',
      'akg': {
        'kalori': akg.akgKalori,
        'protein': akg.akgProtein,
        'lemak': akg.akgLemak,
        'karbohidrat': akg.akgKarbohidrat,
        'usia_min': akg.usiaMin,
        'usia_max': akg.usiaMax,
        'jenis_kelamin': akg.jenisKelamin,
      },
      'advice': advice.join(' '),
    };
  }
}
