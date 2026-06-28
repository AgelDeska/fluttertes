import 'package:dio/dio.dart';
import '../models/user_model.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

abstract class UserRemoteDataSourceInterface {
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile({
    required String name,
    required int age,
    required String gender,
    required double weight,
    required double height,
  });
}

class UserRemoteDataSource implements UserRemoteDataSourceInterface {
  final Dio _dio;

  UserRemoteDataSource(this._dio);

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await _dio.get('/user/profile');
      final responseData = _ensureMap(response.data);
      return UserModel.fromJson(_ensureMap(responseData['data']));
    } on DioException catch (e) {
      throw Exception('Failed to fetch profile: ${e.message}');
    }
  }

  @override
  Future<UserModel> updateProfile({
    required String name,
    required int age,
    required String gender,
    required double weight,
    required double height,
  }) async {
    try {
      final response = await _dio.put('/user/profile', data: {
        'name': name,
        'usia': age,
        'jenis_kelamin': gender,
        'berat_badan': weight,
        'tinggi_badan': height,
      });
      final responseData = _ensureMap(response.data);
      return UserModel.fromJson(_ensureMap(responseData['data']));
    } on DioException catch (e) {
      throw Exception('Failed to update profile: ${e.message}');
    }
  }
}
