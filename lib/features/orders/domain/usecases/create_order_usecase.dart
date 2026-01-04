import 'package:app_delivery/features/orders/domain/entities/order.dart';
import 'package:app_delivery/features/orders/domain/repository/orders_repository.dart';

class CreateOrderUseCase {
  final OrdersRepository repository;

  CreateOrderUseCase({required this.repository});

  Future<Order> call(String address, double total) {
    return repository.createOrder(address, total);
  }
}

class GetOrdersUseCase {
  final OrdersRepository repository;

  GetOrdersUseCase({required this.repository});

  Future<List<Order>> call() {
    return repository.getOrders();
  }
}

class GetOrderByIdUseCase {
  final OrdersRepository repository;

  GetOrderByIdUseCase({required this.repository});

  Future<Order> call(String id) {
    return repository.getOrderById(id);
  }
}

class CancelOrderUseCase {
  final OrdersRepository repository;

  CancelOrderUseCase({required this.repository});

  Future<void> call(String id) {
    return repository.cancelOrder(id);
  }
}
