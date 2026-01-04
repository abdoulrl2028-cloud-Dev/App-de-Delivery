import 'package:app_delivery/features/products/domain/entities/product.dart';
import 'package:app_delivery/features/products/domain/repository/products_repository.dart';

class GetProductsUseCase {
  final ProductsRepository repository;

  GetProductsUseCase({required this.repository});

  Future<List<Product>> call({int page = 1, int pageSize = 20}) {
    return repository.getProducts(page: page, pageSize: pageSize);
  }
}

class GetProductByIdUseCase {
  final ProductsRepository repository;

  GetProductByIdUseCase({required this.repository});

  Future<Product> call(String id) {
    return repository.getProductById(id);
  }
}

class GetCategoriesUseCase {
  final ProductsRepository repository;

  GetCategoriesUseCase({required this.repository});

  Future<List<Category>> call() {
    return repository.getCategories();
  }
}

class SearchProductsUseCase {
  final ProductsRepository repository;

  SearchProductsUseCase({required this.repository});

  Future<List<Product>> call(String query) {
    return repository.searchProducts(query);
  }
}
