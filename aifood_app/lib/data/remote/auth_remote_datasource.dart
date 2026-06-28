import 'package:dio/dio.dart';
import '../models/user_model.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

abstract class AuthRemoteDataSourceInterface {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(
    String name,
    String email,
    String password,
    int age,
    String gender,
    double weight,
    double height,
    String activityLevel,
  );
  Future<void> logout();
}

class AuthRemoteDataSource implements AuthRemoteDataSourceInterface {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      final responseData = _ensureMap(response.data);
      final data = _ensureMap(responseData['data']);
      final userJson = _ensureMap(data['user']);
      final token = data['token'] as String?;

      return UserModel.fromJson({
        ...userJson,
        'token': token,
      });
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  @override
  Future<UserModel> register(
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
      final response = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
        'usia': age,
        'jenis_kelamin': gender,
        'berat_badan': weight,
        'tinggi_badan': height,
        'tingkat_aktivitas': activityLevel,
      });

      final responseData = _ensureMap(response.data);
      final data = _ensureMap(responseData['data']);
      final userJson = _ensureMap(data['user']);
      final token = data['token'] as String?;

      return UserModel.fromJson({
        ...userJson,
        'token': token,
      });
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
