import 'package:app_delivery/features/products/domain/entities/product.dart';
import 'package:app_delivery/features/products/domain/repository/products_repository.dart';

class GetCategoriesUseCase {
  final ProductsRepository repository;

  GetCategoriesUseCase({required this.repository});

  Future<List<Category>> call() {
    return repository.getCategories();
  }
}
