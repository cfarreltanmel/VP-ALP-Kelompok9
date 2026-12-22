import 'package:dio/dio.dart';

import '../config/app_config.dart';
import 'api_exception.dart';
import 'token_storage.dart';

/// Wrapper dio dengan interceptor header otomatis:
/// - `Authorization: Bearer <access_token>` untuk /admin/* dan /panti/*
/// - `X-Donor-Token` untuk /dashboard (opsional) dan /donations/history
class ApiClient {
  ApiClient(this._tokenStorage, {Dio? dio}) : _dio = dio ?? _createDio() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onError: _onError,
      ),
    );
  }

  final TokenStorage _tokenStorage;

  final Dio _dio;

  Dio get dio => _dio;

  static Dio _createDio() {
    return Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: const {'Accept': 'application/json'},
      ),
    );
  }

  static bool _needsAccessToken(String path) =>
      path.startsWith('/admin/') || path.startsWith('/panti/');

  static bool _needsDonorToken(String path) =>
      path == '/dashboard' || path == '/donations/history';

  Future<void> _onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final path = options.path;

    if (_needsAccessToken(path)) {
      final token = await _tokenStorage.readAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    if (_needsDonorToken(path)) {
      final donorToken = await _tokenStorage.readDonorToken();
      if (donorToken != null && donorToken.isNotEmpty) {
        options.headers['X-Donor-Token'] = donorToken;
      }
    }

    handler.next(options);
  }

  Future<void> _onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    // Token admin/panti kedaluwarsa: bersihkan sesi agar router mengarahkan ke login.
    if (err.response?.statusCode == 401 &&
        _needsAccessToken(err.requestOptions.path)) {
      await _tokenStorage.clearAccessSession();
    }
    handler.next(err);
  }

  Future<Map<String, dynamic>> get(
      String path, {
        Map<String, dynamic>? query,
      }) {
    return _request(() => _dio.get(path, queryParameters: query));
  }

  Future<Map<String, dynamic>> post(String path, {Object? data}) {
    return _request(() => _dio.post(path, data: data));
  }

  Future<Map<String, dynamic>> patch(String path, {Object? data}) {
    return _request(() => _dio.patch(path, data: data));
  }

  /// Untuk upload foto (multipart/form-data).
  Future<Map<String, dynamic>> postMultipart(String path, FormData form) {
    return _request(() => _dio.post(path, data: form));
  }

  Future<Map<String, dynamic>> _request(
      Future<Response<dynamic>> Function() call,
      ) async {
    try {
      final response = await call();
      final data = response.data;
      if (data is Map<String, dynamic>) return data;
      if (data is Map) return Map<String, dynamic>.from(data);
      return <String, dynamic>{};
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}