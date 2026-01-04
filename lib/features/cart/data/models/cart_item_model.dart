import 'package:app_delivery/features/cart/domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  CartItemModel({
    required String id,
    required String productId,
    required String productName,
    required double price,
    required int quantity,
    String? productImage,
  }) : super(
    id: id,
    productId: productId,
    productName: productName,
    price: price,
    quantity: quantity,
    productImage: productImage,
  );

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      productImage: json['productImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'productImage': productImage,
    };
  }
}
