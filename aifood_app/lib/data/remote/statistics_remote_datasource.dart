import 'package:dio/dio.dart';
import '../models/statistics_model.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

abstract class StatisticsRemoteDataSourceInterface {
  Future<StatisticsModel> getStatistics({String? period});
}

class StatisticsRemoteDataSource implements StatisticsRemoteDataSourceInterface {
  final Dio _dio;

  StatisticsRemoteDataSource(this._dio);

  @override
  Future<StatisticsModel> getStatistics({String? period}) async {
    try {
      final params = <String, dynamic>{};
      if (period != null) {
        params['period'] = period; // 'weekly', 'monthly'
      }
      final response = await _dio.get('/statistics', queryParameters: params);
      final responseData = _ensureMap(response.data);
      return StatisticsModel.fromJson(_ensureMap(responseData['data']));
    } on DioException catch (e) {
      throw Exception('Failed to fetch statistics: ${e.message}');
    }
  }
}
