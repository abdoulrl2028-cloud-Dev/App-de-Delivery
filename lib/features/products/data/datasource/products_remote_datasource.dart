import 'package:dio/dio.dart';
import 'package:app_delivery/core/network/api_endpoints.dart';
import 'package:app_delivery/features/products/data/models/product_model.dart';
import 'package:app_delivery/features/products/data/models/category_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<ProductModel>> getProducts({int page = 1, int pageSize = 20});
  Future<ProductModel> getProductById(String id);
  Future<List<CategoryModel>> getCategories();
  Future<CategoryModel> getCategoryById(String id);
  Future<List<ProductModel>> searchProducts(String query);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final Dio dio;

  ProductsRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ProductModel>> getProducts({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getProducts,
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
        },
      );

      final List<dynamic> data = response.data['products'] ?? response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await dio.get(ApiEndpoints.getProductById(id));
      return ProductModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await dio.get(ApiEndpoints.getCategories);
      final List<dynamic> data = response.data['categories'] ?? response.data;
      return data.map((item) => CategoryModel.fromJson(item)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CategoryModel> getCategoryById(String id) async {
    try {
      final response = await dio.get(ApiEndpoints.getCategoryById(id));
      return CategoryModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await dio.get(
        ApiEndpoints.searchProducts,
        queryParameters: {'q': query},
      );

      final List<dynamic> data = response.data['products'] ?? response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
