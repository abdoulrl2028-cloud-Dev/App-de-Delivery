import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:app_delivery/features/cart/data/models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> addCartItem(CartItemModel item);
  Future<void> removeCartItem(String itemId);
  Future<void> updateCartItem(CartItemModel item);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  static const String _cartKey = 'cart_items';
  final _secureStorage = const FlutterSecureStorage();

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final json = await _secureStorage.read(key: _cartKey);
      if (json == null) return [];
      
      final List<dynamic> items = jsonDecode(json);
      return items.map((item) => CartItemModel.fromJson(item)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> addCartItem(CartItemModel item) async {
    try {
      final items = await getCartItems();
      final index = items.indexWhere((i) => i.productId == item.productId);
      
      if (index >= 0) {
        final existingItem = items[index];
        items[index] = existingItem.copyWith(
          quantity: existingItem.quantity + item.quantity,
        ) as CartItemModel;
      } else {
        items.add(item);
      }
      
      await _saveCart(items);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> removeCartItem(String itemId) async {
    try {
      final items = await getCartItems();
      items.removeWhere((item) => item.id == itemId);
      await _saveCart(items);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateCartItem(CartItemModel item) async {
    try {
      final items = await getCartItems();
      final index = items.indexWhere((i) => i.id == item.id);
      
      if (index >= 0) {
        items[index] = item;
        await _saveCart(items);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await _secureStorage.delete(key: _cartKey);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _saveCart(List<CartItemModel> items) async {
    final json = jsonEncode(items.map((item) => item.toJson()).toList());
    await _secureStorage.write(key: _cartKey, value: json);
  }
}
