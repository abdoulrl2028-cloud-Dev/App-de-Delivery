import 'package:app_delivery/features/orders/domain/entities/order.dart';

class OrderModel extends Order {
  OrderModel({
    required String id,
    required String userId,
    required double total,
    required String status,
    required String shippingAddress,
    String? trackingCode,
    required DateTime createdAt,
    DateTime? deliveryDate,
    required List<OrderItem> items,
  }) : super(
    id: id,
    userId: userId,
    total: total,
    status: status,
    shippingAddress: shippingAddress,
    trackingCode: trackingCode,
    createdAt: createdAt,
    deliveryDate: deliveryDate,
    items: items,
  );

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      total: (json['total'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      shippingAddress: json['shippingAddress'] ?? '',
      trackingCode: json['trackingCode'],
      createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
      deliveryDate: json['deliveryDate'] != null
        ? DateTime.parse(json['deliveryDate'])
        : null,
      items: (json['items'] as List?)?.map((item) => OrderItemModel.fromJson(item)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'total': total,
      'status': status,
      'shippingAddress': shippingAddress,
      'trackingCode': trackingCode,
      'createdAt': createdAt.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class OrderItemModel extends OrderItem {
  OrderItemModel({
    required String id,
    required String productId,
    required String productName,
    required double price,
    required int quantity,
  }) : super(
    id: id,
    productId: productId,
    productName: productName,
    price: price,
    quantity: quantity,
  );

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
    };
  }
}
