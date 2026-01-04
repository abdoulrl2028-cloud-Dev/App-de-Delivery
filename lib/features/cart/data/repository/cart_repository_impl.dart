import 'package:app_delivery/core/errors/exceptions.dart';
import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/features/cart/data/datasource/cart_local_datasource.dart';
import 'package:app_delivery/features/cart/domain/entities/cart_item.dart';
import 'package:app_delivery/features/cart/domain/repository/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<List<CartItem>> getCartItems() async {
    try {
      return await localDataSource.getCartItems();
    } catch (e) {
      throw CacheFailure(message: 'Erro ao buscar carrinho: $e');
    }
  }

  @override
  Future<void> addToCart(CartItem item) async {
    try {
      await localDataSource.addCartItem(item as dynamic);
    } catch (e) {
      throw CacheFailure(message: 'Erro ao adicionar ao carrinho: $e');
    }
  }

  @override
  Future<void> removeFromCart(String itemId) async {
    try {
      await localDataSource.removeCartItem(itemId);
    } catch (e) {
      throw CacheFailure(message: 'Erro ao remover do carrinho: $e');
    }
  }

  @override
  Future<void> updateCartItem(CartItem item) async {
    try {
      await localDataSource.updateCartItem(item as dynamic);
    } catch (e) {
      throw CacheFailure(message: 'Erro ao atualizar carrinho: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await localDataSource.clearCart();
    } catch (e) {
      throw CacheFailure(message: 'Erro ao limpar carrinho: $e');
    }
  }
}
