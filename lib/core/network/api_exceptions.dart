import 'package:dio/dio.dart';

import '../constants/app_strings.dart';

/// استثناء موحّد لأخطاء الشبكة برسالة جاهزة للعرض.
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ApiException(this.message, {this.statusCode, this.data});

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(AppStrings.timeout);
      case DioExceptionType.connectionError:
        return const ApiException(AppStrings.noInternet);
      case DioExceptionType.cancel:
        return const ApiException('تم إلغاء الطلب');
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        final data = e.response?.data;
        return ApiException(
          _extractMessage(data) ?? _messageForStatus(code),
          statusCode: code,
          data: data,
        );
      default:
        return const ApiException(AppStrings.somethingWrong);
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map) {
      final m = data['message'] ?? data['error'] ?? data['msg'];
      if (m is String && m.isNotEmpty) return m;
    }
    return null;
  }

  static String _messageForStatus(int? code) {
    if (code == 401) return AppStrings.unauthorized;
    if (code != null && code >= 500) return AppStrings.serverError;
    return AppStrings.somethingWrong;
  }

  @override
  String toString() => message;
}
