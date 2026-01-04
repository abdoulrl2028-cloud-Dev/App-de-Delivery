import 'package:app_delivery/features/cart/domain/repository/cart_repository.dart';

class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase({required this.repository});

  Future<List> call() {
    return repository.getCartItems();
  }
}
