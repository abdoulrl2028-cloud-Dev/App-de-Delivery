import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/core/network/dio_client.dart';
import 'package:app_delivery/features/notifications/data/datasource/fcm_service.dart';

// DataSources
final fcmServiceProvider = Provider<FCMService>((ref) {
  final dio = ref.watch(dioClientProvider);
  return FCMServiceImpl(dio: dio);
});

// Notification State
class NotificationState {
  final List<Map<String, dynamic>> notifications;
  final bool isLoading;
  final String? error;

  NotificationState({
    this.notifications = const [],
    this.isLoading = false,
    this.error,
  });

  NotificationState copyWith({
    List<Map<String, dynamic>>? notifications,
    bool? isLoading,
    String? error,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Notification Notifier
class NotificationNotifier extends StateNotifier<NotificationState> {
  final FCMService fcmService;

  NotificationNotifier({required this.fcmService}) : super(NotificationState()) {
    _init();
  }

  Future<void> _init() async {
    await loadNotifications();
  }

  Future<void> subscribeToNotifications(String token) async {
    try {
      await fcmService.subscribeToNotifications(token);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadNotifications() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final notifications = await fcmService.getNotifications();
      state = state.copyWith(
        notifications: notifications,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      await fcmService.markAsRead(notificationId);
      await loadNotifications();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final notificationProvider =
    StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  final fcmService = ref.watch(fcmServiceProvider);
  return NotificationNotifier(fcmService: fcmService);
});
