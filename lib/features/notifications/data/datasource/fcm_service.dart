import 'package:dio/dio.dart';
import 'package:app_delivery/core/network/api_endpoints.dart';

abstract class FCMService {
  Future<void> subscribeToNotifications(String token);
  Future<List<Map<String, dynamic>>> getNotifications();
  Future<void> markAsRead(String notificationId);
}

class FCMServiceImpl implements FCMService {
  final Dio dio;

  FCMServiceImpl({required this.dio});

  @override
  Future<void> subscribeToNotifications(String token) async {
    try {
      await dio.post(
        ApiEndpoints.subscribePushNotifications,
        data: {'token': token},
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getNotifications() async {
    try {
      final response = await dio.get(ApiEndpoints.getNotifications);
      final List<dynamic> data = response.data['notifications'] ?? response.data;
      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    try {
      await dio.post(
        ApiEndpoints.markNotificationAsRead(notificationId),
      );
    } catch (e) {
      rethrow;
    }
  }
}
