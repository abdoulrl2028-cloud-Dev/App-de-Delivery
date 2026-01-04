import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/features/orders/data/datasource/orders_remote_datasource.dart';
import 'package:app_delivery/features/orders/domain/entities/order.dart';
import 'package:app_delivery/features/orders/domain/repository/orders_repository.dart';
import 'package:dio/dio.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Order> createOrder(String address, double total) async {
    try {
      return await remoteDataSource.createOrder(address, total);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao criar pedido',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<List<Order>> getOrders() async {
    try {
      return await remoteDataSource.getOrders();
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar pedidos',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<Order> getOrderById(String id) async {
    try {
      return await remoteDataSource.getOrderById(id);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar pedido',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<void> cancelOrder(String id) async {
    try {
      await remoteDataSource.cancelOrder(id);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao cancelar pedido',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }
}
