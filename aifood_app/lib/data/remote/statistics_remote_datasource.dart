import 'package:dio/dio.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

abstract class StatisticsRemoteDataSourceInterface {
  Future<Map<String, dynamic>> getStatistics({String? period});
}

class StatisticsRemoteDataSource implements StatisticsRemoteDataSourceInterface {
  final Dio _dio;

  StatisticsRemoteDataSource(this._dio);

  @override
  Future<Map<String, dynamic>> getStatistics({String? period}) async {
    try {
      final params = <String, dynamic>{};
      if (period != null) {
        params['period'] = period; // 'today', 'week', 'month'
      }
      final response = await _dio.get('/statistics', queryParameters: params);
      final responseData = _ensureMap(response.data);
      return _ensureMap(responseData['data']);
    } on DioException catch (e) {
      throw Exception('Failed to fetch statistics: ${e.message}');
    }
  }
}
