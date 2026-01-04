import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/core/network/dio_client.dart';
import 'package:app_delivery/features/orders/data/datasource/orders_remote_datasource.dart';
import 'package:app_delivery/features/orders/data/repository/orders_repository_impl.dart';
import 'package:app_delivery/features/orders/domain/entities/order.dart';
import 'package:app_delivery/features/orders/domain/repository/orders_repository.dart';
import 'package:app_delivery/features/orders/domain/usecases/create_order_usecase.dart';
import 'package:app_delivery/features/orders/domain/usecases/get_orders_usecase.dart';

// DataSources
final ordersRemoteDataSourceProvider = Provider<OrdersRemoteDataSource>((ref) {
  final dio = ref.watch(dioClientProvider);
  return OrdersRemoteDataSourceImpl(dio: dio);
});

// Repository
final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  final remoteDataSource = ref.watch(ordersRemoteDataSourceProvider);
  return OrdersRepositoryImpl(remoteDataSource: remoteDataSource);
});

// UseCases
final createOrderUseCaseProvider = Provider<CreateOrderUseCase>((ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return CreateOrderUseCase(repository: repository);
});

final getOrdersUseCaseProvider = Provider<GetOrdersUseCase>((ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return GetOrdersUseCase(repository: repository);
});

final getOrderByIdUseCaseProvider = Provider<GetOrderByIdUseCase>((ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return GetOrderByIdUseCase(repository: repository);
});

// Orders State
class OrdersState {
  final List<Order> orders;
  final bool isLoading;
  final String? error;

  OrdersState({
    this.orders = const [],
    this.isLoading = false,
    this.error,
  });

  OrdersState copyWith({
    List<Order>? orders,
    bool? isLoading,
    String? error,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Orders Notifier
class OrdersNotifier extends StateNotifier<OrdersState> {
  final GetOrdersUseCase getOrdersUseCase;

  OrdersNotifier({required this.getOrdersUseCase}) : super(OrdersState()) {
    _init();
  }

  Future<void> _init() async {
    await loadOrders();
  }

  Future<void> loadOrders() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final orders = await getOrdersUseCase();
      state = state.copyWith(
        orders: orders,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final ordersProvider = StateNotifierProvider<OrdersNotifier, OrdersState>((ref) {
  final getOrdersUseCase = ref.watch(getOrdersUseCaseProvider);
  return OrdersNotifier(getOrdersUseCase: getOrdersUseCase);
});

// Single Order Provider
final orderDetailsProvider = FutureProvider.family<Order, String>((ref, orderId) {
  final getOrderByIdUseCase = ref.watch(getOrderByIdUseCaseProvider);
  return getOrderByIdUseCase(orderId);
});
