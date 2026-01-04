import 'package:dio/dio.dart';
import 'package:app_delivery/core/network/api_endpoints.dart';
import 'package:app_delivery/features/orders/data/models/order_model.dart';

abstract class OrdersRemoteDataSource {
  Future<OrderModel> createOrder(String address, double total);
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> getOrderById(String id);
  Future<void> cancelOrder(String id);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final Dio dio;

  OrdersRemoteDataSourceImpl({required this.dio});

  @override
  Future<OrderModel> createOrder(String address, double total) async {
    try {
      final response = await dio.post(
        ApiEndpoints.createOrder,
        data: {
          'shippingAddress': address,
          'total': total,
        },
      );

      return OrderModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final response = await dio.get(ApiEndpoints.getOrders);
      final List<dynamic> data = response.data['orders'] ?? response.data;
      return data.map((item) => OrderModel.fromJson(item)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OrderModel> getOrderById(String id) async {
    try {
      final response = await dio.get(ApiEndpoints.getOrderById(id));
      return OrderModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cancelOrder(String id) async {
    try {
      await dio.post(ApiEndpoints.cancelOrder(id));
    } catch (e) {
      rethrow;
    }
  }
}
