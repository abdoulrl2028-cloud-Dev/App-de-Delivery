import 'package:app_delivery/features/products/domain/entities/product.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProducts({int page = 1, int pageSize = 20});
  Future<Product> getProductById(String id);
  Future<List<Category>> getCategories();
  Future<Category> getCategoryById(String id);
  Future<List<Product>> searchProducts(String query);
}
