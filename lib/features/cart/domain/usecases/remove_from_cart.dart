import 'package:app_delivery/features/cart/domain/repository/cart_repository.dart';

class RemoveFromCartUseCase {
  final CartRepository repository;

  RemoveFromCartUseCase({required this.repository});

  Future<void> call(String itemId) {
    return repository.removeFromCart(itemId);
  }
}
