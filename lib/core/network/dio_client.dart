import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/core/config/env.dart';
import 'package:app_delivery/core/network/interceptors/auth_interceptor.dart';
import 'package:app_delivery/core/network/interceptors/logging_interceptor.dart';
import 'package:app_delivery/core/storage/local_storage.dart';

final dioClientProvider = Provider<Dio>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  return DioClient.instance(localStorage: localStorage);
});

class DioClient {
  static Dio? _instance;

  DioClient._();

  static Dio instance({required LocalStorage localStorage}) {
    if (_instance == null) {
      _instance = Dio(
        BaseOptions(
          baseUrl: Env.baseUrl,
          connectTimeout: Duration(milliseconds: Env.connectTimeout),
          receiveTimeout: Duration(milliseconds: Env.receiveTimeout),
          contentType: Headers.jsonContentType,
          responseType: ResponseType.json,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      // Add interceptors
      _instance!.interceptors.add(AuthInterceptor(localStorage: localStorage));
      
      if (Env.enableLogging) {
        _instance!.interceptors.add(LoggingInterceptor());
      }
    }

    return _instance!;
  }

  static void reset() {
    _instance = null;
  }
}
