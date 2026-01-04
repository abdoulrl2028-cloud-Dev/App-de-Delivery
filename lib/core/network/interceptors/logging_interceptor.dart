import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggingInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      print('═══════════════════════════════════════════════');
      print('REQUEST ➤ [${options.method}] ${options.path}');
      print('Path: ${options.baseUrl}${options.path}');
      print('Headers: ${options.headers}');
      if (options.data != null) {
        print('Data: ${options.data}');
      }
      print('═══════════════════════════════════════════════');
    }

    return handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      print('═══════════════════════════════════════════════');
      print('RESPONSE ✓ [${response.statusCode}] ${response.requestOptions.path}');
      print('StatusCode: ${response.statusCode}');
      print('Data: ${response.data}');
      print('═══════════════════════════════════════════════');
    }

    return handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      print('═══════════════════════════════════════════════');
      print('ERROR ✗ [${err.response?.statusCode}] ${err.requestOptions.path}');
      print('Status Code: ${err.response?.statusCode}');
      print('Message: ${err.message}');
      print('Data: ${err.response?.data}');
      print('═══════════════════════════════════════════════');
    }

    return handler.next(err);
  }
}
