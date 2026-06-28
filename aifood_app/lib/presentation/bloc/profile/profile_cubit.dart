import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/user/get_profile_usecase.dart';
import '../../../domain/usecases/user/update_profile_usecase.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase _getProfileUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;

  ProfileCubit(this._getProfileUseCase, this._updateProfileUseCase)
      : super(const ProfileInitial());

  Future<void> getProfile() async {
    emit(const ProfileLoading());
    final result = await _getProfileUseCase();
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) => emit(ProfileLoaded({
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'age': user.age,
        'gender': user.gender,
        'weight': user.weight,
        'height': user.height,
      })),
    );
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    emit(const ProfileLoading());
    final result = await _updateProfileUseCase(
      name: data['name'] as String,
      age: data['age'] as int,
      gender: data['gender'] as String,
      weight: data['weight'] as double,
      height: data['height'] as double,
    );

    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) => emit(ProfileLoaded({
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'age': user.age,
        'gender': user.gender,
        'weight': user.weight,
        'height': user.height,
      })),
    );
  }
}
