import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';
import '../routes/app_routes.dart';
import '../storage/local_storage.dart';
import 'api_endpoints.dart';
import 'api_exceptions.dart';
import 'api_result.dart';

/// عميل HTTP موحّد مبني على Dio.
///
/// final res = await ApiClient.instance.get<List>('/items');
class ApiClient {
  ApiClient._() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      headers: {'Accept': 'application/json'},
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await LocalStorage.getToken();
        if (token != null) options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      },
      onError: (e, handler) async {
        // لو التوكن انتهى: جرّب refresh مرة واحدة ثم أعد الطلب.
        final isRefreshCall = e.requestOptions.path == ApiEndpoints.refresh;
        if (e.response?.statusCode == 401 && !isRefreshCall) {
          final ok = await _tryRefresh();
          if (ok) {
            try {
              final token = await LocalStorage.getToken();
              final req = e.requestOptions;
              req.headers['Authorization'] = 'Bearer $token';
              return handler.resolve(await _dio.fetch(req));
            } on DioException catch (err) {
              return handler.next(err);
            }
          }
          await LocalStorage.clearTokens();
          AppNavigator.pushAndClear(AppRoutes.login);
        }
        handler.next(e);
      },
    ));

    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    }
  }

  static final ApiClient instance = ApiClient._();
  late final Dio _dio;

  Future<bool> _tryRefresh() async {
    final refresh = await LocalStorage.getRefreshToken();
    if (refresh == null) return false;
    try {
      final res = await Dio(BaseOptions(baseUrl: AppConstants.baseUrl))
          .post(ApiEndpoints.refresh, data: {'refresh_token': refresh});
      // عدّل حسب شكل رد الـ API عندك:
      await LocalStorage.saveToken(res.data['access_token'] as String);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<ApiResult<T>> get<T>(String path, {Map<String, dynamic>? query, CancelToken? cancelToken}) =>
      _run(() => _dio.get(path, queryParameters: query, cancelToken: cancelToken));

  Future<ApiResult<T>> post<T>(String path, {dynamic data, Map<String, dynamic>? query}) =>
      _run(() => _dio.post(path, data: data, queryParameters: query));

  Future<ApiResult<T>> put<T>(String path, {dynamic data}) =>
      _run(() => _dio.put(path, data: data));

  Future<ApiResult<T>> patch<T>(String path, {dynamic data}) =>
      _run(() => _dio.patch(path, data: data));

  Future<ApiResult<T>> delete<T>(String path, {dynamic data}) =>
      _run(() => _dio.delete(path, data: data));

  /// رفع ملف: ApiClient.instance.upload('/upload', filePath: path)
  Future<ApiResult<T>> upload<T>(
    String path, {
    required String filePath,
    String field = 'file',
    Map<String, dynamic>? extra,
    ProgressCallback? onProgress,
  }) async {
    final form = FormData.fromMap({
      ...?extra,
      field: await MultipartFile.fromFile(filePath),
    });
    return _run(() => _dio.post(path, data: form, onSendProgress: onProgress));
  }

  Future<ApiResult<T>> _run<T>(Future<Response> Function() call) async {
    try {
      final res = await call();
      return Success(res.data as T);
    } on DioException catch (e) {
      return Failure(ApiException.fromDio(e));
    } catch (e) {
      return Failure(ApiException(e.toString()));
    }
  }
}
