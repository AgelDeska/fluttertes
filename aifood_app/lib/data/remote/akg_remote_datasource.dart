import 'package:dio/dio.dart';
import '../models/akg_model.dart';

Map<String, dynamic> _ensureMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  throw Exception('Invalid API response format: expected JSON object, got ${value.runtimeType}');
}

abstract class AkgRemoteDataSourceInterface {
  Future<AKGModel> getAkgStandard({String? jenisKelamin, int? usia});
}

class AkgRemoteDataSource implements AkgRemoteDataSourceInterface {
  final Dio _dio;

  AkgRemoteDataSource(this._dio);

  @override
  Future<AKGModel> getAkgStandard({String? jenisKelamin, int? usia}) async {
    try {
      final params = <String, dynamic>{};
      if (jenisKelamin != null) params['jenis_kelamin'] = jenisKelamin;
      if (usia != null) params['usia'] = usia;

      final response = await _dio.get('/akg', queryParameters: params.isEmpty ? null : params);
      final responseData = _ensureMap(response.data);
      final data = _ensureMap(responseData['data']);
      return AKGModel.fromJson(data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch AKG standard: ${e.message}');
    }
  }
}
