import 'package:app_delivery/features/orders/domain/entities/order.dart';
import 'package:app_delivery/features/orders/domain/repository/orders_repository.dart';

class GetOrdersUseCase {
  final OrdersRepository repository;

  GetOrdersUseCase({required this.repository});

  Future<List<Order>> call() {
    return repository.getOrders();
  }
}
