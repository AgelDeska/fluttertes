import 'package:dio/dio.dart';
import '../models/food_model.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

List<dynamic> _ensureList(dynamic value) {
  if (value is List<dynamic>) return value;
  if (value is List) return List<dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON list, got ${value.runtimeType}');
}

abstract class FoodRemoteDataSourceInterface {
  Future<List<FoodModel>> searchFood(String query);
  Future<List<FoodModel>> getAllFood();
  Future<FoodModel> getFoodById(int id);
}

class FoodRemoteDataSource implements FoodRemoteDataSourceInterface {
  final Dio _dio;

  FoodRemoteDataSource(this._dio);

  @override
  Future<List<FoodModel>> searchFood(String query) async {
    try {
      final response = await _dio.get('/food/search', queryParameters: {
        'q': query,
      });
      final responseData = _ensureMap(response.data);
      final data = _ensureList(responseData['data']);
      return data.map((item) => FoodModel.fromJson(item as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to search food: ${e.message}');
    }
  }

  @override
  Future<List<FoodModel>> getAllFood() async {
    try {
      final response = await _dio.get('/food');
      final responseData = _ensureMap(response.data);
      final data = _ensureList(responseData['data']);
      return data.map((item) => FoodModel.fromJson(item as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to fetch food list: ${e.message}');
    }
  }

  @override
  Future<FoodModel> getFoodById(int id) async {
    try {
      final response = await _dio.get('/food/$id');
      final responseData = _ensureMap(response.data);
      return FoodModel.fromJson(_ensureMap(responseData['data']));
    } on DioException catch (e) {
      throw Exception('Failed to fetch food details: ${e.message}');
    }
  }
}
