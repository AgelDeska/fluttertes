import 'package:dio/dio.dart';
import '../models/history_model.dart';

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

abstract class HistoryRemoteDataSourceInterface {
  Future<List<HistoryModel>> getHistory({String? period});
  Future<HistoryModel> saveConsumption({
    required int foodId,
    required double portionGrams,
    double? confidenceScore,
  });
  Future<void> deleteHistory(int id);
}

class HistoryRemoteDataSource implements HistoryRemoteDataSourceInterface {
  final Dio _dio;

  HistoryRemoteDataSource(this._dio);

  @override
  Future<List<HistoryModel>> getHistory({String? period}) async {
    try {
      final params = <String, dynamic>{};
      if (period != null) {
        params['period'] = period; // 'today', 'week', 'month', or 'year'
      }
      final response = await _dio.get('/history', queryParameters: params);
      final responseData = _ensureMap(response.data);
      final data = responseData['data'];
      final historyList = _ensureList(data);
      return historyList.map((item) => HistoryModel.fromJson(item as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to fetch history: ${e.message}');
    }
  }

  @override
  Future<HistoryModel> saveConsumption({
    required int foodId,
    required double portionGrams,
    double? confidenceScore,
  }) async {
    try {
      final payload = <String, dynamic>{
        'food_id': foodId,
        'porsi_gram': portionGrams,
      };

      if (confidenceScore != null) {
        payload['confidence_score'] = confidenceScore;
      }

      final response = await _dio.post('/history', data: payload);
      final responseData = _ensureMap(response.data);
      final data = responseData['data'];
      return HistoryModel.fromJson(_ensureMap(data));
    } on DioException catch (e) {
      throw Exception('Failed to save consumption: ${e.message}');
    }
  }

  @override
  Future<void> deleteHistory(int id) async {
    try {
      await _dio.delete('/history/$id');
    } on DioException catch (e) {
      throw Exception('Failed to delete history: ${e.message}');
    }
  }
}
