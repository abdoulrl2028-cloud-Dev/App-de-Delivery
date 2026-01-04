import 'package:app_delivery/features/cart/domain/entities/cart_item.dart';
import 'package:app_delivery/features/cart/domain/repository/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase({required this.repository});

  Future<void> call(CartItem item) {
    return repository.addToCart(item);
  }
}

class RemoveFromCartUseCase {
  final CartRepository repository;

  RemoveFromCartUseCase({required this.repository});

  Future<void> call(String itemId) {
    return repository.removeFromCart(itemId);
  }
}

class ClearCartUseCase {
  final CartRepository repository;

  ClearCartUseCase({required this.repository});

  Future<void> call() {
    return repository.clearCart();
  }
}

class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase({required this.repository});

  Future<List<CartItem>> call() {
    return repository.getCartItems();
  }
}
