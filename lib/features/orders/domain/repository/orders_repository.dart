import 'package:app_delivery/features/orders/domain/entities/order.dart';

abstract class OrdersRepository {
  Future<Order> createOrder(String address, double total);
  Future<List<Order>> getOrders();
  Future<Order> getOrderById(String id);
  Future<void> cancelOrder(String id);
}
