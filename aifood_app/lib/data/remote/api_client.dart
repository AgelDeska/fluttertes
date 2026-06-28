import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../local/preferences/session_prefs.dart';

class ApiClient {
  late Dio _dio;
  final SessionPreferences _sessionPreferences;

  ApiClient(this._sessionPreferences) {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _sessionPreferences.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            // Handle token expiration
            _sessionPreferences.clearToken();
          }
          return handler.next(error);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
