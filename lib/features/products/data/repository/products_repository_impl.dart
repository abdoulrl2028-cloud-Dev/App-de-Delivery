import 'package:app_delivery/core/errors/exceptions.dart';
import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/features/products/data/datasource/products_remote_datasource.dart';
import 'package:app_delivery/features/products/domain/entities/product.dart';
import 'package:app_delivery/features/products/domain/repository/products_repository.dart';
import 'package:dio/dio.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Product>> getProducts({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      return await remoteDataSource.getProducts(page: page, pageSize: pageSize);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar produtos',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<Product> getProductById(String id) async {
    try {
      return await remoteDataSource.getProductById(id);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar produto',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<List<Category>> getCategories() async {
    try {
      return await remoteDataSource.getCategories();
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar categorias',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<Category> getCategoryById(String id) async {
    try {
      return await remoteDataSource.getCategoryById(id);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar categoria',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    try {
      return await remoteDataSource.searchProducts(query);
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar produtos',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }
}
