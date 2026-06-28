import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/register_usecase.dart';
import '../../../domain/usecases/auth/logout_usecase.dart';
import '../../../data/local/preferences/session_prefs.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final SessionPreferences _sessionPreferences;

  AuthCubit(
    this._loginUseCase,
    this._registerUseCase,
    this._logoutUseCase,
    this._sessionPreferences,
  ) : super(const AuthInitial());

  Future<void> login(String email, String password) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(email, password);
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) async {
        final token = user.token ?? '';
        await _sessionPreferences.saveToken(token);
        emit(AuthSuccess(token));
      },
    );
  }

  Future<void> register(
    String name,
    String email,
    String password,
    int age,
    String gender,
    double weight,
    double height,
    String activityLevel,
  ) async {
    emit(const AuthLoading());
    final result = await _registerUseCase(
      name,
      email,
      password,
      age,
      gender,
      weight,
      height,
      activityLevel,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) async {
        final token = user.token ?? '';
        await _sessionPreferences.saveToken(token);
        emit(AuthSuccess(token));
      },
    );
  }

  Future<void> logout() async {
    final result = await _logoutUseCase();
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) async {
        await _sessionPreferences.clearToken();
        emit(const AuthUnauthenticated());
      },
    );
  }
}
