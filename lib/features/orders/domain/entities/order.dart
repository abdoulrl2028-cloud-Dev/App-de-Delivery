class Order {
  final String id;
  final String userId;
  final double total;
  final String status;
  final String shippingAddress;
  final String? trackingCode;
  final DateTime createdAt;
  final DateTime? deliveryDate;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    required this.total,
    required this.status,
    required this.shippingAddress,
    this.trackingCode,
    required this.createdAt,
    this.deliveryDate,
    required this.items,
  });

  Order copyWith({
    String? id,
    String? userId,
    double? total,
    String? status,
    String? shippingAddress,
    String? trackingCode,
    DateTime? createdAt,
    DateTime? deliveryDate,
    List<OrderItem>? items,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      total: total ?? this.total,
      status: status ?? this.status,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      trackingCode: trackingCode ?? this.trackingCode,
      createdAt: createdAt ?? this.createdAt,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      items: items ?? this.items,
    );
  }
}

class OrderItem {
  final String id;
  final String productId;
  final String productName;
  final double price;
  final int quantity;

  OrderItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
  });
}
