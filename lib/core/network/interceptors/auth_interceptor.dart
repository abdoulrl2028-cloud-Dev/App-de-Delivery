import 'package:dio/dio.dart';
import 'package:app_delivery/core/storage/local_storage.dart';

class AuthInterceptor extends Interceptor {
  final LocalStorage localStorage;

  AuthInterceptor({required this.localStorage});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await localStorage.getToken();
      
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      return handler.next(options);
    } catch (e) {
      return handler.next(options);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      try {
        // Try to refresh token
        final refreshToken = await localStorage.getRefreshToken();
        
        if (refreshToken != null && refreshToken.isNotEmpty) {
          // Implement refresh token logic if needed
          await localStorage.clearToken();
        }
      } catch (e) {
        await localStorage.clearToken();
      }
    }

    return handler.next(err);
  }
}
